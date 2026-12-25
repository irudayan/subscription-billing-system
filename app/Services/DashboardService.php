<?php
namespace App\Services;
use Illuminate\Support\Facades\DB; use Carbon\Carbon;
class DashboardService {
 public function data(int $merchantId):array {
  $now=now();$start=$now->copy()->startOfMonth()->toDateString();$end=$now->toDateString();$previousStart=$now->copy()->subMonthNoOverflow()->startOfMonth()->toDateString();$previousEnd=$now->copy()->subMonthNoOverflow()->endOfMonth()->toDateString();
  $top=DB::table('daily_usages as d')->join('customers as c','c.id','=','d.customer_id')->where('d.merchant_id',$merchantId)->whereBetween('d.usage_date',[$start,$end])->groupBy('c.id','c.name','c.email')->select('c.id','c.name','c.email',DB::raw('SUM(d.total_units) as usage_units'))->orderByDesc('usage_units')->limit(5)->get();
  $current=DB::table('subscriptions as s')->join('plans as p','p.id','=','s.plan_id')->where('s.merchant_id',$merchantId)->where('s.status','active')->select('s.customer_id','p.included_units','p.overage_rate','p.base_price','s.current_period_start','s.current_period_end')->get();$projected=0.0;
  foreach($current as $sub){$used=(int)DB::table('daily_usages')->where('merchant_id',$merchantId)->where('customer_id',$sub->customer_id)->whereBetween('usage_date',[Carbon::parse($sub->current_period_start)->toDateString(),$now->toDateString()])->sum('total_units');$days=max(1,Carbon::parse($sub->current_period_start)->diffInDays(Carbon::parse($sub->current_period_end))+1);$elapsed=max(1,Carbon::parse($sub->current_period_start)->diffInDays($now)+1);$forecast=(int)ceil($used*$days/$elapsed);$projected+=max(0,$forecast-(int)$sub->included_units)*(float)$sub->overage_rate;}
  $thisMonth=DB::table('daily_usages')->where('merchant_id',$merchantId)->whereBetween('usage_date',[$start,$end])->groupBy('customer_id')->select('customer_id',DB::raw('SUM(total_units) as units'))->get()->keyBy('customer_id');
  $lastMonth=DB::table('daily_usages')->where('merchant_id',$merchantId)->whereBetween('usage_date',[$previousStart,$previousEnd])->groupBy('customer_id')->select('customer_id',DB::raw('SUM(total_units) as units'))->get()->keyBy('customer_id');$risk=[];
  foreach($lastMonth as $customerId=>$prev){if((int)$prev->units<=0)continue;$currentUnits=(int)($thisMonth[$customerId]->units??0);$drop=($prev->units-$currentUnits)/$prev->units*100;if($drop>50){$c=DB::table('customers')->find($customerId);if($c)$risk[]=['customer_id'=>$customerId,'name'=>$c->name,'previous_month_units'=>(int)$prev->units,'current_month_units'=>$currentUnits,'drop_percent'=>round($drop,1)];}}
  return ['top_customers'=>$top,'projected_overage_revenue'=>round($projected,2),'churn_risks'=>$risk,'period'=>['from'=>$start,'to'=>$end]];
 }
}
