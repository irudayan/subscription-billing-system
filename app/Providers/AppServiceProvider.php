<?php
namespace App\Providers;
use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\ServiceProvider;
class AppServiceProvider extends ServiceProvider {
 public function register(): void {}
 public function boot(): void { RateLimiter::for('usage-api',fn(Request $request)=>Limit::perMinute((int)env('USAGE_RATE_LIMIT',120))->by($request->header('X-Merchant-Key')?:$request->ip())); }
}
