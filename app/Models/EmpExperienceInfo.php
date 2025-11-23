<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class EmpExperienceInfo extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'employee_id', 
        'company_name', 
        'position', 
        'start_date', 
        'end_date', 
        'description'
    ];

    public function employee()
    {
        return $this->belongsTo(Party::class, 'employee_id', 'id');
    }
}
