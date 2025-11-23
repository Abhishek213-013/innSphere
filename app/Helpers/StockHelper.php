<?php

namespace App\Helpers;

use App\Models\StoreLog;
use Illuminate\Support\Facades\DB;

class StockHelper
{
    public static function openingStock($startDate = null, $endDate = null)
    {
        $query = StoreLog::query();

        if ($startDate) {
            // Opening stock is all before the start date
            $query->where('created_at', '<', $startDate);
        }

        if ($endDate) {
            $query->where('created_at', '<=', $endDate);
        }

        $opening = $query->selectRaw('
                COALESCE(SUM(store_log_in_quantity), 0) - COALESCE(SUM(store_log_out_quantity), 0) as opening_stock_qty,
                COALESCE(SUM(store_log_in_quantity * product_mrp), 0) 
              - COALESCE(SUM(store_log_out_quantity * product_mrp), 0) as opening_stock_amount
            ')->first();

        return (object) [
            'opening_stock_qty'    => $opening->opening_stock_qty,
            'opening_stock_amount' => $opening->opening_stock_amount,
        ];
    }

    public static function closingStock($startDate = null, $endDate = null)
    {
        $query = StoreLog::query();

        if ($startDate) {
            $query->where('created_at', '>=', $startDate);
        }

        if ($endDate) {
            $query->where('created_at', '<=', $endDate);
        }

        $closing = $query->selectRaw('
                COALESCE(SUM(store_log_in_quantity), 0) - COALESCE(SUM(store_log_out_quantity), 0) as closing_stock_qty,
                COALESCE(SUM(store_log_in_quantity * product_mrp), 0) 
              - COALESCE(SUM(store_log_out_quantity * product_mrp), 0) as closing_stock_amount
            ')->first();

        return (object) [
            'closing_stock_qty'    => $closing->closing_stock_qty,
            'closing_stock_amount' => $closing->closing_stock_amount,
        ];
    }
}
