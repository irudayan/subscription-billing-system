<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class Subscription extends Model { protected $fillable=['merchant_id','customer_id','plan_id','status','started_at','current_period_start','current_period_end','ended_at']; protected $casts=['started_at'=>'datetime','current_period_start'=>'datetime','current_period_end'=>'datetime','ended_at'=>'datetime']; public function merchant(){return $this->belongsTo(Merchant::class);} public function customer(){return $this->belongsTo(Customer::class);} public function plan(){return $this->belongsTo(Plan::class);} public function planChanges(){return $this->hasMany(SubscriptionPlanChange::class);} }
