<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcBank extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'bank_name',
        'bank_head_office_address',
        'bank_web_address',
        'bank_swift_code',
        'division_id',
        'district_id',
        'upazila_id',
        'created_by',
        'updated_by',
        'status'
    ];
    public function branches()
    {
        return $this->hasMany(AcBankBranch::class, 'bank_id')->where('status', '!=', 9);
    }

    public function division()
    {
        return $this->belongsTo(Division::class);
    }

    public function district()
    {
        return $this->belongsTo(District::class);
    }

    public function upazila()
    {
        return $this->belongsTo(Upazila::class);
    }
}
