<?php

namespace App\Http\Controllers;

use App\Models\AcBankAccount;
use App\Models\Party;
use App\Models\SaleInvoice;
use App\Models\SaleInvoicePayment;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\PurchaseInvoice;
use App\Models\PurchaseInvoicePayment;
use App\Models\AcTransaction;
use App\Models\CompanySetup;
use Illuminate\Support\Facades\DB;

use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;

class DueCollectionController extends Controller
{
    public function index(Request $request)
    {
        $parties = Party::whereHas('partyType', function ($query) {
            $query->where('party_type_title', 'Customer')
                ->orWhere('party_type_title', 'customer');
        })->get()
            ->map(function ($party) {
                // Sum of sale_inv_neet_amount for invoices where party_id = party_id
                $totalInvoiceAmount = SaleInvoice::where('party_id', $party->id)
                    ->where('status', '!=', 9)
                    ->sum('sale_inv_neet_amount');

                // Sum of sale_payment_amount for payments where party_id = party_id
                $totalPaidAmount = SaleInvoicePayment::where('party_id', $party->id)
                    ->where('status', '!=', 9)
                    //->sum('sale_payment_amount');
                    ->sum(DB::raw('sale_payment_amount + sale_discount_amount'));
                $initialBalance = $party->initial_balance ?? 0;
                return [
                    'id' => $party->id,
                    'party_name' => $party->party_name,
                    'total_invoice_amount' => $totalInvoiceAmount,
                    'total_paid_amount' => $totalPaidAmount,
                    'due_amount' => ($totalInvoiceAmount + $initialBalance) - $totalPaidAmount,
                ];
            });

        $bankAccount = AcBankAccount::where('bank_account_type', '!=', '6')->select('id', 'bank_account_title')->get();

        $invoices = SaleInvoicePayment::with(['party'])->get();


        return Inertia::render('Sales/DueCollection', [
            'invoices' => $invoices,
            'parties' => $parties,
            'bankAccount' => $bankAccount,
        ]);
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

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


        $saleInvoicePayment = new SaleInvoicePayment();
        $saleInvoicePayment->branch_id = $request->branch_id;
        $saleInvoicePayment->party_id = $request->party_id;
        $saleInvoicePayment->sale_payment_date = $request->due_payment_date;
        $saleInvoicePayment->sale_payment_amount = $request->paying_amount - $request->discount_amount;
        $saleInvoicePayment->sale_discount_amount =  $request->discount_amount;
        $saleInvoicePayment->created_by = Auth::id();
        $saleInvoicePayment->updated_by = Auth::id();
        $saleInvoicePayment->status = 1;
        $saleInvoicePayment->save();

        // 1. Save Cash Payment (AcCashBook)
        if (!empty($request->cash['amount']) && !empty($request->cash['date'])) {
            $cashBook = new AcCashBook();
            $cashBook->branch_id = $request->branch_id;
            $cashBook->cash_reference = 'due_collction';
            $cashBook->cash_transaction_for = 'customer';
            $cashBook->cash_transaction_for_id = $request->party_id;
            $cashBook->cash_transaction_date = $request->cash['date'];
            $cashBook->cash_transaction_amount_in = $request->cash['amount'];
            $cashBook->cash_transaction_amount_out = 0;
            $cashBook->note_id = null;
            $cashBook->created_by =  Auth::id();
            $cashBook->updated_by =  Auth::id();
            $cashBook->status = 1;
            $cashBook->save();

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'cash_book_id' => $cashBook->id,
                'transaction_reference' => 'due_collction',
                'transaction_reference_id' => $saleInvoicePayment->id,
                'transaction_for' => 'supplier',
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->due_payment_date,
                'head_id' => AcHead::where('name', 'Cash')->value('id'),
                'transaction_amount_dr' => $request->cash['amount'],
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);
        }
        if ($cashAmount > 0) {
            $cashBook = AcCashBook::create([
                'branch_id' => $request->branch_id,
                'cash_reference' => 'due_collection',
                'cash_reference_id' => $saleInvoicePayment->id,
                'cash_transaction_for' => 'Party',
                'cash_transaction_for_id' => $request->party_id,
                'cash_transaction_date' => $request->due_payment_date,
                'cash_transaction_amount_in' => $cashAmount,
                'cash_transaction_amount_out' => 0,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'cash_book_id' => $cashBook->id,
                'transaction_reference' => 'due_collection',
                'transaction_reference_id' => $saleInvoicePayment->id,
                'transaction_for' => 'Party',
                'transaction_for_id' => $request->party_id,
                'transaction_date' => $request->due_payment_date,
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
                    'bank_reference' => 'due_collection',
                    'bank_reference_id' => $saleInvoicePayment->id,
                    'bank_transaction_for' => 'Party',
                    'bank_transaction_for_id' => $request->party_id,
                    'bank_transaction_date' => $request->due_payment_date,
                    'bank_transaction_type' => 'mfs',
                    'client_bank_name' => strtoupper($type),
                    'bank_transaction_number' => $request->mfs[$type]['transaction_number'],
                    'bank_transaction_amount_in' =>  $amount,
                    'bank_transaction_amount_out' => 0,
                    'note_id' => $request->note_id,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 1,
                ]);

                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'bank_book_id' => $mfsBook->id,
                    'transaction_reference' => 'due_collection',
                    'transaction_reference_id' => $saleInvoicePayment->id,
                    'transaction_for' => 'Aprty',
                    'transaction_for_id' => $request->party_id,
                    'transaction_date' => $request->due_payment_date,
                    'head_id' => AcHead::where('name', 'MFS')->value('id'),
                    'transaction_amount_dr' =>  $amount,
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
                    'bank_reference' => 'due_collection',
                    'bank_reference_id' => $saleInvoicePayment->id,
                    'bank_transaction_for' => 'supplier',
                    'bank_transaction_for_id' => $request->party_id,
                    'bank_transaction_date' => $request->due_payment_date,
                    'bank_transaction_type' => $method,
                    'bank_transaction_number' => $request->bank[$method]['transaction_number'] ?? null,
                    'bank_transaction_amount_in' =>  $amount,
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
                    $bankBookData['client_cheque_date'] = $request->due_payment_date;
                }

