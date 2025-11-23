<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class FieldOfficer extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'officer_id',
        'product_id',
        'shade_id',
        'assigned_date',
        'status',
        'created_by',
        'updated_by',
    ];



    public function officer()
    {
        return $this->belongsTo(Party::class, 'officer_id');
    }

    public function shade()
    {
        return $this->belongsTo(Shade::class, 'shade_id');
    }

    public function creator()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updater()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
    public function product()
    {
        return $this->belongsTo(Product::class, 'product_id');
    }
}
