<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
class Merchant extends Model { protected $fillable=['name','slug','api_key','is_active']; protected $casts=['is_active'=>'boolean']; public function plans():HasMany{return $this->hasMany(Plan::class);} public function customers():HasMany{return $this->hasMany(Customer::class);} public function subscriptions():HasMany{return $this->hasMany(Subscription::class);} }
