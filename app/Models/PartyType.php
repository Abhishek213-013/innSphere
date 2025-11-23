<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class PartyType extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'party_type_title',
        'created_by_id',
        'updated_by_id',
        'status',
    ];
}
