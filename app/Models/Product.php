<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Product extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'brand_id',
        'product_type_id',
        'product_manuf_id',
        'product_unit_id',
        'product_name',
        'product_detail',
        'product_weight',
        'product_color',
        'product_warranty',               
        'product_warranty_duration',
        'created_by',
        'updated_by',
        'status',
    ];

    public function store()
    {
        return $this->hasOne(Store::class, 'product_id');
    }
    public function productType()
    {
        return $this->belongsTo(ProductCategory::class, 'product_type_id');
    }
     public function brand()
    {
        return $this->belongsTo(Brand::class, 'brand_id');
    }
}
