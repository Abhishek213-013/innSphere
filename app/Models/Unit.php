<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Unit extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'unit_name',
        'unit_note',
        'status',
        'created_by',
        'updated_by',
    ];
}
