<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Shade extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'khamari_id',
        'shade_name',
        'shade_address',
        'active_batch_id',
        'shade_district_id',
        'shade_upazila_id',
        'shade_width',
        'shade_length',
        'shade_height',
        'shade_capacity',
        'shade_condition',
        'status',
        'created_by',
        'updated_by',

    ];

    public function khamari()
    {
        return $this->belongsTo(Party::class, 'khamari_id','id');
    }

    public function district()
    {
        return $this->belongsTo(District::class, 'shade_district_id');
    }

    public function upazila()
    {
        return $this->belongsTo(Upazila::class, 'shade_upazila_id');
    }

    public function shadeStores()
    {
        return $this->hasMany(ShadeStore::class);
    }

    public function shadeStoreLogs()
    {
        return $this->hasMany(ShadeStoreLog::class);
    }
}
