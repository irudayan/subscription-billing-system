<?php
namespace App\Services;
use Carbon\CarbonImmutable;
class BillingCalculator {
    public function calculate(float $basePrice,int $includedUnits,float $overageRate,int $usedUnits,CarbonImmutable $periodStart,CarbonImmutable $periodEnd,CarbonImmutable $subscriptionStart): array {
        $days=max(1,$periodStart->diffInDays($periodEnd)+1);
        $activeStart=$subscriptionStart->greaterThan($periodStart)?$subscriptionStart:$periodStart;
        $activeDays=max(0,$activeStart->startOfDay()->diffInDays($periodEnd->startOfDay())+1);
        $factor=min(1,max(0,$activeDays/$days));
        $proratedBase=round($basePrice*$factor,2);
        // Included units are prorated using the same time fraction; integer floor avoids granting excess allowance.
        $allowance=(int)floor($includedUnits*$factor);
        $overage=max(0,$usedUnits-$allowance);
        $overageAmount=round($overage*$overageRate,2);
        return ['base_amount'=>$proratedBase,'included_units'=>$allowance,'overage_units'=>$overage,'overage_amount'=>$overageAmount,'proration_factor'=>round($factor,6),'total_amount'=>round($proratedBase+$overageAmount,2)];
    }
}
