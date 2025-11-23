<?php

namespace App\Traits;

use App\Models\PurchaseReturn;

trait PurchaseReturnTrait
{
    /**
     * Fetch purchase returns for the given date range with related names.
     *
     * @param string $startDate Format: 'YYYY-MM-DD'
     * @param string $endDate Format: 'YYYY-MM-DD'
     * @return \Illuminate\Database\Eloquent\Collection
     */
    protected function fetchPurchaseReturns(string $startDate, string $endDate)
    {

        $return = new PurchaseReturn();

        // Exclude created_by if you don't need it
        $columns = array_filter(
            $return->getFillable(),
            fn($col) => $col !== 'created_by'
        );

        return PurchaseReturn::whereBetween('purchase_returns.purchase_return_date', [$startDate, $endDate])
            //->select(array_map(fn($col) => "purchase_returns.$col", $columns))
            ->select('purchase_returns.*')
            ->leftJoin('parties', 'purchase_returns.party_id', '=', 'parties.id')
            ->leftJoin('shades', 'purchase_returns.shade_id', '=', 'shades.id')
            ->addSelect(
                'parties.party_name as party_name'
            )
            ->get();
    }
}
