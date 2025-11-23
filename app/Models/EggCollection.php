<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class EggCollection extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'shade_id',
        'batch_id',
        'product_id',
        'field_officer_id',
        'egg_collection_date',
        'egg_category',
        'egg_collection_quantity',
        'meat_weight',
        'egg_collection_on_live_chicken',
        'egg_collection_by',
        'status',
        'created_by',
        'updated_by',
    ];

    protected $casts = [
        'egg_collection_date' => 'datetime',
        'status' => 'integer',
    ];
    public function product()
    {
        return $this->belongsTo(Product::class, 'product_id');
    }
    public function shade()
    {
        return $this->belongsTo(Shade::class);
    }

    public function batch()
    {
        return $this->belongsTo(Batch::class, 'batch_id');
    }

    public function fieldOfficer()
    {
        return $this->belongsTo(User::class, 'field_officer_id');
    }

    public function eggCollectionBy()
    {
        return $this->belongsTo(Party::class, 'egg_collection_by');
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
