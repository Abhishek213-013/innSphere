<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class SalaryPayAdvances extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'employee_id',
        'sal_pay_advance_for_month',
        'sal_pay_advance_for_year',
        'date',
        'sal_pay_advance_amount',
        'sal_pay_advance_note',
        'created_by',
        'updated_by',
        'status',
    ];

    public function employee()
    {
        return $this->belongsTo(Party::class, 'employee_id', 'id');
    }
    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by', 'id');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by', 'id');
    }
    public function monthlyBreakdowns()
{
    return $this->hasMany(AdvanceMonthList::class, 'salary_pay_advance_id');
}

}
