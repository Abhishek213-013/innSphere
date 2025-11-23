<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcBankBook extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'bank_ac_id',
        'bank_reference',
        'bank_reference_id',
        'bank_transaction_for',
        'bank_transaction_for_id',
        'bank_transaction_event',
        'bank_transaction_event_id',
        'bank_transaction_date',
        'bank_transaction_type',
        'client_bank_account',
        'client_bank_name',
        'client_cheque_no',
        'client_cheque_date',
        'bank_cheque_action',
        'bank_cheque_action_date',
        'bank_transaction_number',
        'bank_transaction_amount_in',
        'bank_transaction_amount_out',
        'note_id',
        'created_by',
        'updated_by',
        'status'
    ];

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }

    public function bankAccount()
    {
        return $this->belongsTo(AcBankAccount::class, 'bank_ac_id');
    }

    public function party()
    {
        return $this->belongsTo(Party::class, 'bank_transaction_for_id');
    }

    public function clientBank()
    {
        return $this->belongsTo(AcBank::class, 'client_bank_id');
    }
}
