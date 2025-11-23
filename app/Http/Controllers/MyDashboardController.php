<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Store;
use App\Models\SaleInvoice;
use App\Models\SaleInvoiceItem;
use App\Models\PurchaseInvoice;
use App\Models\PurchaseInvoiceItem;
use App\Models\ExpenseVoucher;
use App\Models\IncomeVoucher;
use App\Models\EggSale;
use App\Models\Product;
use App\Models\Party;
use App\Models\EggCollection;
use App\Models\FeedReport;
use App\Models\UpcommingPayment;
use App\Models\AcTransaction;

use App\Models\PurchaseInvoicePayment;
use App\Models\SaleInvoicePayment;


use Carbon\Carbon;
use Inertia\Inertia;

class MyDashboardController extends Controller
{



    public function index(Request $request)
    {
        [$startDate, $endDate] = $this->getDateRange($request);

        $customerIds = Party::whereHas('partyType', function ($query) {
            $query->whereIn('party_type_title', ['Customer', 'customer']);
        })->pluck('id');

        // Initial Balances
        $initialBalances = Party::whereIn('id', $customerIds)
            ->pluck('initial_balance', 'id');

        // Invoice Totals per Party
        $invoiceTotals = SaleInvoice::whereIn('party_id', $customerIds)
            ->where('status', '!=', 9)
            ->selectRaw('party_id, SUM(sale_inv_neet_amount) as total_invoice')
            ->groupBy('party_id')
            ->pluck('total_invoice', 'party_id');

        // Payment Totals per Party
        $paymentTotals = SaleInvoicePayment::whereIn('party_id', $customerIds)
            ->where('status', '!=', 9)
            ->selectRaw('party_id, SUM(sale_payment_amount) as total_paid')
            ->groupBy('party_id')
            ->pluck('total_paid', 'party_id');

        // ---- IMPORTANT FIX: Get all party IDs involved ----
        $allPartyIds = $customerIds; // all customers

        $totalDueAmount = 0;
        $duePartyCount = 0;

        foreach ($allPartyIds as $partyId) {

            $invoiceTotal    = $invoiceTotals[$partyId] ?? 0;
            $paid            = $paymentTotals[$partyId] ?? 0;
            $initialBalance  = $initialBalances[$partyId] ?? 0;

            // Final due formula
            $due = ($invoiceTotal + $initialBalance) - $paid;

            if ($due > 0) {
                $totalDueAmount += $due;
                $duePartyCount++;
            }
        }

        // --- Meat & Egg summaries ---
        $meatSales = $this->getMeatSalesTotals($startDate, $endDate);
        $eggStock = $this->getEggStockTotals($startDate, $endDate);



        $tomorrow = now()->addDay()->toDateString();

        $tomorrowPayments = UpcommingPayment::with('party')
            ->whereDate('reminder_date', $tomorrow)
            ->where('is_notified', 0)
            ->get();

        return Inertia::render('MyDashboard', [
            // 🔔 Notifications
            'tomorrowPayments' => $tomorrowPayments,

            // 🧾 Party dues
            'duePartyCount' => $duePartyCount,
            'totalDueAmount' => $totalDueAmount,

            // 🍖 Meat sales
            'meatTotalSalesAmount' => $meatSales['totalSaleAmount'],
            'meatTotalMeatWeight' => $meatSales['totalMeatWeight'],
            'meatCurrentMonthSalesAmount' => $meatSales['currentMonthAmount'],
            'meatCurrentMonthMeatWeight' => $meatSales['currentMonthMeatWeight'],
            'meatLastMonthSalesAmount' => $meatSales['lastMonthAmount'],
            'meatLastMonthMeatWeight' => $meatSales['lastMonthMeatWeight'],

            // 🥚 Egg stock
            'totalEggCollection' => $eggStock['totalCollection'],
            'totalEggSaleQuantity' => $eggStock['totalSaleQuantity'],
            'totalEggSaleAmount' => $eggStock['totalSaleAmount'],
            'currentEggStock' => $eggStock['currentStock'],
        ]);
    }

