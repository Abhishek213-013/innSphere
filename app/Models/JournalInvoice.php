<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class JournalInvoice extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'entry_type',
        'series',
        'company_settings',
        'posting_date',
        'reference_number',
        'reference_date',
        'total_dr',
        'total_cr',
        'created_by',
        'updated_by',
        'status',
    ];
    public function items()
    {
        return $this->hasMany(JournalInvoiceItem::class, 'journal_inv_id');
    }
}
