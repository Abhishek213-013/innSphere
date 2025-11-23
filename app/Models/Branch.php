<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class Branch extends Model
{
    use HasFactory,ConnectionSetup;

    protected $fillable = [
        'company_id',
        'branch_name',
        'branch_address',
        'company_mobile',
        'company_email',
        'branch_manager',
        'branch_manager_id',
        'branch_reg_no',
        'branch_start_date',
        'branch_last_reg_date',
        'branch_next_reg_renewal_date',
        'status',
        'created_by_id',
        'updated_by_id'
   
    ];
}
