<?php

namespace App\Http\Controllers;

use App\Models\AcBankAccount;
use App\Models\IncomeVoucher;
use App\Models\IncomeVoucherPayment;
use App\Models\AcCashBook;
use App\Models\AcBankBook;
use App\Models\AcTransaction;
use App\Models\AcHead;
use App\Models\CompanySetup;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use Inertia\Inertia;

class IncomeVoucherPaymentController extends Controller
{
    public function index(Request $request)
    {
        $incomeVouchers = IncomeVoucher::with('payments')
            ->withSum('payments', 'inc_vou_pay_amount')
            ->get();

        $incomVoucherPayment = IncomeVoucherPayment::with(['party'])->get();

        $bankAccount = AcBankAccount::where('bank_account_type', '!=', '6')->select('id', 'bank_account_title')->get();
        return Inertia::render('Income/IncomeVoucherPayment', [
            'bankAccount' => $bankAccount,
            'incomeVouchers' => $incomeVouchers,
            'incomVoucherPayment' => $incomVoucherPayment
        ]);
    }

    public function stores(Request $request)
    {
        return response()->json($request->all());
        // Validate the request data based on the reactive form
        $validated = $request->validate([
            'income_invoice_id' => 'required',
            'collection_amount' => 'required|numeric|min:0',
            'collection_date' => 'required|date',
        ]);

        // Fetch the IncomeVoucher to get party_id and inc_voucerh_amount
        $incomeVoucher = IncomeVoucher::findOrFail($validated['income_invoice_id']);
        $partyId = $incomeVoucher->party_id;
        $totalVoucherAmount = $incomeVoucher->inc_voucerh_amount;

        // Calculate total paid amount for this payment
        $totalPaid = 0;
        if ($request->isCash) {
            $totalPaid += $request->cash['amount'] ?? 0;
        }
        if ($request->isMfs) {
            $totalPaid += $request->mfs['amount'] ?? 0;
        }
        if ($request->isBank) {
            $totalPaid += $request->bank['amount'] ?? 0;
        }

        // Verify that collection_amount matches the sum of payment amounts
        if ($validated['collection_amount'] != $totalPaid) {
            return redirect()->back()->withErrors(['collection_amount' => 'Collection amount must equal the sum of cash, MFS, and bank amounts.']);
        }

        // Create IncomeVoucherPayment record
        $incomeVoucherPayment = IncomeVoucherPayment::create([
            'party_id' => $partyId,
            'inc_vou_id' => $validated['income_invoice_id'],
            'inc_vou_pay_date' => $validated['collection_date'],
            'inc_vou_pay_amount' => $validated['collection_amount'],
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
            'status' => 1,
        ]);

        // Save Cash Payment (AcCashBook and AcTransaction)
        if ($request->isCash && !empty($request->cash['amount']) && !empty($request->cash['date'])) {
            $cashBook = new AcCashBook();
            $cashBook->branch_id = $request->branch_id ?? null;
            $cashBook->cash_reference = 'income_voucher_payment';
            $cashBook->cash_reference_id = $incomeVoucherPayment->id;
            $cashBook->cash_transaction_for = 'party';
            $cashBook->cash_transaction_for_id = $partyId;
            $cashBook->cash_transaction_event = null;
            $cashBook->cash_transaction_event_id = null;
            $cashBook->cash_transaction_date = $request->cash['date'];
            $cashBook->cash_transaction_amount_in = $request->cash['amount'];
            $cashBook->cash_transaction_amount_out = 0;
            $cashBook->note_id = null;
            $cashBook->created_by = Auth::id();
            $cashBook->updated_by = Auth::id();
            $cashBook->status = 1;
            $cashBook->save();

            // Create AcTransaction for cash payment
            AcTransaction::create([
                'branch_id' => $request->branch_id ?? null,
                'cash_book_id' => $cashBook->id,
                'transaction_reference' => 'income_voucher_payment',
                'transaction_reference_id' => $incomeVoucherPayment->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $partyId,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->cash['date'],
                'head_id' => AcHead::where('name', 'Cash')->value('id'),
                'transaction_amount_dr' => $request->cash['amount'],
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);
        }

        // Save MFS Payment (AcBankBook and AcTransaction)
        if ($request->isMfs && !empty($request->mfs['type']) && !empty($request->mfs['amount'])) {
            $mfsBook = new AcBankBook();
            $mfsBook->branch_id = $request->branch_id ?? null;
            $mfsBook->bank_ac_id = $request->mfs['receiver_account_id'];
            $mfsBook->bank_reference = 'income_voucher_payment';
            $mfsBook->bank_reference_id = $incomeVoucherPayment->id;
            $mfsBook->bank_transaction_for = 'party';
            $mfsBook->bank_transaction_for_id = $partyId;
            $mfsBook->bank_transaction_event = null;
            $mfsBook->bank_transaction_event_id = null;
            $mfsBook->bank_transaction_date = $request->mfs['date'];
            $mfsBook->bank_transaction_type = 'mfs';
            $mfsBook->client_bank_name = $request->mfs['type'];
            $mfsBook->client_bank_account = $request->mfs['client_number'];
            $mfsBook->client_cheque_no = null;
            $mfsBook->client_cheque_date = null;
            $mfsBook->bank_cheque_action = null;
            $mfsBook->bank_cheque_action_date = null;
            $mfsBook->bank_transaction_number = $request->mfs['transaction_number'];
            $mfsBook->bank_transaction_amount_in = $request->mfs['amount'];
            $mfsBook->bank_transaction_amount_out = 0;
            $mfsBook->note_id = null;
            $mfsBook->created_by = Auth::id();
            $mfsBook->updated_by = Auth::id();
            $mfsBook->status = 1;
            $mfsBook->save();

            // Create AcTransaction for MFS payment
            AcTransaction::create([
                'branch_id' => $request->branch_id ?? null,
                'bank_book_id' => $mfsBook->id,
                'transaction_reference' => 'income_voucher_payment',
                'transaction_reference_id' => $incomeVoucherPayment->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $partyId,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->mfs['date'],
                'head_id' => AcHead::where('name', 'MFS')->value('id'),
                'transaction_amount_dr' => $request->mfs['amount'],
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);
        }


        if ($request->isBank && !empty($request->bank['method']) && !empty($request->bank['amount'])) {
            $bankBook = new AcBankBook();
            $bankBook->branch_id = $request->branch_id ?? null;
            $bankBook->bank_ac_id = $request->bank['receiver_account_id'];
            $bankBook->bank_reference = 'income_voucher_payment';
            $bankBook->bank_reference_id = $incomeVoucherPayment->id;
            $bankBook->bank_transaction_for = 'party';
            $bankBook->bank_transaction_for_id = $partyId;
            $bankBook->bank_transaction_event = null;
            $bankBook->bank_transaction_event_id = null;
            $bankBook->bank_transaction_date = $request->bank['method'] == 'cheque' ? null : $request->bank['date'];
            $bankBook->bank_transaction_type = $request->bank['method'];
            $bankBook->client_bank_name = $request->bank['client_bank_name'];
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

            // Create AcTransaction for bank payment
            AcTransaction::create([
                'branch_id' => $request->branch_id ?? null,
                'bank_book_id' => $bankBook->id,
                'transaction_reference' => 'income_voucher_payment',
                'transaction_reference_id' => $incomeVoucherPayment->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $partyId,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->bank['date'],
                'head_id' => AcHead::where('name', 'Bank')->value('id'),
                'transaction_amount_dr' => $request->bank['amount'],
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);
        }



        AcTransaction::create([
            'branch_id' => $request->branch_id ?? null,
            'transaction_reference' => 'income_voucher_payment',
            'transaction_reference_id' => $incomeVoucherPayment->id,
            'transaction_for' => 'party',
            'transaction_for_id' => $partyId,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->collection_date,
            'head_id' => AcHead::where('name', 'Customer-Receivable')->value('id'),
            'transaction_amount_dr' =>  0,
            'transaction_amount_cr' => $totalPaid,
            'note_id' => null,
        ]);

        return redirect()->route('income-collection.index')->with('success', 'Income voucher payment created successfully.');
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

        // Start a transaction
        DB::beginTransaction();
        try {
            $validated = $request->validate([
                'income_invoice_id' => 'required',
                'collection_amount' => 'required|numeric|min:0',
                'collection_date' => 'required|date',
            ]);

            // Fetch the IncomeVoucher to get party_id and inc_voucerh_amount
            $incomeVoucher = IncomeVoucher::findOrFail($validated['income_invoice_id']);
            $partyId = $incomeVoucher->party_id;

            // Calculate total paid amount for this payment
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

            // Create IncomeVoucherPayment record
            $incomeVoucherPayment = IncomeVoucherPayment::create([
                'party_id' => $partyId,
                'inc_vou_id' => $validated['income_invoice_id'],
                'inc_vou_pay_date' => $validated['collection_date'],
                'inc_vou_pay_amount' => $paidAmount,
                'inc_vou_pay_note' => $request->note,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);

            // Save Cash Payment (AcCashBook and AcTransaction)
            if ($request->isCash && !empty($request->cash['amount']) && !empty($request->cash['date'])) {
                $cashBook = new AcCashBook();
                $cashBook->branch_id = $request->branch_id ?? null;
                $cashBook->cash_reference = 'income_voucher_payment';
                $cashBook->cash_reference_id = $incomeVoucherPayment->id;
                $cashBook->cash_transaction_for = 'party';
                $cashBook->cash_transaction_for_id = $partyId;
                $cashBook->cash_transaction_event = null;
                $cashBook->cash_transaction_event_id = null;
                $cashBook->cash_transaction_date = $request->collection_date;
                $cashBook->cash_transaction_amount_in = $request->cash['amount'];
                $cashBook->cash_transaction_amount_out = 0;
                $cashBook->note_id = null;
                $cashBook->created_by = Auth::id();
                $cashBook->updated_by = Auth::id();
                $cashBook->status = 1;
                $cashBook->save();

                // Create AcTransaction for cash payment
                AcTransaction::create([
                    'branch_id' => $request->branch_id ?? null,
                    'cash_book_id' => $cashBook->id,
                    'transaction_reference' => 'income_voucher_payment',
                    'transaction_reference_id' => $incomeVoucherPayment->id,
                    'transaction_for' => 'party',
                    'transaction_for_id' => $partyId,
                    'transaction_event' => null,
                    'transaction_event_id' => null,
                    'transaction_date' => $request->cash['date'],
                    'head_id' => AcHead::where('name', 'Cash')->value('id'),
                    'transaction_amount_dr' => $request->cash['amount'],
                    'transaction_amount_cr' => 0,
                    'note_id' => null,
                ]);
            }
            if ($cashAmount > 0) {
                $cashBook = AcCashBook::create([
                    'branch_id' => $request->branch_id,
                    'cash_reference' => 'income_voucher_payment',
                    'cash_reference_id' => $incomeVoucherPayment->id,
                    'cash_transaction_for' => 'Party',
                    'cash_transaction_for_id' => $partyId,
                    'cash_transaction_date' => $request->collection_date,
                    'cash_transaction_amount_in' => $cashAmount,
                    'cash_transaction_amount_out' => 0,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 1,
                ]);
                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'cash_book_id' => $cashBook->id,
                    'transaction_reference' => 'income_voucher_payment',
                    'transaction_reference_id' => $incomeVoucherPayment->id,
                    'transaction_for' => 'Party',
                    'transaction_for_id' => $partyId,
                    'transaction_date' => $request->collection_date,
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
                        'bank_reference' => 'income_voucher_payment',
                        'bank_reference_id' => $incomeVoucherPayment->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $request->party_id,
                        'bank_transaction_date' => $request->collection_date,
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
                        'transaction_reference' => 'income_voucher_payment',
                        'transaction_reference_id' => $incomeVoucherPayment->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $request->party_id,
                        'transaction_date' => $request->collection_date,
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
                        'bank_reference' => 'income_voucher_payment',
                        'bank_reference_id' => $incomeVoucherPayment->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $request->party_id,
                        'bank_transaction_date' => $request->collection_date,
                        'bank_transaction_type' => $method,
                        'bank_transaction_number' => $request->bank[$method]['transaction_number'] ?? null,
                        'bank_transaction_amount_in' => $amount,
                        'bank_transaction_amount_out' => 0,
                        'note_id' => $request->note_id,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                        'status' => 1,
                    ];

                    if ($method == 'cheque') {
                        $bankBookData['client_bank_name'] = $request->bank['cheque']['client_bank_name'] ?? null;
                        $bankBookData['client_bank_account'] = $request->bank['cheque']['client_bank_account'] ?? null;
                        $bankBookData['client_cheque_no'] = $request->bank['cheque']['cheque_number'] ?? null;
                        $bankBookData['client_cheque_date'] = $request->collection_date;
                    }

                    $bankBook = AcBankBook::create($bankBookData);

                    AcTransaction::create([
                        'branch_id' => $request->branch_id,
                        'bank_book_id' => $bankBook->id,
                        'transaction_reference' => 'income_voucher_payment',
                        'transaction_reference_id' => $incomeVoucherPayment->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $request->party_id,
                        'transaction_date' => $request->collection_date,
                        'head_id' => AcHead::where('name', 'Bank')->value('id'),
                        'transaction_amount_dr' => $amount,
                        'transaction_amount_cr' => 0,
                        'note_id' => $request->note_id,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                    ]);
                }
            }


            // Save MFS Payment (AcBankBook and AcTransaction)
            if ($request->isMfs && !empty($request->mfs['type']) && !empty($request->mfs['amount'])) {
                $mfsBook = new AcBankBook();
                $mfsBook->branch_id = $request->branch_id ?? null;
                $mfsBook->bank_ac_id = $request->mfs['receiver_account_id'];
                $mfsBook->bank_reference = 'income_voucher_payment';
                $mfsBook->bank_reference_id = $incomeVoucherPayment->id;
                $mfsBook->bank_transaction_for = 'party';
                $mfsBook->bank_transaction_for_id = $partyId;
                $mfsBook->bank_transaction_event = null;
                $mfsBook->bank_transaction_event_id = null;
                $mfsBook->bank_transaction_date = $request->mfs['date'];
                $mfsBook->bank_transaction_type = 'mfs';
                $mfsBook->client_bank_name = $request->mfs['type'];
                $mfsBook->client_bank_account = $request->mfs['client_number'];
                $mfsBook->client_cheque_no = null;
                $mfsBook->client_cheque_date = null;
                $mfsBook->bank_cheque_action = null;
                $mfsBook->bank_cheque_action_date = null;
                $mfsBook->bank_transaction_number = $request->mfs['transaction_number'];
                $mfsBook->bank_transaction_amount_in = $request->mfs['amount'];
                $mfsBook->bank_transaction_amount_out = 0;
                $mfsBook->note_id = null;
                $mfsBook->created_by = Auth::id();
                $mfsBook->updated_by = Auth::id();
                $mfsBook->status = 1;
                $mfsBook->save();

                // Create AcTransaction for MFS payment
                AcTransaction::create([
                    'branch_id' => $request->branch_id ?? null,
                    'bank_book_id' => $mfsBook->id,
                    'transaction_reference' => 'income_voucher_payment',
                    'transaction_reference_id' => $incomeVoucherPayment->id,
                    'transaction_for' => 'party',
                    'transaction_for_id' => $partyId,
                    'transaction_event' => null,
                    'transaction_event_id' => null,
                    'transaction_date' => $request->mfs['date'],
                    'head_id' => AcHead::where('name', 'MFS')->value('id'),
                    'transaction_amount_dr' => $request->mfs['amount'],
                    'transaction_amount_cr' => 0,
                    'note_id' => null,
                ]);
            }


            if ($request->isBank && !empty($request->bank['method']) && !empty($request->bank['amount'])) {
                $bankBook = new AcBankBook();
                $bankBook->branch_id = $request->branch_id ?? null;
                $bankBook->bank_ac_id = $request->bank['receiver_account_id'];
                $bankBook->bank_reference = 'income_voucher_payment';
                $bankBook->bank_reference_id = $incomeVoucherPayment->id;
                $bankBook->bank_transaction_for = 'party';
                $bankBook->bank_transaction_for_id = $partyId;
                $bankBook->bank_transaction_event = null;
                $bankBook->bank_transaction_event_id = null;
                $bankBook->bank_transaction_date = $request->bank['method'] == 'cheque' ? null : $request->bank['date'];
                $bankBook->bank_transaction_type = $request->bank['method'];
                $bankBook->client_bank_name = $request->bank['client_bank_name'];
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

                // Create AcTransaction for bank payment
                AcTransaction::create([
                    'branch_id' => $request->branch_id ?? null,
                    'bank_book_id' => $bankBook->id,
                    'transaction_reference' => 'income_voucher_payment',
                    'transaction_reference_id' => $incomeVoucherPayment->id,
                    'transaction_for' => 'party',
                    'transaction_for_id' => $partyId,
                    'transaction_event' => null,
                    'transaction_event_id' => null,
                    'transaction_date' => $request->bank['date'],
                    'head_id' => AcHead::where('name', 'Bank')->value('id'),
                    'transaction_amount_dr' => $request->bank['amount'],
                    'transaction_amount_cr' => 0,
                    'note_id' => null,
                ]);
            }


            AcTransaction::create([
                'branch_id' => $request->branch_id ?? null,
                'transaction_reference' => 'income_voucher_payment',
                'transaction_reference_id' => $incomeVoucherPayment->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $partyId,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->collection_date,
                'head_id' => AcHead::where('name', 'Customer-Receivable')->value('id'),
                'transaction_amount_dr' =>  0,
                'transaction_amount_cr' => $paidAmount,
                'note_id' => null,
            ]);



            DB::commit();
            return redirect()->route('income-collection.index')->with('success', 'Income collection created successfully.');
        } catch (\Exception $e) {
            DB::rollBack();
            return redirect()->back()->withErrors(['error' => 'Failed to create income collection: ' . $e->getMessage()]);
        }
    }

    public function show($id)
    {
        return Inertia::render('Income/IncomeVoucherPaymentView', [
            'incomeVoucherPayment' => IncomeVoucherPayment::with(['party', 'incomeVoucher', 'creator'])->findOrFail($id),
            'loggedInUser' => Auth::user(),
            'companyName' => CompanySetup::select('company_name')->get(), // Adjust based on your model
        ]);
    }
}
