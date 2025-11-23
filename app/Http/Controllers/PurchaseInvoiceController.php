<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

use App\Models\PurchaseInvoice;
use App\Models\PurchaseInvoicePayment;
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
use App\Models\StoreLog;

use Illuminate\Support\Facades\Config;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

use Spatie\Permission\PermissionRegistrar;


class PurchaseInvoiceController extends Controller
{

    public function index(Request $request)
    {
        $filters = $request->only(['branch_id', 'supplier_id', 'status', 'purchase_chalan_number','start_date','end_date']);

        $user = Auth::user();

        $query = PurchaseInvoice::query()
            ->where('status', '!=', 9)
            ->with(['branch', 'supplier', 'note', 'createdBy', 'updatedBy'])
            ->withSum(['payments' => function ($query) {
                $query->where('status', '!=', 9); // Exclude deleted payments
            }], 'purchase_inv_payment_amount')
            ->when($filters['branch_id'] ?? null, fn($q, $branch_id) => $q->where('branch_id', $branch_id))
            ->when($filters['supplier_id'] ?? null, fn($q, $supplier_id) => $q->where('supplier_id', $supplier_id))
            ->when($filters['status'] ?? null, fn($q, $status) => $q->where('status', $status))
            ->when($filters['purchase_chalan_number'] ?? null, fn($q, $chalan) => $q->where('purchase_chalan_number', 'like', "%{$chalan}%"))
            ->when($filters['start_date'] ?? null, function ($q, $start) {
                $q->where('purchase_inv_date', '>=', Carbon::parse($start)->startOfDay());
            })
            ->when($filters['end_date'] ?? null, function ($q, $end) {
                $q->where('purchase_inv_date', '<=', Carbon::parse($end)->endOfDay());
            });

        $bankAccount = AcBankAccount::where('bank_account_type', '!=', '6')->select('id', 'bank_account_title')->get();

        $purchaseInvoices = $query->get()->map(function ($invoice) {
            return [
                'id' => $invoice->id,
                'branch' => $invoice->branch ? ['id' => $invoice->branch->id, 'name' => $invoice->branch->branch_name] : null,
                'supplier' => $invoice->supplier ? ['id' => $invoice->supplier->id, 'name' => $invoice->supplier->party_name] : null,
                'purchase_chalan_number' => $invoice->purchase_chalan_number,
                'purchase_inv_date' => $invoice->purchase_inv_date,
                'purchase_inv_neet_amount' => $invoice->purchase_inv_neet_amount,
                'purchase_inv_paid_amount' => $invoice->purchase_inv_paid_amount,
                'purchase_inv_return_amount' => $invoice->purchase_inv_return_amount,
                'due_amount' => $invoice->purchase_inv_neet_amount - ($invoice->purchase_inv_paid_amount - $invoice->purchase_inv_return_amount),
                'note' => $invoice->note ? ['id' => $invoice->note->id, 'note' => $invoice->note->note] : null,
                'created_by' => $invoice->createdBy ? ['id' => $invoice->createdBy->id, 'name' => $invoice->createdBy->name] : null,
                'updated_by' => $invoice->updatedBy ? ['id' => $invoice->updatedBy->id, 'name' => $invoice->updatedBy->name] : null,
                'created_at' => $invoice->created_at,
                'updated_at' => $invoice->updated_at,
                'status' => $invoice->status,
                'total_paid_amount' => $invoice->payments_sum_purchase_inv_payment_amount ?? 0,
            ];
        });

        return Inertia::render('Purchase/PurchaseInvoice', [
            'data' => $purchaseInvoices,
            'branches' => Branch::select('id', 'branch_name as name')->get(),
            'products' => Product::with('store')
                ->orderBy('product_name', 'asc')
                ->get(),
            'bankAccount' => $bankAccount,
            'suppliers' => Party::whereHas('partyType', function ($query) {
                $query->where('party_type_title', 'Supplier')
                    ->orWhere('party_type_title', 'supplier');
            })->select('id', 'party_name as name')->get(),
            'filters' => $filters,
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



        // Validate main invoice and items
        $validated = $request->validate([
            'branch_id' => 'nullable',
            'supplier_id' => 'required',
            'purchase_chalan_number' => 'nullable',
            'purchase_chalan_date' => 'nullable',
            'purchase_inv_date' => 'required|date',
            'purchase_inv_gross_amount' => 'nullable|numeric|min:0',
            'purchase_inv_vat_amount' => 'nullable|numeric|min:0',
            'purchase_inv_tax_amount' => 'nullable|numeric|min:0',
            'purchase_inv_gst_amount' => 'nullable|numeric|min:0',
            'purchase_inv_adjustment_up_amount' => 'nullable|numeric|min:0',
            'purchase_inv_adjustment_down_amount' => 'nullable|numeric|min:0',
            'purchase_inv_discount_percent' => 'nullable|numeric|min:0',
            'purchase_inv_discount_amount' => 'nullable|numeric|min:0',
            'purchase_inv_neet_amount' => 'required',
            'note_id' => 'nullable',
            'items' => 'required',
            'items.*.product_id' => 'nullable',
            'items.*.purchase_prduct_quantity' => 'nullable',
            'items.*.purchase_price' => 'nullable',
        ]);

        // Step 1: Create PurchaseInvoice
        $purchaseInvoice = new PurchaseInvoice();
        $purchaseInvoice->fill([
            'branch_id' => $request->branch_id,
            'supplier_id' => $request->supplier_id,
            'purchase_chalan_number' => $request->purchase_chalan_number,
            'purchase_chalan_date' => $request->purchase_chalan_date,
            'purchase_inv_date' => $request->purchase_inv_date,
            'purchase_inv_gross_amount' => $request->purchase_inv_gross_amount,
            'purchase_inv_vat_amount' => $request->purchase_inv_vat_amount,
            'purchase_inv_tax_amount' => $request->purchase_inv_tax_amount,
            'purchase_inv_gst_amount' => $request->purchase_inv_gst_amount,
            'purchase_inv_adjustment_up_amount' => $request->purchase_inv_adjustment_up_amount,
            'purchase_inv_adjustment_down_amount' => $request->purchase_inv_adjustment_down_amount,
            'purchase_inv_discount_percent' => $request->purchase_inv_discount_percent,
            'purchase_inv_discount_amount' => $request->purchase_inv_discount_amount,
            'purchase_inv_neet_amount' => $request->purchase_inv_neet_amount,
            'note_id' => $request->note_id,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
            'purchase_inv_paid_amount' => $paidAmount > $request->purchase_inv_neet_amount ? $request->purchase_inv_neet_amount : $paidAmount,
            'purchase_inv_return_amount' => $paidAmount > $request->purchase_inv_neet_amount ? $paidAmount - $request->purchase_inv_neet_amount : 0,
            'purchase_inv_due_amount' => $paidAmount < $request->purchase_inv_neet_amount ? $request->purchase_inv_neet_amount - $paidAmount : 0,
        ]);
        $purchaseInvoice->save();

        // Step 2: Create main purchase debit entry
        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'purchase_invoice',
            'transaction_reference_id' => $purchaseInvoice->id,
            'transaction_for' => 'supplier',
            'transaction_for_id' => $request->supplier_id,
            'transaction_date' => $request->purchase_inv_date,
            'head_id' => AcHead::where('name', 'Stock')->value('id'),
            'transaction_amount_dr' => $request->purchase_inv_neet_amount,
            'transaction_amount_cr' => 0,
            'note_id' => $request->note_id,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);

        // Step 3: Save PurchaseInvoiceItems and update ProductStore
        foreach ($request->items as $item) {
            $invoiceItem = new PurchaseInvoiceItem();
            $invoiceItem->fill([
                'purchase_inv_id' => $purchaseInvoice->id,
                'product_id' => $item['product_id'],
                'purchase_prduct_quantity' => $item['purchase_prduct_quantity'],
                'purchase_price' => $item['purchase_price'],
                'product_mrp' => $item['product_mrp'] ?? 0,
                'product_sale_price' => $item['product_sale_price'] ?? 0,
                'product_whole_sale_price' => $item['product_whole_sale_price'] ?? 0,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);
            $invoiceItem->save();

            $store = Store::where('product_id', $item['product_id'])->first();
            if ($store) {
                $oldQty = $store->stock_quantity;
                $oldBuyPrice = $store->average_buy_price ?? 0;
                $newQty = $oldQty + $item['purchase_prduct_quantity'];
                $newAvgBuyPrice = $newQty > 0
                    ? (($oldBuyPrice * $oldQty) + ($item['purchase_price'] * $item['purchase_prduct_quantity'])) / $newQty
                    : $item['purchase_price'];

                $store->update([
                    'stock_quantity' => $newQty,
                    'last_buy_price' => $item['purchase_price'],
                    'last_mrp' => $item['product_mrp'] ?? 0,
                    'last_sale_price' => $item['product_sale_price'] ?? 0,
                    'last_whole_sale_price' => $item['product_whole_sale_price'] ?? 0,
                    'average_buy_price' => $newAvgBuyPrice,
                    'average_mrp' => $item['product_mrp'] ?? 0,
                    'average_sale_price' => $item['product_sale_price'] ?? 0,
                    'average_whole_sale_price' => $item['product_whole_sale_price'] ?? 0,
                ]);

                StoreLog::create([
                    'branch_id' => $store->branch_id,
                    'product_id' => $store->product_id,
                    'store_log_reference' => 'purchase_invoice',
                    'store_log_reference_id' => $purchaseInvoice->id,
                    'store_log_event' => 'update',
                    'store_log_event_id' => $store->id,
                    'store_log_in_quantity' => $item['purchase_prduct_quantity'],
                    'store_log_out_quantity' => 0,
                    'average_buy_price' => $newAvgBuyPrice,
                    'product_mrp' => $item['purchase_price'] ?? 0,
                    'sale_inv_item_price' => $item['product_sale_price'] ?? 0,
                    'whole_sale_price' => $item['product_whole_sale_price'] ?? 0,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 2,
                ]);
            } else {
                $store = Store::create([
                    'branch_id' => $request->branch_id,
                    'product_id' => $item['product_id'],
                    'minimum_stock_quantity' => 0,
                    'stock_quantity' => $item['purchase_prduct_quantity'],
                    'last_buy_price' => $item['purchase_price'],
                    'last_mrp' => $item['product_mrp'] ?? 0,
                    'last_sale_price' => $item['product_sale_price'] ?? 0,
                    'last_whole_sale_price' => $item['product_whole_sale_price'] ?? 0,
                    'average_buy_price' => $item['purchase_price'],
                    'average_mrp' => $item['product_mrp'] ?? 0,
                    'average_sale_price' => $item['product_sale_price'] ?? 0,
                    'average_whole_sale_price' => $item['product_whole_sale_price'] ?? 0,
                    'status' => 1,
                ]);

                StoreLog::create([
                    'branch_id' => $store->branch_id,
                    'product_id' => $store->product_id,
                    'store_log_reference' => 'purchase_invoice',
                    'store_log_reference_id' => $purchaseInvoice->id,
                    'store_log_event' => 'create',
                    'store_log_event_id' => $store->id,
                    'store_log_in_quantity' => $item['purchase_prduct_quantity'],
                    'store_log_out_quantity' => 0,
                    'average_buy_price' => $item['purchase_price'],
                    'product_mrp' => $item['purchase_price'] ?? 0,
                    'sale_inv_item_price' => $item['product_sale_price'] ?? 0,
                    'whole_sale_price' => $item['product_whole_sale_price'] ?? 0,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' => 2,
                ]);
            }
        }

        // Step 4: Save Cash Payment (AcCashBook)
        if ($cashAmount > 0) {
            $cashBook = AcCashBook::create([
                'branch_id' => $request->branch_id,
                'cash_reference' => 'purchase_invoice',
                'cash_reference_id' => $purchaseInvoice->id,
                'cash_transaction_for' => 'party',
                'cash_transaction_for_id' => $request->supplier_id,
                'cash_transaction_date' => $request->purchase_inv_date,
                'cash_transaction_amount_in' => 0,
                'cash_transaction_amount_out' => $cashAmount,
                'note_id' => $request->note_id,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'cash_book_id' => $cashBook->id,
                'transaction_reference' => 'purchase_invoice',
                'transaction_reference_id' => $purchaseInvoice->id,
                'transaction_for' => 'supplier',
                'transaction_for_id' => $request->supplier_id,
                'transaction_date' => $request->purchase_inv_date,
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
                    'bank_reference' => 'purchase_invoice',
                    'bank_reference_id' => $purchaseInvoice->id,
                    'bank_transaction_for' => 'supplier',
                    'bank_transaction_for_id' => $request->supplier_id,
                    'bank_transaction_date' => $request->purchase_inv_date,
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
                    'transaction_reference' => 'purchase_invoice',
                    'transaction_reference_id' => $purchaseInvoice->id,
                    'transaction_for' => 'supplier',
                    'transaction_for_id' => $request->supplier_id,
                    'transaction_date' => $request->purchase_inv_date,
                    'head_id' => AcHead::where('name', 'MFS')->value('id'),
                    'transaction_amount_dr' => 0,
                    'transaction_amount_cr' => $amount,
                    'note_id' => $request->note_id,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                ]);
            }
        }

        // Step 6: Save Bank Payments (AcBankBook)
        foreach ($bankAmounts as $method => $amount) {
            if ($amount > 0) {
                $bankBookData = [
                    'branch_id' => $request->branch_id,
                    'bank_ac_id' => $request->bank[$method]['receiver_account_id'],
                    'bank_reference' => 'purchase_invoice',
                    'bank_reference_id' => $purchaseInvoice->id,
                    'bank_transaction_for' => 'supplier',
                    'bank_transaction_for_id' => $request->supplier_id,
                    'bank_transaction_date' => $request->purchase_inv_date ?? null,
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
                    $bankBookData['client_cheque_date'] = $request->purchase_inv_date  ?? null;
                }

                $bankBook = AcBankBook::create($bankBookData);

                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'bank_book_id' => $bankBook->id,
                    'transaction_reference' => 'purchase_invoice',
                    'transaction_reference_id' => $purchaseInvoice->id,
                    'transaction_for' => 'supplier',
                    'transaction_for_id' => $request->supplier_id,
                    'transaction_date' => $request->purchase_inv_date,
                    'head_id' => AcHead::where('name', 'Bank')->value('id'),
                    'transaction_amount_dr' => 0,
                    'transaction_amount_cr' => $amount,
                    'note_id' => $request->note_id,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                ]);
            }
        }

