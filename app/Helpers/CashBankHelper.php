<?php

namespace App\Helpers;

use App\Models\AcCashBook;
use App\Models\AcBankBook;
use Illuminate\Support\Facades\DB;

class CashBankHelper
{
    /**
     * Get Cashbook balance
     *
     * @param string|null $startDate
     * @param string|null $endDate
     * @return float
     */
    public static function cashbook($startDate = null, $endDate = null)
    {
        $query = AcCashBook::query();

        if ($startDate && $endDate) {
            $query->whereBetween('cash_transaction_date', [$startDate, $endDate]);
        } elseif ($endDate) {
            $query->where('cash_transaction_date', '<=', $endDate);
        }

        return $query->select(DB::raw('
                COALESCE(SUM(cash_transaction_amount_in), 0) -
                COALESCE(SUM(cash_transaction_amount_out), 0) as balance
            '))
            ->value('balance');
    }

    /**
     * Get Bankbook balance
     *
     * @param string|null $startDate
     * @param string|null $endDate
     * @return float
     */
    public static function bankbook($startDate = null, $endDate = null)
    {
        $query = AcBankBook::query();

        if ($startDate && $endDate) {
            $query->whereBetween('bank_transaction_date', [$startDate, $endDate]);
        } elseif ($endDate) {
            $query->where('bank_transaction_date', '<=', $endDate);
        }

        return $query->select(DB::raw('
                COALESCE(SUM(bank_transaction_amount_in), 0) -
                COALESCE(SUM(bank_transaction_amount_out), 0) as balance
            '))
            ->value('balance');
    }
}
