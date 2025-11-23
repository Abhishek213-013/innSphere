<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class AcHead extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'name',
        'parent_head_id',
        'accept_child',
        'created_by',
        'updated_by',
        'status',
        'predefined'

    ];


    public function childrens()
    {
        return $this->hasMany(AcHead::class, 'parent_head_id');
    }

    public function acTransactions()
    {
        return $this->hasMany(AcTransaction::class, 'head_id');
    }


    public function parent()
    {
        return $this->belongsTo(AcHead::class, 'parent_head_id');
    }

    /**
     * Get the child ac_heads.
     */
    public function transactions()
    {
        return $this->hasMany(AcTransaction::class, 'head_id')->where('status', 1);
    }

    public function children()
    {
        return $this->hasMany(AcHead::class, 'parent_head_id')->where('status', 1)->with('children');
    }

    public function allChildrenRecursive()
    {
        return $this->children()->with('allChildrenRecursive');
    }
    public function calculateBalance()
    {
        $debit = $this->transactions->sum('transaction_amount_dr');
        $credit = $this->transactions->sum('transaction_amount_cr');

        foreach ($this->children as $child) {
            $childBalance = $child->calculateBalance();
            $debit += $childBalance['debit'];
            $credit += $childBalance['credit'];
        }

        $net = $debit - $credit;

        return [
            'amount' => abs($net),
            'type' => $net >= 0 ? 'Dr' : 'Cr',
            'debit' => $debit,
            'credit' => $credit,
            'raw' => $net,
        ];
    }
}
