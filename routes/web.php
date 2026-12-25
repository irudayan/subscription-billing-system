<?php
use Illuminate\Support\Facades\Route; use App\Models\Merchant; use App\Services\DashboardService;
Route::get('/',function(){return view('welcome');});
Route::get('/dashboard/{merchant}',function(Merchant $merchant,DashboardService $service){return view('dashboard',['merchant'=>$merchant,'data'=>$service->data($merchant->id)]);});
