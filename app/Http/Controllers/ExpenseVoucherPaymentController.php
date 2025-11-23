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
use App\Models\ExpenseVoucher;
use App\Models\ExpenseVoucherPayment;
use Illuminate\Support\Facades\Auth;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;


class ExpenseVoucherPaymentController extends Controller
{


    public function index(Request $request)
    {
        $expenseVouchers = ExpenseVoucher::with('payments')
            ->withSum('payments', 'exp_vou_pay_amount')
            ->get();

        $expenseVoucherPayment = ExpenseVoucherPayment::with(['party'])
            ->when($request->party_name, function ($query, $party_name) {
                return $query->whereHas('party', function ($q) use ($party_name) {
                    $q->where('party_name', 'like', '%' . $party_name . '%');
                });
            })
            ->when($request->status, function ($query, $status) {
                return $query->where('status', $status);
            })
            ->get();

        $bankAccount = AcBankAccount::with('bank')->get();

        return Inertia::render('Expense/ExpenseVoucherPayment', [
            'bankAccount' => $bankAccount,
            'expenseVouchers' => $expenseVouchers,
            'expenseVoucherPayment' => $expenseVoucherPayment,
        ]);
    }

    public function store(Request $request)
    {

        //return response()->json($request->all());

        DB::beginTransaction();
        try {
            $validated = $request->validate([
                'expense_voucher_id' => 'required',
                'payment_amount' => 'required|numeric|min:0',
                'payment_date' => 'required|date',
                'note' => 'nullable|string|max:1000',
            ]);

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



            $expenseVoucher = ExpenseVoucher::findOrFail($validated['expense_voucher_id']);
            $partyId = $expenseVoucher->party_id;

            $expenseVoucherPayment = ExpenseVoucherPayment::create([
                'party_id' => $partyId,
                'exp_vou_id' => $validated['expense_voucher_id'],
                'exp_vou_pay_date' => $validated['payment_date'],
                'exp_vou_pay_amount' => $paidAmount,
                'note' => $validated['note'],
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);

            AcTransaction::create([
                'branch_id' => $request->branch_id ?? null,
                'transaction_reference' => 'expense_voucher',
                'transaction_reference_id' => $expenseVoucher->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $partyId,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $validated['payment_date'],
                'head_id' => AcHead::where('name', 'A/C-Payable')->value('id'),
                'transaction_amount_dr' =>  $paidAmount,
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);
            // 4. Save Cash Payment (AcCashBook)
            if ($cashAmount > 0) {
                $cashBook = AcCashBook::create([
                    'branch_id' => $request->branch_id,
                    'cash_reference' => 'expense_voucher_payment',
                    'cash_reference_id' => $expenseVoucherPayment->id,
                    'cash_transaction_for' => 'Party',
                    'cash_transaction_for_id' => $partyId,
                    'cash_transaction_date' => $request->payment_date,
                    'cash_transaction_amount_in' => 0,
                    'cash_transaction_amount_out' => $cashAmount,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 1,
                ]);
                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'cash_book_id' => $cashBook->id,
                    'transaction_reference' => 'expense_voucher_payment',
                    'transaction_reference_id' => $expenseVoucherPayment->id,
                    'transaction_for' => 'Party',
                    'transaction_for_id' => $partyId,
                    'transaction_date' => $request->payment_date,
                    'head_id' => AcHead::where('name', 'Cash')->value('id'),
                    'transaction_amount_dr' => 0,
                    'transaction_amount_cr' => $cashAmount,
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
                        'bank_reference' => 'expense_voucher_payment',
                        'bank_reference_id' => $expenseVoucherPayment->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $partyId,
                        'bank_transaction_date' => $request->payment_date,
                        'bank_transaction_type' => 'mfs',
                        'client_bank_name' => strtoupper($type),
                        'bank_transaction_number' => $request->mfs[$type]['transaction_number'],
                        'bank_transaction_amount_in' => 0,
                        'bank_transaction_amount_out' => $amount,
                        'note_id' => $request->note_id,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                        'status' => 1,
                    ]);

                    AcTransaction::create([
                        'branch_id' => $request->branch_id,
                        'bank_book_id' => $mfsBook->id,
                        'transaction_reference' => 'expense_voucher_payment',
                        'transaction_reference_id' => $expenseVoucherPayment->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $partyId,
                        'transaction_date' => $request->payment_date,
                        'head_id' => AcHead::where('name', 'MFS')->value('id'),
                        'transaction_amount_dr' => 0,
                        'transaction_amount_cr' => $amount,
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
                        'bank_reference' => 'expense_voucher_payment',
                        'bank_reference_id' => $expenseVoucherPayment->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $partyId,
                        'bank_transaction_date' => $request->payment_date,
                        'bank_transaction_type' => $method,
                        'bank_transaction_number' => $request->bank[$method]['transaction_number'] ?? null,
                        'bank_transaction_amount_in' => 0,
                        'bank_transaction_amount_out' => $amount,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                        'status' => 1,
                    ];

                    if ($method == 'cheque') {
                        $bankBookData['client_bank_name'] = $request->bank['cheque']['client_bank_name'] ?? null;
                        $bankBookData['client_bank_account'] = $request->bank['cheque']['client_bank_account'] ?? null;
                        $bankBookData['client_cheque_no'] = $request->bank['cheque']['cheque_number'] ?? null;
                        $bankBookData['client_cheque_date'] = $request->payment_date;
                    }

                    $bankBook = AcBankBook::create($bankBookData);

                    AcTransaction::create([
                        'branch_id' => $request->branch_id,
                        'bank_book_id' => $bankBook->id,
                        'transaction_reference' => 'expense_voucher_payment',
                        'transaction_reference_id' => $expenseVoucherPayment->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $partyId,
                        'transaction_date' => $request->payment_date,
                        'head_id' => AcHead::where('name', 'Bank')->value('id'),
                        'transaction_amount_dr' => 0,
                        'transaction_amount_cr' => $amount,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                    ]);
                }
            }




            DB::commit();
            return redirect()->route('expense-payment.index')->with('success', 'Income voucher created successfully.');
        } catch (\Exception $e) {
            DB::rollBack();
            return redirect()->back()->withErrors(['error' => 'Failed to create income voucher: ' . $e->getMessage()]);
        }
    }

    public function show($id)
    {
        return Inertia::render('Expense/ExpenseVoucherPaymentView', [
            'incomeVoucherPayment' => ExpenseVoucherPayment::with(['party', 'expenceVoucher', 'creator'])->findOrFail($id),
            'loggedInUser' => Auth::user(),
            'companyName' => CompanySetup::select('company_name')->get(), // Adjust based on your model
        ]);
    }
}
