<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class Plan extends Model { protected $fillable=['merchant_id','name','base_price','billing_cycle','included_units','overage_rate']; protected $casts=['base_price'=>'decimal:2','overage_rate'=>'decimal:4','included_units'=>'integer']; public function merchant(){return $this->belongsTo(Merchant::class);} public function subscriptions(){return $this->hasMany(Subscription::class);} }
