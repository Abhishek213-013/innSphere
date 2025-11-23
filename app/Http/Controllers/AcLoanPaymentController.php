<?php

namespace App\Http\Controllers;

use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\User;
use App\Models\AcTransaction;
use App\Models\AcBankAccount;
use App\Models\AcLoan;
use App\Models\AcLoanPayment;
use App\Models\AcHead;
use App\Models\Party;
use App\Models\ExpenseVoucherPayment;
use App\Models\ExpenseVoucher;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class AcLoanPaymentController extends Controller
{
    public function index()
    {
        $loanPayments = AcLoanPayment::where('status', '!=', 9)->with(['loan', 'party'])->get();
        $loans = AcLoan::where('status', '!=', 9)
            ->with('party')
            ->withSum('loanPayments', 'loan_payment_amount') // Sum of loan_payment_amount
            ->withSum('loanPayments', 'loan_interest_amount') // Sum of loan_interest_amount
            ->get()
            ->map(function ($loan) {
                return [
                    'id' => $loan->id,
                    'party_id' => $loan->party_id,
                    'party' => $loan->party ? $loan->party : [],
                    'loan_date' => $loan->loan_date,
                    'loan_amount' => $loan->loan_amount,
                    'loan_interest_rate' => $loan->loan_interest_rate,
                    'loan_interest_amount' => $loan->loan_interest_amount,
                    'loan_duration' => $loan->loan_duration,
                    'loan_note' => $loan->loan_note,
                    'status' => $loan->status,
                    'total_paid_loan' => $loan->loan_payments_sum_loan_payment_amount ?? 0,
                    'total_paid_interest' => $loan->loan_payments_sum_loan_interest_amount ?? 0,
                ];
            });


        $parties = Party::where('status', '!=', 9)->get();
        $bankAccount = AcBankAccount::with('bank')->where('bank_account_type', '!=', 6)->get();
        return Inertia::render('Loan/AcLoanPayment', [
            'loanPayments' => $loanPayments,
            'loans' => $loans,
            'bankAccount' => $bankAccount,
            'parties' => $parties,
        ]);
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

        $validated = $request->validate([
            'loan_id' => 'required',
            'party_id' => 'required',
            'loan_payment_date' => 'required|date',
            'loan_payment_amount' => 'nullable|numeric',
            'loan_interest_amount' => 'nullable|numeric',
            'status' => 'integer|in:0,1,9',
        ]);

        $loanPayment = AcLoanPayment::create([
            'loan_id' => $validated['loan_id'],
            'party_id' => $validated['party_id'],
            'loan_payment_date' => $validated['loan_payment_date'],
            'loan_payment_amount' => $validated['loan_payment_amount'],
            'loan_interest_amount' => $validated['loan_interest_amount'],
            //'loan_payment_note' => $validated['loan_payment_note'],
            'status' => $validated['status'] ?? 1,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);




        if ($request->loan_interest_amount > 0) {

            $expense = ExpenseVoucher::where('loan_id',$request->loan_id)->first();
            
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'interest_payment',
                'transaction_reference_id' => $loanPayment->id,
                'transaction_for' => 'lender',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->loan_payment_date,
                'head_id' => AcHead::where('name', 'Interest-Payable')->value('id'),
                'transaction_amount_dr' => $request->loan_interest_amount,
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);

            ExpenseVoucherPayment::create([
                'party_id' => $request->party_id,
                'exp_vou_id' => $expense ? $expense->id : null,
                'exp_vou_pay_date' => $request->loan_payment_date,
                'exp_vou_pay_note' => 'Loan-Interest-Expense',
                'exp_voucerh_amount' =>  $request->loan_interest_amount,
                'created_by' =>  Auth::id(),
                'updated_by' =>  Auth::id(),
                'status' =>  1,
            ]);
        }

        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'interest_payment',
            'transaction_reference_id' => $loanPayment->id,
            'transaction_for' => 'lender',
            'transaction_for_id' => $request->party_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->loan_payment_date,
            'head_id' => AcHead::where('name', 'Loan-Payable')->value('id'),
            'transaction_amount_dr' => $request->loan_payment_amount,
            'transaction_amount_cr' => 0,
            'note_id' => null,
        ]);

        if (!empty($request->cash['amount']) && !empty($request->cash['date'])) {
            $cashBook = new AcCashBook();
            $cashBook->branch_id = $request->branch_id;
            $cashBook->cash_reference = 'loan_payment';
            $cashBook->cash_reference_id = $loanPayment->id;
            $cashBook->cash_transaction_for = 'lender';
            $cashBook->cash_transaction_for_id = $request->party_id;
            $cashBook->cash_transaction_event = null;
            $cashBook->cash_transaction_event_id = null;
            $cashBook->cash_transaction_date = $request->cash['date'];
            $cashBook->cash_transaction_amount_in = 0;
            $cashBook->cash_transaction_amount_out = $request->cash['amount'];
            $cashBook->note_id = null;
            $cashBook->created_by =  Auth::id();
            $cashBook->updated_by =  Auth::id();
            $cashBook->status = 1;
            $cashBook->save();

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'cash_book_id' => $cashBook->id ?? null,
                'transaction_reference' => 'loan_payment',
                'transaction_reference_id' => $loanPayment->id,
                'transaction_for' => 'lender',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->cash['date'],
                'head_id' => AcHead::where('name', 'Cash')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $request->cash['amount'],
                'note_id' => null,
            ]);
        }

        if (!empty($request->bank['method'])) {

            $bankBook = new AcBankBook();
            $bankBook->branch_id = $request->branch_id;
            $bankBook->bank_ac_id = $request->bank['receiver_account_id']; // nullable
            $bankBook->bank_reference = 'loan_payment';
            $bankBook->bank_reference_id = $loanPayment->id;
            $bankBook->bank_transaction_for = 'lender';
            $bankBook->bank_transaction_for_id = $request->party_id;
            $bankBook->bank_transaction_event = null;
            $bankBook->bank_transaction_event_id = null;
            $bankBook->bank_transaction_date = $request->bank['method'] == 'cheque' ? null : $request->bank['date'];
            $bankBook->bank_transaction_type = $request->bank['method'];
            $bankBook->client_bank_name =  $request->bank['client_bank_name'];
            $bankBook->client_bank_account = $request->bank['client_bank_account'];
            $bankBook->client_cheque_no = $request->bank['cheque_number'];
            $bankBook->client_cheque_date = $request->bank['method'] == 'cheque' ? $request->bank['date'] : null;
            $bankBook->bank_cheque_action = $request->bank['method'] == 'cheque' ? null : 'approved';
            $bankBook->bank_cheque_action_date = null;
            $bankBook->bank_transaction_number = $request->bank['transaction_number'] ?? null;
            $bankBook->bank_transaction_amount_in = 0;
            $bankBook->bank_transaction_amount_out = $request->bank['amount'];
            $bankBook->note_id = null;
            $bankBook->created_by = Auth::id();
            $bankBook->updated_by = Auth::id();
            $bankBook->status = 1;
            $bankBook->save();


            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'bank_book_id' => $bankBook->id ?? null,
                'transaction_reference' => 'loan_payment',
                'transaction_reference_id' => $loanPayment->id,
                'transaction_for' => 'lender',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->bank['date'],
                'head_id' => AcHead::where('name', 'Bank')->value('id'),
                'transaction_amount_dr' =>  0,
                'transaction_amount_cr' => $request->bank['amount'],
                'note_id' => null,
            ]);
        }

        return redirect()->route('loan-payments.index')->with('success', 'Loan Payment created successfully.');
    }

    public function show($id)
    {
        $loanPayment = AcLoanPayment::where('status', '!=', 9)->with(['loan', 'party'])->findOrFail($id);
        return Inertia::render('LoanPayments/Show', [
            'loanPayment' => $loanPayment,
        ]);
    }

    public function update(Request $request, $id)
    {
        $loanPayment = AcLoanPayment::where('status', '!=', 9)->findOrFail($id);

        $validated = $request->validate([
            'loan_id' => 'exists:ac_loans,id',
            'party_id' => 'exists:partys,party_id',
            'loan_payment_date' => 'date',
            'loan_payment_amount' => 'numeric',
            'loan_payment_note' => 'nullable|string|max:256',
            'status' => 'integer|in:0,1,9',
        ]);

        $loanPayment->update([
            'loan_id' => $validated['loan_id'] ?? $loanPayment->loan_id,
            'party_id' => $validated['party_id'] ?? $loanPayment->party_id,
            'loan_payment_date' => $validated['loan_payment_date'] ?? $loanPayment->loan_payment_date,
            'loan_payment_amount' => $validated['loan_payment_amount'] ?? $loanPayment->loan_payment_amount,
            'loan_payment_note' => $validated['loan_payment_note'] ?? $loanPayment->loan_payment_note,
            'status' => $validated['status'] ?? $loanPayment->status,
            'updated_by' => Auth::id(),
        ]);

        return redirect()->route('loan-payments.index')->with('success', 'Loan Payment updated successfully.');
    }

    public function destroy($id)
    {
        $loanPayment = AcLoanPayment::where('status', '!=', 9)->findOrFail($id);
        $loanPayment->update([
            'status' => 9,
            'updated_by' => Auth::id(),
        ]);

        return redirect()->route('loan-payments.index')->with('success', 'Loan Payment deleted successfully.');
    }
}