                $bankBook = AcBankBook::create($bankBookData);

                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'bank_book_id' => $bankBook->id,
                    'transaction_reference' => 'due_collection',
                    'transaction_reference_id' => $saleInvoicePayment->id,
                    'transaction_for' => 'supplier',
                    'transaction_for_id' => $request->party_id,
                    'transaction_date' => $request->due_payment_date,
                    'head_id' => AcHead::where('name', 'Bank')->value('id'),
                    'transaction_amount_dr' =>  $amount,
                    'transaction_amount_cr' => 0,
                    'note_id' => $request->note_id,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                ]);
            }
        }

        if ($request->discount_amount > 0) {
            //dd($request->discount_amount);
            $head = AcHead::whereRaw('BINARY `name` = ?', ['Due-Collection-Discount'])->first();

            if (!$head) {
                $head = AcHead::create([
                    'name' => 'due collection discount',
                    ''
                ]);
            }

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'due_collction',
                'transaction_for' => 'customer',
                'transaction_for_id' => $request->party_id,
                'transaction_date' => $request->due_payment_date,
                'head_id' => $head->id,
                'transaction_amount_dr' =>  $request->discount_amount,
                'transaction_amount_cr' => 0,
                'note_id' => null,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);
        }


        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'due_collction',
            'transaction_for' => 'customer',
            'transaction_for_id' => $request->party_id,
            'transaction_date' => $request->due_payment_date,
            'head_id' => AcHead::where('name', 'Customer-Receivable')->value('id'),
            'transaction_amount_dr' => 0,
            'transaction_amount_cr' => $request->paying_amount,
            'note_id' => null,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);

        return redirect()->route('due-collection.index')
            ->with('success', ' created successfully.');
    }

    public function show($id)
    {
        // Fetch the payment record with related data
        $payment = SaleInvoicePayment::with([
            'party',
            'createdBy',
        ])->findOrFail($id);

        // Fetch party details for the payment's party_id
        $parties = Party::where('id', $payment->party_id)
            ->get()
            ->map(function ($party) use ($payment, $id) {

                $totalInvoiceAmount = SaleInvoice::where('party_id', $party->id)
                    ->where('status', '!=', 9)
                    ->sum('sale_inv_neet_amount');
                $totalPaidAmount = SaleInvoicePayment::where('party_id', $party->id)
                    ->where('status', '!=', 9)
                    ->where('id', '<=', $id) // Include current payment and previous payments
                    ->sum('sale_payment_amount');

                return [
                    'id' => $party->id,
                    'party_name' => $party->party_name,
                    'total_invoice_amount' => $totalInvoiceAmount,
                    'total_paid_amount' => $totalPaidAmount,
                    'due_amount' => ($totalInvoiceAmount + $party->initial_balance) - $totalPaidAmount,
                ];
            });
        // Get company details
        $companyName = CompanySetup::select('company_name')->get();

        // Get logged-in user
        $loggedInUser = Auth::user();

        return Inertia::render('Sales/DueCollectionView', [
            'payment' => $payment,
            'party' => $parties,
            //'dueAmount' => $dueAmount,
            'loggedInUser' => $loggedInUser,
            'companyName' => $companyName
        ]);
    }
}
