<?php
namespace App\Console\Commands;
use Illuminate\Console\Command; use App\Jobs\GenerateInvoicesJob;
class GenerateInvoices extends Command {protected $signature='billing:generate-invoices';protected $description='Dispatch invoice generation for ended billing periods';public function handle():int{GenerateInvoicesJob::dispatch();$this->info('Invoice generation queued.');return self::SUCCESS;}}
