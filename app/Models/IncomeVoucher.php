<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class IncomeVoucher extends Model
{
    use HasFactory, ConnectionSetup;


    protected $fillable = [
        'party_id',
        'head_id',
        'shade_id',
        'batch_id',
        'inc_voucher_date',
        'inc_voucehr_note',
        'inc_voucerh_amount',
        'created_by',
        'updated_by',
        'status',
    ];

    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id');
    }

    public function head()
    {
        return $this->belongsTo(AcHead::class, 'head_id');
    }

    public function creator()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updater()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }

    public function payments()
    {
        return $this->hasMany(IncomeVoucherPayment::class, 'inc_vou_id');
    }
}
