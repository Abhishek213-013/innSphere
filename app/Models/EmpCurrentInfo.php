<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class EmpCurrentInfo extends Model
{
        use HasFactory, ConnectionSetup;
    protected $fillable = [
        'employee_id',
        'designation_id',
        'sal_desig_basic',
        'sal_desig_medical',
        'sal_desig_house_rent',
        'sal_desig_transport_allowance',
        'sal_desig_dining_allowance',
        'sal_desig_attendance_bonus',
        'sal_desig_other_pay',
        'sal_desig_effective_from',
        'sal_desig_effective_to',
        'sal_desig_note',
        'performance_score'
    ];

    public function employee()
    {
        return $this->belongsTo(Party::class, 'employee_id', 'id');
    }
    public function designation()
    {
        return $this->belongsTo(Designation::class, 'designation_id', 'id');
    }
}
