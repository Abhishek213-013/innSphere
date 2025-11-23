<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class TransportationCostSetup extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'party_id',
        'vehicle_type',
        'rate',
        'milage',
        'start_date',
        'end_date',
        'billing_date',
        'note',
        'created_by',
        'updated_by',
    ];

    // Relation with Party
    public function party()
    {
        return $this->belongsTo(Party::class);
    }
}
