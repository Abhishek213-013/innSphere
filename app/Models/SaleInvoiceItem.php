<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class SaleInvoiceItem extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'sale_inv_id',
        'product_id',
        'product_unit',
        'meat_weight',
        'product_quantity',
        'sale_inv_item_price',
        'sale_inv_item_setup_discount',
        'sale_inv_item_sale_discount',
        'created_by',
        'updated_by',
        'status',
    ];

    public function saleInvoice()
    {
        return $this->belongsTo(SaleInvoice::class, 'sale_inv_id');
    }

    public function product()
    {
        return $this->belongsTo(Product::class);
    }

    public function unit()
    {
        return $this->belongsTo(Unit::class, 'product_unit');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }


}
