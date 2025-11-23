<?php

namespace App\Traits;

use App\Models\PurchaseInvoicePayment;

trait PurchaseInvoicePaymentTrait
{
    /**
     * Fetch purchase invoice payments for the given date range with related names.
     *
     * @param string $startDate Format: 'YYYY-MM-DD'
     * @param string $endDate Format: 'YYYY-MM-DD'
     * @return \Illuminate\Database\Eloquent\Collection
     */
    protected function fetchPurchaseInvoicePayments(string $startDate, string $endDate)
    {
        $payment = new PurchaseInvoicePayment();

    

        return PurchaseInvoicePayment::whereBetween('purchase_invoice_payments.purchase_inv_payment_date', [$startDate, $endDate])
            ->select('purchase_invoice_payments.*')
            ->leftJoin('parties', 'purchase_invoice_payments.party_id', '=', 'parties.id')
            ->addSelect('parties.party_name as party_name')
            ->get();
    }
}
