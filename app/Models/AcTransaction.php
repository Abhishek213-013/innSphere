<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcTransaction extends Model
{

    use HasFactory, ConnectionSetup;
    
    protected $fillable = [
        'branch_id',
        'cash_book_id',
        'bank_book_id',
        'transaction_reference',
        'transaction_reference_id',
        'transaction_for',
        'transaction_for_id',
        'transaction_event',
        'transaction_event_id',
        'transaction_date',
        'head_id',
        'transaction_amount_dr',
        'transaction_amount_cr',
        'note_id',
        'created_by',
        'updated_by',
        'status',
    ];

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }

    public function cashBook()
    {
        return $this->belongsTo(AcCashBook::class, 'cash_book_id');
    }

    public function bankBook()
    {
        return $this->belongsTo(AcBankBook::class, 'bank_book_id');
    }

    public function party()
    {
        return $this->belongsTo(Party::class, 'transaction_for_id');
    }

    public function head()
    {
        return $this->belongsTo(AcHead::class, 'head_id');
    }

    public function note()
    {
        return $this->belongsTo(Note::class, 'note_id');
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
