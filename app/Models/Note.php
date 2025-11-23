<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Note extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'note',
    ];
}
