<?php

namespace App\Http\Controllers;

use App\Models\PurchaseInvoice;
use App\Models\PurchaseReturn;
use App\Models\Branch;
use App\Models\Party;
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
use App\Models\PurchaseInvoicePayment;
use App\Models\StoreLog;
use App\Models\PurchaseReturnItem;
use Illuminate\Support\Facades\DB;



use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;

class PurchaseReturnController extends Controller
{
    public function index(Request $request)
    {
        $filters = $request->only(['branch_id', 'party_id', 'from_date', 'to_date']);

        $purchaseReturns = PurchaseReturn::with([
            'purchaseInvoice',
            'party:id,party_name',
            'createdBy:id,name',
        ])
            ->when(isset($filters['branch_id']) && $filters['branch_id'], fn($q) => $q->where('branch_id', $filters['branch_id']))
            ->when(isset($filters['party_id']) && $filters['party_id'], fn($q) => $q->where('party_id', $filters['party_id']))
            ->when(isset($filters['from_date']) && $filters['from_date'], fn($q) => $q->whereDate('purchase_return_date', '>=', $filters['from_date']))
            ->when(isset($filters['to_date']) && $filters['to_date'], fn($q) => $q->whereDate('purchase_return_date', '<=', $filters['to_date']))
            ->where('status', '!=', 9)
            ->latest()
            ->get();
        $bankAccount = AcBankAccount::where('bank_account_type', '!=', '6')->select('id', 'bank_account_title')->get();
        return Inertia::render('Purchase/PurchaseReturn', [
            'purchaseReturns' => $purchaseReturns,
            'filters' => $filters,
            'bankAccount' => $bankAccount,
            'branches' => Branch::select('id', 'branch_name as name')->get(),
            'parties' => Party::whereHas('partyType', function ($query) {
                $query->where('party_type_title', 'Supplier')
                    ->orWhere('party_type_title', 'supplier')
                    ->orWhere('party_type_title', 'Khamari')
                    ->orWhere('party_type_title', 'khamari');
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

                    return [
                        'id' => $party->id,
                        'party_name' => $party->party_name,
                        'total_invoice_amount' => $totalInvoiceAmount,
                        'total_paid_amount' => $totalPaidAmount,
                        'due_amount' => $totalInvoiceAmount - $totalPaidAmount,
                        'party_present_address' => $party->party_present_address,
                        'party_mobile' => $party->party_mobile,

                    ];
                }),
            'invoices' => PurchaseInvoice::with('items.product')->get(),
        ]);
    }

    public function destroy($id)
    {
        $purchaseReturn = PurchaseReturn::findOrFail($id);
        $purchaseReturn->status = 9;
        $purchaseReturn->save();

        return redirect()->back()->with('success', 'Purchase Return deleted successfully.');
    }


