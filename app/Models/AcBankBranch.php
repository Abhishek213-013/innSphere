<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcBankBranch extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'bank_id',
        'bank_branch_name',
        'branch_address',
        'branch_swift_code',
        'division_id',
        'district_id',
        'upazila_id',
        'created_by',
        'updated_by',
        'status'
    ];

    public function bank()
    {
        return $this->belongsTo(AcBank::class);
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
