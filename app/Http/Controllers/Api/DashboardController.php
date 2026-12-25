<?php
namespace App\Http\Controllers\Api;
use App\Http\Controllers\Controller; use App\Models\Merchant; use App\Services\DashboardService; use Illuminate\Http\Request;
class DashboardController extends Controller {public function show(Request $request,Merchant $merchant,DashboardService $service){if($request->attributes->get('merchant')->id!==$merchant->id)return response()->json(['message'=>'Forbidden'],403);return response()->json($service->data($merchant->id));}}
