<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class SalaryPayMonthly extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'employee_id',
        'sal_setup_monthly_id',
        'salary_pay_for_month',
        'salary_pay_for_year',
        'salary_pay_date',
        'salary_pay_amount',
        'salary_pay_note',
        'created_by',
        'updated_by',
        'status',
    ];
    public function employee()
    {
        return $this->belongsTo(Party::class, 'employee_id');
    }

    public function salarySetupMonthly()
    {
        return $this->belongsTo(SalarySetupMonthly::class, 'sal_setup_monthly_id');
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
