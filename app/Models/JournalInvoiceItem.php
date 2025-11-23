<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class JournalInvoiceItem extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'journal_inv_id',
        'party_type_id',
        'party_id',
        'head_id',
        'dr',
        'cr',
        'created_by',
        'updated_by',
        'status',
    ];

    public function head()
    {
        return $this->belongsTo(AcHead::class, 'head_id');
    }

    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id');
    }

    public function partyType()
    {
        return $this->belongsTo(PartyType::class, 'party_type_id');
    }
}
