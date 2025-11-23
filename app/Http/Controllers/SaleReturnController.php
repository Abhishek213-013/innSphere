<?php

namespace App\Http\Controllers;

use App\Models\SaleInvoice;
use App\Models\SaleReturn;
use App\Models\Branch;
use App\Models\Party;
use App\Models\Store;
use App\Models\SaleInvoiceItem;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcTransaction;
use App\Models\AcBankAccount;
use App\Models\AcHead;
use App\Models\CompanySetup;
use App\Models\Product;
use App\Models\SaleInvoicePayment;
use App\Models\StoreLog;
use App\Models\SaleReturnItem;
use App\Models\Shade;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;

class SaleReturnController extends Controller
{
    public function index(Request $request)
    {
        $filters = $request->only(['branch_id', 'party_id', 'from_date', 'to_date']);

        $saleReturns = SaleReturn::with([
            'saleInvoice',
            'party',
            'createdBy',
        ])
            ->where('status', '!=', 9)
            ->latest()
            ->get();
        $bankAccount = AcBankAccount::with('bank')->get();

        $parties = Party::whereHas('partyType', function ($query) {
            $query->where('party_type_title', 'Customer')
                ->orWhere('party_type_title', 'customer');
        })
            ->with(['transactionsCustomer' => function ($query) {
                $query->with('head'); // Eager load the head relationship
            }])
            ->get()
            ->map(function ($party) {
                $totalInvoiceAmount = SaleInvoice::where('party_id', $party->id)
                    ->where('status', '!=', 9)
                    ->sum('sale_inv_neet_amount');


                // Sum of purchase_inv_payment_amount for payments where party_id = party_id
                $totalPaidAmount = SaleInvoicePayment::where('party_id', $party->id)
                    ->where('status', '!=', 9)
                    ->sum('sale_payment_amount');

                return [
                    'id' => $party->id,
                    'party_name' => $party->party_name,
                    'total_invoice_amount' => $totalInvoiceAmount,
                    'total_paid_amount' => $totalPaidAmount,
                    'due_amount' => $totalInvoiceAmount - $totalPaidAmount,
                    'party_present_address' => $party->party_present_address,
                    'party_mobile' => $party->party_mobile,

                ];


                $totalCredit = $party->transactionsCustomer
                    ->filter(function ($transaction) {
                        return $transaction->head && in_array(
                            $transaction->head->name,
                            ['customer-Receivable', 'Customer-Receivable']
                        );
                    })
                    ->sum('transaction_amount_dr');

                $party->due_amount =  $totalCredit;
                unset($party->transactionsCustomer);
                return $party;
            });

        return Inertia::render('Sales/SaleReturn', [
            'saleReturns' => $saleReturns,
            'filters' => $filters,
            'bankAccount' => $bankAccount,
            'branches' => Branch::select('id', 'branch_name as name')->get(),
            'parties' => $parties,
            'invoices' => SaleInvoice::with('items.product')->get(),
            'shade' => Shade::all(),

        ]);
    }

    public function destroy($id)
    {

        $saleReturn = SaleReturn::findOrFail($id);
        $saleReturn->status = 9;
        $saleReturn->save();

        return redirect()->back()->with('success', 'Sale Return deleted successfully.');
    }

    public function show($id)
    {
        $invoice = SaleInvoice::with('items.product')->findOrFail($id);

        $items = $invoice->items->map(function ($item) {
            //dd($item->product_id);
            $store = Store::where('product_id', $item->product_id)->first();
            return [
                'id' => $item->id,
                'sale_inv_id' => $item->sale_inv_id,
                'product_id' => $item->product_id,
                'product_unit' => $item->product_unit,
                'meat_weight' => $item->meat_weight,
                'product_quantity' => $item->product_quantity, 
                'sale_inv_item_price' => $item->sale_inv_item_price,
                'sale_inv_item_setup_discount' => $item->sale_inv_item_setup_discount,
                'sale_inv_item_sale_discount' => $item->sale_inv_item_sale_discount,
                'store_qty' => $store->stock_quantity,
                'product' => $item->product,
            ];
        });

        return response()->json([
            'invoice' => $invoice,
            //'items' => $invoice->items,
            'items' => $items,
        ]);
    }

