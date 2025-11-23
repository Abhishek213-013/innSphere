<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcFixedAssetList extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'fixed_asset_id',
        'fixed_asset_type',
        'fixed_asset_name',
        'fixed_asset_list_price',
        'fixed_asset_list_quantity',
        'fixed_asset_life_year',
        'fixed_asset_yearly_depriciation_percent',
        'created_by',
        'updated_by',
        'status',
    ];

    // Relationship to Asset Type
    public function fixedAssetType()
    {
        return $this->belongsTo(AcFixedAssetType::class, 'fixed_asset_type');
    }

    // 🔹 Relationship to parent Fixed Asset
    public function fixedAsset()
    {
        return $this->belongsTo(AcFixedAsset::class, 'fixed_asset_id');
    }
}
