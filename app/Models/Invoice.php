<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class Invoice extends Model { protected $fillable=['merchant_id','customer_id','subscription_id','invoice_number','period_start','period_end','base_amount','overage_units','overage_amount','proration_factor','total_amount','status','issued_at']; protected $casts=['period_start'=>'date','period_end'=>'date','base_amount'=>'decimal:2','overage_amount'=>'decimal:2','proration_factor'=>'decimal:6','total_amount'=>'decimal:2','issued_at'=>'datetime']; public function lines(){return $this->hasMany(InvoiceLine::class);} }
