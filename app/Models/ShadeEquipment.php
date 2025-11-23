<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class ShadeEquipment extends Model
{
    use HasFactory,ConnectionSetup;

    protected $fillable = [
        'shade_equipment_number',
        'shade_equipment_name',
        'shade_equipment_add_date',
        'shade_equipment_warenty',
        'shade_equipment_gauranty',
        'shade_equipment_expirity_date',
        'created_by',
        'updated_by',
        'status',
    ];
}
