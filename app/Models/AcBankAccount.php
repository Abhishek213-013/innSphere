<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcBankAccount extends Model
{

    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'bank_id',
        'bank_account_title',
        'bank_account_number',
        'bank_account_type',
        'bank_account_number',
        'bank_account_opening_date',
        'bank_account_opening_amount',
        'created_by',
        'updated_by',
        'status',
    ];

    public function branch() {
        return $this->belongsTo(AcBankBranch::class, 'branch_id');
    }

    public function bank() {
        return $this->belongsTo(AcBank::class, 'bank_id');
    }
}
