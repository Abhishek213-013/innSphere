<?php

namespace App\Helpers;

use App\Models\PurchaseInvoice;
use App\Models\PurchaseReturn;

class PurchaseHelper
{
    public static function purchaseSummary($startDate = null, $endDate = null)
    {
        $purchaseQuery = PurchaseInvoice::query();
        $returnQuery   = PurchaseReturn::query();

        // ✅ Handle all possible date conditions
        if ($startDate && $endDate) {
            $purchaseQuery->whereBetween('purchase_inv_date', [$startDate, $endDate]);
            $returnQuery->whereBetween('purchase_return_date', [$startDate, $endDate]);
        } elseif ($startDate) {
            $purchaseQuery->where('purchase_inv_date', '>=', $startDate);
            $returnQuery->where('purchase_return_date', '>=', $startDate);
        } elseif ($endDate) {
            $purchaseQuery->where('purchase_inv_date', '<=', $endDate);
            $returnQuery->where('purchase_return_date', '<=', $endDate);
        }

        $totalPurchase = $purchaseQuery
            ->selectRaw('COALESCE(SUM(purchase_inv_neet_amount), 0) as total_purchase')
            ->value('total_purchase');

        $totalPurchaseReturn = $returnQuery
            ->selectRaw('COALESCE(SUM(purchase_return_amount), 0) as total_purchase_return')
            ->value('total_purchase_return');

        return (object) [
            'total_purchase'        => $totalPurchase,
            'total_purchase_return' => $totalPurchaseReturn,
        ];
    }
}
