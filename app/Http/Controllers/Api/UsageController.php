<?php
namespace App\Http\Controllers\Api;
use App\Http\Controllers\Controller; use App\Models\{Customer,UsageEvent}; use Illuminate\Http\Request; use Illuminate\Support\Facades\Validator; use Illuminate\Database\QueryException;
class UsageController extends Controller {
 public function store(Request $request){$merchant=$request->attributes->get('merchant');$v=Validator::make($request->all(),['customer_id'=>'required|integer','idempotency_key'=>'required|string|max:120','quantity'=>'required|integer|min:1|max:1000000','occurred_at'=>'required|date']);if($v->fails())return response()->json(['message'=>'Validation failed','errors'=>$v->errors()],422);$customer=Customer::where('merchant_id',$merchant->id)->find($request->integer('customer_id'));if(!$customer)return response()->json(['message'=>'Customer not found for this merchant'],404);
 try{$event=UsageEvent::create(['merchant_id'=>$merchant->id,'customer_id'=>$customer->id,'idempotency_key'=>(string)$request->input('idempotency_key'),'quantity'=>$request->integer('quantity'),'occurred_at'=>$request->date('occurred_at'),'event_date'=>$request->date('occurred_at')->toDateString()]);return response()->json(['message'=>'Usage recorded','event_id'=>$event->id,'duplicate'=>false],201);}catch(QueryException $e){$existing=UsageEvent::where('merchant_id',$merchant->id)->where('idempotency_key',$request->string('idempotency_key'))->first();if($existing)return response()->json(['message'=>'Duplicate request ignored','event_id'=>$existing->id,'duplicate'=>true],200);throw $e;}
 }
}
