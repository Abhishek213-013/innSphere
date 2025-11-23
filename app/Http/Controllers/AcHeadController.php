<?php

namespace App\Http\Controllers;

use App\Models\AcHead;
use App\Models\AcCashBook;
use App\Models\AcBankBook;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Inertia\Inertia;
use Illuminate\Support\Carbon;

class AcHeadController extends Controller
{

    public function index()
    {
        $acHeads = AcHead::whereNull('parent_head_id')
            ->where('status', 1)
            ->with('children.children.transactions', 'transactions') // recursive
            ->get()
            ->map(function ($head) {
                return $this->addBalanceRecursive($head);
            });

        return Inertia::render('Account/AcHead', [
            'acHeads' => $acHeads,
        ]);
    }

    private function addBalanceRecursive($head)
    {
        $head->balance = $head->calculateBalance();

        if ($head->relationLoaded('children')) {
            $head->children = $head->children->map(function ($child) {
                return $this->addBalanceRecursive($child);
            });
        }

        return $head;
    }

    public function getBalanceAttribute()
    {
        $balance = $this->transactions()->sum('amount');
        return [
            'amount' => abs($balance),
            'type' => $balance < 0 ? 'Cr' : 'Dr'
        ];
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'parent_head_id' => 'nullable|integer',
            'accept_child' => 'required|boolean',
        ]);

        //if (!empty($validated['parent_head_id'])) {
        //    $parent = AcHead::findOrFail($validated['parent_head_id']);

        //    if ($parent->transactions()->exists()) {
        //        return redirect()->back()->with('error', 'Cannot add child to a head that has transactions.');
        //    }
        //}

        AcHead::create([
            'name' => $validated['name'],
            'parent_head_id' => $validated['parent_head_id'],
            'accept_child' => $validated['accept_child'],
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
            'status' => 1,
        ]);

        return redirect()->back()->with('success', 'Account head created successfully.');
    }

    public function update(Request $request, $id)
    {
        $accountHead = AcHead::findOrFail($id);

        if ($accountHead->predefined) {
            return redirect()->back()->with('error', 'Predefined heads cannot be edited.');
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'parent_head_id' => 'nullable|integer',
            'accept_child' => 'required|boolean'
        ]);

        if ($validated['parent_head_id']) {
            $newParent = AcHead::find($validated['parent_head_id']);
            if (!$newParent) {
                return redirect()->back()->with('error', 'Selected parent head does not exist.');
            }
            if ($newParent->predefined) {
                return redirect()->back()->with('error', 'Cannot assign parent to a predefined head.');
            }
            if ($newParent->transactions()->exists()) {
                return redirect()->back()->with('error', 'Cannot assign parent that has transactions.');
            }
        }

        $accountHead->update($validated);

        return redirect()->route('ac-heads.index')->with('success', 'Account head updated successfully.');
    }

    public function destroy($id)
    {
        $acHead = AcHead::findOrFail($id);

        if ($acHead->predefined) {
            return redirect()->back()->with('error', 'Predefined heads cannot be deleted.');
        }

        // Check if the ac_head has children
        if ($acHead->children()->count() > 0) {
            return redirect()->back()->with('error', 'Cannot delete account head with children.');
        }

        $acHead->update([
            'status' => 9, // Soft delete
            'updated_by' => Auth::id(),
        ]);

        return redirect()->back()->with('success', 'Account head deleted successfully.');
    }










    public function chart()
    {
        $heads = AcHead::with(['childrens', 'acTransactions'])
            ->whereNull('parent_head_id')
            ->get();

        $tree = $this->buildTree($heads);

        return Inertia::render('Account/AcChartOfAccount', [
            'tree' => $tree
        ]);
    }

    private function buildTree($heads)
    {
        return $heads->map(function ($head) {
            // own balance
            $ownBalance = $head->acTransactions->sum('transaction_amount_dr')
                - $head->acTransactions->sum('transaction_amount_cr');

            // build children recursively
            $children = $this->buildTree($head->childrens);

            // sum child balances
            $childBalance = $children->sum('balance');

            // final balance
            $finalBalance = $ownBalance == 0 ? $childBalance : $ownBalance + $childBalance;

            return [
                'id' => $head->id,
                'name' => $head->name,
                'balance' => $finalBalance,
                'children' => $children,
            ];
        });
    }

    public function trialBalanceSheet()
    {

        // Eager load transactions and children
        $heads = AcHead::with(['transactions'])
            ->where('status', 1)
            ->get();

        // Map heads with totals
        $headsWithTotals = $heads->map(function ($head) {
            $ownDr = $head->transactions->sum('transaction_amount_dr');
            $ownCr = $head->transactions->sum('transaction_amount_cr');

            $dif = $ownDr - $ownCr;

            return [
                'id' => $head->id,
                'name' => $head->name,
                'parent_head_id' => $head->parent_head_id,
                //'total_dr' => $ownDr,
                //'total_cr' => $ownCr,
                'total_dr' => $dif > 0 ? $dif : 0,
                'total_cr' => $dif < 0 ? abs($dif) : 0,
            ];
        });

        $grandTotal = [
            'total_dr' => $headsWithTotals->sum('total_dr'),
            'total_cr' => $headsWithTotals->sum('total_cr'),
        ];
        return Inertia::render('Account/TrialBalance', [
            'heads' => $headsWithTotals,
            'grandTotal' => $grandTotal
        ]);
    }

    public function trialBalanceSheet22()
    {
        // Fetch all heads with transactions (only their own, no children)
        $heads = AcHead::with('transactions')
            ->where('status', 1)
            ->get()
            ->map(function ($head) {
                return [
                    'id' => $head->id,
                    'name' => $head->name,
                    'total_dr' => $head->transactions->sum('transaction_amount_dr'),
                    'total_cr' => $head->transactions->sum('transaction_amount_cr'),
                ];
            });

        $grandTotal = [
            'total_dr' => $heads->sum('total_dr'),
            'total_cr' => $heads->sum('total_cr'),
        ];

        return inertia('Account/TrialBalance', [
            'heads' => $heads,
            'grandTotal' => $grandTotal,
        ]);
    }

    public function cashFlow(Request $request)
    {
        $start = $request->input('start_date');
        $end   = $request->input('end_date');

        $from = $start ? Carbon::parse($start)->startOfDay() : null;
        $to   = $end   ? Carbon::parse($end)->endOfDay()   : null;

        // Opening Balances
        $openingCash = 0;
        $openingBank = 0;

        if ($from) {
            $openingCash = AcCashBook::where('cash_transaction_date', '<', $from)
                ->selectRaw('COALESCE(SUM(cash_transaction_amount_in),0) - COALESCE(SUM(cash_transaction_amount_out),0) as opening_balance')
                ->value('opening_balance');

            $openingBank = AcBankBook::where('bank_transaction_date', '<', $from)
                ->selectRaw('COALESCE(SUM(bank_transaction_amount_in),0) - COALESCE(SUM(bank_transaction_amount_out),0) as opening_balance')
                ->value('opening_balance');
        }

        // ✅ CashBook IN
        $cashIn = AcCashBook::select(
            'cash_reference',
            DB::raw('SUM(cash_transaction_amount_in) as total_in')
        )
            ->when($from && $to, fn($q) => $q->whereBetween('cash_transaction_date', [$from, $to]))
            ->groupBy('cash_reference')
            ->get();

        // ✅ CashBook OUT
        $cashOut = AcCashBook::select(
            'cash_reference',
            DB::raw('SUM(cash_transaction_amount_out) as total_out')
        )
            ->when($from && $to, fn($q) => $q->whereBetween('cash_transaction_date', [$from, $to]))
            ->groupBy('cash_reference')
            ->get();

        // ✅ BankBook IN
        $bankIn = AcBankBook::select(
            'bank_reference',
            DB::raw('SUM(bank_transaction_amount_in) as total_in')
        )
            ->when($from && $to, fn($q) => $q->whereBetween('bank_transaction_date', [$from, $to]))
            ->groupBy('bank_reference')
            ->get();

        // ✅ BankBook OUT
        $bankOut = AcBankBook::select(
            'bank_reference',
            DB::raw('SUM(bank_transaction_amount_out) as total_out')
        )
            ->when($from && $to, fn($q) => $q->whereBetween('bank_transaction_date', [$from, $to]))
            ->groupBy('bank_reference')
            ->get();

        return Inertia::render('Account/CashFlow', [
            'cash_in'     => $cashIn,
            'cash_out'    => $cashOut,
            'bank_in'     => $bankIn,
            'bank_out'    => $bankOut,
            'openingCash' => $openingCash,
            'openingBank' => $openingBank,
            'filters'     => [
                'start_date' => $start,
                'end_date'   => $end,
            ],
        ]);
    }
}
