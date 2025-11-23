<?php

namespace App\Http\Controllers;


use App\Models\AcBankAccount;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\AcTransaction;
use App\Models\IncomeVoucher;
use App\Models\IncomeVoucherPayment;
use App\Models\Party;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;


class IncomeVoucherController extends Controller
{

    public function index(Request $request)
    {
        $bankAccount =  AcBankAccount::where('bank_account_type', '!=', '6')->select('id', 'bank_account_title')->get();

        $heads = AcHead::whereRaw('LOWER(name) = ?', ['income'])
            ->with('children.children') // Adjust depth based on hierarchy
            ->get()
            ->flatMap(function ($income) {
                $result = [$income];
                $result = array_merge($result, $income->children->all());
                foreach ($income->children as $child) {
                    $result = array_merge($result, $child->children->all());
                }
                return $result;
            });
        $incomeVouchers = IncomeVoucher::with(['party', 'head', 'creator', 'updater'])
            ->get()
            ->map(function ($voucher) {
                return [
                    'id' => $voucher->id,
                    'party' => [
                        'id' => $voucher->party->id,
                        'party_name' => $voucher->party->party_name,
                    ],
                    'head' => [
                        'id' => $voucher->head->id,
                        'name' => $voucher->head->name,
                    ],
                    'inc_voucher_date' => $voucher->inc_voucher_date,
                    'inc_voucehr_note' => $voucher->inc_voucehr_note,
                    'inc_voucerh_amount' => $voucher->inc_voucerh_amount,
                    'created_at' => $voucher->created_at,
                    'updated_at' => $voucher->updated_at,
                    'created_by' => [
                        'id' => $voucher->creator->id,
                        'name' => $voucher->creator->name,
                    ],
                    'updated_by' => [
                        'id' => $voucher->updater->id,
                        'name' => $voucher->updater->name,
                    ],
                    'status' => $voucher->status,
                ];
            });

        return Inertia::render('Income/IncomeVoucher', [
            'parties' => Party::select('id', 'party_name', 'party_mobile')->get(),
            'bankAccount' => $bankAccount,
            'heads' => $heads,
            'incomeVouchers' => $incomeVouchers,
        ]);
    }


    public function store(Request $request)
    {
        // return response()->json($request->all());

        // Start a transaction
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


            // Create IncomeVoucher
            $incomeVoucher = IncomeVoucher::create([
                'party_id' => $request->party_id,
                'head_id' => $request->head_id,
                'shade_id' => $request->shade_id,
                'batch_id' => $request->batch_id,
                'inc_voucher_date' => $request->inc_voucher_date,
                'inc_voucehr_note' => $request->inc_voucehr_note,
                'inc_voucerh_amount' => $request->inc_voucerh_amount,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 0,
            ]);

            if ($paidAmount > 0) {
                $incomeVoucherPayment = IncomeVoucherPayment::create([
                    'party_id' => $request->party_id,
                    'inc_vou_id' => $incomeVoucher->id,
                    'inc_vou_pay_date' => $request->inc_voucher_date,
                    'inc_vou_pay_amount' => $paidAmount,
                    'inc_vou_pay_note' => $request->inc_voucehr_note,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),

                ]);
            }

            // 4. Save Cash Payment (AcCashBook)
            if ($cashAmount > 0) {
                $cashBook = AcCashBook::create([
                    'branch_id' => $request->branch_id,
                    'cash_reference' => 'income_voucher',
                    'cash_reference_id' => $incomeVoucher->id,
                    'cash_transaction_for' => 'Party',
                    'cash_transaction_for_id' => $request->party_id,
                    'cash_transaction_date' => $request->inc_voucher_date,
                    'cash_transaction_amount_in' => $cashAmount,
                    'cash_transaction_amount_out' => 0,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 1,
                ]);
                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'cash_book_id' => $cashBook->id,
                    'transaction_reference' => 'income_voucher',
                    'transaction_reference_id' => $incomeVoucher->id,
                    'transaction_for' => 'Party',
                    'transaction_for_id' => $request->party_id,
                    'transaction_date' => $request->inc_voucher_date,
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
                        'bank_reference' => 'income_voucher',
                        'bank_reference_id' => $incomeVoucher->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $request->party_id,
                        'bank_transaction_date' => $request->inc_voucher_date,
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
                        'transaction_reference' => 'income_voucher',
                        'transaction_reference_id' => $incomeVoucher->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $request->party_id,
                        'transaction_date' => $request->inc_voucher_date,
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
                        'bank_reference' => 'income_voucher',
                        'bank_reference_id' => $incomeVoucher->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $request->party_id,
                        'bank_transaction_date' => $request->inc_voucher_date,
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
                        $bankBookData['client_cheque_date'] = $request->inc_voucher_date;
                    }

