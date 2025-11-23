<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class SaleReturn extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'shade_id',
        'batch_id',
        'sale_inv_id',
        'party_id',
        'sale_return_date',
        'sale_return_amount',
        'sale_return_discount_amount',
        'sale_return_paid_amount',
        'sale_return_due_amount',
        'sale_return_return_amount',
        'sale_return_adj_amount',
        'note_id',
        'created_by',
        'updated_by',
        'status'
    ];

    public function branch()
    {
        return $this->belongsTo(Branch::class, 'branch_id', 'branch_id');
    }

    public function shade()
    {
        return $this->belongsTo(Shade::class, 'shade_id', 'shade_id');
    }
    public function saleInvoice()
    {
        return $this->belongsTo(SaleInvoice::class, 'sale_inv_id');
    }

    public function party()
    {
        return $this->belongsTo(Party::class);
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function saleReturnItems()
    {
        return $this->hasMany(SaleReturnItem::class);
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by', 'user_id');
    }
    public function items()
    {
        return $this->hasMany(SaleReturnItem::class, 'sale_return_id');
    }
}
