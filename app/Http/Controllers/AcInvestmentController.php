<?php

namespace App\Http\Controllers;


use App\Models\AcInvestment;
use App\Models\Party;
use App\Models\PurchaseInvoice;
use App\Models\PurchaseInvoicePayment;
use App\Models\Branch;
use App\Models\PartyType;
use App\Models\Note;
use App\Models\Store;
use App\Models\PurchaseInvoiceItem;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\User;
use App\Models\AcTransaction;
use App\Models\AcBankAccount;
use App\Models\AcHead;
use App\Models\Product;
use App\Models\CompanySetup;
use App\Models\StoreLog;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Redirect;
use Illuminate\Support\Facades\DB;


class AcInvestmentController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $investments = AcInvestment::with(['party'])
            ->latest()
            ->get();
        $parties = Party::whereHas('partyType', function ($query) {
            $query->whereRaw('LOWER(party_type_title) = ?', ['investor']);
        })->get();
        $users = User::select('id', 'name')->get();
        $bankAccount = AcBankAccount::where('bank_account_type', '!=', '6')->select('id', 'bank_account_title')->get();

        return Inertia::render('Investment/AcInvestment', [
            'investments' => $investments,
            'parties' => $parties,
            'users' => $users,
            'bankAccount' => $bankAccount,

        ]);
    }


    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //return response()->json($request->all());
        DB::beginTransaction();
        try {

            $cashAmount = $request->cash['amount'] ?? 0;
            $mfsAmounts = [
                'bkash' => $request->mfs['bkash']['amount'] ?? 0,
                'nagad' => $request->mfs['nagad']['amount'] ?? 0,
                'rocket' => $request->mfs['rocket']['amount'] ?? 0,
                'tap' => $request->mfs['tap']['amount'] ?? 0,
            ];
            $bankAmounts = [
                'transfer' => $request->bank['transfer']['amount'] ?? 0,
                'cheque' => $request->bank['cheque']['amount'] ?? 0,
            ];
            $paidAmount = $cashAmount + array_sum($mfsAmounts) + array_sum($bankAmounts);

            $validator = Validator::make($request->all(), [
                'party_id' => 'required',
                'invest_date' => 'required|date',
                'invest_amount' => 'required|numeric|min:0',
            ]);

            if ($validator->fails()) {
                return Redirect::back()->withErrors($validator)->withInput();
            }


            $investment = new AcInvestment();
            $investment->party_id = $request->party_id;
            $investment->invest_date = $request->invest_date;
            $investment->invest_amount = $request->invest_amount;
            //$investment->invest_note = $request->invest_note;
            $investment->created_by = Auth::id();
            $investment->updated_by = Auth::id();
            $investment->status = 1;
            $investment->save();

            // 4. Save Cash Payment (AcCashBook)
            if ($cashAmount > 0) {
                $cashBook = AcCashBook::create([
                    'branch_id' => $request->branch_id,
                    'cash_reference' => 'investment',
                    'cash_reference_id' => $investment->id,
                    'cash_transaction_for' => 'Investor',
                    'cash_transaction_for_id' => $request->party_id,
                    'cash_transaction_date' => $request->invest_date,
                    'cash_transaction_amount_in' => $cashAmount,
                    'cash_transaction_amount_out' => 0,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 1,
                ]);
                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'cash_book_id' => $cashBook->id,
                    'transaction_reference' => 'investment',
                    'transaction_reference_id' => $investment->id,
                    'transaction_for' => 'Investor',
                    'transaction_for_id' => $request->party_id,
                    'transaction_date' => $request->invest_date,
                    'head_id' => AcHead::where('name', 'Cash')->value('id'),
                    'transaction_amount_dr' => $cashAmount,
                    'transaction_amount_cr' => 0,
                    'note_id' => $request->note_id,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                ]);
            }
            // Step 5: Save MFS Payments (AcBankBook)
            foreach ($mfsAmounts as $type => $amount) {
                if ($amount > 0 && !empty($request->mfs[$type]['transaction_number'])) {
                    $mfsBook = AcBankBook::create([
                        'branch_id' => $request->branch_id,
                        'bank_ac_id' => $request->mfs[$type]['receiver_account_id'],
                        'bank_reference' => 'investment',
                        'bank_reference_id' => $investment->id,
                        'bank_transaction_for' => 'Investor',
                        'bank_transaction_for_id' => $request->party_id,
                        'bank_transaction_date' => $request->invest_date,
                        'bank_transaction_type' => 'mfs',
                        'client_bank_name' => strtoupper($type),
                        'bank_transaction_number' => $request->mfs[$type]['transaction_number'],
                        'bank_transaction_amount_in' => $amount,
                        'bank_transaction_amount_out' => 0,
                        'note_id' => $request->note_id,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                        'status' => 1,
                    ]);

                    AcTransaction::create([
                        'branch_id' => $request->branch_id,
                        'bank_book_id' => $mfsBook->id,
                        'transaction_reference' => 'investment',
                        'transaction_reference_id' => $investment->id,
                        'transaction_for' => 'Investor',
                        'transaction_for_id' => $request->party_id,
                        'transaction_date' => $request->invest_date,
                        'head_id' => AcHead::where('name', 'MFS')->value('id'),
                        'transaction_amount_dr' => $amount,
                        'transaction_amount_cr' => 0,
                        'note_id' => $request->note_id,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                    ]);
                }
            }

            // Step 6: Save Bank Payment (AcBankBook)
            foreach ($bankAmounts as $method => $amount) {
                if ($amount > 0) {
                    $bankBookData = [
                        'branch_id' => $request->branch_id,
                        'bank_ac_id' => $request->bank[$method]['receiver_account_id'],
                        'bank_reference' => 'investment',
                        'bank_reference_id' => $investment->id,
                        'bank_transaction_for' => 'Investor',
                        'bank_transaction_for_id' => $request->party_id,
                        'bank_transaction_date' => $request->invest_date,
                        'bank_transaction_type' => $method,
                        'bank_transaction_number' => $request->bank[$method]['transaction_number'] ?? null,
                        'bank_transaction_amount_in' => $amount,
                        'bank_transaction_amount_out' => 0,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                        'status' => 1,
                    ];

                    if ($method == 'cheque') {
                        $bankBookData['client_bank_name'] = $request->bank['cheque']['client_bank_name'] ?? null;
                        $bankBookData['client_bank_account'] = $request->bank['cheque']['client_bank_account'] ?? null;
                        $bankBookData['client_cheque_no'] = $request->bank['cheque']['cheque_number'] ?? null;
                        $bankBookData['client_cheque_date'] = $request->invest_date;
                    }

                    $bankBook = AcBankBook::create($bankBookData);

                    AcTransaction::create([
                        'branch_id' => $request->branch_id,
                        'bank_book_id' => $bankBook->id,
                        'transaction_reference' => 'investment',
                        'transaction_reference_id' => $investment->id,
                        'transaction_for' => 'Investor',
                        'transaction_for_id' => $request->party_id,
                        'transaction_date' => $request->invest_date,
                        'head_id' => AcHead::where('name', 'Bank')->value('id'),
                        'transaction_amount_dr' => $amount,
                        'transaction_amount_cr' => 0,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                    ]);
                }
            }


            // Main credit entry
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'investment',
                'transaction_reference_id' => $investment->id,
                'transaction_for' => 'investor',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->invest_date,
                'head_id' => AcHead::where('name', 'Owner-Equity')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' =>  $request->invest_amount,
                'note_id' => null,
            ]);


            DB::commit();
            return redirect()->route('investments.index')->with('success', 'Income voucher created successfully.');
        } catch (\Exception $e) {
            DB::rollBack();
            return redirect()->back()->withErrors(['error' => 'Failed to create income voucher: ' . $e->getMessage()]);
        }

        //return Redirect::route('investments.index')->with('success', 'Investment created successfully.');
    }

    /**
     * Display the specified resource.
     */
    public function show($id)
    {
        $investment = AcInvestment::with(['party', 'createBy', 'updateBy'])
            ->findOrFail($id);

        $loggedInUser = Auth::user();
        $companyName = CompanySetup::select('company_name')->get();

        return Inertia::render('Investment/AcInvestmentView', [
            'investment' => $investment,
            'loggedInUser' => $loggedInUser,
            'companyName' => $companyName
        ]);
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit($id)
    {
        $investment = AcInvestment::findOrFail($id);
        $parties = Party::select('party_id', 'name')->get();
        $users = User::select('user_id', 'name')->get();

        return Inertia::render('Investments/Edit', [
            'investment' => $investment,
            'parties' => $parties,
            'users' => $users,
        ]);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'party_id' => 'required|exists:partys,party_id',
            'invest_date' => 'required|date',
            'invest_amount' => 'required|numeric|min:0',
            'invest_note' => 'nullable|string|max:512',
            'status' => 'required|in:0,1,9',
        ]);

        if ($validator->fails()) {
            return Redirect::back()->withErrors($validator)->withInput();
        }

        $investment = AcInvestment::findOrFail($id);
        $investment->party_id = $request->party_id;
        $investment->invest_date = $request->invest_date;
        $investment->invest_amount = $request->invest_amount;
        $investment->invest_note = $request->invest_note;
        $investment->updated_by = Auth::id();
        $investment->status = $request->status;
        $investment->save();

        return Redirect::route('investments.index')->with('success', 'Investment updated successfully.');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy($id)
    {
        $investment = AcInvestment::findOrFail($id);
        $investment->status = 9; // soft delete
        $investment->updated_by = Auth::id();
        $investment->save();

        return Redirect::route('investments.index')->with('success', 'Investment marked as deleted.');
    }
}
