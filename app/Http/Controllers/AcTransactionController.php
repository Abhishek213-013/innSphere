<?php

namespace App\Http\Controllers;

use App\Models\AcTransaction;
use App\Models\Branch;
use App\Models\Party;
use App\Models\PurchaseInvoice;
use App\Models\SaleInvoice;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\DamageRecord;
use App\Models\Note;
use App\Models\PurchaseInvoicePayment;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class AcTransactionController extends Controller
{
    // public function index(Request $request)
    // {
    //     $query = AcTransaction::with(['branch', 'party', 'bankBook', 'cashBook', 'head'])
    //         ->when($request->branch_id, fn($q) => $q->where('branch_id', $request->branch_id))
    //         ->when($request->transaction_for_id, fn($q) => $q->where('transaction_for_id', $request->transaction_for_id))
    //         ->when($request->head_id, fn($q) => $q->where('head_id', $request->head_id))
    //         ->when($request->start_date && $request->end_date, function ($q) use ($request) {
    //             $q->whereBetween('transaction_date', [
    //                 $request->start_date . ' 00:00:00',
    //                 $request->end_date . ' 23:59:59'
    //             ]);
    //         })
    //         ->orderBy('id');

    //     $transactions = $query
    //         ->orderBy('transaction_date')
    //         ->orderBy('id')
    //         ->get();

    //     // Attach reference invoice data
    //     $transactions->each(function ($transaction) {
    //         if ($transaction->transaction_reference === 'purchase_invoice') {
    //             $transaction->referenceInvoice = PurchaseInvoice::with(['branch', 'supplier', 'items.product'])->find($transaction->transaction_reference_id);
    //         } elseif ($transaction->transaction_reference === 'sale_invoice') {
    //             $transaction->referenceInvoice = SaleInvoice::with(['branch', 'party', 'items.product'])->find($transaction->transaction_reference_id);
    //         } elseif ($transaction->transaction_reference === 'damage') {
    //             $transaction->referenceInvoice = DamageRecord::with(['branch', 'party', 'items.product'])->find($transaction->transaction_reference_id);
    //         } elseif ($transaction->transaction_reference === 'due_payment') {
    //             $transaction->referenceInvoice = PurchaseInvoicePayment::with(['branch', 'party'])->find($transaction->transaction_reference_id);
    //         }
    //     });

    //     // Add running balance
    //     $runningBalance = 0;
    //     foreach ($transactions as $transaction) {
    //         $in = $transaction->transaction_amount_dr ?? 0;
    //         $out = $transaction->transaction_amount_cr ?? 0;
    //         $runningBalance += ($in - $out);
    //         $transaction->balance = $runningBalance;
    //     }

    //     return Inertia::render('Account/AcTransaction', [
    //         'data' => $transactions,
    //         'branches' => Branch::select('id', 'branch_name')->get(),
    //         'parties' => Party::select('id', 'party_name')->get(),
    //         'heads' => AcHead::select('id', 'name')->get(),
    //         'filters' => $request->only(['branch_id', 'transaction_for_id', 'head_id']),
    //     ]);
    // }



    // public function index(Request $request)
    // {
    //     $perPage = $request->input('per_page', 20);

    //     // Base query with eager loads
    //     $baseQuery = AcTransaction::with(['branch', 'party', 'bankBook', 'cashBook', 'head'])
    //         ->when($request->branch_id, fn($q) => $q->where('branch_id', $request->branch_id))
    //         ->when($request->transaction_for_id, fn($q) => $q->where('transaction_for_id', $request->transaction_for_id))
    //         ->when($request->head_id, fn($q) => $q->where('head_id', $request->head_id));

    //     // Opening balance is 0 when no start_date is given
    //     $openingBalance = 0;

    //     if ($request->start_date) {
    //         // Calculate opening DR and CR before the start date with the same filters
    //         $openingQuery = AcTransaction::when($request->branch_id, fn($q) => $q->where('branch_id', $request->branch_id))
    //             ->when($request->transaction_for_id, fn($q) => $q->where('transaction_for_id', $request->transaction_for_id))
    //             ->when($request->head_id, fn($q) => $q->where('head_id', $request->head_id))
    //             ->where('transaction_date', '<', $request->start_date . ' 00:00:00');

    //         $openingDr = (float) $openingQuery->sum('transaction_amount_dr');
    //         $openingCr = (float) $openingQuery->sum('transaction_amount_cr');

    //         $openingBalance = $openingDr - $openingCr;
    //     }

    //     // Apply date range filter only when both provided
    //     $query = clone $baseQuery;
    //     if ($request->start_date && $request->end_date) {
    //         $query->whereBetween('transaction_date', [
    //             $request->start_date . ' 00:00:00',
    //             $request->end_date . ' 23:59:59',
    //         ]);
    //     }

    //     // Fetch paginated transactions ordered by date and id
    //     $transactions = $query->orderBy('transaction_date')->orderBy('id')->paginate($perPage);

    //     // Optionally attach reference invoice objects (if you still want them)
    //     $transactions->getCollection()->transform(function ($transaction) {
    //         if ($transaction->transaction_reference === 'purchase_invoice') {
    //             $transaction->referenceInvoice = \App\Models\PurchaseInvoice::with(['branch', 'supplier', 'items.product'])->find($transaction->transaction_reference_id);
    //         } elseif ($transaction->transaction_reference === 'sale_invoice') {
    //             $transaction->referenceInvoice = \App\Models\SaleInvoice::with(['branch', 'party', 'items.product'])->find($transaction->transaction_reference_id);
    //         } elseif ($transaction->transaction_reference === 'damage') {
    //             $transaction->referenceInvoice = \App\Models\DamageRecord::with(['branch', 'party', 'items.product'])->find($transaction->transaction_reference_id);
    //         } elseif ($transaction->transaction_reference === 'due_payment') {
    //             $transaction->referenceInvoice = \App\Models\PurchaseInvoicePayment::with(['branch', 'party'])->find($transaction->transaction_reference_id);
    //         }
    //         return $transaction;
    //     });

    //     // Compute running balance server-side (starting from openingBalance)
    //     $running = $openingBalance;
    //     foreach ($transactions as $tx) {
    //         $in = $tx->transaction_amount_dr ?? 0;
    //         $out = $tx->transaction_amount_cr ?? 0;
    //         $running += ($in - $out);
    //         // Attach computed balance to each transaction for convenience
    //         $tx->balance = $running;
    //     }

    //     // Return to Inertia. data will be paginated resource (with data, links, meta...)
    //     return Inertia::render('Account/AcTransaction', [
    //         'data' => $transactions,
    //         'opening_balance' => $openingBalance,
    //         'branches' => \App\Models\Branch::select('id', 'branch_name')->get(),
    //         'parties'  => \App\Models\Party::select('id', 'party_name')->get(),
    //         'heads'    => \App\Models\AcHead::select('id', 'name')->get(),
    //         'filters' => $request->only([
    //             'branch_id',
    //             'transaction_for_id',
    //             'head_id',
    //             'start_date',
    //             'end_date',
    //             'per_page'
    //         ]),
    //     ]);
    // }

    public function index(Request $request)
    {
        $perPage = $request->input('per_page', 20);

        $baseQuery = AcTransaction::with(['branch', 'party', 'bankBook', 'cashBook', 'head'])
            ->when($request->branch_id, fn($q) => $q->where('branch_id', $request->branch_id))
            ->when($request->transaction_for_id, fn($q) => $q->where('transaction_for_id', $request->transaction_for_id))
            ->when($request->head_id, fn($q) => $q->where('head_id', $request->head_id));

        $openingBalance = 0;
        if ($request->start_date) {
            $openingQuery = clone $baseQuery;
            $openingQuery->where('transaction_date', '<', $request->start_date . ' 00:00:00');

            $openingDr = (float) $openingQuery->sum('transaction_amount_dr');
            $openingCr = (float) $openingQuery->sum('transaction_amount_cr');

            $openingBalance = $openingDr - $openingCr;
        }

        // Apply date range filter
        if ($request->start_date && $request->end_date) {
            $baseQuery->whereBetween('transaction_date', [
                $request->start_date . ' 00:00:00',
                $request->end_date . ' 23:59:59',
            ]);
        }
        $totalDr = $baseQuery->sum('transaction_amount_dr');
        $totalCr = $baseQuery->sum('transaction_amount_cr');
        $closingBalance = $openingBalance + ($totalDr - $totalCr);


        // Paginate
        $transactions = $baseQuery->orderBy('transaction_date')->orderBy('id')->paginate($perPage);

        // Compute running balance for this page
        $running = $openingBalance;
        $transactions->getCollection()->transform(function ($tx) use (&$running) {
            $dr = $tx->transaction_amount_dr ?? 0;
            $cr = $tx->transaction_amount_cr ?? 0;
            $running += ($dr - $cr);
            $tx->_balance = $running;
            return $tx;
        });



        return Inertia::render('Account/AcTransaction', [
            'data' => $transactions,
            'opening_balance' => $openingBalance,
            'branches' => \App\Models\Branch::select('id', 'branch_name')->get(),
            'parties'  => \App\Models\Party::select('id', 'party_name')->get(),
            'heads'    => \App\Models\AcHead::select('id', 'name')->get(),
            'filters' => $request->only(['branch_id', 'transaction_for_id', 'head_id', 'start_date', 'end_date', 'per_page']),
            'summary' => [
                'total_dr' => $totalDr,
                'total_cr' => $totalCr,
                'closing_balance' => $closingBalance,
            ],
        ]);
    }


    public function Store(Request $request)
    {
        //return response()->json($request->all());

        foreach ($request->items as $item) {
            $note = [];
            if ($item['note']) {
                $note = Note::create([
                    'note' => $item['note'],
                ]);
            }
            AcTransaction::create([

                //'cash_book_id'          => null,
                'note_id'          => $note->id,
                'transaction_reference' => $request->journal_type,
                'transaction_for'       => 'party',
                'transaction_for_id'    => $item['party_id'],
                'transaction_event'     => 'journal',
                'transaction_date'      => $request->journal_date,
                'head_id'               => $item['head_id'],
                'transaction_amount_dr' => $item['dr'] ?? 0,
                'transaction_amount_cr' => $item['cr'] ?? 0,
                'created_by'            => Auth::id(),
                'updated_by'            => Auth::id(),
                'status'                => 1,
            ]);
        }

        return redirect()
            ->route('transactions.index')
            ->with('success', 'Journal Voucher created successfully.');

        //return redirect()->route.back()->with('success', 'Loan Payment deleted successfully.');
    }
}
