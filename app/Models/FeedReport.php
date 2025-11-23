<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class FeedReport extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'batch_id',
        'field_officer_id',
        'feed_parameter_id',
        'feed_report_consume',
        'feed_report_consume_actual',
        'feed_report_weight_actual',
        'feed_report_deth_count',
        'feed_report_time',
        'created_by',
        'updated_by',
        'status',
    ];

    public function batch()
    {
        return $this->belongsTo(Batch::class, 'batch_id');
    }

    public function fieldOfficer()
    {
        return $this->belongsTo(FieldOfficer::class, 'field_officer_id');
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
