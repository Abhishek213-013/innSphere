<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class ExpenseVoucherPayment extends Model
{
    use HasFactory, ConnectionSetup;


    protected $fillable = [
        'party_id',
        'exp_vou_id',
        'exp_vou_pay_date',
        'exp_vou_pay_note',
        'exp_vou_pay_amount',
        'created_by',
        'updated_by',
        'status',
    ];

    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id');
    }

    public function expenceVoucher()
    {
        return $this->belongsTo(ExpenseVoucher::class, 'exp_vou_id');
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
