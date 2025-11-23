<?php

namespace App\Traits;

use App\Models\IncomeVoucherPayment;

trait IncomeVoucherPaymentTrait
{
    /**
     * Fetch income voucher payments for the given date range with related names.
     *
     * @param string $startDate Format: 'YYYY-MM-DD'
     * @param string $endDate Format: 'YYYY-MM-DD'
     * @return \Illuminate\Database\Eloquent\Collection
     */
    protected function fetchIncomeVoucherPayments(string $startDate, string $endDate)
    {
        $payment = new IncomeVoucherPayment();

        // Exclude status if you don't need it
        $columns = array_filter(
            $payment->getFillable(),
            fn($col) => $col !== 'status'
        );

        return IncomeVoucherPayment::whereBetween('income_voucher_payments.inc_vou_pay_date', [$startDate, $endDate])
            //->select(array_map(fn($col) => "income_voucher_payments.$col", $columns))
            ->select('income_voucher_payments.*')
            ->leftJoin('parties', 'income_voucher_payments.party_id', '=', 'parties.id')
            ->addSelect('parties.party_name as party_name')
            ->get();
    }
}
