<?php
namespace App\Http\Middleware;
use Closure; use Illuminate\Http\Request; use App\Models\Merchant;
class ResolveMerchant { public function handle(Request $request,Closure $next){$key=$request->header('X-Merchant-Key');$merchant=Merchant::where('api_key',$key)->where('is_active',true)->first();if(!$merchant)return response()->json(['message'=>'Invalid merchant API key'],401);$request->attributes->set('merchant',$merchant);return $next($request);} }
