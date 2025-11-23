<?php

namespace App\Http\Controllers;

use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcInvestment;
use App\Models\AcLoan;
use App\Models\AcLoanPayment;
use App\Models\DamageRecord;
use App\Models\PurchaseReturn;
use App\Models\SaleInvoicePayment;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;


use App\Models\Store;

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



class DayBookController extends Controller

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

        $start = $request->query('start_date');
        $end = $request->query('end_date');

        $startDate = Carbon::parse($start)->startOfDay();
        $endDate = Carbon::parse($end)->endOfDay();

        $validated = $request->validate([
            'start_date' => 'nullable|date',
            'end_date' => 'nullable|date|after_or_equal:start_date',
        ]);

        $data = [];

        if (isset($validated['start_date'], $validated['end_date'])) {
            $damages = DamageRecord::whereBetween('damage_record_date', [$startDate, $endDate])
                ->select('damage_records.*')
                ->leftJoin('parties', 'damage_records.party_id', '=', 'parties.id')
                ->addSelect('parties.party_name as party_name')
                ->get();
            $investments = AcInvestment::whereBetween('invest_date', [$startDate, $endDate])
                ->select('ac_investments.*')
                ->leftJoin('parties', 'ac_investments.party_id', '=', 'parties.id')
                ->addSelect('parties.party_name as party_name')
                ->get();
            $loans = AcLoan::whereBetween('loan_date', [$startDate, $endDate])
                ->select('ac_loans.*')
                ->leftJoin('parties', 'ac_loans.party_id', '=', 'parties.id')
                ->addSelect('parties.party_name as party_name')
                ->get();
            $loan_payments = AcLoanPayment::whereBetween('loan_payment_date', [$startDate, $endDate])
                ->select('ac_loan_payments.*')
                ->leftJoin('parties', 'ac_loan_payments.party_id', '=', 'parties.id')
                ->addSelect('parties.party_name as party_name')
                ->get();

            $bank_books = AcBankBook::whereBetween('ac_bank_books.bank_transaction_date', [$startDate, $endDate])
                ->select('ac_bank_books.*')
                ->leftJoin('parties', 'ac_bank_books.bank_transaction_for_id', '=', 'parties.id')
                ->addSelect('parties.party_name as party_name')
                ->get();
            $cash_books = AcCashBook::whereBetween('ac_cash_books.cash_transaction_date', [$startDate, $endDate])
                ->select('ac_cash_books.*')
                ->leftJoin('parties', 'ac_cash_books.cash_transaction_for_id', '=', 'parties.id') // ✅ correct column
                ->addSelect('parties.party_name as party_name')
                ->get();

            // Opening Cash Balance before start date
            $openingCash = AcCashBook::where('cash_transaction_date', '<', $startDate)
                ->selectRaw('COALESCE(SUM(cash_transaction_amount_in),0) - COALESCE(SUM(cash_transaction_amount_out),0) as opening_balance')
                ->value('opening_balance');

            // Opening Bank Balance before start date
            $openingBank = AcBankBook::where('bank_transaction_date', '<', $startDate)
                ->selectRaw('COALESCE(SUM(bank_transaction_amount_in),0) - COALESCE(SUM(bank_transaction_amount_out),0) as opening_balance')
                ->value('opening_balance');


            $purchaseReturns = PurchaseReturn::whereBetween('purchase_return_date', [$startDate, $endDate])
                ->select('purchase_returns.*')
                ->leftJoin('parties', 'purchase_returns.party_id', '=', 'parties.id') // ✅ correct column
                ->addSelect('parties.party_name as party_name')
                ->get();

            $salePayment = SaleInvoicePayment::whereBetween('sale_payment_date', [$startDate, $endDate])
            ->select('sale_invoice_payments.*')
            ->leftJoin('parties', 'sale_invoice_payments.party_id', '=', 'parties.id')
            ->addSelect('parties.party_name as party_name')
            ->get();
            





            $data = [
                'purchase_invoices' => $this->fetchPurchaseInvoices($validated['start_date'], $validated['end_date']),
                'purchase_invoice_payments' => $this->fetchPurchaseInvoicePayments($validated['start_date'], $validated['end_date']),
                'purchase_returns' => $purchaseReturns,
                //'purchase_returns' => $this->fetchPurchaseReturns($validated['start_date'], $validated['end_date']),
                'sale_invoices' => $this->fetchSaleInvoices($validated['start_date'], $validated['end_date']),
                'sale_invoice_payments' => $salePayment,
                //'sale_invoice_payments' => $this->fetchSaleInvoicePayments($validated['start_date'], $validated['end_date']),
                'sale_returns' => $this->fetchSaleReturns($validated['start_date'], $validated['end_date']),
                'income_vouchers' => $this->fetchIncomeVouchers($validated['start_date'], $validated['end_date']),
                'income_voucher_payments' => $this->fetchIncomeVoucherPayments($validated['start_date'], $validated['end_date']),
                'expense_vouchers' => $this->fetchExpenseVouchers($validated['start_date'], $validated['end_date']),
                'expense_voucher_payments' => $this->fetchExpenseVoucherPayments($validated['start_date'], $validated['end_date']),
                'damages' => $damages,
                'investments' => $investments,
                'loans' => $loans,
                'loan_payments' => $loan_payments,
                'bank_books' => $bank_books,
                'cash_books' => $cash_books,
                'openingCash' => $openingCash,
                'openingBank' => $openingBank,
            ];
        }

        return Inertia::render('Report/DayBook', [
            'data' => $data,
            'filters' => $validated,
            'start_date' => $startDate,
            'end_date' => $endDate,
        ]);
    }
}
