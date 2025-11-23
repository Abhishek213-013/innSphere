<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Traits\ConnectionSetup;

class UpcommingPayment extends Model
{
    use HasFactory,ConnectionSetup;

    protected $fillable = [
        'party_id',
        'reminder_date',
        'amount',
        'status',
        'created_by',
        'updated_by',
    ];

    // Relations
    public function party()
    {
        return $this->belongsTo(Party::class);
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
