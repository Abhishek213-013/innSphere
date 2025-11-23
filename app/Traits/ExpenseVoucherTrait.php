<?php

namespace App\Traits;

use App\Models\ExpenseVoucher;

trait ExpenseVoucherTrait
{
    /**
     * Fetch expense vouchers for the given date range with related names.
     *
     * @param string $startDate Format: 'YYYY-MM-DD'
     * @param string $endDate Format: 'YYYY-MM-DD'
     * @return \Illuminate\Database\Eloquent\Collection
     */
    protected function fetchExpenseVouchers(string $startDate, string $endDate)
    {
        $voucher = new ExpenseVoucher();

        // Exclude status (or any other ambiguous columns)
        $columns = array_filter(
            $voucher->getFillable(),
            fn($col) => $col !== 'status'
        );

        return ExpenseVoucher::whereBetween('expense_vouchers.exp_voucher_date', [$startDate, $endDate])
            //->select(array_map(fn($col) => "expense_vouchers.$col", $columns))
            ->select('expense_vouchers.*')
            ->leftJoin('parties', 'expense_vouchers.party_id', '=', 'parties.id')
            ->addSelect('parties.party_name as party_name')
            ->get();
    }
}
