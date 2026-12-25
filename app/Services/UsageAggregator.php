<?php
namespace App\Services;
use Illuminate\Support\Facades\DB;
class UsageAggregator {
    public function aggregate(int $chunkSize = 5000): int {
        $processed = 0;
        do {
            $count = DB::transaction(function () use ($chunkSize, &$processed) {
                // Lock the batch before reading it so two workers cannot aggregate the same events.
                $events = DB::table('usage_events')->whereNull('aggregated_at')->orderBy('id')->limit($chunkSize)->lockForUpdate()->get();
                if ($events->isEmpty()) return 0;
                $groups = []; $ids = [];
                foreach ($events as $event) {
                    $key = $event->merchant_id.'|'.$event->customer_id.'|'.$event->event_date;
                    $groups[$key] ??= ['merchant_id'=>$event->merchant_id,'customer_id'=>$event->customer_id,'usage_date'=>$event->event_date,'total_units'=>0];
                    $groups[$key]['total_units'] += (int) $event->quantity;
                    $ids[] = $event->id;
                }
                foreach ($groups as $row) {
                    // Create the rollup row if needed, then add this batch's delta atomically.
                    DB::table('daily_usages')->insertOrIgnore([
                        'merchant_id'=>$row['merchant_id'], 'customer_id'=>$row['customer_id'],
                        'usage_date'=>$row['usage_date'], 'total_units'=>0,
                        'created_at'=>now(), 'updated_at'=>now(),
                    ]);
                    DB::table('daily_usages')->where([
                        'merchant_id'=>$row['merchant_id'], 'customer_id'=>$row['customer_id'],
                        'usage_date'=>$row['usage_date'],
                    ])->increment('total_units', $row['total_units'], ['updated_at'=>now()]);
                }
                DB::table('usage_events')->whereIn('id',$ids)->update(['aggregated_at'=>now()]);
                $processed += count($ids);
                return count($ids);
            });
        } while ($count === $chunkSize);
        return $processed;
    }
}
