<?php

namespace App\Traits;

use App\Models\PurchaseInvoice;
use App\Models\PurchaseInvoicePayment;
use App\Models\PurchaseReturn;
use App\Models\SaleInvoice;
use App\Models\SaleInvoicePayment;
use App\Models\SaleReturn;
use App\Models\IncomeVoucher;
use App\Models\IncomeVoucherPayment;
use App\Models\ExpenseVoucher;
use App\Models\ExpenseVoucherPayment;

trait DayBookData
{
    /**
     * Fetch day book data for the given date range.
     *
     * @param string $startDate Format: 'YYYY-MM-DD'
     * @param string $endDate Format: 'YYYY-MM-DD'
     * @return array
     */
    protected function fetchDayBookData(string $startDate, string $endDate): array
    {
        return [
            'purchase_invoices' => PurchaseInvoice::whereBetween('purchase_inv_date', [$startDate, $endDate])
                ->select((new PurchaseInvoice)->getFillable())
                ->get(),
            'purchase_invoice_payments' => PurchaseInvoicePayment::whereBetween('purchase_inv_payment_date', [$startDate, $endDate])
                ->select((new PurchaseInvoicePayment)->getFillable())
                ->get(),
            'purchase_returns' => PurchaseReturn::whereBetween('purchase_return_date', [$startDate, $endDate])
                ->select((new PurchaseReturn)->getFillable())
                ->get(),
            'sale_invoices' => SaleInvoice::whereBetween('sale_inv_date', [$startDate, $endDate])
                ->select((new SaleInvoice)->getFillable())
                ->get(),
            'sale_invoice_payments' => SaleInvoicePayment::whereBetween('sale_payment_date', [$startDate, $endDate])
                ->select((new SaleInvoicePayment)->getFillable())
                ->get(),
            'sale_returns' => SaleReturn::whereBetween('sale_return_date', [$startDate, $endDate])
                ->select((new SaleReturn)->getFillable())
                ->get(),
            'income_vouchers' => IncomeVoucher::whereBetween('inc_voucher_date', [$startDate, $endDate])
                ->select((new IncomeVoucher)->getFillable())
                ->get(),
            'income_voucher_payments' => IncomeVoucherPayment::whereBetween('inc_vou_pay_date', [$startDate, $endDate])
                ->select((new IncomeVoucherPayment)->getFillable())
                ->get(),
            'expense_vouchers' => ExpenseVoucher::whereBetween('exp_voucher_date', [$startDate, $endDate])
                ->select((new ExpenseVoucher)->getFillable())
                ->get(),
            'expense_voucher_payments' => ExpenseVoucherPayment::whereBetween('exp_vou_pay_date', [$startDate, $endDate])
                ->select((new ExpenseVoucherPayment)->getFillable())
                ->get(),
        ];
    }
}