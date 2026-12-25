<?php
namespace App\Http\Controllers\Api;
use App\Http\Controllers\Controller;
use App\Models\Subscription;
use App\Services\PlanChangeService;
use Carbon\CarbonImmutable;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
class SubscriptionPlanController extends Controller {
    public function change(Request $request, int $subscription, PlanChangeService $service) {
        $merchant=$request->attributes->get('merchant');
        $sub=Subscription::where('merchant_id',$merchant->id)->with('plan')->findOrFail($subscription);
        $v=Validator::make($request->all(),['plan_id'=>'required|integer','effective_at'=>'nullable|date']);
        if($v->fails()) return response()->json(['message'=>'Validation failed','errors'=>$v->errors()],422);
        $change=$service->change($sub,$request->integer('plan_id'),$request->filled('effective_at')?CarbonImmutable::parse($request->input('effective_at')):null);
        return response()->json(['message'=>'Plan changed successfully','change'=>$change],201);
    }
}
