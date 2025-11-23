<?php

namespace App\Http\Controllers;

use App\Models\AcCashBook;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class AcCashBookController extends Controller
{
    public function index(Request $request)
    {
        $query = AcCashBook::query();

        $startDate = $request->input('date_from') ?? now()->subDays(30)->toDateString();
        $endDate = $request->input('date_to') ?? now()->addDays(1)->toDateString(); // allow future entries
        $query->whereBetween('cash_transaction_date', [
            $startDate . ' 00:00:00',
            $endDate . ' 23:59:59',
        ]);

        $acCashBook = $query->with(['branch'])
            ->orderBy('cash_transaction_date')
            ->orderBy('id') // ensure consistent order
            ->get();

        // Step 1: Calculate opening balance before the start date
        $openingQuery = AcCashBook::query()
            ->where('cash_transaction_date', '<', $startDate . ' 00:00:00');

        if ($request->filled('branch_id')) {
            $openingQuery->where('branch_id', $request->branch_id);
        }

        if ($request->filled('cash_ac_id')) {
            $openingQuery->where('cash_ac_id', $request->cash_ac_id);
        }

        // Sum of in - out before the start date
        $totalIn = (clone $openingQuery)->sum('cash_transaction_amount_in');
        $totalOut = (clone $openingQuery)->sum('cash_transaction_amount_out');
        $openingBalance = $totalIn - $totalOut;

        // Step 2: Calculate and assign running opening balance for each record
        $runningBalance = $openingBalance;

        $acCashBook->transform(function ($record) use (&$runningBalance) {
            $record->opening_balance = $runningBalance;
            $runningBalance += ($record->cash_transaction_amount_in - $record->cash_transaction_amount_out);
            return $record;
        });

        return Inertia::render('Account/AcCashBook', [
            'acCashBook' => $acCashBook,
            'openingBalance' => $openingBalance,
            'filters' => $request->all(),
        ]);
    }
}
