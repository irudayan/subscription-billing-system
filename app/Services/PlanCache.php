<?php
namespace App\Services;
use App\Models\Plan; use Illuminate\Support\Facades\Cache;
class PlanCache { public function get(int $merchantId,int $planId): Plan { return Cache::remember("merchant:{$merchantId}:plan:{$planId}",600,fn()=>Plan::where('merchant_id',$merchantId)->findOrFail($planId)); } public function forget(int $merchantId,int $planId):void {Cache::forget("merchant:{$merchantId}:plan:{$planId}");} }
