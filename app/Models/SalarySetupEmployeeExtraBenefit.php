<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class SalarySetupEmployeeExtraBenefit extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'employee_id',
        'sal_emp_ext_benifit_transport_allowence',
        'sal_emp_ext_benifit_dining_allowance',
        'sal_emp_ext_benifit_attendence_bonus',
        'sal_emp_ext_benifit_other_pay',
        'created_by',
        'updated_by',
        'status',
    ];

    public function employee()
    {
        return $this->belongsTo(Party::class, 'employee_id');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by', 'id');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by', 'id');
    }
}
