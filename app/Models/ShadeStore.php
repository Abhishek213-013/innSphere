<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class ShadeStore extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'shade_id',
        'batch_id',
        'product_id',
        'shade_minimum_stock_quantity',
        'shade_average_buy_price',
        'shade_average_sale_price',
        'shade_average_mrp',
        'shade_average_whole_sale_price',
        'shade_last_buy_price',
        'shade_last_mrp',
        'shade_last_sale_price',
        'shade_last_whole_sale_price',
        'shade_stock_quantity',
        'updated_by',
        'status'
    ];

    public function branch()
    {
        return $this->belongsTo(Branch::class, 'branch_id', 'id');
    }

    public function shade()
    {
        return $this->belongsTo(Shade::class, 'shade_id', 'id');
    }

    public function batch()
    {
        return $this->belongsTo(Batch::class, 'batch_id', 'id');
    }

    public function product()
    {
        return $this->belongsTo(Product::class, 'product_id', 'id');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by', 'id');
    }
}
