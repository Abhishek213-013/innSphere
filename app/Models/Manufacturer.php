<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Manufacturer extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'manuf_name',
        'manuf_address',
        'manuf_origin',
        'division_id',
        'district_id',
        'upazila_id',
        'manuf_phone',
        'manuf_email',
        'manuf_web_address',
        'manuf_note',
        'created_by',
        'updated_by',
        'status',
    ];
}
