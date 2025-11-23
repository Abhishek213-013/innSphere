<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcLoan extends Model
{
    use HasFactory, ConnectionSetup;

     protected $fillable = [
        'party_id',
        'loan_date',
        'loan_duration',
        'loan_interest_rate',
        'loan_interest_amount',
        'loan_amount',
        'loan_note',
        'created_by',
        'updated_by',
        'status',
    ];


    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id');
    }

    public function loanPayments()
    {
        return $this->hasMany(AcLoanPayment::class, 'loan_id');
    }

    public function creator()
    {
        return $this->belongsTo(User::class, 'created_by', 'id');
    }

    public function updater()
    {
        return $this->belongsTo(User::class, 'updated_by', 'id');
    }



}
