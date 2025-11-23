<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class DamageRecordItem extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'damage_record_id',
        'product_id',
        'damage_return_product_quantity',
        'damage_return_product_price',
        'damage_return_item_discount',
        'created_by',
        'updated_by',
        'status',
    ];

    public function damageRecord()
    {
        return $this->belongsTo(DamageRecord::class);
    }
    public function product()
    {
        return $this->belongsTo(Product::class, 'product_id', 'id');
    }

    public function creator()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updater()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
}
