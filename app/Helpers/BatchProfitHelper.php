<?php

namespace App\Helpers;

use App\Models\ShadeStore;
use App\Models\Batch;
use App\Models\Product;
use App\Models\SaleInvoice;
use App\Models\EggSale;

class BatchProfitHelper
{
    /**
     * Calculate gross profit for a given shade and batch.
     *
     * @param int|null $shadeId
     * @param int|null $batchId
     * @return float
     */
    public static function calculateGrossProfit($shadeId = null, $batchId = null)
    {
        // Fetch batch info
        $batch = $batchId ? Batch::find($batchId) : null;

        if (!$batch) {
            return 0;
        }

        // Fetch harvest items
        $harvestItems = ShadeStore::with('product')
            ->when($batchId, fn($q) => $q->where('batch_id', $batchId))
            ->when($shadeId, fn($q) => $q->where('shade_id', $shadeId))
            ->whereHas('product.productType', fn($q) => $q->whereRaw('LOWER(product_category_name) = ?', ['harvest']))
            ->get();

        // Calculate total harvest amount considering meat products
        $totalHarvestAmount = $harvestItems->sum(function($item) use ($batch) {
            $productName = $item->product->product_name ?? '';
            $rate = in_array($productName, ['Layer', 'Broiler'])
                ? $batch->batch_fixed_cost_for_meat
                : $batch->batch_fixed_production_cost;

            return $item->shade_stock_quantity * $rate;
        });

        // Total expense
        $totalExpense = SaleInvoice::when($batchId, fn($q) => $q->where('batch_id', $batchId))
            ->sum('sale_inv_neet_amount');

        // Total income
        $totalIncome = EggSale::when($batchId, fn($q) => $q->where('batch_id', $batchId))
            ->sum('egg_sale_collection_amount');

        // Gross profit
        $grossProfit = $totalIncome + $totalHarvestAmount - $totalExpense;

        return $grossProfit;
    }
}
