<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Upazila extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'district_id',
        'district_id',
        'bn_name',
        'url',
    ];
}
