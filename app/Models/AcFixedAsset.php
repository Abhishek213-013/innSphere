<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcFixedAsset extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'fixed_asset_source_type',
        'fixed_asset_source_id',
        'fixed_asset_date',
        'fixed_asset_price',
        'fixed_asset_note',
        'created_by',
        'updated_by',
        'status',
    ];


    public function fixedAssetType()
    {
        return $this->belongsTo(AcFixedAssetType::class, 'fixed_asset_type');
    }

    public function fixedAssetLists()
    {
        return $this->hasMany(AcFixedAssetList::class, 'fixed_asset_id');
    }

    public function createBy()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updateBy()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
}
