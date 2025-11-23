<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Designation extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'designation_title',
        'designation_type',
        'designation_note',
        'created_by',
        'updated_by',
        'status',
    ];

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
}
