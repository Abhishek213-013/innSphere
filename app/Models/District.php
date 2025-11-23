<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class District extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'division_id',
        'name',
        'bn_name',
        'url',
    ];
}
