<?php

namespace App\Traits;

use App\Models\PurchaseInvoice;
use Illuminate\Support\Facades\DB;

trait PurchaseInvoiceTrait
{
  /**
   * Fetch purchase invoices for the given date range with related names.
   *
   * @param string $startDate Format: 'YYYY-MM-DD'
   * @param string $endDate Format: 'YYYY-MM-DD'
   * @return \Illuminate\Database\Eloquent\Collection
   */
  protected function fetchPurchaseInvoices(string $startDate, string $endDate)
  {
    $purchaseInvoice = new PurchaseInvoice();

    // Remove status from the fillable list
    $columns = array_filter(
      $purchaseInvoice->getFillable(),
      fn($col) => $col !== 'status'
    );

    return PurchaseInvoice::whereBetween('purchase_invoices.purchase_inv_date', [$startDate, $endDate])
      ->select('purchase_invoices.*')
      ->leftJoin('parties', 'purchase_invoices.supplier_id', '=', 'parties.id')
      ->addSelect('parties.party_name as party_name')
      ->addSelect(DB::raw(
        '(purchase_invoices.purchase_inv_neet_amount 
          - (purchase_invoices.purchase_inv_paid_amount + purchase_invoices.purchase_inv_return_amount)) 
          as due_amount'
      ))
      ->get();
  }
}