    // Show selected Purchase Invoice with items
    public function show($id)
    {
        $invoice = PurchaseInvoice::with('items.product')->findOrFail($id);

        $productIds = $invoice->items->pluck('product_id')->toArray();

        // Fetch store quantities in one query to avoid N+1 problem


        // Map invoice items and attach store quantity
        $items = $invoice->items->map(function ($item) {
            //dd($item->product_id);
            $store = Store::where('product_id',$item->product_id)->first();
            return [
                'id' => $item->id,
                'purchase_inv_id' => $item->purchase_inv_id,
                'product_id' => $item->product_id,
                'purchase_prduct_quantity' => $item->purchase_prduct_quantity,
                'store_quantity' => $storeQuantities[$item->product_id] ?? 0, // quantity from Store table
                'meat_weight' => $item->meat_weight,
                'purchase_price' => $item->purchase_price,
                'product_mrp' => $item->product_mrp,
                'product_sale_price' => $item->product_sale_price,
                'product_whole_sale_price' => $item->product_whole_sale_price,
                'product' => $item->product,
                'store_qty' => $store->stock_quantity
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
        $query = PurchaseReturn::where('party_id', $partyId)
            ->where('status', '!=', 9)
            ->with([
                'purchaseInvoice',
                'createdBy',
                'purchaseReturnItems.product'
            ]);

        if ($request->has('purchase_inv_id')) {
            $query->where('purchase_inv_id', $request->purchase_inv_id);
        }

        $returns = $query->latest()->get();

        //return response()->json($returns);
        $productQuantities = PurchaseReturnItem::whereIn('purchase_return_id', $returns->pluck('id'))
            ->join('products', 'purchase_return_items.product_id', '=', 'products.id')
            ->groupBy('product_id', 'products.product_name')
            ->selectRaw('purchase_return_items.product_id, products.product_name, SUM(purchase_return_items.purchase_return_product_quantity) as total_quantity')
            ->get()
            ->map(function ($item) {
                return [
                    'product_id' => $item->product_id,
                    'product_name' => $item->product_name ?? 'Unknown',
                    'total_quantity' => (int) $item->total_quantity,
                ];
            })
            ->toArray();

        //return response()->json($productQuantities);
        return response()->json([
            'returns' => $returns,
            'productQuantities' => $productQuantities,
        ]);
    }


    public function store(Request $request)
    {
        //return response()->json($request->all());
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

            $purchaseReturn = new PurchaseReturn();
            $purchaseReturn->fill([
                'party_id' => $request->party_id_only,
                'purchase_inv_id' => $request->purchase_inv_id,
                'purchase_return_amount' => ($request->purchase_return_amount + $request->purchase_return_discount_amount) ?? 0,
                'purchase_return_date' => $request->purchase_return_date,
                'purchase_return_discount_amount' => $request->purchase_return_discount_amount ?? 0,
                'purchase_return_adj_amount' => $request->purchase_return_due_adj ?? 0,
                'purchase_return_paid_amount' => $paidAmount ?? 0,
                'status' => 1,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);

            // dd($purchaseReturn);
            $purchaseReturn->save();

            // Step 2: Validate and save PurchaseReturnItems
            foreach ($request->items as $item) {
                $returnItem = new PurchaseReturnItem();
                $returnItem->purchase_return_id = $purchaseReturn->id;
                $returnItem->product_id = $item['product_id'];
                $returnItem->purchase_return_product_quantity = $item['purchase_return_product_quantity'];
                $returnItem->purchase_return_product_price = $item['purchase_return_product_price'];
                $returnItem->purchase_return_item_discount = $item['purchase_return_item_discount'] ?? 0;
                $returnItem->created_by = Auth::id();
                $returnItem->updated_by = Auth::id();
                $returnItem->status = 1;
                $returnItem->save();

                // Step 3: Update Store for stock reduction
                $store = Store::where('product_id', $item['product_id'])
                    ->first();

                if ($store) {
                    $oldQty = $store->stock_quantity;

                    $newQty = $oldQty - $item['purchase_return_product_quantity'];
                    //if ($newQty < 0) {
                    //    throw new \Exception("Stock quantity for product ID {$item['product_id']} cannot be negative.");
                    //}

                    $store->stock_quantity = $newQty;
                    $store->save();

                    // Create store log for update
                    $storeLog = new StoreLog();
                    $storeLog->branch_id = $store->branch_id;
                    $storeLog->product_id = $store->product_id;
                    $storeLog->store_log_reference = 'purchase_return';
                    $storeLog->store_log_reference_id = $purchaseReturn->id;
                    //$storeLog->store_log_event = 'update';
                    //$storeLog->store_log_event_id = $store->id;
                    $storeLog->product_mrp = $item['purchase_return_product_price'];
                    $storeLog->store_log_in_quantity = 0;
                    $storeLog->store_log_out_quantity = $item['purchase_return_product_quantity'];
                    $storeLog->created_by = Auth::id();
                    $storeLog->updated_by = Auth::id();
                    $storeLog->status = 1; // Received by shade
                    $storeLog->save();
                } else {
                    throw new \Exception("No stock found for product ID {$item['product_id']}.");
                }
            }


            // Step 4: Save Cash Payment (AcCashBook)
            if ($cashAmount > 0) {
                $cashBook = AcCashBook::create([
                    'branch_id' => $request->branch_id,
                    'cash_reference' => 'purchase_return',
                    'cash_reference_id' => $purchaseReturn->id,
                    'cash_transaction_for' => 'Party',
                    'cash_transaction_for_id' => $request->party_id_only,
                    'cash_transaction_date' => $request->purchase_return_date,
                    'cash_transaction_amount_in' => $cashAmount,
                    'cash_transaction_amount_out' => 0,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 1,
                ]);

                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'cash_book_id' => $cashBook->id,
                    'transaction_reference' => 'purchase_return',
                    'transaction_reference_id' => $purchaseReturn->id,
                    'transaction_for' => 'Party',
                    'transaction_for_id' => $request->party_id_only,
                    'transaction_date' => $request->purchase_return_date,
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
                        'bank_reference' => 'purchase_return',
                        'bank_reference_id' => $purchaseReturn->id,
                        'bank_transaction_for' => 'Party',
                        'bank_transaction_for_id' => $request->party_id_only,
                        'bank_transaction_date' => $request->purchase_return_date,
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
                        'transaction_reference' => 'purchase_return',
                        'transaction_reference_id' => $purchaseReturn->id,
                        'transaction_for' => 'Party',
                        'transaction_for_id' => $request->party_id_only,
                        'transaction_date' => $request->purchase_return_date,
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
                        'bank_reference' => 'purchase_return',
                        'bank_reference_id' => $purchaseReturn->id,
                        'bank_transaction_for' => 'supplier',
                        'bank_transaction_for_id' => $request->party_id_only,
                        'bank_transaction_date' => $request->purchase_return_date ?? null,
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
                        $bankBookData['client_cheque_date'] = $request->purchase_return_date  ?? null;
                    }

                    $bankBook = AcBankBook::create($bankBookData);

                    AcTransaction::create([
                        'branch_id' => $request->branch_id,
                        'bank_book_id' => $bankBook->id,
                        'transaction_reference' => 'purchase_return',
                        'transaction_reference_id' => $purchaseReturn->id,
                        'transaction_for' => 'supplier',
                        'transaction_for_id' => $request->party_id_only,
                        'transaction_date' => $request->purchase_return_date,
                        'head_id' => AcHead::where('name', 'Bank')->value('id'),
                        'transaction_amount_dr' => $amount,
                        'transaction_amount_cr' => 0,
                        'note_id' => $request->note_id,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                    ]);
                }
            }

            // Step 7: Create Accounting Transactions
            $totalPaid = 0;


            // Due adjustment credit entry (if any)
            if (!empty($request->purchase_return_due_adj)) {

                $payment = new PurchaseInvoicePayment();
                $payment->purchase_inv_id = $request->purchase_inv_id;
                $payment->party_id = $request->party_id_only;
                $payment->purchase_inv_payment_date = $request->purchase_return_date;
                $payment->purchase_inv_payment_amount = $request->purchase_return_due_adj;
                $payment->save();

                AcTransaction::create([
                    'transaction_reference' => 'purchase_return',
                    'transaction_reference_id' => $purchaseReturn->id,
                    'transaction_for' => 'Supplier',
                    'transaction_for_id' => $request->party_id_only,
                    'transaction_date' =>  $purchaseReturn->purchase_return_date,
                    'head_id' =>  AcHead::where('name', 'Supplier-Payable')->value('id'),
                    'transaction_amount_dr' => $request->purchase_return_due_adj,
                    'transaction_amount_cr' => 0
                ]);
                $totalPaid += $purchaseReturn->purchase_return_due_adj;
            }



            // Main purchase return credit entry (liability reduction)
            $purchaseReturnHead = $this->getOrCreateHead('Purchase-Return-Expense', 'Expense');
            if ($request->purchase_return_discount_amount) {
                AcTransaction::create([
                    'transaction_reference' => 'purchase_return',
                    'transaction_reference_id' => $purchaseReturn->id,
                    'transaction_for' => 'party',
                    'transaction_for_id' => $request->party_id_only,
                    'transaction_date' => $request->purchase_return_date,
                    'head_id' =>  $purchaseReturnHead->id,
                    'transaction_amount_dr' =>  $request->purchase_return_discount_amount,
                    'transaction_amount_cr' => 0,
                ]);
            }
            AcTransaction::create([
                'transaction_reference' => 'purchase_return',
                'transaction_reference_id' => $purchaseReturn->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $request->party_id_only,
                'transaction_date' => $request->purchase_return_date,
                'head_id' =>  AcHead::where('name', 'stock-purchase-return')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => ($request->purchase_return_amount + $request->purchase_return_discount_amount),
            ]);
        } catch (\Exception $e) {
            if (isset($purchaseReturn)) {
                $purchaseReturn->delete();
            }
            DB::rollBack();
            return back()->withErrors(['error' => 'Failed to create purchase return: ' . $e->getMessage()]);
        }
    }


    public function view($id)
    {
        $purchaseReturn = PurchaseReturn::with([
            'party:id,party_name,party_mobile,party_present_address',
            'purchaseInvoice',
            'purchaseReturnItems.product:id,product_name',
            'createdBy:id,name,role',
            //'cashBook' => fn($q) => $q->select('id', 'cash_reference_id', 'cash_transaction_date', 'cash_transaction_amount_in'),
            //'bankBooks' => fn($q) => $q->select('id', 'bank_reference_id', 'bank_transaction_date', 'bank_transaction_type', 'bank_transaction_amount_in', 'client_bank_name', 'client_bank_account', 'bank_transaction_number', 'client_cheque_no', 'client_cheque_date'),
        ])
            ->where('status', '!=', 9)
            ->findOrFail($id);

        return Inertia::render('Purchase/PurchaseReturnView', [
            'purchaseReturn' => $purchaseReturn,
            'loggedInUser' => Auth::user(), // Pass logged-in user
            'companyName' => CompanySetup::select('id', 'company_name')->get(), // Pass company name
        ]);
    }

    private function getOrCreateHead(string $name, string $parentName = null)
    {
        // If exists, just return it
        $head = AcHead::where('name', $name)->first();
        if ($head) {
            return $head;
        }

        // If a parent is given, fetch its ID (create parent if needed)
        $parentId = null;
        if ($parentName) {
            $parent = AcHead::firstOrCreate(
                ['name' => $parentName],
                [
                    'parent_head_id' => null,
                    'accept_child'   => 1,
                    'status'         => 1,
                ]
            );
            $parentId = $parent->id;
        }

        // Create the new head
        return AcHead::create([
            'name'           => $name,
            'parent_head_id' => $parentId,
            'accept_child'   => 0,
            'status'         => 1,
        ]);
    }
}
