<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class DateFormat extends Model
{
    use HasFactory,ConnectionSetup;

    protected $fillable = [
        'name',
        'value',
        'status',
        'created_by_id',
        'updated_by_id'
   
    ];
}
