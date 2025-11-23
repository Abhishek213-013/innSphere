<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class DamageRecord extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'damage_record_id',
        'damage_record_date',
        'damage_record_amount',
        'damage_record_discount_amount',
        'note_id',
        'created_by',
        'updated_by',
        'status',
    ];

    public function items()
    {
        return $this->hasMany(DamageRecordItem::class);
    }

    public function branch()
    {
        return $this->belongsTo(Branch::class);
    }

    public function shade()
    {
        return $this->belongsTo(Shade::class);
    }

    public function party()
    {
        return $this->belongsTo(Party::class);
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
