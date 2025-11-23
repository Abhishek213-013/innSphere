<?php

namespace App\Helpers;

use App\Models\IncomeVoucher;
use App\Models\ExpenseVoucher;
use Illuminate\Support\Facades\DB;

class VoucherHelper
{
    public static function incomeSummary($startDate = null, $endDate = null)
    {
        $query = IncomeVoucher::join('ac_heads', 'income_vouchers.head_id', '=', 'ac_heads.id')
            ->select(
                'income_vouchers.head_id',
                'ac_heads.name',
                DB::raw('COALESCE(SUM(income_vouchers.inc_voucerh_amount), 0) as total_income')
            );

        if ($startDate && $endDate) {
            $query->whereBetween('inc_voucher_date', [$startDate, $endDate]);
        } elseif ($endDate) {
            $query->where('inc_voucher_date', '<=', $endDate);
        }

        return $query->groupBy('income_vouchers.head_id', 'ac_heads.name')->get();
    }

    public static function expenseSummary($startDate = null, $endDate = null)
    {
        $query = ExpenseVoucher::join('ac_heads', 'expense_vouchers.head_id', '=', 'ac_heads.id')
            ->select(
                'expense_vouchers.head_id',
                'ac_heads.name',
                DB::raw('COALESCE(SUM(expense_vouchers.exp_voucerh_amount), 0) as total_expense')
            );

        if ($startDate && $endDate) {
            $query->whereBetween('exp_voucher_date', [$startDate, $endDate]);
        } elseif ($endDate) {
            $query->where('exp_voucher_date', '<=', $endDate);
        }

        return $query->groupBy('expense_vouchers.head_id', 'ac_heads.name')->get();
    }
    
}

