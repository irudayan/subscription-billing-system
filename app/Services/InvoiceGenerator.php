<?php
namespace App\Services;
use App\Models\{Subscription,Invoice,InvoiceLine,Plan};
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;
class InvoiceGenerator {
    public function __construct(private BillingCalculator $calculator, private PlanCache $planCache) {}
    public function generate(Subscription $subscription): ?Invoice {
        $start=CarbonImmutable::parse($subscription->current_period_start)->startOfDay();
        $end=CarbonImmutable::parse($subscription->current_period_end)->startOfDay();
        if($end->isFuture()) return null;
        return DB::transaction(function () use ($subscription,$start,$end) {
            $subscription=Subscription::whereKey($subscription->id)->lockForUpdate()->firstOrFail();
            $existing=Invoice::where('subscription_id',$subscription->id)->whereDate('period_start',$start)->whereDate('period_end',$end)->first();
            if($existing) return $existing;
            $changes=$subscription->planChanges()->orderBy('effective_at')->get();
            $segments=[]; $cursor=$start; $planId=$changes->isNotEmpty()?$changes->first()->from_plan_id:$subscription->plan_id;
            foreach($changes as $change){
                $changeDate=CarbonImmutable::parse($change->effective_at)->startOfDay();
                $segmentEnd=$changeDate->subDay();
                if($segmentEnd->greaterThanOrEqualTo($cursor)) $segments[]=['plan_id'=>$planId,'start'=>$cursor,'end'=>$segmentEnd];
                $cursor=$changeDate; $planId=$change->to_plan_id;
            }
            if($cursor->lessThanOrEqualTo($end)) $segments[]=['plan_id'=>$planId,'start'=>$cursor,'end'=>$end];
            $baseTotal=0.0; $overageTotal=0.0; $overageUnits=0; $allowanceTotal=0; $lineItems=[]; $factors=[];
            foreach($segments as $segment){
                /** @var Plan $plan */ $plan=$this->planCache->get($subscription->merchant_id,(int)$segment['plan_id']);
                $used=(int)DB::table('daily_usages')->where('merchant_id',$subscription->merchant_id)->where('customer_id',$subscription->customer_id)->whereBetween('usage_date',[$segment['start']->toDateString(),$segment['end']->toDateString()])->sum('total_units');
                $calc=$this->calculator->calculate((float)$plan->base_price,(int)$plan->included_units,(float)$plan->overage_rate,$used,$segment['start'],$segment['end'],$segment['start']->equalTo($start)?CarbonImmutable::parse($subscription->started_at):$segment['start']);
                $baseTotal+=$calc['base_amount']; $overageTotal+=$calc['overage_amount']; $overageUnits+=$calc['overage_units']; $allowanceTotal+=$calc['included_units']; $factors[]=$calc['proration_factor'];
                $lineItems[]=['description'=>$plan->name.' subscription fee ('.$segment['start']->toDateString().' to '.$segment['end']->toDateString().')','quantity'=>1,'unit_price'=>$calc['base_amount'],'amount'=>$calc['base_amount']];
                if($calc['overage_units']>0) $lineItems[]=['description'=>$plan->name.' usage overage','quantity'=>$calc['overage_units'],'unit_price'=>$plan->overage_rate,'amount'=>$calc['overage_amount']];
            }
            $total=round($baseTotal+$overageTotal,2);
            $invoice=Invoice::create(['merchant_id'=>$subscription->merchant_id,'customer_id'=>$subscription->customer_id,'subscription_id'=>$subscription->id,'invoice_number'=>'INV-'.strtoupper(bin2hex(random_bytes(5))),'period_start'=>$start,'period_end'=>$end,'base_amount'=>round($baseTotal,2),'overage_units'=>$overageUnits,'overage_amount'=>round($overageTotal,2),'proration_factor'=>count($factors)?min($factors):1,'total_amount'=>$total,'status'=>'issued','issued_at'=>now()]);
            foreach($lineItems as $line) InvoiceLine::create(array_merge($line,['invoice_id'=>$invoice->id]));
            // Advance the subscription only after the invoice and its lines have been persisted.
            $finalPlan=$this->planCache->get($subscription->merchant_id,(int)$planId);
            $nextStart=$end->addDay();
            $nextEnd=$finalPlan->billing_cycle==='yearly' ? $nextStart->addYearNoOverflow()->subDay() : $nextStart->addMonthNoOverflow()->subDay();
            $subscription->update(['current_period_start'=>$nextStart,'current_period_end'=>$nextEnd]);
            return $invoice;
        });
    }
}
