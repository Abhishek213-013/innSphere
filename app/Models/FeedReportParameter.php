<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class FeedReportParameter extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'batch_id',
        'feed_param_age',
        'feed_param_standard_feed',
        'feed_param_standard_weight',
        'feed_param_work_schedule',
        'created_by',
        'updated_by',
        'status',
    ];


     public function batch()
    {
        return $this->belongsTo(Batch::class, 'batch_id');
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
