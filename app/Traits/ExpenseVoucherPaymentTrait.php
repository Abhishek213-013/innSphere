<?php

namespace App\Traits;

use App\Models\ExpenseVoucherPayment;

trait ExpenseVoucherPaymentTrait
{
    /**
     * Fetch expense voucher payments for the given date range with related names.
     *
     * @param string $startDate Format: 'YYYY-MM-DD'
     * @param string $endDate Format: 'YYYY-MM-DD'
     * @return \Illuminate\Database\Eloquent\Collection
     */
    protected function fetchExpenseVoucherPayments(string $startDate, string $endDate)
    {
        $payment = new ExpenseVoucherPayment();

        // Exclude ambiguous columns like 'status'
        $columns = array_filter(
            $payment->getFillable(),
            fn($col) => $col !== 'status'
        );

        return ExpenseVoucherPayment::whereBetween('expense_voucher_payments.exp_vou_pay_date', [$startDate, $endDate])
            //->select(array_map(fn($col) => "expense_voucher_payments.$col", $columns))
            ->select('expense_voucher_payments.*')
            ->leftJoin('parties', 'expense_voucher_payments.party_id', '=', 'parties.id')
            ->addSelect('parties.party_name as party_name')
            ->get();
    }
}
