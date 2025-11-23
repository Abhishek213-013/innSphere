<?php

namespace App\Http\Controllers;

use App\Models\AcBankAccount;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\AcLoan;
use App\Models\AcTransaction;
use App\Models\ExpenseVoucher;
use App\Models\Party;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\AcLoanPayment;
use Inertia\Inertia;
use Carbon\Carbon;

use Illuminate\Support\Facades\DB;

class AcLoanController extends Controller
{
    public function index()
    {
        $loans = AcLoan::where('status', '!=', 9)->with('party')->get();
        $parties = Party::whereHas('partyType', function ($query) {
            $query->whereRaw('LOWER(party_type_title) = ?', ['lender']);
        })->select('id', 'party_name')->get();

        $bankAccount = AcBankAccount::with('bank')->get();

        return Inertia::render('Loan/AcLoan', [
            'loans' => $loans,
            'bankAccount' => $bankAccount,
            'parties' => $parties,
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'party_id' => 'required',
            'loan_date' => 'required|date',
            'loan_duration' => 'required|numeric',
            'loan_interest_rate' => 'nullable|numeric',
            'loan_interest_amount' => 'nullable|numeric',
            'loan_amount' => 'required|numeric',
            'loan_note' => 'nullable|string|max:256',
        ]);

        $loan = AcLoan::create([
            'party_id' => $request->party_id,
            'loan_date' => $request->loan_date,
            'loan_duration' => $request->loan_duration,
            'loan_interest_rate' => $request->loan_interest_rate,
            'loan_interest_amount' => $request->loan_interest_amount,
            'loan_amount' => $request->loan_amount,
            'loan_note' => $validated['loan_note'],
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);


        //cashbook create
        if (!empty($request->cash['amount']) && !empty($request->cash['date'])) {
            $cashBook = new AcCashBook();
            $cashBook->branch_id = $request->branch_id;
            $cashBook->cash_reference = 'loan';
            $cashBook->cash_reference_id = $loan->id;
            $cashBook->cash_transaction_for = 'lender';
            $cashBook->cash_transaction_for_id = $request->party_id;
            $cashBook->cash_transaction_event = null;
            $cashBook->cash_transaction_event_id = null;
            $cashBook->cash_transaction_date = $request->cash['date'];
            $cashBook->cash_transaction_amount_in = $request->cash['amount'];
            $cashBook->cash_transaction_amount_out = 0;
            $cashBook->note_id = null;
            $cashBook->created_by =  Auth::id();
            $cashBook->updated_by =  Auth::id();
            $cashBook->status = 1;
            $cashBook->save();

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'cash_book_id' => $cashBook->id ?? null,
                'transaction_reference' => 'loan',
                'transaction_reference_id' => $loan->id,
                'transaction_for' => 'lender',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->loan_date,
                'head_id' => AcHead::where('name', 'Cash')->value('id'),
                'transaction_amount_dr' => $request->cash['amount'],
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);
        }

        //bankbook create
        if (!empty($request->bank['method'])) {

            $bankBook = new AcBankBook();
            $bankBook->branch_id = $request->branch_id;
            $bankBook->bank_ac_id = $request->bank['receiver_account_id']; // nullable
            $bankBook->bank_reference = 'loan';
            $bankBook->bank_reference_id = $loan->id;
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
            $bankBook->bank_transaction_amount_in = $request->bank['amount'];
            $bankBook->bank_transaction_amount_out = 0;
            $bankBook->note_id = null;
            $bankBook->created_by = Auth::id();
            $bankBook->updated_by = Auth::id();
            $bankBook->status = 1;
            $bankBook->save();


            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'bank_book_id' => $bankBook->id ?? null,
                'transaction_reference' => 'loan',
                'transaction_reference_id' => $loan->id,
                'transaction_for' => 'lender',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->bank['date'],
                'head_id' => AcHead::where('name', 'Bank')->value('id'),
                'transaction_amount_dr' =>  $request->bank['amount'],
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);
        }

        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'cash_book_id' => $cashBook->id ?? null,
            'transaction_reference' => 'loan',
            'transaction_reference_id' => $loan->id,
            'transaction_for' => 'lender',
            'transaction_for_id' => $request->party_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->loan_date,
            'head_id' => AcHead::where('name', 'Loan-Payable')->value('id'),
            'transaction_amount_dr' => 0,
            'transaction_amount_cr' => $request->loan_amount,
            'note_id' => null,
        ]);

        if ($request->loan_interest_amount > 0) {

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'cash_book_id' => $cashBook->id ?? null,
                'transaction_reference' => 'interest',
                'transaction_reference_id' => $loan->id,
                'transaction_for' => 'lender',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->loan_date,
                'head_id' => AcHead::where('name', 'Expense')->value('id'),
                'transaction_amount_dr' => $request->loan_interest_amount,
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'cash_book_id' => $cashBook->id ?? null,
                'transaction_reference' => 'interest',
                'transaction_reference_id' => $loan->id,
                'transaction_for' => 'lender',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->loan_date,
                'head_id' => AcHead::where('name', 'Interest-Payable')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $request->loan_interest_amount,
                'note_id' => null,
            ]);


            ExpenseVoucher::create([
                'party_id' => $request->party_id,
                'head_id' => AcHead::where('name', 'Loan-Interest-Expense')->value('id'),
                'loan_id' => $loan->id,
                'exp_voucher_date' => $request->loan_date,
                'exp_voucehr_note' => 'loan interest',
                'exp_voucerh_amount' =>  $request->loan_interest_amount,
                'created_by' =>  Auth::id(),
                'updated_by' =>  Auth::id(),
                'status' =>  1,
            ]);
        }

        return redirect()->back()->with('success', 'Loan created successfully.');
    }

    public function show($id)
    {
        $loan = AcLoan::where('status', '!=', 9)
            ->with('party')
            ->withSum('loanPayments', 'loan_payment_amount') // Sum of loan_payment_amount
            ->withSum('loanPayments', 'loan_interest_amount') // Sum of loan_interest_amount
            ->findOrFail($id);

        $totalPaidLoan = $loan->loan_payments_sum_loan_payment_amount ?? 0;
        $totalPaidInterest = $loan->loan_payments_sum_loan_interest_amount ?? 0;
        $dueAmount = ($loan->loan_amount + $loan->loan_interest_amount) - ($totalPaidLoan + $totalPaidInterest);

        return Inertia::render('Loan/AcLoanView', [
            'loan' => [
                'id' => $loan->id,
                'party' => $loan->party ? [
                    'party_id' => $loan->party->party_id,
                    'party_name' => $loan->party->party_name,
                ] : null,
                'loan_date' => $loan->loan_date,
                'loan_amount' => $loan->loan_amount,
                'loan_interest_rate' => $loan->loan_interest_rate,
                'loan_interest_amount' => $loan->loan_interest_amount,
                'loan_duration' => $loan->loan_duration,
                'loan_note' => $loan->loan_note,
                'status' => $loan->status,
                'cash' => $loan->cash,
                'bank' => $loan->bank,
                'created_by' => $loan->creator ? [
                    'name' => $loan->creator->name,
                    'role' => $loan->creator->role ?? 'N/A',
                ] : null,
                'created_at' => $loan->created_at,
                'total_paid_loan' => $totalPaidLoan,
                'total_paid_interest' => $totalPaidInterest,
            ],
            'totalPaid' => $totalPaidLoan + $totalPaidInterest,
            'cashPayments' => $loan->cash ? [$loan->cash] : [],
            'bankPayments' => $loan->bank ? [$loan->bank] : [],
            'mfsPayments' => [], // Add MFS payments if applicable
            'dueAmount' => $dueAmount,
            'loggedInUser' => [
                'name' => Auth::user()->name,
                'role' => Auth::user()->role ?? 'N/A',
            ],
            'companyName' => [
                ['company_name' => config('app.company_name', 'Your Company')],
            ],
        ]);
    }

    public function update(Request $request, $id)
    {
        $loan = AcLoan::where('status', '!=', 9)->findOrFail($id);

        $validated = $request->validate([
            'party_id' => 'exists:partys,party_id',
            'loan_date' => 'date',
            'loan_duration' => 'numeric',
            'loan_interest_rate' => 'numeric',
            'loan_interest_amount' => 'numeric',
            'loan_amount' => 'numeric',
            'loan_note' => 'nullable|string|max:256',
            'status' => 'integer|in:0,1,9',
        ]);

        $loan->update([
            'party_id' => $validated['party_id'] ?? $loan->party_id,
            'loan_date' => $validated['loan_date'] ?? $loan->loan_date,
            'loan_duration' => $validated['loan_duration'] ?? $loan->loan_duration,
            'loan_interest_rate' => $validated['loan_interest_rate'] ?? $loan->loan_interest_rate,
            'loan_interest_amount' => $validated['loan_interest_amount'] ?? $loan->loan_interest_amount,
            'loan_amount' => $validated['loan_amount'] ?? $loan->loan_amount,
            'loan_note' => $validated['loan_note'] ?? $loan->loan_note,
            'status' => $validated['status'] ?? $loan->status,
            'updated_by' => Auth::id(),
        ]);

        return redirect()->route('loans.index')->with('success', 'Loan updated successfully.');
    }

    public function destroy($id)
    {
        $loan = AcLoan::findOrFail($id);

        AcTransaction::whereIn('transaction_reference', ['loan', 'interest'])
            ->where('transaction_reference_id', $id)
            ->delete();

        AcCashBook::whereIn('cash_reference', ['loan'])
            ->where('cash_reference_id', $id)
            ->delete();

        $loan->delete();

        return redirect()->back()->with('success', 'Loan and related transactions deleted successfully.');
    }

    //public function loanLedger(Request $request)
    //{
    //    $partyId = $request->party_id;

    //    // --- Lender Parties ---
    //    $parties = Party::whereHas('partyType', function ($q) {
    //        $q->whereRaw('LOWER(party_type_title) = ?', ['lender']);
    //    })
    //        ->select('id', 'party_name')
    //        ->get();

    //    // --- Fetch Loan Disbursements ---
    //    $loanQuery = AcLoan::with('party:id,party_name')
    //        ->select('id', 'party_id', 'loan_date as date', 'loan_amount')
    //        ->when(!empty($partyId), fn($q) => $q->where('party_id', $partyId))
    //        ->get()
    //        ->map(function ($loan) {
    //            return [
    //                'date' => $loan->date,
    //                'type' => 'Loan Disbursement',
    //                'party_id' => $loan->party_id,
    //                'party_name' => $loan->party->party_name ?? null,
    //                'in_amount' => (float) $loan->loan_amount,
    //                'out_amount' => 0,
    //            ];
    //        });

    //    // --- Fetch Loan Payments ---
    //    $paymentQuery = AcLoanPayment::with('party:id,party_name')
    //        ->select('id', 'party_id', 'loan_payment_date as date', 'loan_payment_amount', 'loan_interest_amount')
    //        ->when(!empty($partyId), fn($q) => $q->where('party_id', $partyId))
    //        ->get()
    //        ->map(function ($payment) {
    //            return [
    //                'date' => $payment->date,
    //                'type' => 'Loan Payment',
    //                'party_id' => $payment->party_id,
    //                'party_name' => $payment->party->party_name ?? null,
    //                'in_amount' => 0,
    //                'out_amount' => (float) ($payment->loan_payment_amount + $payment->loan_interest_amount),
    //            ];
    //        });

    //    // --- Combine both collections ---
    //    $merged = $loanQuery->merge($paymentQuery)
    //        ->sortBy('date')
    //        ->values(); // reset index

    //    // --- Compute Running Balance (optional but useful) ---
    //    $balance = 0;
    //    $merged = $merged->map(function ($item) use (&$balance) {
    //        $balance += $item['in_amount'] - $item['out_amount'];
    //        $item['balance'] = $balance;
    //        return $item;
    //    });

    //    // --- Totals ---
    //    $totals = [
    //        'total_in' => $merged->sum('in_amount'),
    //        'total_out' => $merged->sum('out_amount'),
    //        'closing_balance' => $balance,
    //    ];

    //    // --- Pagination ---
    //    $perPage = $request->per_page ?? 50;
    //    $page = $request->get('page', 1);
    //    $offset = ($page - 1) * $perPage;

    //    $paginated = new \Illuminate\Pagination\LengthAwarePaginator(
    //        $merged->slice($offset, $perPage)->values(),
    //        $merged->count(),
    //        $perPage,
    //        $page,
    //        ['path' => $request->url(), 'query' => $request->query()]
    //    );

    //    // --- Return to Inertia Page ---
    //    return Inertia::render('Loan/AcLoanLedger', [
    //        'parties' => $parties,
    //        'ledger' => $paginated,
    //        'totals' => $totals,
    //        'filters' => [
    //            'party_id' => $partyId,
    //        ],
    //    ]);
    //}

    public function loanLedger(Request $request)
{
    $partyId = $request->party_id;
    $filter = $request->filter; // today, this_week, this_month
    $fromDate = $request->from_date;
    $toDate = $request->to_date;

    // --- Lender Parties ---
    $parties = Party::whereHas('partyType', function ($q) {
        $q->whereRaw('LOWER(party_type_title) = ?', ['lender']);
    })
        ->select('id', 'party_name')
        ->get();

    // --- Date filter logic ---
    $dateFilter = function ($query, $column) use ($filter, $fromDate, $toDate) {
        if ($fromDate && $toDate) {
            $query->whereBetween($column, [$fromDate, $toDate]);
        } else {
            if ($filter === 'today') {
                $query->whereDate($column, now());
            } elseif ($filter === 'this_week') {
                $query->whereBetween($column, [now()->startOfWeek(), now()->endOfWeek()]);
            } elseif ($filter === 'this_month') {
                $query->whereMonth($column, now()->month)->whereYear($column, now()->year);
            }
        }
    };

    // --- Fetch Loan Disbursements ---
    $loanQuery = AcLoan::with('party:id,party_name')
        ->select('id', 'party_id', 'loan_date as date', 'loan_amount')
        ->when(!empty($partyId), fn($q) => $q->where('party_id', $partyId))
        ->when(true, fn($q) => $dateFilter($q, 'loan_date'))
        ->get()
        ->map(function ($loan) {
            return [
                'date' => $loan->date,
                'type' => 'Loan Disbursement',
                'party_id' => $loan->party_id,
                'party_name' => $loan->party->party_name ?? null,
                'in_amount' => (float) $loan->loan_amount,
                'out_amount' => 0,
            ];
        });

    // --- Fetch Loan Payments ---
    $paymentQuery = AcLoanPayment::with('party:id,party_name')
        ->select('id', 'party_id', 'loan_payment_date as date', 'loan_payment_amount', 'loan_interest_amount')
        ->when(!empty($partyId), fn($q) => $q->where('party_id', $partyId))
        ->when(true, fn($q) => $dateFilter($q, 'loan_payment_date'))
        ->get()
        ->map(function ($payment) {
            return [
                'date' => $payment->date,
                'type' => 'Loan Payment',
                'party_id' => $payment->party_id,
                'party_name' => $payment->party->party_name ?? null,
                'in_amount' => 0,
                'out_amount' => (float) ($payment->loan_payment_amount + $payment->loan_interest_amount),
            ];
        });

    // --- Combine both collections ---
    $merged = $loanQuery->merge($paymentQuery)
        ->sortBy('date')
        ->values();

    // --- Compute Running Balance ---
    $balance = 0;
    $merged = $merged->map(function ($item) use (&$balance) {
        $balance += $item['in_amount'] - $item['out_amount'];
        $item['balance'] = $balance;
        return $item;
    });

    // --- Totals ---
    $totals = [
        'total_in' => $merged->sum('in_amount'),
        'total_out' => $merged->sum('out_amount'),
        'closing_balance' => $balance,
    ];

    // --- Pagination ---
    $perPage = $request->per_page ?? 50;
    $page = $request->get('page', 1);
    $offset = ($page - 1) * $perPage;

    $paginated = new \Illuminate\Pagination\LengthAwarePaginator(
        $merged->slice($offset, $perPage)->values(),
        $merged->count(),
        $perPage,
        $page,
        ['path' => $request->url(), 'query' => $request->query()]
    );

    // --- Return to Inertia Page ---
    return Inertia::render('Loan/AcLoanLedger', [
        'parties' => $parties,
        'ledger' => $paginated,
        'totals' => $totals,
        'filters' => [
            'party_id' => $partyId,
            'filter' => $filter,
            'from_date' => $fromDate,
            'to_date' => $toDate,
            'per_page' => $perPage,
        ],
    ]);
}
}
