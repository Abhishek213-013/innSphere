<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class ExpenseVoucher extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'party_id',
        'shade_id',
        'batch_id',
        'head_id',
        'loan_id',
        'exp_voucher_date',
        'exp_voucehr_note',
        'exp_voucerh_amount',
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
        return $this->hasMany(ExpenseVoucherPayment::class, 'exp_vou_id');
    }
}
