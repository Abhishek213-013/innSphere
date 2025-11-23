<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class SaleInvoice extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'party_id',
        'shade_id',
        'batch_id',
        'sale_inv_memo_no',
        'sale_inv_quantity',
        'sale_inv_date',
        'sale_inv_gross_amount',
        'sale_inv_discount_percent',
        'sale_inv_discount_amount',
        'slae_inv_vat_amount',
        'slae_inv_gst_amount',
        'sale_inv_adjustment_up_amount',
        'sale_inv_adjustment_down_amount',
        'sale_inv_neet_amount',
        'sale_inv_paid_amount',
        'sale_inv_due_amount',
        'sale_inv_return_amount',
        'note_id',
        'created_by',
        'updated_by',
        'status',
    ];

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }

    public function party()
    {
        return $this->belongsTo(Party::class);
    }

    public function shade()
    {
        return $this->belongsTo(Shade::class);
    }

    public function batch()
    {
        return $this->belongsTo(Batch::class);
    }

    public function note()
    {
        return $this->belongsTo(Note::class);
    }

    public function items()
    {
        return $this->hasMany(SaleInvoiceItem::class, 'sale_inv_id');
    }

    public function payments()
    {
        return $this->hasMany(SaleInvoicePayment::class, 'sale_inv_id');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
    public function cashBook()
    {
        return $this->hasMany(AcCashBook::class, 'cash_reference_id')->where('cash_reference', 'sale_invoice');
    }

    public function bankBook()
    {
        return $this->hasMany(AcBankBook::class, 'bank_reference_id')->where('bank_reference', 'sale_invoice');
    }

    public function storeLogs()
    {
        return $this->hasMany(StoreLog::class, 'store_log_reference_id')
            ->where('store_log_reference', 'sale_invoice');
        // adjust this string if your system uses something else
    }
}
