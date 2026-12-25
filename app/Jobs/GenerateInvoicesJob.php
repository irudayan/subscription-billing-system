<?php
namespace App\Jobs;
use App\Models\Subscription; use App\Services\InvoiceGenerator; use Illuminate\Bus\Queueable; use Illuminate\Contracts\Queue\ShouldQueue; use Illuminate\Foundation\Bus\Dispatchable; use Illuminate\Queue\InteractsWithQueue; use Illuminate\Queue\SerializesModels;
class GenerateInvoicesJob implements ShouldQueue {use Dispatchable,InteractsWithQueue,Queueable,SerializesModels;public function handle(InvoiceGenerator $generator):void{Subscription::with('plan')->where('status','active')->where('current_period_end','<=',now())->chunkById(200,function($subs)use($generator){foreach($subs as $sub)$generator->generate($sub);});}}