    public function byParty($partyId, Request $request)
    {
        $query = SaleReturn::where('party_id', $partyId)
            ->where('status', '!=', 9)
            ->with([
                'saleInvoice',
                'createdBy',
                'saleReturnItems.product'
            ]);

        if ($request->has('sale_inv_id')) {
            $query->where('sale_inv_id', $request->sale_inv_id);
        }

        $returns = $query->latest()->get();
        $productQuantities = SaleReturnItem::whereIn('sale_return_id', $returns->pluck('id'))
            ->join('products', 'sale_return_items.product_id', '=', 'products.id')
            ->groupBy('product_id', 'products.product_name')
            ->selectRaw('sale_return_items.product_id, products.product_name, SUM(sale_return_items.sale_return_product_quantity) as total_quantity')
            ->get()
            ->map(function ($item) {
                return [
                    'product_id' => $item->product_id,
                    'product_name' => $item->product_name ?? 'Unknown',
                    'total_quantity' => (int) $item->total_quantity,
                ];
            })
            ->toArray();

        //return response()->json($returns);
        return response()->json([
            'returns' => $returns,
            'productQuantities' => $productQuantities,
        ]);
    }

    public function store(Request $request)
    {

        //return response()->json($request->sale_return_amount);

        $paidAmount = ($request->input('cash.amount', 0) + $request->input('bank.amount', 0) + $request->input('mfs.amount', 0));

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

        try {
            // Step 1: Create SaleReturn
            $saleReturn = new SaleReturn();
            $saleReturn->fill([
                'party_id' => $request->party_id_only,
                'sale_inv_id' => $request->sale_inv_id,
                'sale_return_amount' => ($request->sale_return_amount) ?? 0,
                'sale_return_date' => $request->sale_return_date,
                'sale_return_discount_amount' => $request->sale_return_discount_amount ?? 0,
                'sale_return_adj_amount' => $request->sale_return_due_adj ?? 0,
                'sale_return_paid_amount' => $paidAmount ?? 0,
                'status' => 1,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);
            $saleReturn->save();

            // Step 2: Validate and save SaleReturnItems
            foreach ($request->items as $item) {
                $returnItem = new SaleReturnItem();
                $returnItem->sale_return_id = $saleReturn->id;
                $returnItem->product_id = $item['product_id'];
                $returnItem->sale_return_product_quantity = $item['sale_return_product_quantity'];
                $returnItem->sale_return_product_price = $item['sale_return_product_price'];
                $returnItem->sale_return_item_discount = $item['sale_return_item_discount'] ?? 0;
                $returnItem->created_by = Auth::id();
                $returnItem->updated_by = Auth::id();
                $returnItem->status = 1;
                $returnItem->save();

                // Step 3: Update Store for stock increase
                $store = Store::where('product_id', $item['product_id'])
                    ->first();

                if ($store) {
                    $oldQty = $store->stock_quantity;
                    $newQty = $oldQty + $item['sale_return_product_quantity'];
                    $store->stock_quantity = $newQty;
                    $store->save();

                    // Create store log for update
                    $storeLog = new StoreLog();
                    $storeLog->branch_id = $store->branch_id;
                    $storeLog->product_id = $store->product_id;
                    $storeLog->store_log_reference = 'sale_return';
                    $storeLog->store_log_reference_id = $saleReturn->id;
                    $storeLog->store_log_event = 'update';
                    $storeLog->store_log_event_id = $store->id;
                    $storeLog->product_mrp = $store->last_buy_price ?? 0;
                    $storeLog->store_log_in_quantity = $item['sale_return_product_quantity'];
                    $storeLog->store_log_out_quantity = 0;
                    $storeLog->created_by = Auth::id();
                    $storeLog->updated_by = Auth::id();
                    $storeLog->status = 2; // Received by shade
                    $storeLog->save();
                } else {
                    throw new \Exception("No stock found for product ID {$item['product_id']}.");
                }
            }

            // Step 4: Save Cash Payment (AcCashBook)
            if ($cashAmount > 0) {
                $cashBook = AcCashBook::create([
                    'branch_id' => $request->branch_id,
                    'cash_reference' => 'due_payment',
                    'cash_reference_id' => $saleReturn->id,
                    'cash_transaction_for' => 'Party',
                    'cash_transaction_for_id' => $request->party_id_only,
                    'cash_transaction_date' => $request->sale_return_date,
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
                    'transaction_reference_id' => $saleReturn->id,
                    'transaction_for' => 'Party',
                    'transaction_for_id' => $request->party_id_only,
                    'transaction_date' => $request->sale_return_date,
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
                        'bank_reference_id' => $saleReturn->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $request->party_id_only,
                        'bank_transaction_date' => $request->sale_return_date,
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
                        'transaction_reference_id' => $saleReturn->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $request->party_id_only,
                        'transaction_date' => $request->sale_return_date,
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
                        'bank_reference_id' => $saleReturn->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $request->party_id_only,
                        'bank_transaction_date' => $request->sale_return_date,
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
                        $bankBookData['client_cheque_date'] = $request->sale_return_date;
                    }

                    $bankBook = AcBankBook::create($bankBookData);

                    AcTransaction::create([
                        'branch_id' => $request->branch_id,
                        'bank_book_id' => $bankBook->id,
                        'transaction_reference' => 'due_payment',
                        'transaction_reference_id' => $saleReturn->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $request->party_id_only,
                        'transaction_date' => $request->sale_return_date,
                        'head_id' => AcHead::where('name', 'Bank')->value('id'),
                        'transaction_amount_dr' => 0,
                        'transaction_amount_cr' => $amount,
                        'note_id' => $request->note_id,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                    ]);
                }
            }

            // Step 7: Create Accounting Transactions
            $totalPaid = 0;

            // Due adjustment debit entry (if any)
            if (!empty($request->sale_return_due_adj)) {
                $saleInvoicePayment = new SaleInvoicePayment();
                $saleInvoicePayment->sale_inv_id = $request->sale_inv_id;
                $saleInvoicePayment->party_id = $request->party_id_only;
                $saleInvoicePayment->sale_payment_date = $request->sale_return_date;
                $saleInvoicePayment->sale_payment_amount = $request->sale_return_due_adj;
                $saleInvoicePayment->note_id = null;
                $saleInvoicePayment->created_by = Auth::id();
                $saleInvoicePayment->updated_by = Auth::id();
                $saleInvoicePayment->status = 1;
                $saleInvoicePayment->save();

                AcTransaction::create([
                    'transaction_reference' => 'sale_return',
                    'transaction_reference_id' => $saleReturn->id,
                    'transaction_for' => 'party',
                    'transaction_for_id' => $request->party_id_only,
                    'transaction_date' => $saleReturn->sale_return_date,
                    'head_id' => AcHead::where('name', 'Customer-Receivable')->value('id'),
                    'transaction_amount_dr' => 0,
                    'transaction_amount_cr' => $request->sale_return_due_adj,
                ]);
                $totalPaid += $request->sale_return_due_adj;
            }

            // Main purchase return credit entry (liability reduction)
            if ($request->sale_return_discount_amount) {
                AcTransaction::create([
                    'transaction_reference' => 'sale_return',
                    'transaction_reference_id' => $saleReturn->id,
                    'transaction_for' => 'party',
                    'transaction_for_id' => $request->party_id_only,
                    'transaction_date' => $request->sale_return_date,
                    'head_id' =>  AcHead::where('name', 'Cash')->value('id'),
                    'transaction_amount_dr' =>  0,
                    'transaction_amount_cr' => $request->sale_return_discount_amount,
                ]);
            }


            // Main sale return debit entry (receivable reduction)
            AcTransaction::create([
                'transaction_reference' => 'sale_return',
                'transaction_reference_id' => $saleReturn->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $request->party_id_only,
                'transaction_date' => $request->sale_return_date,
                'head_id' => AcHead::where('name', 'stock-sale-return')->value('id'),
                'transaction_amount_dr' => ($request->sale_return_amount + $request->sale_return_discount_amount),
                'transaction_amount_cr' => 0,
            ]);

            return redirect()->back()->with('success', 'Sale Return created successfully.');
        } catch (\Exception $e) {
            if (isset($saleReturn)) {
                $saleReturn->delete();
            }
            return back()->withErrors(['error' => 'Failed to create sale return: ' . $e->getMessage()]);
        }
    }

    public function view($id)
    {
        $saleReturn = SaleReturn::with([
            'party:id,party_name,party_mobile,party_present_address',
            'saleInvoice',
            'saleReturnItems.product:id,product_name',
            'createdBy:id,name,role',
            //'cashBook' => fn($q) => $q->select('id', 'cash_reference_id', 'cash_transaction_date', 'cash_transaction_amount_in'),
            //'bankBooks' => fn($q) => $q->select('id', 'bank_reference_id', 'bank_transaction_date', 'bank_transaction_type', 'bank_transaction_amount_in', 'client_bank_name', 'client_bank_account', 'bank_transaction_number', 'client_cheque_no', 'client_cheque_date'),
        ])
            ->where('status', '!=', 9)
            ->findOrFail($id);

        return Inertia::render('Sales/SaleReturnView', [
            'saleReturn' => $saleReturn,
            'loggedInUser' => Auth::user(),
            'companyName' => CompanySetup::select('id', 'company_name')->get(),
        ]);
    }
}
