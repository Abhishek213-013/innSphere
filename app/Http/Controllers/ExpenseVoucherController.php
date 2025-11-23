<?php

namespace App\Http\Controllers;

use App\Models\AcBankAccount;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\AcTransaction;
use App\Models\CompanySetup;
use App\Models\Party;
use App\Models\ExpenseVoucher;
use App\Models\ExpenseVoucherPayment;
use App\Models\SaleInvoice;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;

class ExpenseVoucherController extends Controller
{
    public function index(Request $request)
    {
        $query = ExpenseVoucher::with(['party', 'head', 'payments'])
            ->when($request->party_name, function ($query, $party_name) {
                return $query->whereHas('party', function ($q) use ($party_name) {
                    $q->where('party_name', 'like', '%' . $party_name . '%');
                });
            })
            ->when($request->status, function ($query, $status) {
                return $query->where('status', $status);
            });

        $vouchers = $query->latest()->get();
        $bankAccount = AcBankAccount::where('bank_account_type', '!=', '6')->select('id', 'bank_account_title')->get();
        $heads = AcHead::whereRaw('LOWER(name) = ?', ['expense'])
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
        $parties = Party::select('id', 'party_name', 'party_mobile')->get();

        return Inertia::render('Expense/ExpenseVoucher', [
            'vouchers' => $vouchers,
            // 'parties' => $parties,
            'bankAccount' => $bankAccount,
            'heads' => $heads,
        ]);
    }

    public function store(Request $request)
    {

        return response()->json($request->all());

        DB::beginTransaction();
        try {

            $validated = $request->validate([
                'party_id' => 'required',
                'head_id' => 'required',
                'exp_voucher_date' => 'required|date',
                'note' => 'required|string|max:1000',
                'paying_amount' => 'required|numeric|min:0',
            ]);

            $expenseVoucher = ExpenseVoucher::create([
                'party_id' => $validated['party_id'],
                'head_id' => $validated['head_id'],
                'shade_id' => $request->shade_id,
                'batch_id' => $request->batch_id,
                'exp_voucher_date' => $validated['exp_voucher_date'],
                'exp_voucehr_note' => $validated['note'],
                'exp_voucerh_amount' => $validated['paying_amount'],
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 0,
            ]);

            // Create AcTransaction for expense
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'expense_voucher',
                'transaction_reference_id' => $expenseVoucher->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $validated['exp_voucher_date'],
                'head_id' => $validated['head_id'],
                'transaction_amount_dr' => $validated['paying_amount'],
                'transaction_amount_cr' => 0,
                'note_id' => null,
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

            if ($paidAmount > 0) {
                ExpenseVoucherPayment::create([
                    'exp_vou_id' => $expenseVoucher->id,
                    'exp_vou_pay_date' => $validated['exp_voucher_date'],
                    'exp_vou_pay_amount' => $paidAmount,
                    'party_id' => $request->party_id,
                    'updated_by' => Auth::id(),
                    'created_by' => Auth::id(),
                ]);
            }

            // 4. Save Cash Payment (AcCashBook)
            if ($cashAmount > 0) {
                $cashBook = AcCashBook::create([
                    'branch_id' => $request->branch_id,
                    'cash_reference' => 'expense_voucher',
                    'cash_reference_id' => $expenseVoucher->id,
                    'cash_transaction_for' => 'Party',
                    'cash_transaction_for_id' => $request->party_id,
                    'cash_transaction_date' => $request->exp_voucher_date,
                    'cash_transaction_amount_in' => 0,
                    'cash_transaction_amount_out' => $cashAmount,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 1,
                ]);
                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'cash_book_id' => $cashBook->id,
                    'transaction_reference' => 'expense_voucher',
                    'transaction_reference_id' => $expenseVoucher->id,
                    'transaction_for' => 'Party',
                    'transaction_for_id' => $request->party_id,
                    'transaction_date' => $request->exp_voucher_date,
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
                        'bank_reference' => 'expense_voucher',
                        'bank_reference_id' => $expenseVoucher->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $request->party_id,
                        'bank_transaction_date' => $request->exp_voucher_date,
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
                        'transaction_reference' => 'expense_voucher',
                        'transaction_reference_id' => $expenseVoucher->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $request->party_id,
                        'transaction_date' => $request->exp_voucher_date,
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
                        'bank_reference' => 'expense_voucher',
                        'bank_reference_id' => $expenseVoucher->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $request->party_id,
                        'bank_transaction_date' => $request->exp_voucher_date,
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
                        $bankBookData['client_cheque_date'] = $request->exp_voucher_date;
                    }

                    $bankBook = AcBankBook::create($bankBookData);

                    AcTransaction::create([
                        'branch_id' => $request->branch_id,
                        'bank_book_id' => $bankBook->id,
                        'transaction_reference' => 'expense_voucher',
                        'transaction_reference_id' => $expenseVoucher->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $request->party_id,
                        'transaction_date' => $request->exp_voucher_date,
                        'head_id' => AcHead::where('name', 'Bank')->value('id'),
                        'transaction_amount_dr' => 0,
                        'transaction_amount_cr' => $amount,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                    ]);
                }
            }

