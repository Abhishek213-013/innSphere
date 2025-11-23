<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class PurchaseReturn extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'branch_id',
        'shade_id',
        'purchase_inv_id',
        'party_id',
        'purchase_return_date',
        'purchase_return_amount',
        'purchase_return_discount_amount',
        'purchase_return_paid_amount',
        'purchase_return_due_amount',
        'purchase_return_return_amount',
        'purchase_return_adj_amount',
        'note_id',
        'created_by',
        'updated_by',
        'status'
    ];

    public function branch()
    {
        return $this->belongsTo(Branch::class, 'branch_id');
    }

    public function shade()
    {
        return $this->belongsTo(Shade::class, 'shade_id');
    }

    public function purchaseInvoice()
    {
        return $this->belongsTo(PurchaseInvoice::class, 'purchase_inv_id');
    }

    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by', 'id');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by', 'id');
    }

    public function purchaseReturnItems()
    {
        return $this->hasMany(PurchaseReturnItem::class, 'purchase_return_id', 'id');
    }
}
