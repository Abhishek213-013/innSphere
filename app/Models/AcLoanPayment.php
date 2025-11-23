<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcLoanPayment extends Model
{
    //
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'loan_id',
        'party_id',
        'loan_payment_date',
        'loan_payment_amount',
        'loan_interest_amount',
        'loan_payment_note',
        'created_by',
        'updated_by',
        'status',
    ];


    public function loan()
    {
        return $this->belongsTo(AcLoan::class, 'loan_id');
    }

    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id');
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
