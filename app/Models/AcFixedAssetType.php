<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcFixedAssetType extends Model
{
    //
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'fixed_asset_type_title',
        'created_by',
        'updated_by',
        'status',
    ];


    public function fixedAssets()
    {
        return $this->hasMany(AcFixedAsset::class, 'fixed_asset_type');
    }

    public function creator()
    {
        return $this->belongsTo(User::class, 'created_by', 'user_id');
    }

    public function updater()
    {
        return $this->belongsTo(User::class, 'updated_by', 'user_id');
    }
}
