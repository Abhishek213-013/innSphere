<?php

namespace App\Http\Controllers;

use App\Models\AcBankAccount;
use App\Models\CompanySetup;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\Party;
use App\Models\AcTransaction;
use App\Models\PurchaseInvoice;
use App\Models\PurchaseInvoicePayment;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;
use Carbon\Carbon;

class DuePaymentController extends Controller
{

    public function index(Request $request)
    {

        $partyId   = $request->query('party_id'); // optional
        $startDate = $request->query('start_date'); // optional
        $endDate   = $request->query('end_date'); // optional
        $parties = Party::whereHas('partyType', function ($query) {
            $query->where('party_type_title', 'Supplier')
                ->orWhere('party_type_title', 'supplier');
        })->get()
            ->map(function ($party) {
                // Sum of purchase_inv_neet_amount for invoices where supplier_id = party_id
                $totalInvoiceAmount = PurchaseInvoice::where('supplier_id', $party->id)
                    ->where('status', '!=', 9)
                    ->sum('purchase_inv_neet_amount');

                // Sum of purchase_inv_payment_amount for payments where party_id = party_id
                $totalPaidAmount = PurchaseInvoicePayment::where('party_id', $party->id)
                    ->where('status', '!=', 9)
                    ->sum('purchase_inv_payment_amount');
                $initialBalance = $party->initial_balance ?? 0;
                return [
                    'id' => $party->id,
                    'party_name' => $party->party_name,
                    'total_invoice_amount' => $totalInvoiceAmount,
                    'total_paid_amount' => $totalPaidAmount,
                    'due_amount' => ($totalInvoiceAmount + $initialBalance) - $totalPaidAmount,
                ];
            });



        $bankAccount =  AcBankAccount::where('bank_account_type', '!=', '6')->select('id', 'bank_account_title')->get();


        // $invoices = PurchaseInvoicePayment::with(['party'])->get();//

        $invoicesQuery = PurchaseInvoicePayment::with(['party'])
            ->when($partyId, fn($q) => $q->where('party_id', $partyId))
            ->when($startDate, fn($q) => $q->whereDate('purchase_inv_payment_date', '>=', Carbon::parse($startDate)->startOfDay()))
            ->when($endDate, fn($q) => $q->whereDate('purchase_inv_payment_date', '<=', Carbon::parse($endDate)->endOfDay()))
            ->orderBy('purchase_inv_payment_date', 'desc');

        $invoices = $invoicesQuery->get();


        return Inertia::render('Purchase/DuePayment', [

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

        $payment = new PurchaseInvoicePayment();
        $payment->purchase_inv_id = $request->purchase_inv_id;
        $payment->branch_id = $request->branch_id;
        $payment->party_id = $request->party_id;
        $payment->purchase_inv_payment_date = $request->due_payment_date;
        $payment->purchase_inv_payment_amount = $paidAmount;
        $payment->created_by = Auth::id();
        $payment->updated_by = Auth::id();
        $payment->status = 1;
        $payment->save();

        AcTransaction::create([
            'branch_id' => $payment->branch_id,
            'transaction_reference' => 'due_payment',
            'transaction_for' => 'party',
            'transaction_for_id' => $request->party_id,
            'transaction_date' => $request->due_payment_date,
            'head_id' => AcHead::where('name', 'Supplier-Payable')->value('id'),
            'transaction_amount_dr' =>  $paidAmount,
            'transaction_amount_cr' => 0,
            'note_id' => null,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);

        // 4. Save Cash Payment (AcCashBook)
        if ($cashAmount > 0) {
            $cashBook = AcCashBook::create([
                'branch_id' => $request->branch_id,
                'cash_reference' => 'due_payment',
                'cash_reference_id' => $payment->id,
                'cash_transaction_for' => 'Party',
                'cash_transaction_for_id' => $request->party_id,
                'cash_transaction_date' => $request->due_payment_date,
                'cash_transaction_amount_in' => 0,
                'cash_transaction_amount_out' => $cashAmount,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'cash_book_id' => $cashBook->id,
                'transaction_reference' => 'due_payment',
                'transaction_reference_id' => $payment->id,
                'transaction_for' => 'Party',
                'transaction_for_id' => $request->party_id,
                'transaction_date' => $request->due_payment_date,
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
                    'bank_reference' => 'due_payment',
                    'bank_reference_id' => $payment->id,
                    'bank_transaction_for' => 'Party',
                    'bank_transaction_for_id' => $request->party_id,
                    'bank_transaction_date' => $request->due_payment_date,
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
                    'transaction_reference' => 'due_payment',
                    'transaction_reference_id' => $payment->id,
                    'transaction_for' => 'Party',
                    'transaction_for_id' => $request->party_id,
                    'transaction_date' => $request->due_payment_date,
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
                    'bank_reference' => 'due_payment',
                    'bank_reference_id' => $payment->id,
                    'bank_transaction_for' => 'supplier',
                    'bank_transaction_for_id' => $request->party_id,
                    'bank_transaction_date' => $request->due_payment_date,
                    'bank_transaction_type' => $method,
                    'bank_transaction_number' => $request->bank[$method]['transaction_number'] ?? null,
                    'bank_transaction_amount_in' => 0,
                    'bank_transaction_amount_out' => $amount,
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
                    'transaction_reference' => 'due_payment',
                    'transaction_reference_id' => $payment->id,
                    'transaction_for' => 'supplier',
                    'transaction_for_id' => $request->party_id,
                    'transaction_date' => $request->due_payment_date,
                    'head_id' => AcHead::where('name', 'Bank')->value('id'),
                    'transaction_amount_dr' => 0,
                    'transaction_amount_cr' => $amount,
                    'note_id' => $request->note_id,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                ]);
            }
        }



        return redirect()->route('due-payment.index')
            ->with('success', ' created successfully.');
    }

    public function show($id)
    {
        // Fetch the payment record with related data
        $payment = PurchaseInvoicePayment::with([
            'purchaseInvoice',
            'party',
            'createdBy',
        ])->findOrFail($id);

        // Fetch party details for the payment's party_id
        $parties = Party::where('id', $payment->party_id)
            ->get()
            ->map(function ($party) use ($payment, $id) {
                // Sum of purchase_inv_neet_amount for invoices where supplier_id = party_id
                $totalInvoiceAmount = PurchaseInvoice::where('supplier_id', $party->id)
                    ->where('status', '!=', 9)
                    ->sum('purchase_inv_neet_amount');

                // Sum of purchase_inv_payment_amount for the current payment and previous payments for the same invoice
                $totalPaidAmount = PurchaseInvoicePayment::where('party_id', $party->id)
                    ->where('status', '!=', 9)
                    ->where('id', '<=', $id) // Include current payment and previous payments
                    ->sum('purchase_inv_payment_amount');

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

        return Inertia::render('Purchase/DuePaymentView', [
            'payment' => $payment,

            'party' => $parties,
            //'dueAmount' => $dueAmount,
            'loggedInUser' => $loggedInUser,
            'companyName' => $companyName
        ]);
    }
}
