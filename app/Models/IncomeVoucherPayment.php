<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class IncomeVoucherPayment extends Model
{
    use HasFactory, ConnectionSetup;


    protected $fillable = [
        'party_id',
        'inc_vou_id',
        'inc_vou_pay_date',
        'inc_vou_pay_amount',
        'inc_vou_pay_note',
        'created_by',
        'updated_by',
        'status',
    ];

    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id');
    }

    public function incomeVoucher()
    {
        return $this->belongsTo(IncomeVoucher::class, 'inc_vou_id');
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
