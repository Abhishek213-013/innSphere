<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Store extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'shade_id',
        'product_id',
        'minimum_stock_quantity',
        'average_buy_price',
        'average_sale_price',
        'average_mrp',
        'average_whole_sale_price',
        'last_buy_price',
        'last_mrp',
        'last_sale_price',
        'last_whole_sale_price',
        'stock_quantity',
        'status',
    ];

    // Relationships
    public function product()
    {
        return $this->belongsTo(Product::class, 'product_id');
    }

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }

    public function shade()
    {
        return $this->belongsTo(Shade::class);
    }
}
