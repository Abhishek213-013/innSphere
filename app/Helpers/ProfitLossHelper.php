<?php

namespace App\Helpers;

use App\Models\StoreLog;
use App\Models\PurchaseInvoice;
use App\Models\PurchaseReturn;
use App\Models\AcTransaction;
use App\Models\PurchaseReturnItem;
use App\Models\SaleInvoice;
use App\Models\SaleReturn;
use App\Models\AcBankBook;
use App\Models\AcCashBook;


use App\Helpers\StockHelper;
use App\Helpers\HeadHelper;
use App\Helpers\PurchaseHelper;
use App\Helpers\VoucherHelper;
use App\Helpers\CashBankHelper;
use App\Models\AcInvestment;
use App\Models\AcLoan;
use App\Models\AcLoanPayment;


use Illuminate\Support\Facades\DB;

class ProfitLossHelper
{
  /**
   * Generate profit & loss summary
   *
   * @param string|null $startDate
   * @param string|null $endDate
   * @return array
   */
 

  public static function summary($startDate = null, $endDate = null)
  {
    $invoiceQuery = SaleInvoice::query();
    $returnQuery  = SaleReturn::query();

    // Invoice filtering
    if ($startDate && $endDate) {
      $invoiceQuery->whereBetween('sale_inv_date', [$startDate, $endDate]);
      $returnQuery->whereBetween('sale_return_date', [$startDate, $endDate]);
    } elseif ($startDate) {
      $invoiceQuery->where('sale_inv_date', '>=', $startDate);
      $returnQuery->where('sale_return_date', '>=', $startDate);
    } elseif ($endDate) {
      $invoiceQuery->where('sale_inv_date', '<=', $endDate);
      $returnQuery->where('sale_return_date', '<=', $endDate);
    }

    $invoiceTotals = $invoiceQuery
      ->selectRaw('
            COALESCE(SUM(sale_inv_gross_amount), 0) as total_gross_amount,
            COALESCE(SUM(sale_inv_discount_amount), 0) as total_discount_amount
        ')
      ->first();

    $returnTotals = $returnQuery
      ->selectRaw('
            COALESCE(SUM(sale_return_amount), 0) as total_return_amount
        ')
      ->first();

    // Stocks, purchases, income, expenses
    $stockData     = StockHelper::openingStock($startDate, $endDate);
    $openingStock  = $stockData->opening_stock_amount;
    $closeStock    = StockHelper::closingStock($startDate, $endDate);

    $purchaseData  = PurchaseHelper::purchaseSummary($startDate, $endDate);

    $totalIncome = HeadHelper::headBalanceCr('Income', $startDate, $endDate);
    $totalExpense = HeadHelper::headBalance('Expense', $startDate, $endDate);
    $totalDamage = HeadHelper::headBalanceCr('Stock-Damage', $startDate, $endDate);

    // dd($totalIncome,$totalExpense);

    // $incomeData    = VoucherHelper::incomeSummary($startDate, $endDate);
    // $expenseData   = VoucherHelper::expenseSummary($startDate, $endDate);

    // $totalIncome   = $incomeData->sum('total_income');
    // $totalExpense  = $expenseData->sum('total_expense');

    // Net sale & profit calculation
    //$netSale = $invoiceTotals->total_gross_amount - $invoiceTotals->total_discount_amount - $returnTotals->total_return_amount;
    $netSale = $invoiceTotals->total_gross_amount;

    $netSaleReturn = SaleReturn::whereBetween('sale_return_date', [$startDate, $endDate])
                                ->selectRaw('COALESCE(SUM(sale_return_amount), 0) + COALESCE(SUM(sale_return_discount_amount), 0) AS total')
                                ->value('total');


                                                // dd($netSaleReturn);


    $costOfGood = $openingStock
      + $purchaseData->total_purchase
      - $purchaseData->total_purchase_return
      - $closeStock->closing_stock_amount;

    $profit = $netSale - ($costOfGood - $totalDamage) + $totalIncome - $totalExpense - $netSaleReturn;
    //dd($profit,$netSale,$costOfGood,$totalIncome,$totalExpense  );

    return [
      'profit' => $profit,
      'netSale' => $netSale,
      'costOfGood' => $costOfGood,
      'totalIncome' => $totalIncome,
      'totalExpense' => $totalExpense,
      'totalDamage' => $totalDamage,
    ];
  }
}
