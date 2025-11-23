<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class StoreLog extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'shade_id',
        'batch_id',
        'product_id',
        'product_type',
        'store_log_reference',
        'store_log_reference_id',
        'store_log_event',
        'store_log_event_id',
        'store_log_in_quantity',
        'store_log_out_quantity',
        'average_buy_price',
        'product_mrp',
        'sale_inv_item_price',
        'whole_sale_price',
        'shade_log_in_quantity',
        'shade_log_out_quantity',
        'note_id',
        'created_by',
        'updated_by',
        'status',
    ];

    // Relationships
    public function branch()
    {
        return $this->belongsTo(Branch::class, 'branch_id');
    }

    public function shade()
    {
        return $this->belongsTo(Shade::class, 'shade_id');
    }

    public function product()
    {
        return $this->belongsTo(Product::class, 'product_id');
    }

    public function note()
    {
        return $this->belongsTo(Note::class, 'note_id');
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