        // Step 7: Handle Due Amount
        $dueAmount = $request->purchase_inv_neet_amount - $paidAmount;
        if ($dueAmount > 0) {
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'purchase_invoice',
                'transaction_reference_id' => $purchaseInvoice->id,
                'transaction_for' => 'supplier',
                'transaction_for_id' => $request->supplier_id,
                'transaction_date' => $request->purchase_inv_date,
                'head_id' => AcHead::where('name', 'Supplier-Payable')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $dueAmount,
                'note_id' => $request->note_id,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);
        }

        // Step 8: Handle Return Amount (if overpaid)
        if ($paidAmount > $request->purchase_inv_neet_amount) {
            $returnAmount = $paidAmount - $request->purchase_inv_neet_amount;
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'purchase_invoice',
                'transaction_reference_id' => $purchaseInvoice->id,
                'transaction_for' => 'supplier',
                'transaction_for_id' => $request->supplier_id,
                'transaction_date' => $request->purchase_inv_date,
                'head_id' => AcHead::where('name', 'Cash-Return')->value('id'),
                'transaction_amount_dr' => $returnAmount,
                'transaction_amount_cr' => 0,
                'note_id' => $request->note_id,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);

            //fdf

            $cashBook2 = AcCashBook::create([
                'branch_id' => $request->branch_id,
                'cash_reference' => 'purchase_invoice',
                'cash_reference_id' => $purchaseInvoice->id,
                'cash_transaction_for' => 'party',
                'cash_transaction_for_id' => $request->supplier_id,
                'cash_transaction_date' => $request->purchase_inv_date,
                'cash_transaction_amount_in' => $returnAmount,
                'cash_transaction_amount_out' => 0,
                'note_id' => $request->note_id,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);
        }
        if ($request->transportation_cost) {
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'purchase_invoice',
                'transaction_reference_id' => $purchaseInvoice->id,
                'transaction_for' => 'supplier',
                'transaction_for_id' => $request->supplier_id,
                'transaction_date' => $request->purchase_inv_date,
                'head_id' => AcHead::where('name', 'Expense')->value('id'),
                'transaction_amount_dr' => $request->transportation_cost,
                'transaction_amount_cr' => 0,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'purchase_invoice',
                'transaction_reference_id' => $purchaseInvoice->id,
                'transaction_for' => 'supplier',
                'transaction_for_id' => $request->supplier_id,
                'transaction_date' => $request->purchase_inv_date,
                'head_id' => AcHead::where('name', 'Cash')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $request->transportation_cost,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);
        }





        // Step 9: Save PurchaseInvoicePayment
        if ($paidAmount > 0) {
            PurchaseInvoicePayment::create([
                'purchase_inv_id' => $purchaseInvoice->id,
                'party_id' => $request->supplier_id,
                'branch_id' => $request->branch_id,
                'purchase_inv_payment_date' => $request->purchase_inv_date,
                'purchase_inv_payment_amount' => $paidAmount > $request->purchase_inv_neet_amount ? $request->purchase_inv_neet_amount : $paidAmount,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);
        }




        return redirect()->route('purchase_invoices.index')->with('success', 'Purchase invoice created successfully.');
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

    public function destroy($id)
    {
        $invoice = PurchaseInvoice::findOrFail($id);

        $invoice->status = 9;
        $invoice->save();
        return redirect()->route('purchase_invoices.index')->with('success', 'Purchase invoice marked as deleted.');
    }

    public function show($id)
    {

        $invoice = PurchaseInvoice::with([
            'branch',
            'supplier',
            'items.product',
            'createdBy',
            'updatedBy'
        ])->withSum(['payments' => function ($query) {
            $query->where('status', '!=', 9);
        }], 'purchase_inv_payment_amount')->findOrFail($id);

        // Fetch payment details from ac_bank_book and ac_cash_book
        $mfsPaymentsSum = AcBankBook::where('bank_reference', 'purchase_invoice')
            ->where('bank_reference_id', $id)
            ->where('bank_transaction_type', 'mfs')
            ->sum('bank_transaction_amount_out');
        $bankPaymentsSum = AcBankBook::where('bank_reference', 'purchase_invoice')
            ->where('bank_reference_id', $id)
            ->where('bank_transaction_type', '!=', 'mfs')
            ->sum('bank_transaction_amount_out');
        $cashPaymentsSum = AcCashBook::where('cash_reference', 'purchase_invoice')
            ->where('cash_reference_id', $id)
            ->sum('cash_transaction_amount_out');
        $totalPaid = $cashPaymentsSum + $mfsPaymentsSum + $bankPaymentsSum;
        if ($invoice->purchase_inv_neet_amount > $totalPaid) {
            $dueAmount = $invoice->purchase_inv_neet_amount - $totalPaid;
        } else {
            $dueAmount = 0;
        }


        return Inertia::render('Purchase/PurchaseInvoiceView', [
            'invoice' => $invoice,
            'bankPayments' => $bankPaymentsSum,
            'cashPayments' => $cashPaymentsSum,
            'mfsPayments' => $mfsPaymentsSum,
            'totalPaid' => $totalPaid,
            'dueAmount' => $dueAmount,
            'loggedInUser' => Auth::user(),
            'companyName' => CompanySetup::first()->select('company_name')->get(),
        ]);
    }
}
