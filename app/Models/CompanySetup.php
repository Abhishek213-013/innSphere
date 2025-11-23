<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class CompanySetup extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'company_name',
        'moto',
        'logo',
        'address',
        'owner_info',
        'opening_date',
        'mobile',
        'email',
        'company_reg_no',
        'company_reg_date',
        'company_last_reg_date',
        'company_next_renewal_date',
        'domain',
        'bkash_acc',
        'nagad_acc',
        'rocket_acc',
        'tap_acc',
        'created_by_id',
        'updated_by_id',
    ];

    public function bkash()
    {
        return $this->belongsTo(AcBankAccount::class, 'bkash_acc');
    }
        public function nagad()
    {
        return $this->belongsTo(AcBankAccount::class,  'nagad_acc');
    }
    public function rocket()
    {
        return $this->belongsTo(AcBankAccount::class,  'rocket_acc');
    }
    public function tap()
    {
        return $this->belongsTo(AcBankAccount::class,  'tap_acc');
    }
}
