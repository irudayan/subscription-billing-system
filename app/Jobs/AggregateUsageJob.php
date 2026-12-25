<?php
namespace App\Jobs;
use App\Services\UsageAggregator; use Illuminate\Bus\Queueable; use Illuminate\Contracts\Queue\ShouldQueue; use Illuminate\Foundation\Bus\Dispatchable; use Illuminate\Queue\InteractsWithQueue; use Illuminate\Queue\SerializesModels;
class AggregateUsageJob implements ShouldQueue {use Dispatchable,InteractsWithQueue,Queueable,SerializesModels; public int $tries=3; public function handle(UsageAggregator $aggregator):void{$aggregator->aggregate(5000);} }
