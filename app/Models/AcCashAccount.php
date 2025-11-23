<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcCashAccount extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'cash_account_title',
        'created_by',
        'updated_by',
        'status'
    ];

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }

    // Optionally, created_by and updated_by relations
    public function creator()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updater()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
}