    // UpcommingPaymentController.php
    public function markNotified($id)
    {
        $payment = UpcommingPayment::findOrFail($id);
        $payment->is_notified = 1;
        $payment->save();

        return redirect()->back();
    }

    // --- Private Functions ---

    private function getDateRange(Request $request)
    {
        $start = $request->query('start_date');
        $end = $request->query('end_date');

        if ($start && $end) {
            $startDate = Carbon::parse($start)->startOfDay();
            $endDate = Carbon::parse($end)->endOfDay();
        } else {
            $startDate = null; // no filter
            $endDate = null;
        }

        return [$startDate, $endDate];
    }

    private function getSalesTotals($startDate, $endDate)
    {
        $today = Carbon::today();

        $saleQuery = SaleInvoice::query();
        $itemQuery = SaleInvoiceItem::query()->join('sale_invoices', 'sale_invoice_items.sale_inv_id', '=', 'sale_invoices.id');

        if ($startDate && $endDate) {
            $saleQuery->whereBetween('sale_inv_date', [$startDate, $endDate]);
            $itemQuery->whereBetween('sale_invoices.sale_inv_date', [$startDate, $endDate]);
        }

        $saleInvoiceTotals = $saleQuery
            ->selectRaw('
                SUM(sale_inv_neet_amount) as totalSales,
                SUM(CASE WHEN DATE(sale_inv_date) = ? THEN sale_inv_neet_amount ELSE 0 END) as todaysSale,
                SUM(CASE WHEN DATE(sale_inv_date) < ? THEN sale_inv_neet_amount ELSE 0 END) as prevSales
            ', [$today, $today])
            ->first();

        $saleItemTotals = $itemQuery
            ->selectRaw('
                SUM(product_quantity) as totalQuantity,
                SUM(CASE WHEN DATE(sale_invoices.sale_inv_date) = ? THEN product_quantity ELSE 0 END) as todaysQuantity,
                SUM(CASE WHEN DATE(sale_invoices.sale_inv_date) < ? THEN product_quantity ELSE 0 END) as prevQuantity
            ', [$today, $today])
            ->first();

        return [
            'totalSales' => $saleInvoiceTotals->totalSales ?? 0,
            'todaysSale' => $saleInvoiceTotals->todaysSale ?? 0,
            'prevSales' => $saleInvoiceTotals->prevSales ?? 0,
            'totalQuantity' => $saleItemTotals->totalQuantity ?? 0,
            'todaysQuantity' => $saleItemTotals->todaysQuantity ?? 0,
            'prevQuantity' => $saleItemTotals->prevQuantity ?? 0,
        ];
    }

    private function getPurchaseTotals($startDate, $endDate)
    {
        $today = Carbon::today();

        $purchaseQuery = PurchaseInvoice::query();
        $itemQuery = PurchaseInvoiceItem::query()->join('purchase_invoices', 'purchase_invoice_items.purchase_inv_id', '=', 'purchase_invoices.id');

        if ($startDate && $endDate) {
            $purchaseQuery->whereBetween('purchase_inv_date', [$startDate, $endDate]);
            $itemQuery->whereBetween('purchase_invoices.purchase_inv_date', [$startDate, $endDate]);
        }

        $purchaseInvoiceTotals = $purchaseQuery
            ->selectRaw('
                SUM(purchase_inv_neet_amount) as totalPurchase,
                SUM(CASE WHEN DATE(purchase_inv_date) = ? THEN purchase_inv_neet_amount ELSE 0 END) as todaysPurchase,
                SUM(CASE WHEN DATE(purchase_inv_date) < ? THEN purchase_inv_neet_amount ELSE 0 END) as prevPurchase
            ', [$today, $today])
            ->first();

        $purchaseItemTotals = $itemQuery
            ->selectRaw('
                SUM(purchase_prduct_quantity) as totalQuantity,
                SUM(CASE WHEN DATE(purchase_invoices.purchase_inv_date) = ? THEN purchase_prduct_quantity ELSE 0 END) as todaysQuantity,
                SUM(CASE WHEN DATE(purchase_invoices.purchase_inv_date) < ? THEN purchase_prduct_quantity ELSE 0 END) as prevQuantity
            ', [$today, $today])
            ->first();

        return [
            'totalPurchase' => $purchaseInvoiceTotals->totalPurchase ?? 0,
            'todaysPurchase' => $purchaseInvoiceTotals->todaysPurchase ?? 0,
            'prevPurchase' => $purchaseInvoiceTotals->prevPurchase ?? 0,
            'totalQuantity' => $purchaseItemTotals->totalQuantity ?? 0,
            'todaysQuantity' => $purchaseItemTotals->todaysQuantity ?? 0,
            'prevQuantity' => $purchaseItemTotals->prevQuantity ?? 0,
        ];
    }

    private function getShadeSalesTotals($startDate, $endDate)
    {
        $today = Carbon::today();
        $firstDayOfMonth = Carbon::now()->startOfMonth();
        $lastMonthStart = Carbon::now()->subMonth()->startOfMonth();
        $lastMonthEnd = Carbon::now()->subMonth()->endOfMonth();

        $invoiceQuery = SaleInvoice::whereNotNull('shade_id');
        $itemQuery = SaleInvoiceItem::query()
            ->join('sale_invoices', 'sale_invoice_items.sale_inv_id', '=', 'sale_invoices.id')
            ->whereNotNull('sale_invoices.shade_id');

        if ($startDate && $endDate) {
            $invoiceQuery->whereBetween('sale_inv_date', [$startDate, $endDate]);
            $itemQuery->whereBetween('sale_invoices.sale_inv_date', [$startDate, $endDate]);
        }

        // Amounts
        $totalSales = $invoiceQuery->sum('sale_inv_neet_amount');

        $currentMonthSales = SaleInvoice::whereNotNull('shade_id')
            ->whereBetween('sale_inv_date', [$firstDayOfMonth, $today->endOfDay()])
            ->sum('sale_inv_neet_amount');

        $lastMonthSales = SaleInvoice::whereNotNull('shade_id')
            ->whereBetween('sale_inv_date', [$lastMonthStart, $lastMonthEnd])
            ->sum('sale_inv_neet_amount');

        // Quantities
        $totalQuantity = $itemQuery->sum('product_quantity');

        $currentMonthQuantity = SaleInvoiceItem::join('sale_invoices', 'sale_invoice_items.sale_inv_id', '=', 'sale_invoices.id')
            ->whereNotNull('sale_invoices.shade_id')
            ->whereBetween('sale_invoices.sale_inv_date', [$firstDayOfMonth, $today->endOfDay()])
            ->sum('product_quantity');

        $lastMonthQuantity = SaleInvoiceItem::join('sale_invoices', 'sale_invoice_items.sale_inv_id', '=', 'sale_invoices.id')
            ->whereNotNull('sale_invoices.shade_id')
            ->whereBetween('sale_invoices.sale_inv_date', [$lastMonthStart, $lastMonthEnd])
            ->sum('product_quantity');

        return [
            'totalSales' => $totalSales,
            'currentMonthSales' => $currentMonthSales,
            'lastMonthSales' => $lastMonthSales,
            'totalQuantity' => $totalQuantity,
            'currentMonthQuantity' => $currentMonthQuantity,
            'lastMonthQuantity' => $lastMonthQuantity,
        ];
    }

    private function getMeatSalesTotals($startDate = null, $endDate = null)
    {
        $today = Carbon::today();
        $firstDayOfMonth = Carbon::now()->startOfMonth();
        $lastMonthStart = Carbon::now()->subMonth()->startOfMonth();
        $lastMonthEnd = Carbon::now()->subMonth()->endOfMonth();

        // Query for non-egg products
        $query = EggSale::query()
            ->join('products', 'egg_sales.product_id', '=', 'products.id')
            ->whereRaw('LOWER(products.product_name) != ?', ['egg']);
        if ($startDate && $endDate) {
            $query->whereBetween('egg_sale_date', [$startDate, $endDate]);
        }

        // Total for date range / all
        $totalMeatWeight = $query->sum('meat_weight');
        $totalSaleAmount = $query->selectRaw('SUM(meat_weight * egg_sale_rate) as totalAmount')->value('totalAmount');

        //dd($totalMeatWeight);

        // Current month
        $currentMonthQuery = EggSale::query()
            ->join('products', 'egg_sales.product_id', '=', 'products.id')
            ->whereRaw('LOWER(products.product_name) != ?', ['egg'])
            ->whereBetween('egg_sale_date', [$firstDayOfMonth, $today->endOfDay()]);
        $currentMonthMeatWeight = $currentMonthQuery->sum('meat_weight');
        $currentMonthAmount = $currentMonthQuery->selectRaw('SUM(meat_weight * egg_sale_rate) as totalAmount')->value('totalAmount');

        // Last month
        $lastMonthQuery = EggSale::query()
            ->join('products', 'egg_sales.product_id', '=', 'products.id')
            ->whereRaw('LOWER(products.product_name) != ?', ['egg'])
            ->whereBetween('egg_sale_date', [$lastMonthStart, $lastMonthEnd]);
        $lastMonthMeatWeight = $lastMonthQuery->sum('meat_weight');
        $lastMonthAmount = $lastMonthQuery->selectRaw('SUM(meat_weight * egg_sale_rate) as totalAmount')->value('totalAmount');

        return [
            'totalMeatWeight' => $totalMeatWeight ?? 0,
            'totalSaleAmount' => $totalSaleAmount ?? 0,
            'currentMonthMeatWeight' => $currentMonthMeatWeight ?? 0,
            'currentMonthAmount' => $currentMonthAmount ?? 0,
            'lastMonthMeatWeight' => $lastMonthMeatWeight ?? 0,
            'lastMonthAmount' => $lastMonthAmount ?? 0,
        ];
    }

    private function getEggStockTotals($startDate = null, $endDate = null)
    {
        // Query EggCollection
        $collectionQuery = EggCollection::query();
        if ($startDate && $endDate) {
            $collectionQuery->whereBetween('egg_collection_date', [$startDate, $endDate]);
        }
        $totalCollection = $collectionQuery->sum('egg_collection_quantity');

        // Query EggSale for eggs
        $saleQuery = EggSale::query()
            ->join('products', 'egg_sales.product_id', '=', 'products.id')
            ->whereRaw('LOWER(products.product_name) = ?', ['egg']);

        //dd($saleQuery);

        if ($startDate && $endDate) {
            $saleQuery->whereBetween('egg_sale_date', [$startDate, $endDate]);
        }

        $totalSaleQuantity = $saleQuery->sum('egg_sale_quantity');
        $totalSaleAmount = $saleQuery->selectRaw('SUM(egg_sale_quantity * egg_sale_rate) as totalAmount')->value('totalAmount');

        // Current stock
        $currentStock = $totalCollection - $totalSaleQuantity;

        return [
            'totalCollection' => $totalCollection ?? 0,
            'totalSaleQuantity' => $totalSaleQuantity ?? 0,
            'totalSaleAmount' => $totalSaleAmount ?? 0,
            'currentStock' => $currentStock ?? 0,
        ];
    }

    private function getStoreStockSummary()
    {
        // Total unique products
        $totalUniqueProducts = Store::distinct('product_id')->count('product_id');

        // Total quantity of all products
        $totalQuantity = Store::sum('stock_quantity');

        // Stock-out product count
        $stockOutCount = Store::where('stock_quantity', 0)->count();

        $availProductCount  = Store::where('stock_quantity', '!=', 0)->count(); // products with 0 stock


        return [
            'totalUniqueProducts' => $totalUniqueProducts ?? 0,
            'totalQuantity' => $totalQuantity ?? 0,
            'stockOutCount' => $stockOutCount ?? 0,
            'availProductCount' => $availProductCount ?? 0,
        ];
    }

    private function getPaymentSummary($startDate = null, $endDate = null)
    {
        // Purchase Payments
        $purchaseQuery = PurchaseInvoicePayment::query();
        if ($startDate && $endDate) {
            $purchaseQuery->whereBetween('purchase_inv_payment_date', [$startDate, $endDate]);
        }
        $totalPurchasePayment = $purchaseQuery->sum('purchase_inv_payment_amount');

        // Sale Payments
        $saleQuery = SaleInvoicePayment::query();
        if ($startDate && $endDate) {
            $saleQuery->whereBetween('sale_payment_date', [$startDate, $endDate]);
        }
        $totalSalePayment = $saleQuery->sum('sale_payment_amount');

        return [
            'totalPurchasePayment' => $totalPurchasePayment ?? 0,
            'totalSalePayment' => $totalSalePayment ?? 0,
        ];
    }

    public function summaryData(Request $request)
    {
        $filter = $request->get('filter', 'this_month');

        // Date range setup
        $today = Carbon::today();
        $startDate = null;
        $endDate = null;

        switch ($filter) {
            case 'this_week':
                $startDate = Carbon::now()->startOfWeek();
                $endDate = Carbon::now()->endOfWeek();
                break;

            case 'this_month':
                $startDate = Carbon::now()->startOfMonth();
                $endDate = Carbon::now()->endOfMonth();
                break;

            case 'prev_month':
                $startDate = Carbon::now()->subMonth()->startOfMonth();
                $endDate = Carbon::now()->subMonth()->endOfMonth();
                break;

            case 'today':
                $startDate = Carbon::now()->startOfDay();
                $endDate = Carbon::now()->endOfDay();
                break;


            default:
                // "all" → no date filter
                break;
        }

        // 🐣 Total Chick Deaths
        $deathQuery = FeedReport::query();
        if ($startDate && $endDate) {
            $deathQuery->whereBetween('feed_report_time', [$startDate, $endDate]);
        }
        $totalChickDeath = $deathQuery->sum('feed_report_deth_count');

        // 🐤 Total Chick Stock
        $totalChickStock = Store::whereHas('product', function ($q) {
            $q->whereRaw('LOWER(product_name) = ?', ['chicks']);
        })->sum('stock_quantity');

        // 🍗 Total Chick Sales (non-egg meat)
        $saleQuery = EggSale::query()
            ->join('products', 'egg_sales.product_id', '=', 'products.id')
            ->whereRaw('LOWER(products.product_name) != ?', ['egg']);

        if ($startDate && $endDate) {
            $saleQuery->whereBetween('egg_sale_date', [$startDate, $endDate]);
        }

        $totalChickSale = $saleQuery->sum('meat_weight');

        return response()->json([
            'totalChickStock' => $totalChickStock ?? 0,
            'totalChickSale' => $totalChickSale ?? 0,
            'totalChickDeath' => $totalChickDeath ?? 0,
        ]);
    }

    public function monthWiseIncomeExpense(Request $request)
    {
        $year = $request->get('year', Carbon::now()->year);

        // Month labels: Jan, Feb, Mar, ...
        $months = collect(range(1, 12))
            ->map(fn($m) => Carbon::createFromDate($year, $m, 1)->format('M'))
            ->toArray();

        // Expense totals per month
        $expenses = ExpenseVoucher::query()
            ->selectRaw('MONTH(exp_voucher_date) as month, SUM(exp_voucerh_amount) as total')
            ->whereYear('exp_voucher_date', $year)
            ->groupByRaw('MONTH(exp_voucher_date)')
            ->pluck('total', 'month')
            ->map(fn($v) => (float) $v);

        // Income totals per month
        $incomes = IncomeVoucher::query()
            ->selectRaw('MONTH(inc_voucher_date) as month, SUM(inc_voucerh_amount) as total')
            ->whereYear('inc_voucher_date', $year)
            ->groupByRaw('MONTH(inc_voucher_date)')
            ->pluck('total', 'month')
            ->map(fn($v) => (float) $v);

        // Fill missing months with 0
        $expenseData = [];
        $incomeData = [];
        foreach (range(1, 12) as $m) {
            $expenseData[] = $expenses[$m] ?? 0;
            $incomeData[] = $incomes[$m] ?? 0;
        }

        return response()->json([
            'labels' => $months, // ["Jan", "Feb", "Mar", ...]
            'expenseData' => array_values($expenseData),
            'incomeData' => array_values($incomeData),
        ]);
    }

    public function getSalePurchaseChartData(Request $request)
    {
        $filter = $request->get('filter', 'today');

        // Base date references
        $today = Carbon::today();
        $start = null;
        $end = null;

        switch ($filter) {
            case 'today':
                $start = Carbon::parse($today)->startOfDay();
                $end =  Carbon::parse($today)->endOfDay();
                break;

            case 'prev':
                $start = null;
                $end = $today->copy()->subDay(); // before today
                break;

            case 'this_week':
                $start = $today->copy()->startOfWeek();
                $end = $today->copy()->endOfWeek();
                break;

            case 'last_week':
                $start = $today->copy()->subWeek()->startOfWeek();
                $end = $today->copy()->subWeek()->endOfWeek();
                break;

            case 'this_month':
                $start = $today->copy()->startOfMonth();
                $end = $today->copy()->endOfMonth();
                break;

            case 'last_month':
                $start = $today->copy()->subMonth()->startOfMonth();
                $end = $today->copy()->subMonth()->endOfMonth();
                break;
        }

        //dd($start,$end);

        // Sale total
        $saleTotal = SaleInvoice::when($start && $end, function ($q) use ($start, $end) {
            $q->whereBetween('sale_inv_date', [$start, $end]);
        })
            ->sum('sale_inv_neet_amount');

        // Purchase total
        $purchaseTotal = PurchaseInvoice::when($start && $end, function ($q) use ($start, $end) {
            $q->whereBetween('purchase_inv_date', [$start, $end]);
        })
            ->sum('purchase_inv_neet_amount');

        return response()->json([
            'filter' => $filter,
            'start' => $start,
            'end' => $end,
            'labels' => ['Sale', 'Purchase'],
            'data' => [
                (float) $saleTotal,
                (float) $purchaseTotal,
            ],
        ]);
    }

    public function getBatchClosingProfitLoss()
    {
        // Normalizer: lowercase + remove spaces, dashes, underscores
        $normalize = fn($str) =>
        strtolower(str_replace([' ', '-', '_'], '', $str));

        $profitKey = $normalize('batch-closing-profit');
        $lossKey   = $normalize('batch-closing-loss');

        // Load all transactions WITH their head name
        $transactions = AcTransaction::with('head:id,name')->get();

        $profit = 0;
        $loss   = 0;

        foreach ($transactions as $t) {

            if (!$t->head) continue;

            $head = $normalize($t->head->name);
            $value = ($t->transaction_amount_dr ?? 0) - ($t->transaction_amount_cr ?? 0);

            if ($head === $profitKey) {
                $profit += $value;
            }

            if ($head === $lossKey) {
                $loss += $value;
            }
        }

        return response()->json([
            'batch_closing_profit' => round($profit, 2),
            'batch_closing_loss'   => round($loss, 2),
        ]);
    }
}
