<?php

namespace App\Traits;

use App\Models\IncomeVoucher;

trait IncomeVoucherTrait
{
    /**
     * Fetch income vouchers for the given date range with related names.
     *
     * @param string $startDate Format: 'YYYY-MM-DD'
     * @param string $endDate Format: 'YYYY-MM-DD'
     * @return \Illuminate\Database\Eloquent\Collection
     */
    protected function fetchIncomeVouchers(string $startDate, string $endDate)
    {
        $voucher = new IncomeVoucher();

        // Exclude status if you don't need it
        $columns = array_filter(
            $voucher->getFillable(),
            fn($col) => $col !== 'status'
        );

        return IncomeVoucher::whereBetween('income_vouchers.inc_voucher_date', [$startDate, $endDate])
            //->select(array_map(fn($col) => "income_vouchers.$col", $columns))
            ->select('income_vouchers.*')
            ->leftJoin('parties', 'income_vouchers.party_id', '=', 'parties.id')
            ->addSelect('parties.party_name as party_name')
            ->get();
    }
}
