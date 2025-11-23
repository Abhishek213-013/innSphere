<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Batch extends Model
{
    use HasFactory,ConnectionSetup;
    protected $fillable = [
        'shade_id',
        'batch_number',
        'batch_title',
        'batch_note',
        'production_item_type',
        'batch_standard_quantity',
        'batch_fixed_production_cost',
        'batch_fixed_cost_for_meat',
        'batch_processing_fee',
        'batch_khamari_incentive',
        'batch_khamari_profit_share',
        'batch_khamari_processing_fee_share',
        'batch_khamari_loss_share',
        'batch_start_date',
        'batch_end_date',
        'batch_duration',
        'created_by',
        'updated_by',
        'status',
    ];

    public function shade()
    {
        return $this->belongsTo(Shade::class);
    }
}
