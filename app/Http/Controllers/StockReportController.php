<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\StoreLog;
use App\Models\Product;
use App\Models\Store;

use App\Models\PurchaseInvoice;
use App\Models\PurchaseReturnItem;
use App\Models\SaleInvoice;
use App\Models\SaleReturn;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcTransaction;
use App\Models\Party;
use App\Models\SaleInvoicePayment;
use App\Models\IncomeVoucher;



use App\Traits\PurchaseInvoiceTrait;
use App\Traits\PurchaseInvoicePaymentTrait;
use App\Traits\PurchaseReturnTrait;
use App\Traits\SaleInvoiceTrait;
use App\Traits\SaleInvoicePaymentTrait;
use App\Traits\SaleReturnTrait;
use App\Traits\IncomeVoucherTrait;
use App\Traits\IncomeVoucherPaymentTrait;
use App\Traits\ExpenseVoucherTrait;
use App\Traits\ExpenseVoucherPaymentTrait;

use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

use App\Helpers\StockHelper;
use App\Helpers\HeadHelper;
use App\Helpers\PurchaseHelper;
use App\Helpers\VoucherHelper;
use App\Helpers\CashBankHelper;
use App\Helpers\ProfitLossHelper;


use App\Models\AcInvestment;
use App\Models\AcLoan;
use App\Models\AcLoanPayment;
use App\Models\ExpenseVoucher;
use App\Models\PurchaseInvoicePayment;

class StockReportController extends Controller
{
    use PurchaseInvoiceTrait,
        PurchaseInvoicePaymentTrait,
        PurchaseReturnTrait,
        SaleInvoiceTrait,
        SaleInvoicePaymentTrait,
        SaleReturnTrait,
        IncomeVoucherTrait,
        IncomeVoucherPaymentTrait,
        ExpenseVoucherTrait,
        ExpenseVoucherPaymentTrait;


    public function index(Request $request)
    {
        $startDate = $request->input('start_date');
        $endDate   = $request->input('end_date');

        $query  = StoreLog::query();
        $query2 = StoreLog::query()->with(['branch', 'product']);
        $query3 = StoreLog::query();
        $data   = [];

        $summary = $query->select(
            DB::raw('COUNT(DISTINCT product_id) as total_products'),
            DB::raw('SUM(store_log_in_quantity) as total_in_quantity'),
            DB::raw('SUM(store_log_out_quantity) as total_out_quantity'),
            DB::raw('SUM(store_log_in_quantity * average_buy_price) as total_in_value'),
            DB::raw('SUM(store_log_out_quantity * average_buy_price) as total_out_value')
        )->first();

        if ($startDate && $endDate) {
            $query->whereBetween('created_at', [
                $startDate . ' 00:00:00',
                $endDate   . ' 23:59:59'
            ]);

            $query2->whereBetween('created_at', [
                $startDate . ' 00:00:00',
                $endDate   . ' 23:59:59'
            ]);

            $query3->whereBetween('created_at', [
                $startDate . ' 00:00:00',
                $endDate   . ' 23:59:59'
            ]);
        }

        // 🔹 Opening stock before start date (for all products in one query)
        $openingStocks = collect();
        if ($startDate) {
            $openingStocks = StoreLog::select('product_id')
                ->selectRaw('COALESCE(SUM(store_log_in_quantity) - SUM(store_log_out_quantity),0) as opening_stock')
                ->where('created_at', '<', $startDate . ' 00:00:00')
                ->groupBy('product_id')
                ->get()
                ->keyBy('product_id');
        }


        // 🔹 Data grouped by product
        $data = $query2->get()->groupBy('product_id')->map(function ($logs) use ($openingStocks, $startDate) {
            $last = $logs->sortByDesc('created_at')->first();
            $productId = $logs->first()->product_id;

            $inQty  = $logs->sum('store_log_in_quantity');
            $outQty = $logs->sum('store_log_out_quantity');

            // Opening stock if exists, otherwise 0
            $opening = $openingStocks[$productId]->opening_stock ?? 0;

            return [
                'product' => $last->product ? $last->product->product_name : 'N/A',
                'last_reference' => $last->store_log_reference,
                'last_reference_id' => $last->store_log_reference_id,
                'last_in_qty' => $last->store_log_in_quantity,
                'last_out_qty' => $last->store_log_out_quantity,
                'last_buy_price' => $last->product_mrp,
                'last_avg_buy_price' => $last->average_buy_price,
                'last_sale_price' => $last->sale_inv_item_price,
                'last_created_at' => $last->created_at->format('Y-m-d'),
                'total_stock' => $opening + ($inQty - $outQty),
            ];
        })->values();

        // 🔹 Stock status (net qty vs min stock)
        $stockStatus = $query3->select('product_id')
            ->selectRaw('SUM(store_log_in_quantity) - SUM(store_log_out_quantity) as net_quantity')
            ->groupBy('product_id')
            ->get()
            ->map(function ($item) {
                $product = Store::where('product_id', $item->product_id)->first();
                return [
                    'net_quantity' => $item->net_quantity,
                    'minimum_stock_quantity' => $product ? $product->minimum_stock_quantity : 0,
                ];
            });

        $stockOutCount = 0;
        $shortageCount = 0;

        foreach ($stockStatus as $item) {
            $netQuantity = (float) $item['net_quantity'];
            $minStock    = (float) ($item['minimum_stock_quantity'] ?? 0);

            if ($netQuantity == 0) {
                $stockOutCount++;
            } elseif ($netQuantity > 0 && $minStock > 0 && $netQuantity <= $minStock) {
                $shortageCount++;
            }
        }

        $summary->stock_out_count = $stockOutCount;
        $summary->shortage_count  = $shortageCount;

        return Inertia::render('Report/StockReport', [
            'filters' => [
                'start_date' => $startDate,
                'end_date'   => $endDate,
            ],
            'summary' => $summary,
            'data' => $data,
            'stockStatus' => $stockStatus

        ]);
    }

