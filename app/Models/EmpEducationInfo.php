<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class EmpEducationInfo extends Model
{
    use HasFactory, ConnectionSetup;
    
    protected $fillable = [
        'employee_id',
        'examination',
        'year',
        'gpa',
        'institution',
        'board'
    ];

    public function employee()
    {
        return $this->belongsTo(Party::class, 'employee_id', 'id');
    }
}
