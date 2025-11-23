<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class BranchUser extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'user_id',
        'branch_id'
    ];
}
