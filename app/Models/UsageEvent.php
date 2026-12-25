<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class UsageEvent extends Model { public $timestamps=false; protected $fillable=['merchant_id','customer_id','idempotency_key','quantity','occurred_at','event_date','aggregated_at']; protected $casts=['occurred_at'=>'datetime','event_date'=>'date','aggregated_at'=>'datetime']; public function customer(){return $this->belongsTo(Customer::class);} }