    public function grossProfitSheet(Request $request)
    {
        $startDate = $request->query('start_date');
        $endDate   = $request->query('end_date');

        $start = Carbon::parse($startDate)->startOfDay();
        $end   = Carbon::parse($endDate)->endOfDay();

        // 🔹 Opening balances
        $openingCash = AcCashBook::where('cash_transaction_date', '<', $start)
            ->selectRaw('COALESCE(SUM(cash_transaction_amount_in) - SUM(cash_transaction_amount_out), 0) as opening_balance')
            ->value('opening_balance');

        $openingBank = AcBankBook::where('bank_transaction_date', '<', $start)
            ->selectRaw('COALESCE(SUM(bank_transaction_amount_in) - SUM(bank_transaction_amount_out), 0) as opening_balance')
            ->value('opening_balance');

        $totalOpeningBalance = $openingCash + $openingBank;



        $saleInvoices = [];
        $openingStockQuantity = 0;
        $openingStockValue = 0;

        if ($startDate && $endDate) {
            // 🔹 Opening stock value (before start date)
            $openingStockData = StoreLog::select('product_id')
                ->selectRaw('COALESCE(SUM(store_log_in_quantity) - SUM(store_log_out_quantity), 0) as net_quantity')
                ->whereBetween('created_at', [$start, $end])
                ->groupBy('product_id')
                ->get()
                ->keyBy('product_id');


            $lastPrices = StoreLog::select('product_id', 'average_buy_price')
                ->whereBetween('created_at', [$start, $end])
                ->orderBy('created_at', 'desc')
                ->get()
                ->groupBy('product_id')
                ->map(function ($group) {
                    return $group->first()->average_buy_price;
                });

            // 🔹 Fix: use map() then sum() to avoid "too few arguments" error
            $openingStockValue = $openingStockData
                ->map(function ($item, $productId) use ($lastPrices) {
                    return $item->net_quantity * ($lastPrices[$productId] ?? 0);
                })
                ->sum();

            $openingStockQuantity = $openingStockData->sum('net_quantity');
            $saleInvoices = SaleInvoice::with(['items.product', 'storeLogs'])
                ->whereBetween('sale_inv_date', [$start, $end])
                ->orderBy('sale_inv_date')
                ->get();

            // attach purchase value
            $saleInvoices->each(function ($invoice) {
                $invoice->total_purchase_value = $invoice->storeLogs->sum(function ($log) {
                    return $log->store_log_out_quantity * $log->average_buy_price;
                });
            });


            $totals = [
                'net_quantity' => $openingStockQuantity ?? 0,
                'stock_value' => $openingStockValue,
                'sale_quantity' => $saleInvoices->sum(function ($invoice) {
                    return $invoice->items->sum('product_quantity');
                }),
                'sale_purchase_value' => $saleInvoices->sum('total_purchase_value'),
                'sale_value' => $saleInvoices->sum('sale_inv_gross_amount'),
                'total_profit' => $saleInvoices->sum(function ($invoice) {
                    return ($invoice->sale_inv_gross_amount ?? 0) - ($invoice->total_purchase_value ?? 0);
                }),
            ];
        } else {
            $totals = [
                'net_quantity' => $openingStockQuantity ?? 0,
                'stock_value' => $openingStockValue,
                'sale_quantity' => 0,
                'sale_purchase_value' => 0,
                'sale_value' => 0,
                'total_profit' => 0
            ];
        }

        // 🔹 Return to Inertia
        return Inertia::render('Report/GrossProfitSheet', [
            'saleInvoices' => $saleInvoices,
            'start_date' => $startDate,
            'end_date' => $endDate,
            'cardData' => $totals,
        ]);
    }

