<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class PurchaseInvoicePaymentController extends Controller
{
    //public function store(Request $request)
    //{
    //    //return response()->json($request->all());
    //    $paidAmount = $request->bank['amount'] + $request->cash['amount'] + $request->mfs['amount'];

    //    // Validate main invoice and items
    //    $validated = $request->validate([
    //        'branch_id' => 'nullable',
    //        'supplier_id' => 'required',
    //        'purchase_chalan_number' => 'nullable|string|max:55|unique:purchase_invoices,purchase_chalan_number',
    //        'purhcase_chalan_date' => 'nullable|date',
    //        'purchase_inv_date' => 'required|date',
    //        'purchase_inv_gross_amount' => 'nullable|numeric|min:0',
    //        'purchase_inv_vat_amount' => 'nullable|numeric|min:0',
    //        'purchase_inv_tax_amount' => 'nullable|numeric|min:0',
    //        'purchase_inv_gst_amount' => 'nullable|numeric|min:0',
    //        'purchase_inv_adjustment_up_amount' => 'nullable|numeric|min:0',
    //        'purchase_inv_adjustment_down_amount' => 'nullable|numeric|min:0',
    //        'purchase_inv_discount_percent' => 'nullable|numeric|min:0',
    //        'purchase_inv_discount_amount' => 'nullable|numeric|min:0',
    //        'purchase_inv_neet_amount' => 'required|numeric|min:0',
    //        'note_id' => 'nullable',
    //        'items' => 'required|array|min:1',
    //        'items.*.product_id' => 'required',
    //        'items.*.purchase_prduct_quantity' => 'required|numeric|min:1',
    //        'items.*.purchase_price' => 'required|numeric|min:0',
    //    ]);

    //    // Step 1: Create PurchaseInvoice
    //    $purchaseInvoice = new PurchaseInvoice();
    //    $purchaseInvoice->fill($validated);
    //    $purchaseInvoice->created_by = Auth::id();
    //    $purchaseInvoice->purchase_inv_paid_amount = $paidAmount;
    //    $purchaseInvoice->updated_by = Auth::id();


    //    if ($paidAmount > $purchaseInvoice->purchase_inv_neet_amount) {
    //        $purchaseInvoice->purchase_inv_return_amount =  $paidAmount - $purchaseInvoice->purchase_inv_neet_amount;
    //    } else {
    //        $purchaseInvoice->purchase_inv_return_amount = 0;
    //    }
    //    $purchaseInvoice->save();
    //    $totalPaid = 0;

    //    // Main purchase debit entry
    //    AcTransaction::create([
    //        'branch_id' => $request->branch_id,
    //        //'cash_book_id' => 0,
    //        //'bank_book_id' => 0,
    //        'transaction_reference' => 'purchase_invoice',
    //        'transaction_reference_id' => $purchaseInvoice->id,
    //        'transaction_for' => 'supplier',
    //        'transaction_for_id' => $request->supplier_id,
    //        'transaction_event' => null,
    //        'transaction_event_id' => null,
    //        'transaction_date' => $request->purchase_inv_date,
    //        'head_id' => AcHead::where('name', 'Stock')->value('id'),
    //        'transaction_amount_dr' => $request->purchase_inv_neet_amount,
    //        'transaction_amount_cr' => 0,
    //        'note_id' => null,
    //    ]);

    //    // Step 2: Loop through items and save PurchaseInvoiceItems
    //    foreach ($request->items as $item) {
    //        $invoiceItem = new PurchaseInvoiceItem();
    //        $invoiceItem->purchase_inv_id = $purchaseInvoice->id;
    //        $invoiceItem->product_id = $item['product_id'];
    //        $invoiceItem->purchase_prduct_quantity = $item['purchase_prduct_quantity'];
    //        $invoiceItem->purchase_price = $item['purchase_price'];
    //        $invoiceItem->product_mrp = $item['product_mrp'] ?? 0;
    //        $invoiceItem->product_sale_price = $item['product_sale_price'] ?? 0;
    //        $invoiceItem->product_whole_sale_price = $item['product_whole_sale_price'] ?? 0;
    //        $invoiceItem->created_by = Auth::id();
    //        $invoiceItem->updated_by = Auth::id();
    //        $invoiceItem->status = 1;
    //        $invoiceItem->save();

    //        // Step 3: Update or Create ProductStore
    //        $store = Store::where('product_id', $item['product_id'])->first();

    //        if ($store) {
    //            $oldQty = $store->stock_quantity;
    //            $oldBuyPrice = $store->average_buy_price ?? 0;

    //            $newQty = $oldQty + $item['purchase_prduct_quantity'];
    //            $newAvgBuyPrice = $newQty > 0
    //                ? (($oldBuyPrice * $oldQty) + ($item['purchase_price'] * $item['purchase_prduct_quantity'])) / $newQty
    //                : $item['purchase_price'];

    //            $store->stock_quantity = $newQty;
    //            $store->last_buy_price = $item['purchase_price'];


    //            $store->last_mrp = $item['product_mrp'] ?? 0;
    //            $store->last_sale_price = $item['product_sale_price'] ?? 0;
    //            $store->last_whole_sale_price = $item['product_whole_sale_price'] ?? 0;
    //            $store->average_buy_price = $newAvgBuyPrice;
    //            $store->average_mrp = $item['product_mrp'] ?? 0;
    //            $store->average_sale_price = $item['product_sale_price'] ?? 0;
    //            $store->average_whole_sale_price = $item['product_whole_sale_price'] ?? 0;
    //            $store->save();

    //            // Create store log for update
    //            $storeLog = new StoreLog();
    //            $storeLog->branch_id = $store->branch_id;
    //            $storeLog->product_id = $store->product_id;
    //            $storeLog->store_log_reference = 'purchase_invoice';
    //            $storeLog->store_log_reference_id = $purchaseInvoice->id; 
    //            $storeLog->store_log_event = 'update';
    //            $storeLog->store_log_event_id = $store->id;
    //            $storeLog->store_log_in_quantity = $item['purchase_prduct_quantity']; 
    //            $storeLog->store_log_out_quantity = 0;
    //            $storeLog->average_buy_price = $newAvgBuyPrice;
    //            $storeLog->product_mrp = $item['purchase_price'] ?? 0;
    //            $storeLog->sale_inv_item_price = $item['product_sale_price'] ?? 0;
    //            $storeLog->whole_sale_price = $item['product_whole_sale_price'] ?? 0;
    //            $storeLog->created_by = Auth::id();
    //            $storeLog->updated_by = Auth::id();
    //            $storeLog->status = 2;
    //            $storeLog->save();
    //        } else {
    //            $store = new Store();
    //            $store->branch_id = $request->branch_id;
    //            $store->product_id = $item['product_id'];
    //            $store->minimum_stock_quantity = 0;
    //            $store->stock_quantity = $item['purchase_prduct_quantity'];
    //            $store->last_buy_price = $item['purchase_price'];
    //            $store->last_mrp = $item['purchase_price'] ?? 0;
    //            $store->last_sale_price = $item['product_sale_price'] ?? 0;
    //            $store->last_whole_sale_price = $item['product_whole_sale_price'] ?? 0;
    //            $store->average_buy_price = $item['purchase_price'];
    //            $store->average_mrp = $item['purchase_price'] ?? 0;
    //            $store->average_sale_price = $item['product_sale_price'] ?? 0;
    //            $store->average_whole_sale_price = $item['product_whole_sale_price'] ?? 0;
    //            $store->status = 1;
    //            $store->save();

    //            // Create store log for creation
    //            $storeLog = new StoreLog();
    //            $storeLog->branch_id = $store->branch_id;
    //            $storeLog->product_id = $store->product_id;
    //            $storeLog->store_log_reference = 'purchase_invoice';
    //            $storeLog->store_log_reference_id = $purchaseInvoice->id;
    //            $storeLog->store_log_event = 'create';
    //            $storeLog->store_log_event_id = $store->id;
    //            $storeLog->store_log_in_quantity = $item['purchase_prduct_quantity'];
    //            $storeLog->store_log_out_quantity = 0;
    //            $storeLog->average_buy_price = $item['purchase_price'];
    //            $storeLog->product_mrp = $item['purchase_price'] ?? 0;
    //            $storeLog->sale_inv_item_price = $item['product_sale_price'] ?? 0;
    //            $storeLog->whole_sale_price = $item['product_whole_sale_price'] ?? 0;
    //            $storeLog->created_by = Auth::id(); 
    //            $storeLog->updated_by = Auth::id();
    //            $storeLog->status = 2;
    //            $storeLog->save();
    //        }
    //    }

    //    // 4. Save Cash Payment (AcCashBook)
    //    if (!empty($request->cash['amount']) && !empty($request->cash['date'])) {
    //        $cashBook = new AcCashBook();
    //        $cashBook->branch_id = $request->branch_id;
    //        //$cashBook->cash_ac_id = 1; 
    //        $cashBook->cash_reference = 'purchase_invoice';
    //        $cashBook->cash_reference_id = $purchaseInvoice->id;
    //        $cashBook->cash_transaction_for = 'party';
    //        $cashBook->cash_transaction_for_id = $request->supplier_id;
    //        $cashBook->cash_transaction_event = null;
    //        $cashBook->cash_transaction_event_id = null;
    //        $cashBook->cash_transaction_date = $request->cash['date'];
    //        $cashBook->cash_transaction_amount_in = 0;
    //        $cashBook->cash_transaction_amount_out = $request->cash['amount'];
    //        $cashBook->note_id = null;
    //        $cashBook->created_by =  Auth::id();
    //        $cashBook->updated_by =  Auth::id();
    //        $cashBook->status = 1;
    //        $cashBook->save();

    //        AcTransaction::create([
    //            'branch_id' => $request->branch_id,
    //            'cash_book_id' => $cashBook->id ?? null,
    //            //'bank_book_id' => 0,
    //            'transaction_reference' => 'purchase_invoice',
    //            'transaction_reference_id' => $purchaseInvoice->id,
    //            'transaction_for' => 'supplier',
    //            'transaction_for_id' => $request->supplier_id,
    //            'transaction_event' => null,
    //            'transaction_event_id' => null,
    //            'transaction_date' => $request->cash['date'],
    //            'head_id' => AcHead::where('name', 'Cash')->value('id'),
    //            'transaction_amount_dr' => 0,
    //            'transaction_amount_cr' => $request->cash['amount'],
    //            'note_id' => null,
    //        ]);
    //        $totalPaid += $request->cash['amount'];
    //    }

    //    // 5. Save MFS Payment (AcBankBook)
    //    if (!empty($request->mfs['type'])) {
    //        $mfsBook = new AcBankBook();
    //        $mfsBook->branch_id = $request->branch_id;
    //        $mfsBook->bank_ac_id =  $request->mfs['receiver_account_id'];; // Set if applicable
    //        $mfsBook->bank_reference = 'purchase_invoice';
    //        $mfsBook->bank_reference_id = $purchaseInvoice->id;
    //        $mfsBook->bank_transaction_for = 'supplier';
    //        $mfsBook->bank_transaction_for_id = $request->supplier_id;
    //        $mfsBook->bank_transaction_event = null;
    //        $mfsBook->bank_transaction_event_id = null;
    //        $mfsBook->bank_transaction_date = $request->mfs['date'];
    //        $mfsBook->bank_transaction_type = 'mfs';
    //        $mfsBook->client_bank_name =  $request->mfs['type'];
    //        $mfsBook->client_bank_account = $request->mfs['client_number'];
    //        $mfsBook->client_cheque_no = null;
    //        $mfsBook->client_cheque_date = null;
    //        $mfsBook->bank_cheque_action = null;
    //        $mfsBook->bank_cheque_action_date = null;
    //        $mfsBook->bank_transaction_number = $request->mfs['transaction_number'];
    //        $mfsBook->bank_transaction_amount_in = 0;
    //        $mfsBook->bank_transaction_amount_out = $request->mfs['amount'];
    //        $mfsBook->note_id = null;
    //        $mfsBook->created_by =  Auth::id();
    //        $mfsBook->updated_by =  Auth::id();
    //        $mfsBook->status = 1;
    //        $mfsBook->save();

    //        AcTransaction::create([
    //            'branch_id' => $request->branch_id,
    //            //'cash_book_id' => 0,
    //            'bank_book_id' => $mfsBook->id ?? null,
    //            'transaction_reference' => 'purchase_invoice',
    //            'transaction_reference_id' => $purchaseInvoice->id,
    //            'transaction_for' => 'supplier',
    //            'transaction_for_id' => $request->supplier_id,
    //            'transaction_event' => null,
    //            'transaction_event_id' => null,
    //            'transaction_date' => $request->mfs['date'],
    //            'head_id' => AcHead::where('name', 'MFS')->value('id'),
    //            'transaction_amount_dr' => 0,
    //            'transaction_amount_cr' => $request->mfs['amount'],
    //            'note_id' => null,
    //        ]);
    //        $totalPaid += $request->mfs['amount'];
    //    }

    //    // 6. Save Bank Payment (AcBankBook)
    //    if (!empty($request->bank['method'])) {

    //        $bankBook = new AcBankBook();
    //        $bankBook->branch_id = $request->branch_id;
    //        $bankBook->bank_ac_id = $request->bank['receiver_account_id']; // nullable
    //        $bankBook->bank_reference = 'purchase_invoice';
    //        $bankBook->bank_reference_id = $purchaseInvoice->id;
    //        $bankBook->bank_transaction_for = 'supplier';
    //        $bankBook->bank_transaction_for_id = $request->supplier_id;
    //        $bankBook->bank_transaction_event = null;
    //        $bankBook->bank_transaction_event_id = null;
    //        $bankBook->bank_transaction_date = $request->bank['method'] == 'cheque' ? null : $request->bank['date'];
    //        $bankBook->bank_transaction_type = $request->bank['method'];

    //        $bankBook->client_bank_name =  $request->bank['client_bank_name'];
    //        $bankBook->client_bank_account = $request->bank['client_bank_account'];
    //        $bankBook->client_cheque_no = $request->bank['cheque_number'];
    //        $bankBook->client_cheque_date = $request->bank['method'] == 'cheque' ? $request->bank['date'] : null;
    //        $bankBook->bank_cheque_action = $request->bank['method'] == 'cheque' ? null : 'approved';
    //        $bankBook->bank_cheque_action_date = null;
    //        $bankBook->bank_transaction_number = $request->bank['transaction_number'] ?? null;
    //        $bankBook->bank_transaction_amount_in = 0;
    //        $bankBook->bank_transaction_amount_out = $request->bank['amount'];
    //        $bankBook->note_id = null;
    //        $bankBook->created_by = Auth::id();
    //        $bankBook->updated_by = Auth::id();
    //        $bankBook->status = 1;
    //        $bankBook->save();


    //        AcTransaction::create([
    //            'branch_id' => $request->branch_id,
    //            'bank_book_id' => $bankBook->id ?? null,
    //            'transaction_reference' => 'purchase_invoice',
    //            'transaction_reference_id' => $purchaseInvoice->id,
    //            'transaction_for' => 'supplier',
    //            'transaction_for_id' => $request->supplier_id,
    //            'transaction_event' => null,
    //            'transaction_event_id' => null,
    //            'transaction_date' => $request->bank['date'],
    //            'head_id' => AcHead::where('name', 'Bank')->value('id'),
    //            'transaction_amount_dr' => 0,
    //            'transaction_amount_cr' => $request->bank['amount'],
    //            'note_id' => null,
    //        ]);
    //        $totalPaid += $request->bank['amount'];
    //    }

    //    // Due (if any) credit entry
    //    $dueAmount = $request->purchase_inv_neet_amount - $totalPaid;

    //    if ($dueAmount > 0) {
    //        AcTransaction::create([
    //            'branch_id' => $request->branch_id,
    //            //'cash_book_id' => 0,
    //            //'bank_book_id' => 0,
    //            'transaction_reference' => 'purchase_invoice',
    //            'transaction_reference_id' => $purchaseInvoice->id,
    //            'transaction_for' => 'supplier',
    //            'transaction_for_id' => $request->supplier_id,
    //            'transaction_event' => null,
    //            'transaction_event_id' => null,
    //            'transaction_date' => $request->purchase_inv_date,
    //            'head_id' => AcHead::where('name', 'Supplier-Payable')->value('id'),
    //            'transaction_amount_dr' => 0,
    //            'transaction_amount_cr' => $dueAmount,
    //            'note_id' => null,
    //        ]);
    //        $purchaseInvoice->purchase_inv_due_amount = $dueAmount;
    //        $purchaseInvoice->save();
    //    }
    //    if ($totalPaid > $request->purchase_inv_neet_amount) {
    //        $acHead = AcHead::whereRaw('LOWER(name) = ?', [strtolower('Supplier-Payable')])->first();
    //        if (!$acHead) {
    //            $acHead = AcHead::create([
    //                'name' => 'Supplier-Payable',
    //            ]);
    //        }
    //        AcTransaction::create([
    //            'branch_id' => $request->branch_id,
    //            'transaction_reference' => 'purchase_invoice',
    //            'transaction_reference_id' => $purchaseInvoice->id,
    //            'transaction_for' => 'supplier',
    //            'transaction_for_id' => $request->supplier_id,
    //            'transaction_event' => null,
    //            'transaction_event_id' => null,
    //            'transaction_date' => $request->purchase_inv_date,
    //            'head_id' => $acHead->id,
    //            'transaction_amount_dr' => $dueAmount,
    //            'transaction_amount_cr' => 0,
    //            'note_id' => null,
    //        ]);

    //        $payment = new PurchaseInvoicePayment();

    //        $payment->purchase_inv_id = $purchaseInvoice->id;
    //        $payment->party_id = $request->supplier_id;
    //        $payment->branch_id = $purchaseInvoice->branch_id;
    //        $payment->purchase_inv_payment_date = $purchaseInvoice->purchase_inv_date;
    //        $payment->purchase_inv_payment_amount = $totalPaid > $request->purchase_inv_neet_amount;
    //        $payment->save();
    //    }else {
    //        $payment = new PurchaseInvoicePayment();
    //        $payment->purchase_inv_id = $purchaseInvoice->id;
    //        $payment->party_id = $request->supplier_id;
    //        $payment->branch_id = $purchaseInvoice->branch_id;
    //        $payment->purchase_inv_payment_date = $purchaseInvoice->purchase_inv_date;
    //        $payment->purchase_inv_payment_amount = $paidAmount;
    //        $payment->save();
    //    }





    //    return redirect()->route('purchase_invoices.index')->with('success', 'Purchase invoice created successfully.');
    //}
}
