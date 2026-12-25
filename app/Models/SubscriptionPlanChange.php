<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class SubscriptionPlanChange extends Model { protected $fillable=['subscription_id','from_plan_id','to_plan_id','effective_at','proration_credit','proration_charge']; protected $casts=['effective_at'=>'datetime','proration_credit'=>'decimal:2','proration_charge'=>'decimal:2']; }
