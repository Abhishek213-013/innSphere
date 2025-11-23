<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class PurchaseInvoiceItem extends Model
{
    use HasFactory, ConnectionSetup;
    
    protected $fillable = [
        'purchase_inv_id',
        'product_id',
        'purchase_prduct_quantity',
        'meat_weight',
        'purchase_price',
        'product_mrp',
        'product_sale_price',
        'product_whole_sale_price',
        'created_by',
        'updated_by',
        'status',
    ];

    public function purchaseInvoice()
    {
        return $this->belongsTo(PurchaseInvoice::class, 'purchase_inv_id');
    }

    public function product()
    {
        return $this->belongsTo(Product::class, 'product_id');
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
