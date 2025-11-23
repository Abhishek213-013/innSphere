<?php

namespace App\Traits;

use App\Models\SaleInvoicePayment;

trait SaleInvoicePaymentTrait
{
    /**
     * Fetch sale invoice payments for the given date range with related names.
     *
     * @param string $startDate Format: 'YYYY-MM-DD'
     * @param string $endDate Format: 'YYYY-MM-DD'
     * @return \Illuminate\Database\Eloquent\Collection
     */
    protected function fetchSaleInvoicePayments(string $startDate, string $endDate)
    {

        $payment = new SaleInvoicePayment();

        // Exclude status if you don't need it
        $columns = array_filter(
            $payment->getFillable(),
            fn($col) => $col !== 'status'
        );

        return SaleInvoicePayment::whereBetween('sale_invoice_payments.sale_payment_date', [$startDate, $endDate])
            //->select(array_map(fn($col) => "sale_invoice_payments.$col", $columns))
            ->select('sale_invoice_payments.*')
            ->leftJoin('parties', 'sale_invoice_payments.party_id', '=', 'parties.id')
            ->addSelect('parties.party_name as party_name')
            ->get();
    }
}
