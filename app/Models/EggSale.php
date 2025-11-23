<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class EggSale extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'shade_id', //
        'batch_id', //
        'party_id', //
        'product_id',
        'egg_sale_date', //
        'egg_sale_category', //
        'egg_sale_quantity',
        'egg_sale_rate',
        'egg_sale_collection_amount',
        'egg_sale_by',
        'meat_weight',
        'egg_sale_delivery_by',
        'egg_sale_delivery_quantity',
        'egg_sale_delivery_date',
        'status',
        'created_by',
        'updated_by',
    ];

    public function shade()
    {
        return $this->belongsTo(Shade::class);
    }

    public function batch()
    {
        return $this->belongsTo(Batch::class);
    }
    public function seller()
    {
        return $this->belongsTo(User::class, 'egg_sale_by');
    }

    public function party()
    {
        return $this->belongsTo(Party::class);
    }
    public function product()
    {
        return $this->belongsTo(Product::class, 'product_id');
    }

    public function deliveryBy()
    {
        return $this->belongsTo(User::class, 'egg_sale_delivery_by');
    }

    public function creator()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updater()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
    public function eggSaleList()
    {
        return $this->hasMany(EggSaleList::class, 'egg_sale_inv_id', 'id');
    }
}
