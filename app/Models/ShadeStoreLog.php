<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class ShadeStoreLog extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'shade_id',
        'batch_id',
        'product_id',
        'product_type',
        'shade_store_log_reference',
        'store_log_reference_id',
        'shade_store_log_event',
        'shade_store_log_event_id',
        'shade_average_buy_price',
        'shade_product_mrp',
        'shade_sale_inv_item_price',
        'shade_whole_sale_price',
        'shade_store_log_in_quantity',
        'shade_store_log_out_quantity',
        'note_id',
        'created_by',
        'updated_by',
        'status'
    ];

    public function shade()
    {
        return $this->belongsTo(Shade::class);
    }
    public function batch()
    {
        return $this->belongsTo(Batch::class);
    }
    public function product()
    {
        return $this->belongsTo(Product::class);
    }
}
