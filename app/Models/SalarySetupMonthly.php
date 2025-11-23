<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class SalarySetupMonthly extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'employee_id',
        'sal_setup_monthly_for_month',
        'sal_setup_monthly_for_year',
        'sal_setup_monthly_basic',
        'sal_setup_monthly_medical',
        'sal_setup_monthly_house_rent',
        'sal_setup_monthly_transport_allowence',
        'sal_setup_monthly_dining_allowance',
        'sal_setup_monthly_attendence_bonus',
        'sal_setup_monthly_other_pay',
        'sal_setup_monthly_absent_deduction',
        'sal_setup_monthly_other_deduction',
        'sal_setup_monthly_advance_deduction',
        'salary_pay_pf_deduction',
        'salary_pay_gratuity_deduction',
        'sal_setup_monthly_note',
        'sal_setup_date',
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
