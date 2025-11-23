<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcInvestment extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'party_id',
        'invest_date',
        'invest_amount',
        'invest_note',
        'created_by',
        'updated_by',
        'status',
    ];


    // Relationships
    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id', 'id');
    }

    public function createBy()
    {
        return $this->belongsTo(User::class, 'created_by', 'id');
    }

    public function updateBy()
    {
        return $this->belongsTo(User::class, 'updated_by', 'id');
    }

}
