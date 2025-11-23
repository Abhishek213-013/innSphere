<?php

namespace App\Traits;

use App\Models\SaleReturn;

trait SaleReturnTrait
{
    /**
     * Fetch sale returns for the given date range with related names.
     *
     * @param string $startDate Format: 'YYYY-MM-DD'
     * @param string $endDate Format: 'YYYY-MM-DD'
     * @return \Illuminate\Database\Eloquent\Collection
     */
    protected function fetchSaleReturns(string $startDate, string $endDate)
    {
        $saleReturn = new SaleReturn();

        // Exclude created_by if not needed
        $columns = array_filter(
            $saleReturn->getFillable(),
            fn($col) => $col !== 'created_by'
        );

        return SaleReturn::whereBetween('sale_returns.sale_return_date', [$startDate, $endDate])
            ->select('sale_returns.*')
            //->select(array_map(fn($col) => "sale_returns.$col", $columns))
            ->leftJoin('parties', 'sale_returns.party_id', '=', 'parties.id')
            ->leftJoin('shades', 'sale_returns.shade_id', '=', 'shades.id')
            ->addSelect(
                'parties.party_name as party_name',
                'shades.shade_name as shade_name'
            )
            ->get();
    }
}
