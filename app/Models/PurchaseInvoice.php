<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class PurchaseInvoice extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'supplier_id',
        'purchase_chalan_number',
        'purhcase_chalan_date',
        'purchase_inv_date',
        'purchase_inv_gross_amount',
        'purchase_inv_vat_amount',
        'purchase_inv_tax_amount',
        'purchase_inv_gst_amount',
        'purchase_inv_adjustment_up_amount',
        'purchase_inv_adjustment_down_amount',
        'purchase_inv_discount_percent',
        'purchase_inv_discount_amount',
        'purchase_inv_neet_amount',
        'purchase_inv_paid_amount',
        'purchase_inv_due_amount',
        'purchase_inv_return_amount',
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

    public function supplier()
    {
        return $this->belongsTo(Party::class, 'supplier_id');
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

    public function items()
    {
        return $this->hasMany(PurchaseInvoiceItem::class, 'purchase_inv_id');
    }

    public function payments()
    {
        return $this->hasMany(PurchaseInvoicePayment::class, 'purchase_inv_id');
    }
    public function cashBook()
    {
        return $this->hasMany(AcCashBook::class, 'cash_reference_id')->where('cash_reference', 'purchase_invoice');
    }

    public function bankBook()
    {
        return $this->hasMany(AcBankBook::class, 'bank_reference_id')->where('bank_reference', 'purchase_invoice');
    }
}
