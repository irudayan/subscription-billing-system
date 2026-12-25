<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class Customer extends Model { protected $fillable=['merchant_id','name','email','external_id']; public function merchant(){return $this->belongsTo(Merchant::class);} public function subscriptions(){return $this->hasMany(Subscription::class);} public function usageEvents(){return $this->hasMany(UsageEvent::class);} public function dailyUsages(){return $this->hasMany(DailyUsage::class);} }
