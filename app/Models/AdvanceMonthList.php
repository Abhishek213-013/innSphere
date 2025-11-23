<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class AdvanceMonthList extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'salary_pay_advance_id',
        'employee_id',
        'month',
        'year',
        'amount',
        'status',
        'created_by',
        'updated_by',
    ];

    public function advance()
    {
        return $this->belongsTo(SalaryPayAdvances::class, 'salary_pay_advance_id');
    }
}
