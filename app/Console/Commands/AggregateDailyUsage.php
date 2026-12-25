<?php
namespace App\Console\Commands;
use Illuminate\Console\Command; use App\Jobs\AggregateUsageJob;
class AggregateDailyUsage extends Command {protected $signature='billing:aggregate-daily';protected $description='Dispatch chunked daily usage aggregation';public function handle():int{AggregateUsageJob::dispatch();$this->info('Usage aggregation queued.');return self::SUCCESS;}}