            // Create AcTransaction for due amount
            $dueAmount = $validated['paying_amount'] - $paidAmount;
            if ($dueAmount > 0) {
                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'transaction_reference' => 'expense_voucher',
                    'transaction_reference_id' => $expenseVoucher->id,
                    'transaction_for' => 'party',
                    'transaction_for_id' => $request->party_id,
                    'transaction_event' => null,
                    'transaction_event_id' => null,
                    'transaction_date' => $validated['exp_voucher_date'],
                    'head_id' => AcHead::where('name', 'A/C-Payable')->value('id'),
                    'transaction_amount_dr' => 0,
                    'transaction_amount_cr' => $dueAmount,
                    'note_id' => null,
                ]);
            }

            DB::commit();
            return redirect()->route('expense-voucher.index')->with('success', 'Income voucher created successfully.');
        } catch (\Exception $e) {
            DB::rollBack();
            return redirect()->back()->withErrors(['error' => 'Failed to create income voucher: ' . $e->getMessage()]);
        }
    }

    public function destroy($id)
    {
        $voucher = ExpenseVoucher::findOrFail($id);
        $voucher->payments()->delete();
        $voucher->delete();

        return redirect()->route('expense-voucher.index')->with('success', 'Voucher deleted successfully');
    }

    public function show($id)
    {
        $expenseVoucher = ExpenseVoucher::with(['party', 'head', 'creator', 'updater', 'payments'])
            ->withSum('payments', 'exp_vou_pay_amount')
            ->findOrFail($id);

        return Inertia::render('Expense/ExpenseVoucherView', [
            'expenseVoucher' => [
                'id' => $expenseVoucher->id,
                'party' => [
                    'id' => $expenseVoucher->party->id,
                    'party_name' => $expenseVoucher->party->party_name,
                ],
                'head' => [
                    'id' => $expenseVoucher->head->id,
                    'name' => $expenseVoucher->head->name,
                ],
                'exp_voucher_date' => $expenseVoucher->exp_voucher_date,
                'exp_voucehr_note' => $expenseVoucher->exp_voucehr_note,
                'exp_voucher_amount' => $expenseVoucher->exp_voucerh_amount,
                'created_at' => $expenseVoucher->created_at,
                'updated_at' => $expenseVoucher->updated_at,
                'created_by' => [
                    'id' => $expenseVoucher->creator->id,
                    'name' => $expenseVoucher->creator->name,
                ],
                'updated_by' => [
                    'id' => $expenseVoucher->updater->id,
                    'name' => $expenseVoucher->updater->name,
                ],
                'status' => $expenseVoucher->status,
                'total_paid_amount' => $expenseVoucher->payments_sum_exp_vou_pay_amount ?? 0,
            ],
            'loggedInUser' => Auth::user(),
            'companyName' =>  CompanySetup::select('company_name')->get(), // Adjust based on your model
        ]);
    }


    public function expenseReport(Request $request)
    {
        $startDate = $request->query('start_date');
        $endDate = $request->query('end_date');
        $partyId = $request->query('party_id');

        $query = ExpenseVoucher::query()
            ->with(['party:id,party_name', 'head:id,name']);

        if ($partyId) {
            $query->where('party_id', $partyId);
        }
        if ($startDate && $endDate) {
            $query->whereBetween('exp_voucher_date', [$startDate, $endDate]);
        }

        $expenses = $query->get()->map(function ($item) {
            return [
                'id' => $item->id,
                'party_name' => $item->party->party_name ?? null,
                'head_name' => $item->head->name ?? null,
                'exp_voucher_date' => $item->exp_voucher_date,
                'exp_voucehr_note' => $item->exp_voucehr_note,
                'exp_voucerh_amount' => $item->exp_voucerh_amount,
            ];
        });

        $query = SaleInvoice::whereNotNull('shade_id')
            ->with([
                'party:id,party_name',   // Party relationship
                'shade:id,shade_name',   // Shade relationship
                'batch:id,batch_title',  // Batch relationship
                'items.product:id,product_name' // Item relationship with product
            ]);

        if ($startDate && $endDate) {
            $query->whereBetween('sale_inv_date', [$startDate, $endDate]);
        }
        if ($partyId) {
            $query->where('party_id', $partyId);
        }

        $sales = $query->get()->flatMap(function ($sale) {
            return $sale->items->map(function ($item) use ($sale) {
                return [
                    'sale_id' => $sale->id,
                    'party_name' => $sale->party->party_name ?? null,
                    'shade_name' => $sale->shade->shade_name ?? null,
                    'batch_title' => $sale->batch->batch_title ?? null,
                    'sale_inv_date' => $sale->sale_inv_date,
                    'product_name' => $item->product->product_name ?? null,
                    'product_quantity' => $item->product_quantity,
                    'rate' => $item->sale_inv_item_price,
                ];
            });
        });

        $parties = Party::select('id', 'party_name')->get();

        return Inertia::render('Expense/ExpenseReport', [
            'expenses' => $expenses,
            'sales' => $sales,
            'parties' => $parties,
            'endDate' => $request->query('start_date'),
            'startDate' => $request->query('end_date'),
            'partyId' => $request->query('party_id'),
        ]);
    }
}
