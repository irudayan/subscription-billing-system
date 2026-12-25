<?php
namespace App\Services;
use App\Models\{Plan,Subscription,SubscriptionPlanChange};
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;
class PlanChangeService {
    public function __construct(private PlanCache $cache) {}
    public function change(Subscription $subscription, int $newPlanId, ?CarbonImmutable $effectiveAt = null): SubscriptionPlanChange {
        return DB::transaction(function () use ($subscription,$newPlanId,$effectiveAt) {
            $subscription=Subscription::whereKey($subscription->id)->lockForUpdate()->firstOrFail();
            $newPlan=Plan::where('merchant_id',$subscription->merchant_id)->findOrFail($newPlanId);
            if($subscription->status!=='active') throw ValidationException::withMessages(['subscription'=>'Only active subscriptions can change plans.']);
            if($newPlan->billing_cycle!==$subscription->plan->billing_cycle) throw ValidationException::withMessages(['plan_id'=>'Changing billing cycle mid-period is not supported; change at renewal.']);
            $effectiveAt=($effectiveAt??CarbonImmutable::now())->startOfDay();
            $periodStart=CarbonImmutable::parse($subscription->current_period_start)->startOfDay();
            $periodEnd=CarbonImmutable::parse($subscription->current_period_end)->startOfDay();
            if($effectiveAt->lessThan($periodStart)||$effectiveAt->greaterThan($periodEnd)) throw ValidationException::withMessages(['effective_at'=>'Effective date must fall inside the current billing period.']);
            if($effectiveAt->equalTo($periodStart)) throw ValidationException::withMessages(['effective_at'=>'A plan change cannot replace the original plan on the first day; update the subscription directly instead.']);
            if($subscription->plan_id===$newPlan->id) throw ValidationException::withMessages(['plan_id'=>'The subscription is already on this plan.']);
            $lastChange=$subscription->planChanges()->orderByDesc('effective_at')->first();
            if($lastChange && $effectiveAt->lessThanOrEqualTo(CarbonImmutable::parse($lastChange->effective_at)->startOfDay())) throw ValidationException::withMessages(['effective_at'=>'A new plan change must be after the previous plan change.']);
            $oldPlan=$subscription->plan;
            $totalDays=$periodStart->diffInDays($periodEnd)+1;
            $remainingDays=$effectiveAt->diffInDays($periodEnd)+1;
            $fraction=$remainingDays/max(1,$totalDays);
            $credit=round((float)$oldPlan->base_price*$fraction,2);
            $charge=round((float)$newPlan->base_price*$fraction,2);
            $change=SubscriptionPlanChange::create(['subscription_id'=>$subscription->id,'from_plan_id'=>$oldPlan->id,'to_plan_id'=>$newPlan->id,'effective_at'=>$effectiveAt,'proration_credit'=>$credit,'proration_charge'=>$charge]);
            $subscription->update(['plan_id'=>$newPlan->id]);
            $this->cache->forget($subscription->merchant_id,$oldPlan->id); $this->cache->forget($subscription->merchant_id,$newPlan->id);
            return $change;
        });
    }
}
