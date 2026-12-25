<?php
use Illuminate\Support\Facades\Route; use App\Http\Controllers\Api\{UsageController,DashboardController,SubscriptionPlanController};
Route::middleware(['throttle:usage-api','tenant'])->group(function(){Route::post('/usage',[UsageController::class,'store']);Route::post('/subscriptions/{subscription}/change-plan',[SubscriptionPlanController::class,'change']);Route::get('/merchants/{merchant}/dashboard',[DashboardController::class,'show']);});