    public function profitLossStatement(Request $request)
    {
        $start = $request->query('start_date');
        $end = $request->query('end_date');

        $startDate = Carbon::parse($start)->startOfDay();
        $endDate = Carbon::parse($end)->endOfDay();

        $totalIncome = HeadHelper::headBalanceCr('Income', $startDate, $endDate);
        $totalExpense = HeadHelper::headBalance('Expense', $startDate, $endDate);
        $totalDamage = HeadHelper::headBalanceCr('Stock-Damage', $startDate, $endDate);
        // dd($totalDamage);

        if ($request->query('start_date') &&  $request->query('end_date')) {

            $invoiceTotals = SaleInvoice::whereBetween('sale_inv_date', [$startDate, $endDate])
                ->selectRaw('
                    COALESCE(SUM(sale_inv_gross_amount), 0) as total_gross_amount,
                    COALESCE(SUM(sale_inv_discount_amount), 0) as total_discount_amount
                ')
                ->first();

            $returnTotals = SaleReturn::whereBetween('sale_return_date', [$startDate, $endDate])
                                                        ->selectRaw('
                                                    COALESCE(SUM(sale_return_amount), 0) as total_return_amount, 
                                                    COALESCE(SUM(sale_return_discount_amount), 0) as sale_return_discount_amount
                                                ')->first();

            $stockData = StockHelper::openingStock($startDate, $endDate);
            $openingStock = $stockData->opening_stock_amount;
            $closeStockData = StockHelper::closingStock($startDate, $endDate);

            $purchaseData = PurchaseHelper::purchaseSummary($startDate, $endDate);

            $incomeData  = VoucherHelper::incomeSummary($startDate, $endDate);
            $expenseData = VoucherHelper::expenseSummary($startDate, $endDate);

            // $totalIncome  = $incomeData->sum('total_income');
            // $totalExpense = $expenseData->sum('total_expense');

            return Inertia::render('Account/ProfitLossStatement', [
                'grossSale'     => $invoiceTotals->total_gross_amount,
                'saleDiscount'     => $invoiceTotals->total_discount_amount,
                'saleReturn'     => $returnTotals->total_return_amount,
                'saleReturnDiscount' => $returnTotals->sale_return_discount_amount, // New field for Sale Return Discount

                'openingStock'     => $openingStock,
                //'closingStock'     => $stockData->closing_stock_amount,

                'closingStock'     => $closeStockData->closing_stock_amount,


                'purchaseAmount' => $purchaseData->total_purchase,
                'purchaseReturn' => $purchaseData->total_purchase_return,

                'income'  => $incomeData,
                'expense' => $expenseData,

                'totalIncome' => $totalIncome,
                'totalExpense' => $totalExpense,
                'totalDamage'  => $totalDamage,
            ]);
        } else {
            return Inertia::render('Account/ProfitLossStatement', [
                'grossSale'        => 0,
                'saleDiscount'     => 0,
                'saleReturn'       => 0,
                'openingStock'     => 0,
                'closingStock'     => 0,
                'purchaseAmount'   => 0,
                'purchaseReturn'   => 0,
                'income'           => 0,
                'expense'          => 0,
                'totalIncome'      => 0,
                'totalExpense'     => 0,
                'totalDamage'      => 0,
            ]);
        }
    }

    public function balanceSheet(Request $request)
    {
        $start = $request->query('start_date');
        $end = $request->query('end_date');

        $startDate = '2000-01-01';
        $endDate = Carbon::parse($end)->endOfDay();


        if ($request->query('end_date')) {
            $closeStockData = StockHelper::closingStock($startDate, $endDate);
            $accountReceivable = HeadHelper::headBalance('Receivable', $startDate, $endDate);
            $payable = HeadHelper::headBalance('Liability', $startDate, $endDate, 'Loan-Payable', 2);

            if (is_array($payable)) {
                $payable = array_map(fn($val) => abs($val), $payable);
            } else {
                $payable = abs($payable);
            }



            $cash = CashBankHelper::cashbook($startDate, $endDate);
            $bank = CashBankHelper::bankbook($startDate, $endDate);

            $investment = HeadHelper::headBalance('Owner-Equity', $startDate, $endDate);


            $loan = AcLoan::whereBetween('loan_date', [$startDate, $endDate])
                ->sum('loan_amount');
            $loanPay = AcLoanPayment::whereBetween('loan_payment_date', [$startDate, $endDate])
                ->sum('loan_payment_amount');
            $totalLoan = $loan - $loanPay;

            $netProfit = ProfitLossHelper::summary($startDate, $endDate);
            //dd($netProfit, $startDate);


            return Inertia::render('Account/BalanceSheet', [
                'closingStock'         => $closeStockData->closing_stock_amount,
                'accountReceivable'    => $accountReceivable,
                'cash'                 => $cash,
                'bank'                 => $bank,
                'investment'           => abs($investment),
                'totalLoan'            => $totalLoan,
                'payable'              => $payable,
                'netProfit'            => $netProfit['profit'],
            ]);
        } else {
            return Inertia::render('Account/BalanceSheet', [
                'closingStock'         => 0,
                'accountReceivable'    => 0,
                'cash'                 => 0,
                'bank'                 => 0,
                'investment'           => 0,
                'totalLoan'            => 0,
                'payable'              => 0,
                'netProfit'            => 0,
            ]);
        }
    }

    public function cbfReport(Request $request)
    {
        $start = $request->query('start_date');
        $end = $request->query('end_date');
        $partyId = $request->query('party_id');
        $shadeId = $request->query('shade_id');
        $batchId = $request->query('batch_id');

        $startDate = $start ? Carbon::parse($start)->startOfDay() : Carbon::create(2000, 1, 1);
        $endDate = $end ? Carbon::parse($end)->endOfDay() : Carbon::now();

        $query = SaleInvoice::whereNotNull('shade_id')
            ->with([
                'party:id,party_name',
                'shade:id,shade_name',
                'batch:id,batch_title',
                'items.product:id,product_name'
            ]);

        if ($start && $end) {
            $startDate = Carbon::parse($start)->startOfDay();
            $endDate   = Carbon::parse($end)->endOfDay();

            $query->whereBetween('sale_inv_date', [$startDate, $endDate]);
        }
        if ($partyId) {
            $query->where('party_id', $partyId);
        }
        if ($shadeId) {
            $query->where('shade_id', $shadeId);
        }
        if ($batchId) {
            $query->where('batch_id', $batchId);
        }

        $sales = $query->get()->flatMap(function ($sale) {
            return $sale->items->map(function ($item) use ($sale) {
                return [
                    'sale_id' => $sale->id,
                    'party_name' => $sale->party->party_name ?? null,
                    'shade_name' => $sale->shade->shade_name ?? null,
                    'batch_title' => $sale->batch->batch_title ?? null,
                    'sale_inv_date' => $sale->sale_inv_date,
                    'product_name' => $item->product->product_name ?? null,
                    'product_quantity' => $item->product_quantity,
                    'rate' => $item->sale_inv_item_price,
                ];
            });
        });

        return Inertia::render('Report/CbfReport', [
            'report' => $sales,
            'parties' => Party::whereHas('partyType', function ($query) {
                $query->where('party_type_title', 'Khamari')
                    ->orWhere('party_type_title', 'khamari');
            })->select('id', 'party_name')->get(),
            'filters' => [
                'start_date' => $start,
                'end_date'   => $end,
                'party_id'   => $partyId,
                'shade_id'   => $shadeId,
                'batch_id'   => $batchId,
            ]
        ]);
    }
    public function customReport(Request $request)
    {
        $reportType = $request->report_type;
        $module = strtolower($request->module ?? '');
        $partyId = $request->party_id;
        $startDate = $request->start_date;
        $endDate = $request->end_date;

        $data = collect();

        // Helper to apply party and date filters
        $applyFilters = function ($query, $dateColumn) use ($partyId, $startDate, $endDate) {
            if (!empty($partyId)) {
                $query->where('party_id', $partyId);
            }
            if (!empty($startDate) && !empty($endDate) && $dateColumn) {
                $query->whereBetween($dateColumn, [$startDate, $endDate]);
            }
            return $query->get()->map(function ($row) use ($dateColumn) {
                $row->date = $row->{$dateColumn};
                return $row;
            });
        };

        if ($reportType) {
            if ($module) {
                // Single module selected (existing logic)
                $queries = [];

                switch ($module) {
                    case 'sale-payment':
                        $query = SaleInvoicePayment::query()
                            ->select(
                                'sale_invoice_payments.party_id',
                                'parties.party_name',
                                'sale_payment_date as date',
                                DB::raw("'Sale-payment' as module_name"),
                                'sale_payment_amount as amount'
                            )
                            ->join('parties', 'sale_invoice_payments.party_id', '=', 'parties.id');
                        $dateColumn = 'sale_payment_date';
                        $data = $applyFilters($query, $dateColumn);
                        break;

                    case 'loan-collection':
                        $query = AcLoan::query()
                            ->select(
                                'ac_loans.party_id',
                                'parties.party_name',
                                'loan_date as date',
                                DB::raw("'Loan-collection' as module_name"),
                                'loan_amount as amount'
                            )
                            ->join('parties', 'ac_loans.party_id', '=', 'parties.id');
                        $dateColumn = 'loan_date';
                        $data = $applyFilters($query, $dateColumn);
                        break;

                    case 'other-income':
                        $query = IncomeVoucher::query()
                            ->select(
                                'income_vouchers.party_id',
                                'parties.party_name',
                                'inc_voucher_date as date',
                                DB::raw("'Other-income' as module_name"),
                                'inc_voucerh_amount as amount'
                            )
                            ->join('parties', 'income_vouchers.party_id', '=', 'parties.id');
                        $dateColumn = 'inc_voucher_date';
                        $data = $applyFilters($query, $dateColumn);
                        break;

                    case 'purchase-payment':
                        $query = PurchaseInvoicePayment::query()
                            ->select(
                                'purchase_invoice_payments.party_id',
                                'parties.party_name',
                                'purchase_inv_payment_date as date',
                                DB::raw("'Purchase-payment' as module_name"),
                                'purchase_inv_payment_amount as amount'
                            )
                            ->join('parties', 'purchase_invoice_payments.party_id', '=', 'parties.id');
                        $dateColumn = 'purchase_inv_payment_date';
                        $data = $applyFilters($query, $dateColumn);
                        break;

                    case 'loan-payment':
                        $query = AcLoanPayment::query()
                            ->select(
                                'ac_loan_payments.party_id',
                                'parties.party_name',
                                'loan_payment_date as date',
                                DB::raw("'Loan-payment' as module_name"),
                                'loan_payment_amount as amount'
                            )
                            ->join('parties', 'ac_loan_payments.party_id', '=', 'parties.id');
                        $dateColumn = 'loan_payment_date';
                        $data = $applyFilters($query, $dateColumn);
                        break;

                    case 'other-expense':
                        $query = ExpenseVoucher::query()
                            ->select(
                                'expense_vouchers.party_id',
                                'parties.party_name',
                                'exp_voucher_date as date',
                                DB::raw("'Other-expense' as module_name"),
                                'exp_voucerh_amount as amount'
                            )
                            ->join('parties', 'expense_vouchers.party_id', '=', 'parties.id');
                        $dateColumn = 'exp_voucher_date';
                        $data = $applyFilters($query, $dateColumn);
                        break;
                }
            } else {
                // No module selected → fetch all Income or Expense modules
                $allData = collect();

                if ($reportType === 'income') {
                    $incomeModules = [
                        ['model' => SaleInvoicePayment::class, 'date' => 'sale_payment_date', 'module_name' => 'Sale-payment'],
                        ['model' => AcLoan::class, 'date' => 'loan_date', 'module_name' => 'Loan-collection'],
                        ['model' => IncomeVoucher::class, 'date' => 'inc_voucher_date', 'module_name' => 'Other-income'],
                    ];

                    foreach ($incomeModules as $m) {
                        $query = $m['model']::query()
                            ->select(
                                $m['model']::getTableName() . '.party_id',
                                'parties.party_name',
                                $m['date'] . ' as date',
                                DB::raw("'{$m['module_name']}' as module_name"),
                                'amount' // adjust if column differs
                            )
                            ->join('parties', $m['model']::getTableName() . '.party_id', '=', 'parties.id');

                        $allData = $allData->merge($applyFilters($query, $m['date']));
                    }
                } elseif ($reportType === 'expense') {
                    $expenseModules = [
                        ['model' => PurchaseInvoicePayment::class, 'date' => 'purchase_inv_payment_date', 'module_name' => 'Purchase-payment'],
                        ['model' => AcLoanPayment::class, 'date' => 'loan_payment_date', 'module_name' => 'Loan-payment'],
                        ['model' => ExpenseVoucher::class, 'date' => 'exp_voucher_date', 'module_name' => 'Other-expense'],
                    ];

                    foreach ($expenseModules as $m) {
                        $query = $m['model']::query()
                            ->select(
                                $m['model']::getTableName() . '.party_id',
                                'parties.party_name',
                                $m['date'] . ' as date',
                                DB::raw("'{$m['module_name']}' as module_name"),
                                'amount' // adjust if column differs
                            )
                            ->join('parties', $m['model']::getTableName() . '.party_id', '=', 'parties.id');

                        $allData = $allData->merge($applyFilters($query, $m['date']));
                    }
                }

                $data = $allData->sortBy('date')->values();
            }

            return Inertia::render('Report/CustomReport', [
                'report' => $data,
                'parties' => Party::select('id', 'party_name')->get(),
            ]);
        }

        // Default empty report
        return Inertia::render('Report/CustomReport', [
            'report' => [],
            'parties' => Party::select('id', 'party_name')->get(),
            'filters' => [
                'start_date' => $startDate,
                'end_date' => $endDate,
                'report_type' => $reportType,
                'module' => $module,
                'party_id' => $partyId,
            ],
        ]);
    }
}
