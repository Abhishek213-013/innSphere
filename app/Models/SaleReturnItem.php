<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class SaleReturnItem extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'sale_return_id',
        'product_id',
        'sale_return_product_quantity',
        'sale_return_product_price',
        'sale_return_item_discount',
        'created_by',
        'updated_by',
        'status'
    ];

    public function saleReturn()
    {
        return $this->belongsTo(SaleReturn::class, 'sale_return_id', 'id');
    }

    public function product()
    {
        return $this->belongsTo(Product::class, 'product_id', 'id');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by', 'id');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by', 'id');
    }

    
}
