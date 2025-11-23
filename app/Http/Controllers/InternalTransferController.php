<?php

namespace App\Http\Controllers;

use App\Models\InternalTransfer;

use App\Models\AcBankAccount;
use App\Models\AcCashAccount;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\AcTransaction;
use App\Models\CompanySetup;
use App\Models\Party;
use App\Models\ExpenseVoucher;
use App\Models\ExpenseVoucherPayment;
use App\Models\SaleInvoice;

use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class InternalTransferController extends Controller
{
    public function index()
    {
        $transfers = InternalTransfer::with([
            'fromBankAccount',
            'fromCashAccount',
            'toBankAccount',
            'toCashAccount',
            'creator',
        ])
            ->orderByDesc('id')
            ->get()
            ->map(function ($transfer) {
                return [
                    'id' => $transfer->id,
                    'internal_trf_date' => $transfer->internal_trf_date,
                    'amount' => $transfer->amount,
                    'note' => $transfer->note,
                    'from_account' => [
                        'id' => $transfer->from_type === 'bank'
                            ? $transfer->fromBankAccount?->id
                            : ' ',
                        'title' => $transfer->from_type === 'bank'
                            ? $transfer->fromBankAccount?->bank_account_title
                            : 'Main Cash',
                    ],
                    'to_account' => [
                        'id' => $transfer->to_type === 'bank'
                            ? $transfer->toBankAccount?->id
                            : ' ',
                        'title' => $transfer->to_type === 'bank'
                            ? $transfer->toBankAccount?->bank_account_title
                            : 'Main Cash',
                    ],
                    'creator' => [
                        'id' => $transfer->creator?->id,
                        'name' => $transfer->creator?->name,
                    ],
                ];
            });

        // $cashAccounts = \App\Models\AcCashAccount::select(
        //     'ac_cash_accounts.id',
        //     DB::raw("ac_cash_accounts.cash_account_title as account_title"),
        //     DB::raw("NULL as account_number"),
        //     DB::raw("'cash' as account_type"),
        //     DB::raw("NULL as bank_name"),
        //     DB::raw("ac_bank_branches.bank_branch_name as branch_name"),
        //     DB::raw("COALESCE(SUM(ac_cash_books.cash_transaction_amount_in - ac_cash_books.cash_transaction_amount_out), 0) as total_balance")
        // )
        //     ->leftJoin('ac_bank_branches', 'ac_bank_branches.id', '=', 'ac_cash_accounts.branch_id')
        //     ->leftJoin('ac_cash_books', function ($join) {
        //         $join->on('ac_cash_accounts.id', '=', 'ac_cash_books.cash_ac_id')
        //             ->where('ac_cash_books.status', 1);
        //     })
        //     ->groupBy('ac_cash_accounts.id', 'ac_cash_accounts.cash_account_title', 'ac_bank_branches.bank_branch_name');

        // Get the total balance from the ac_cash_books table
        $cashBalance = \App\Models\AcCashBook::where('status', 1)
            ->sum(DB::raw('cash_transaction_amount_in - cash_transaction_amount_out'));

        // --- BANK ACCOUNTS with balance, bank name, branch name ---
        $bankAccounts = \App\Models\AcBankAccount::select(
            'ac_bank_accounts.id',
            DB::raw("ac_bank_accounts.bank_account_title as account_title"),
            DB::raw("ac_bank_accounts.bank_account_number as account_number"),
            DB::raw("'bank' as account_type"),
            DB::raw("ac_banks.bank_name as bank_name"),
            DB::raw("ac_bank_branches.bank_branch_name as branch_name"),
            DB::raw("COALESCE(SUM(ac_bank_books.bank_transaction_amount_in - ac_bank_books.bank_transaction_amount_out), 0) as total_balance")
        )
            ->leftJoin('ac_banks', 'ac_banks.id', '=', 'ac_bank_accounts.bank_id')
            ->leftJoin('ac_bank_branches', 'ac_bank_branches.id', '=', 'ac_bank_accounts.branch_id')
            ->leftJoin('ac_bank_books', function ($join) {
                $join->on('ac_bank_accounts.id', '=', 'ac_bank_books.bank_ac_id')
                    ->where('ac_bank_books.status', 1);
            })
            ->groupBy(
                'ac_bank_accounts.id',
                'ac_bank_accounts.bank_account_title',
                'ac_bank_accounts.bank_account_number',
                'ac_banks.bank_name',
                'ac_bank_branches.bank_branch_name'
            );

        // --- UNION BOTH ---
        $accounts = $bankAccounts->get();

        $accounts->push((object)[
            'id' => 0,
            'account_title' => 'Cash',
            'account_number' => null,
            'account_type' => 'cash',
            'bank_name' => null,
            'branch_name' => 'Head Office',
            'total_balance' => $cashBalance,
        ]);


        // --- RETURN TO INERTIA ---
        return Inertia::render('InternalTransfer/InternalTransfer', [
            'transfers' => $transfers,
            'accounts' => $accounts,
        ]);
    }

    // private function addBalanceRecursive($head)
    // {
    //     $head->balance = $head->calculateBalance();

    //     if ($head->relationLoaded('children')) {
    //         $head->children = $head->children->map(function ($child) {
    //             return $this->addBalanceRecursive($child);
    //         });
    //     }

    //     return $head;
    // }

    public function store(Request $request)
    {
        $data = $request->validate([
            'manual_voucher' => 'nullable|string|max:100',
            'manual_voucher_date' => 'nullable|date',
            'internal_trf_date' => 'nullable|date',
            'from_acc_id' => 'nullable|integer',
            'to_acc_id' => 'nullable|integer',
            'amount' => 'required|numeric|min:0',
            'note' => 'nullable|string',
        ]);

        $data['created_by'] = Auth::id();
        $data['from_type']  = $request->selectFromType;
        $data['to_type'] = $request->selectToType;

        //return response()->json($request->all());

        //DB::beginTransaction();

        //try {
        // --- 1. Handle Head IDs ---
        $fromAccount = $request->selectFromType == 'cash'
            ? null
            : AcBankAccount::find($data['from_acc_id']);

        $toAccount = $request->selectToType == 'cash'
            ? null
            : AcBankAccount::find($data['to_acc_id']);

        $bankHead = AcHead::where('name', 'Bank')->first();
        $cashHead = AcHead::where('name', 'Cash')->first();

        // // From Account Head
        // if (!$fromAccount->head_id) {
        //     $head = AcHead::create([
        //         'name'           => $request->selectFromType == 'cash' ? $fromAccount->account_title :  $fromAccount->bank_account_title,
        //         'parent_head_id' => $request->selectFromType == 'cash' ? $cashHead?->id : $bankHead?->id,
        //         'root_head_id'   => AcHead::where('name', 'Asset')->value('id'),
        //         'is_group'       => 0,
        //         'created_by'     => Auth::id(),
        //         'status'         => 1,
        //         'predefined'     => 1,
        //     ]);
        //     $fromHeadId = $head->id;
        //     $fromAccount->head_id = $fromHeadId;
        //     $fromAccount->save();
        // } else {
        //     $fromHeadId = $fromAccount->head_id;
        // }

        // // To Account Head
        // if (!$toAccount->head_id) {
        //     $head = AcHead::create([
        //         'name'           => $request->selectToType == 'cash' ?  $toAccount->account_title :  $toAccount->bank_account_title,
        //         'parent_head_id' => $request->selectToType == 'cash' ? $cashHead?->id : $bankHead?->id,
        //         'root_head_id'   => AcHead::where('name', 'Asset')->value('id'),
        //         'is_group'       => 0,
        //         'created_by'     => Auth::id(),
        //         'status'         => 1,
        //         'predefined'     => 1,
        //     ]);
        //     $toHeadId = $head->id;
        //     $toAccount->head_id = $toHeadId;
        //     $toAccount->save();
        // } else {
        //     $toHeadId = $toAccount->head_id;
        // }

        // --- 2. Create Internal Transfer ---
        $transfer = InternalTransfer::create($data);

        $transferDate = $data['internal_trf_date'] ?? now();
        $amount = $data['amount'];

        // --- 3. BankBook / CashBook entries ---
        // FROM ACCOUNT
        if ($request->selectFromType == 'bank') {
            AcBankBook::create([
                'bank_ac_id' => $fromAccount->id,
                'bank_reference' => 'internal_transfer',
                'bank_reference_id' => $transfer->id,
                'bank_transaction_event' => 'internal_transfer',
                'bank_transaction_event_id' => $transfer->id,
                'bank_transaction_date' => $transferDate,
                'bank_transaction_type' => 'bank',
                'bank_transaction_amount_out' => $amount,
                'note_id' => null,
                'created_by' => Auth::id(),
                'status' => 1,
            ]);

            AcTransaction::create([
                'transaction_reference' => 'internal_transfer',
                'transaction_reference_id' => $transfer->id,
                'transaction_for' => null,
                'transaction_for_id' => null,
                'transaction_event' => 'internal_transfer',
                'transaction_date' => $transferDate,
                'head_id' => $bankHead->id,
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $amount,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);
        } else {
            AcCashBook::create([
                // 'cash_ac_id' => $fromAccount->id,
                'cash_reference' => 'internal_transfer',
                'cash_reference_id' => $transfer->id,
                'cash_transaction_event' => 'internal_transfer',
                'cash_transaction_event_id' => $transfer->id,
                'cash_transaction_date' => $transferDate,
                'cash_transaction_amount_out' => $amount,
                'note_id' => null,
                'created_by' => Auth::id(),
                'status' => 1,
            ]);

            AcTransaction::create([
                'transaction_reference' => 'internal_transfer',
                'transaction_reference_id' => $transfer->id,
                'transaction_for' => null,
                'transaction_for_id' => null,
                'transaction_event' => 'internal_transfer',
                'transaction_date' => $transferDate,
                'head_id' => $cashHead->id,
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $amount,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);
        }

        // TO ACCOUNT
        if ($request->selectToType == 'bank') {
            AcBankBook::create([
                'bank_ac_id' => $toAccount->id,
                'bank_reference' => 'internal_transfer',
                'bank_reference_id' => $transfer->id,
                'bank_transaction_event' => 'internal_transfer',
                'bank_transaction_event_id' => $transfer->id,
                'bank_transaction_date' => $transferDate,
                'bank_transaction_type' => 'out',
                'bank_transaction_amount_in' => $amount,
                'bank_transaction_amount_out' => 0,
                'note_id' => null,
                'created_by' => Auth::id(),
                'status' => 1,
            ]);

            AcTransaction::create([
                'transaction_reference' => 'internal_transfer',
                'transaction_reference_id' => $transfer->id,
                'transaction_for' => null,
                'transaction_for_id' => null,
                'transaction_event' => 'internal_transfer',
                'transaction_date' => $transferDate,
                'head_id' => $bankHead->id,
                'transaction_amount_cr' => 0,
                'transaction_amount_dr' => $amount,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);
        } else {
            AcCashBook::create([
                // 'cash_ac_id' => $toAccount->id,
                'cash_reference' => 'internal_transfer',
                'cash_reference_id' => $transfer->id,
                'cash_transaction_event' => 'internal_transfer',
                'cash_transaction_event_id' => $transfer->id,
                'cash_transaction_date' => $transferDate,
                'cash_transaction_amount_in' => $amount,
                'note_id' => null,
                'created_by' => Auth::id(),
                'status' => 1,
            ]);

            AcTransaction::create([
                'transaction_reference' => 'internal_transfer',
                'transaction_reference_id' => $transfer->id,
                'transaction_for' => null,
                'transaction_for_id' => null,
                'transaction_event' => 'internal_transfer',
                'transaction_date' => $transferDate,
                'head_id' => $cashHead->id,
                'transaction_amount_cr' => 0,
                'transaction_amount_dr' => $amount,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);
        }

        // // --- 4. Transaction entries ---
        // // FROM ACCOUNT (Credit)
        // AcTransaction::create([
        //     'transaction_reference' => 'internal_transfer',
        //     'transaction_reference_id' => $transfer->id,
        //     'transaction_for' => null,
        //     'transaction_for_id' => null,
        //     'transaction_event' => 'internal_transfer',
        //     'transaction_date' => $transferDate,
        //     'head_id' => $fromHeadId,
        //     'transaction_amount_cr' => $amount,
        //     'transaction_amount_dr' => 0,
        //     'created_by' => Auth::id(),
        //     'updated_by' => Auth::id(),
        //     'status' => 1,
        // ]);

        // // TO ACCOUNT (Debit)
        // AcTransaction::create([
        //     'transaction_reference' => 'internal_transfer',
        //     'transaction_reference_id' => $transfer->id,
        //     'transaction_for' => null,
        //     'transaction_for_id' => null,
        //     'transaction_event' => 'internal_transfer',
        //     'transaction_date' => $transferDate,
        //     'head_id' => $toHeadId,
        //     'transaction_amount_dr' => $amount,
        //     'transaction_amount_cr' => 0,
        //     'created_by' => Auth::id(),
        //     'updated_by' => Auth::id(),
        //     'status' => 1,
        // ]);

        return redirect()->route('internal-transfers.index')
            ->with('success', 'Internal transfer created successfully.');
    }

    public function show($id)
    {
        $transfer = InternalTransfer::with([
            'fromBankAccount:id,bank_account_title',
            'fromCashAccount:id,cash_account_title',
            'toBankAccount:id,bank_account_title',
            'toCashAccount:id,cash_account_title',
            'creator:id,name',
        ])->findOrFail($id);

        $loggedInUser = Auth::user();

        return Inertia::render('InternalTransfer/InternalTransferView', [
            'internalTransfer' => $transfer,
            'loggedInUser' => $loggedInUser,
        ]);
    }

    public function destroy($id)
    {
        DB::transaction(function () use ($id) {
            // 1️⃣ Find the transfer first
            $internalTransfer = InternalTransfer::findOrFail($id);

            // 2️⃣ Delete related BankBook entries
            AcBankBook::where('bank_reference', 'internal_transfer')
                ->where('bank_reference_id', $id)
                ->get();

            //dd();

            // 3️⃣ Delete related CashBook entries
            AcCashBook::where('cash_reference', 'internal_transfer')
                ->where('cash_reference_id', $id)
                ->delete();

            // 4️⃣ Delete related Transactions
            AcTransaction::where('transaction_reference', 'internal_transfer')
                ->where('transaction_reference_id', $id)
                ->delete();

            // 5️⃣ Finally, delete the Internal Transfer
            $internalTransfer->delete();
        });

        return redirect()->route('internal-transfers.index')
            ->with('success', 'Internal transfer deleted successfully.');
    }
}
