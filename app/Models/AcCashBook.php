<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcCashBook extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'cash_ac_id',
        'cash_reference',
        'cash_reference_id',
        'cash_transaction_for',
        'cash_transaction_for_id',
        'cash_transaction_event',
        'cash_transaction_event_id',
        'cash_transaction_date',
        'cash_transaction_amount_in',
        'cash_transaction_amount_out',
        'note_id',
        'created_by',
        'updated_by',
        'status'
    ];

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }

    public function cashAccount()
    {
        return $this->belongsTo(AcCashAccount::class, 'cash_ac_id');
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
