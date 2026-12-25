<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class DailyUsage extends Model { protected $fillable=['merchant_id','customer_id','usage_date','total_units']; protected $casts=['usage_date'=>'date','total_units'=>'integer']; }
