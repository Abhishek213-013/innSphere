<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Union extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'upazila_id',
        'name',
        'bn_name',
        'url',
    ];
}
