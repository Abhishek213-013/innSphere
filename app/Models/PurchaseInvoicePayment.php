<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class PurchaseInvoicePayment extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'id',
        'branch_id',
        'purchase_inv_id',
        'purchase_inv_payment_date',
        'purchase_inv_payment_amount',
        'party_id',
        'cash_book_id',
        'bank_book_id',
        'collection_method',
        'note_id',
        'created_by',
        'updated_by',
        'status',
    ];

    // Relationships
    public function branch()
    {
        return $this->belongsTo(Branch::class, 'branch_id');
    }
    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id');
    }
    public function purchaseInvoice()
    {
        return $this->belongsTo(PurchaseInvoice::class, 'purchase_inv_id');
    }

    public function note()
    {
        return $this->belongsTo(Note::class, 'note_id');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
}
