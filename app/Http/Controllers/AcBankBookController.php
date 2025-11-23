<?php

namespace App\Http\Controllers;

use App\Models\AcBankBook;
use App\Models\Branch;
use App\Models\AcBankAccount;
use App\Models\Party;
use Illuminate\Http\Request;
use Inertia\Inertia;

class AcBankBookController extends Controller
{
    public function index(Request $request)
    {

        $startDate = $request->input('date_from') ?? now()->subDays(30)->toDateString();
        $endDate = $request->input('date_to') ?? now()->addDays(1)->toDateString();
        // Main query with filters
        $query = AcBankBook::with(['branch', 'bankAccount', 'party'])
            ->when($request->branch_id, fn($q) => $q->where('branch_id', $request->branch_id))
            ->when($request->bank_ac_id, fn($q) => $q->where('bank_ac_id', $request->bank_ac_id))
            ->when($request->bank_transaction_for_id, fn($q) => $q->where('bank_transaction_for_id', $request->bank_transaction_for_id))
            ->when($request->bank_transaction_type, fn($q) => $q->where('bank_transaction_type', $request->bank_transaction_type))
            ->whereBetween('bank_transaction_date', [
                $startDate . ' 00:00:00',
                $endDate . ' 23:59:59',
            ])
            ->orderBy('bank_transaction_date')
            ->orderBy('id') // ensure chronological order
            ->get();

        // Step 1: Calculate opening balance before start date
        $openingQuery = AcBankBook::query()
            ->where('bank_transaction_date', '<', $startDate . ' 00:00:00')
            ->when($request->branch_id, fn($q) => $q->where('branch_id', $request->branch_id))
            ->when($request->bank_ac_id, fn($q) => $q->where('bank_ac_id', $request->bank_ac_id));

        $totalIn = (clone $openingQuery)->sum('bank_transaction_amount_in');
        $totalOut = (clone $openingQuery)->sum('bank_transaction_amount_out');
        $openingBalance = $totalIn - $totalOut;

        // Step 2: Apply running opening balance
        $runningBalance = $openingBalance;

        $query->transform(function ($record) use (&$runningBalance) {
            $record->opening_balance = $runningBalance;
            $runningBalance += ($record->bank_transaction_amount_in ?? 0) - ($record->bank_transaction_amount_out ?? 0);
            return $record;
        });

        // Fetch related models for filters dropdowns
        $branches = Branch::select('id', 'branch_name')->get();
        $bankAccounts = AcBankAccount::select('id', 'bank_account_title')->get();
        $parties = Party::select('id', 'party_name')->get();

        return Inertia::render('Account/AcBankBook', [
            'data' => $query,
            'filters' => $request->only(['branch_id', 'bank_ac_id', 'bank_transaction_for_id', 'bank_transaction_type', 'date_from', 'date_to']),
            'branches' => $branches,
            'bankAccounts' => $bankAccounts,
            'parties' => $parties,
        ]);
    }

    //public function index(Request $request)
    //{
    //    // Query with filters
    //    $query = AcBankBook::with(['branch', 'bankAccount', 'party'])
    //        ->when($request->branch_id, fn($q) => $q->where('id', $request->branch_id))
    //        ->when($request->bank_ac_id, fn($q) => $q->where('id', $request->bank_ac_id))
    //        ->when($request->bank_transaction_for_id, fn($q) => $q->where('id', $request->bank_transaction_for_id))
    //        ->when($request->bank_transaction_type, fn($q) => $q->where('bank_transaction_type', $request->bank_transaction_type));

    //    $data = $query->get();

    //    // Fetch related models for filters dropdown
    //    $branches = Branch::select('id', 'branch_name')->get();
    //    $bankAccounts = AcBankAccount::select('id', 'bank_account_title')->get();
    //    $parties = Party::select('id', 'party_name')->get();

    //    return Inertia::render('Account/AcBankBook', [
    //        'data' => $data,
    //        'filters' => $request->only(['branch_id', 'bank_ac_id', 'bank_transaction_for_id', 'bank_transaction_type']),
    //        'branches' => $branches,
    //        'bankAccounts' => $bankAccounts,
    //        'parties' => $parties,
    //    ]);
    //}
}
