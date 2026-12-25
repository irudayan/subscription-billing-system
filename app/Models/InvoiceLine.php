<?php
namespace App\Models;
use Illuminate\Database\Eloquent\Model;
class InvoiceLine extends Model { protected $fillable=['invoice_id','description','quantity','unit_price','amount']; protected $casts=['unit_price'=>'decimal:4','amount'=>'decimal:2']; }