                    $bankBook = AcBankBook::create($bankBookData);

                    AcTransaction::create([
                        'branch_id' => $request->branch_id,
                        'bank_book_id' => $bankBook->id,
                        'transaction_reference' => 'income_voucher',
                        'transaction_reference_id' => $incomeVoucher->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $request->party_id,
                        'transaction_date' => $request->inc_voucher_date,
                        'head_id' => AcHead::where('name', 'Bank')->value('id'),
                        'transaction_amount_dr' => $amount,
                        'transaction_amount_cr' => 0,
                        'note_id' => $request->note_id,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                    ]);
                }
            }

            // Create AcTransaction for due amount
            $dueAmount = $request->inc_voucerh_amount - $paidAmount;
            if ($dueAmount > 0) {
                AcTransaction::create([
                    'branch_id' => $request->branch_id ?? Auth::user()->branch_id,
                    'transaction_reference' => 'income_voucher',
                    'transaction_reference_id' => $incomeVoucher->id,
                    'transaction_for' => 'party',
                    'transaction_for_id' => $request->party_id,
                    'transaction_event' => null,
                    'transaction_event_id' => null,
                    'transaction_date' => $request->inc_voucher_date,
                    'head_id' => AcHead::where('name', 'Customer-Receivable')->value('id'),
                    'transaction_amount_dr' => $dueAmount,
                    'transaction_amount_cr' => 0,
                    'note_id' => null,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                ]);
            }

            // Create AcTransaction for Income
            AcTransaction::create([
                'branch_id' => $request->branch_id ?? Auth::user()->branch_id,
                'transaction_reference' => 'income_voucher',
                'transaction_reference_id' => $incomeVoucher->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->inc_voucher_date,
                'head_id' => $request->head_id,
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $request->inc_voucerh_amount,
                'note_id' => null,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);


            DB::commit();
            return redirect()->route('income-vouchers.index')->with('success', 'Income voucher created successfully.');
        } catch (\Exception $e) {
            DB::rollBack();
            return redirect()->back()->withErrors(['error' => 'Failed to create income voucher: ' . $e->getMessage()]);
        }
    }

    public function show($id)
    {
        $incomeVoucher = IncomeVoucher::with(['party', 'head', 'creator', 'updater', 'payments'])->withSum('payments', 'inc_vou_pay_amount')
            ->findOrFail($id);

        return Inertia::render('Income/IncomeVoucherView', [
            'incomeVoucher' => [
                'id' => $incomeVoucher->id,
                'party' => [
                    'id' => $incomeVoucher->party->id,
                    'party_name' => $incomeVoucher->party->party_name,
                ],
                'head' => [
                    'id' => $incomeVoucher->head->id,
                    'name' => $incomeVoucher->head->name,
                ],
                'inc_voucher_date' => $incomeVoucher->inc_voucher_date,
                'inc_voucehr_note' => $incomeVoucher->inc_voucehr_note,
                'inc_voucerh_amount' => $incomeVoucher->inc_voucerh_amount,
                'created_at' => $incomeVoucher->created_at,
                'updated_at' => $incomeVoucher->updated_at,
                'created_by' => [
                    'id' => $incomeVoucher->creator->id,
                    'name' => $incomeVoucher->creator->name,
                ],
                'updated_by' => [
                    'id' => $incomeVoucher->updater->id,
                    'name' => $incomeVoucher->updater->name,
                ],
                'status' => $incomeVoucher->status,
                'total_paid_amount' => $incomeVoucher->payments_sum_inc_vou_pay_amount ?? 0,
            ],
        ]);
    }
}
