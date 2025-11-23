<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class ProductCategory extends Model
{
    use HasFactory, ConnectionSetup;

        protected $fillable = [
        'product_category_name',
        'product_category_note',
        'created_by',
        'updated_by',
        'status',
    ];
    
}
