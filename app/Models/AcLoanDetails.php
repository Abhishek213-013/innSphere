<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcLoanDetails extends Model
{
    
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'loan_interest_amount',
        'loan_amount',
        'loan_note',
        'created_by',
        'updated_by',
        'status',
    ];
}
