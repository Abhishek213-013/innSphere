<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class InternalTransfer extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'manual_voucher',
        'manual_voucher_date',
        'internal_trf_date',
        'from_acc_id',
        'from_type',
        'to_acc_id',
        'to_type',
        'amount',
        'note',
        'status',
        'created_by',
        'updated_by',
    ];

    // --- Real relationships for both types ---
    public function fromBankAccount()
    {
        return $this->belongsTo(AcBankAccount::class, 'from_acc_id');
    }

    public function fromCashAccount()
    {
        return $this->belongsTo(AcCashAccount::class, 'from_acc_id');
    }

    public function toBankAccount()
    {
        return $this->belongsTo(AcBankAccount::class, 'to_acc_id');
    }

    public function toCashAccount()
    {
        return $this->belongsTo(AcCashAccount::class, 'to_acc_id');
    }

    // --- Accessors that return the correct related model ---
    public function getFromAccountAttribute()
    {
        return $this->from_type == 'bank'
            ? $this->fromBankAccount
            : $this->fromCashAccount;
    }

    public function getToAccountAttribute()
    {
        return $this->to_type == 'bank'
            ? $this->toBankAccount
            : $this->toCashAccount;
    }

    public function creator()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updater()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
}
