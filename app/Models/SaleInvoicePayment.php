<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class SaleInvoicePayment extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'sale_inv_id',
        'party_id',
        'cash_book_id',
        'bank_book_id',
        'collection_method',
        'sale_payment_date',
        'sale_payment_amount',
        'sale_discount_amount',
        'note_id',
        'created_by',
        'updated_by',
        'status',
    ];

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }

    public function saleInvoice()
    {
        return $this->belongsTo(SaleInvoice::class, 'sale_inv_id');
    }
    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id', 'id');
    }

    public function note()
    {
        return $this->belongsTo(Note::class);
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
