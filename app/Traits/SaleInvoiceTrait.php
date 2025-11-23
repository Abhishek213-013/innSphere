<?php

namespace App\Traits;

use App\Models\SaleInvoice;

trait SaleInvoiceTrait
{
    /**
     * Fetch sale invoices for the given date range with related names.
     *
     * @param string $startDate Format: 'YYYY-MM-DD'
     * @param string $endDate Format: 'YYYY-MM-DD'
     * @return \Illuminate\Database\Eloquent\Collection
     */
    protected function fetchSaleInvoices(string $startDate, string $endDate)
    {
        $invoice = new SaleInvoice();

        return SaleInvoice::whereBetween('sale_invoices.sale_inv_date', [$startDate, $endDate])
            //->select(array_map(fn($col) => "sale_invoices.$col", $invoice->getFillable()))
            ->select('sale_invoices.*')
            ->leftJoin('parties', 'sale_invoices.party_id', '=', 'parties.id')
            //->leftJoin('shades', 'sale_invoices.shade_id', '=', 'shades.id')
            //->leftJoin('batches', 'sale_invoices.batch_id', '=', 'batches.id')
            ->addSelect(
                'parties.party_name as party_name',
                //'shades.shade_name as shade_name',
                //'batches.batch_title as batch_title'
            )
            ->get();
    }
}
