<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class EggSaleList extends Model
{
 use HasFactory, ConnectionSetup;

    protected $fillable = [
        'egg_sale_inv_id',
        'category',
        'quantity',
        'rate',
        'total',
        'created_by',
        'updated_by',
        'status',
    ];
}
