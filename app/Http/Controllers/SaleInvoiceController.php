<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;
use Carbon\Carbon;

use App\Models\SaleInvoice;
use App\Models\Branch;
use App\Models\Party;
use App\Models\PartyType;
use App\Models\Note;
use App\Models\Store;
use App\Models\Batch;
use App\Models\SaleInvoiceItem;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\User;
use App\Models\AcTransaction;
use App\Models\AcBankAccount;
use App\Models\AcHead;
use App\Models\Product;
use App\Models\SaleInvoicePayment;
use App\Models\Shade;
use App\Models\StoreLog;
use App\Models\ShadeStoreLog;
use App\Models\ShadeStore;

class SaleInvoiceController extends Controller
{
    public function index(Request $request)


    {
        //return response()->json($request->all());
        $filters = $request->only(['party_id', 'status', 'start_date', 'end_date']);

        $query = SaleInvoice::query()
            ->where('status', '!=', 9)
            ->with([
                'branch',
                'party', // Changed from 'supplier' to 'party' to match schema
                'note',
                'createdBy',
                'updatedBy',
                'items.product.store' // Eager load items, their products, and store data
            ])
            ->when($filters['party_id'] ?? null, fn($q, $party_id) => $q->where('party_id', $party_id))
            ->when($filters['start_date'] ?? null, function ($q, $start) {
                $q->where('sale_inv_date', '>=', Carbon::parse($start)->startOfDay());
            })
            ->when($filters['end_date'] ?? null, function ($q, $end) {
                $q->where('sale_inv_date', '<=', Carbon::parse($end)->endOfDay());
            });


        if (!empty($filters['sale_type'])) {
            if ($filters['sale_type'] === 'CBF') {
                $query->whereNotNull('shade_id');
            } elseif ($filters['sale_type'] === 'General') {
                $query->whereNull('shade_id');
            }
        }

        $saleInvoices = $query->paginate(10000); // Use paginate instead of get for better performance

        // Fetch products with name, price, and quantity from stores
        $products = Store::query()
            ->join('products', 'stores.product_id', '=', 'products.id')
            ->select(
                'products.id',
                'products.product_name',
                'stores.last_sale_price',
                'stores.stock_quantity'
            )
            ->when($filters['branch_id'] ?? null, fn($q, $branch_id) => $q->where('stores.branch_id', $branch_id))
            ->get();

        return Inertia::render('Sales/SaleInvoice', [
            'data' => $saleInvoices,
            'branches' => Branch::select('id', 'branch_name as name')->get(),
            'bankAccount' => AcBankAccount::where('bank_account_type', '!=', '6')->select('id', 'bank_account_title')->get(),
            'party' =>  Party::whereHas('partyType', function ($query) {
                $query->where('party_type_title', 'Customer')
                    ->orWhere('party_type_title', 'customer');
            })->select('id', 'party_name')->get(),
            'khamari' =>  Party::whereHas('partyType', function ($query) {
                $query->whereRaw('LOWER(party_type_title) = ?', ['khamari']); // case-insensitive match
            })->get(),

            'shade' => Shade::select('id', 'shade_name', 'khamari_id')->get(),

            'products' => $products, // Pass products data
            'filters' => $filters,
        ]);
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

        $type = $request->shade_id ? 'khamari' : 'customer';
        $batchId = null;
        if ($request->shade_id) {
            $shadeInfo = Shade::where('id', $request->shade_id)->first();
            $batchId = $shadeInfo->active_batch_id;
        }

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



        // 1. Create Sale Invoice
        $saleInvoice = new SaleInvoice();
        $saleInvoice->branch_id = $request->branch_id;
        $saleInvoice->shade_id = $request->shade_id;
        $saleInvoice->batch_id = $request->batch_id;
        $saleInvoice->party_id = $request->party_id;
        $saleInvoice->sale_inv_memo_no = $request->sale_inv_memo_no;
        $saleInvoice->sale_inv_date = $request->sale_inv_date;
        $saleInvoice->sale_inv_gross_amount = $request->sale_inv_gross_amount ?? 0;
        $saleInvoice->slae_inv_vat_amount = $request->sale_inv_vat_amount ?? 0;
        $saleInvoice->slae_inv_gst_amount = $request->sale_inv_gst_amount ?? 0;
        $saleInvoice->sale_inv_discount_percent = $request->sale_inv_discount_percent ?? 0;
        $saleInvoice->sale_inv_discount_amount = $request->sale_inv_discount_amount ?? 0;
        $saleInvoice->sale_inv_adjustment_up_amount = $request->sale_inv_adjustment_up_amount ?? 0;
        $saleInvoice->sale_inv_adjustment_down_amount = $request->sale_inv_adjustment_down_amount ?? 0;
        $saleInvoice->sale_inv_neet_amount = $request->sale_inv_neet_amount ?? 0;
        $saleInvoice->sale_inv_paid_amount = $request->sale_inv_paid_amount ?? 0;
        $saleInvoice->sale_inv_due_amount = $request->sale_inv_due_amount ?? 0;
        $saleInvoice->sale_inv_return_amount = $request->sale_inv_return_amount ?? 0;
        $saleInvoice->status = $request->status ?? 1;
        $saleInvoice->created_by = Auth::id();
        $saleInvoice->updated_by = Auth::id();
        $saleInvoice->save();

        if ($paidAmount > 0) {
            $saleInvoicePayment = new SaleInvoicePayment();
            $saleInvoicePayment->branch_id = $request->branch_id;
            $saleInvoicePayment->sale_inv_id = $saleInvoice->id;
            $saleInvoicePayment->party_id = $saleInvoice->party_id;
            $saleInvoicePayment->sale_payment_date = $request->sale_inv_date;
            $saleInvoicePayment->sale_payment_amount = $paidAmount <= $request->sale_inv_neet_amount ? $paidAmount : $request->sale_inv_neet_amount;
            $saleInvoicePayment->note_id = null;
            $saleInvoicePayment->created_by = Auth::id();
            $saleInvoicePayment->updated_by = Auth::id();
            $saleInvoicePayment->status = 1;
            $saleInvoicePayment->save();
        }


        // 2. Create Sale Invoice Items
        foreach ($request->items as $item) {
            $saleInvoiceItem = new SaleInvoiceItem();
            $saleInvoiceItem->sale_inv_id = $saleInvoice->id;
            $saleInvoiceItem->product_id = $item['product_id'];
            $saleInvoiceItem->product_quantity = $item['purchase_prduct_quantity'];
            $saleInvoiceItem->sale_inv_item_price = $item['last_sale_price'];
            $saleInvoiceItem->sale_inv_item_setup_discount = 0;
            $saleInvoiceItem->sale_inv_item_sale_discount = 0;
            $saleInvoiceItem->created_by = Auth::id();
            $saleInvoiceItem->updated_by = Auth::id();
            $saleInvoiceItem->status = 1;
            $saleInvoiceItem->save();

            // 3. Update Store
            $stock = Store::where('product_id', $item['product_id'])
                ->first();
            if ($stock) {
                $stock->stock_quantity -= $item['purchase_prduct_quantity'];
                $stock->last_sale_price = $item['last_sale_price'];
                $stock->save();

                // Create store log for sale (outflow)
                $storeLog = new StoreLog();
                $storeLog->branch_id = $stock->branch_id;
                $storeLog->product_id = $stock->product_id;
                $storeLog->store_log_reference = 'sale_invoice';
                $storeLog->store_log_reference_id = $saleInvoice->id;
                $storeLog->store_log_event = 'sale';
                $storeLog->store_log_event_id = $stock->id;
                $storeLog->store_log_out_quantity = $item['purchase_prduct_quantity'];
                $storeLog->store_log_in_quantity = 0;
                $storeLog->average_buy_price = $stock->average_buy_price ?? 0;
                $storeLog->product_mrp = $stock->last_buy_price ?? 0;
                $storeLog->sale_inv_item_price = $item['last_sale_price'] ?? 0;
                $storeLog->whole_sale_price = $stock->average_whole_sale_price ?? 0;
                $storeLog->status = 1;
                $storeLog->save();
            }
            if ($type == 'khamari') {
                if ($request->batch_id) {
                    $batch = Batch::where('id', $request->batch_id)->first();
                    $batch->status = 2;
                    $batch->save();
                }
                $shadeStock = ShadeStore::where('product_id', $item['product_id'])
                    ->where('shade_id', $request->shade_id)
                    ->when($request->batch_id, function ($query) use ($request) {
                        $query->where('batch_id', $request->batch_id);
                    }, function ($query) {
                        $query->whereNull('batch_id');
                    })
                    ->first();

                if (!$shadeStock) {
                    $shadeStock = ShadeStore::create([
                        'branch_id'                     => $request->branch_id,
                        'shade_id'                      => $request->shade_id,
                        'batch_id'                      => $request->batch_id,
                        'product_id'                    => $item['product_id'],
                        'shade_minimum_stock_quantity' => 5,
                        'shade_average_buy_price'      => $item['last_sale_price'],
                        'shade_average_sale_price'     => 0,
                        'shade_average_mrp'            => 0,
                        'shade_average_whole_sale_price' => 0,
                        'shade_last_buy_price'         =>  $item['last_sale_price'],
                        'shade_last_mrp'               => 0,
                        'shade_last_sale_price'        => 0,
                        'shade_last_whole_sale_price'  => 0,
                        'shade_stock_quantity'         => $item['purchase_prduct_quantity'],
                        'updated_by'                   => Auth::id(),
                        'status'                       => 1,
                    ]);

                    ShadeStoreLog::create([
                        'branch_id'                     => $request->branch_id,
                        'shade_id'                      => $request->shade_id,
                        'batch_id'                      => $request->batch_id,
                        'product_id'                    => $item['product_id'],
                        'shade_store_log_reference'     => 'sale_invoice', // or any custom string
                        'store_log_reference_id'        => $saleInvoice->id ?? null,
                        'shade_average_buy_price'       => $shadeStock->shade_average_buy_price,
                        'shade_product_mrp'             => $item['last_sale_price'] ?? 0,
                        'shade_sale_inv_item_price'     => $item['last_sale_price'] ?? 0,
                        'shade_whole_sale_price'        => $item['product_whole_sale_price'] ?? 0,
                        'shade_store_log_in_quantity'   => $item['purchase_prduct_quantity'],
                        'shade_store_log_out_quantity'  => 0,
                        'note_id'                       => $request->note_id ?? null,
                        'created_by'                    => Auth::id(),
                        'updated_by'                    => Auth::id(),
                        'status'                        => 1,
                    ]);
                } else {
                    $oldQty      = $shadeStock->shade_stock_quantity;
                    $oldBuyPrice = $shadeStock->shade_average_buy_price ?? 0;

                    $newQty = $oldQty + $item['purchase_prduct_quantity'];
                    $newAvgBuyPrice = $newQty > 0
                        ? (($oldBuyPrice * $oldQty) + ($item['last_sale_price'] * $item['purchase_prduct_quantity'])) / $newQty
                        : $item['last_sale_price'];

                    $shadeStock->shade_stock_quantity          = $newQty;
                    $shadeStock->shade_last_buy_price          = $item['last_sale_price'];
                    $shadeStock->shade_last_mrp                = $item['product_mrp'] ?? 0;
                    $shadeStock->shade_last_sale_price         = $item['product_sale_price'] ?? 0;
                    $shadeStock->shade_last_whole_sale_price   = $item['product_whole_sale_price'] ?? 0;
                    $shadeStock->shade_average_buy_price       = $newAvgBuyPrice;
                    $shadeStock->shade_average_mrp             = $item['product_mrp'] ?? 0;
                    $shadeStock->shade_average_sale_price      = $item['product_sale_price'] ?? 0;
                    $shadeStock->shade_average_whole_sale_price = $item['product_whole_sale_price'] ?? 0;
                    $shadeStock->updated_by                    = Auth::id();
                    $shadeStock->save();
                    ShadeStoreLog::create([
                        'branch_id'                     => $request->branch_id,
                        'shade_id'                      => $request->shade_id,
                        'batch_id'                      => $request->batch_id,
                        'product_id'                    => $item['product_id'],
                        'shade_store_log_reference'     => 'sale_invoice', // or any custom string
                        'store_log_reference_id'        => $saleInvoice->id ?? null,
                        'shade_average_buy_price'       => $shadeStock->shade_average_buy_price,
                        'shade_product_mrp'             => $item['product_mrp'] ?? 0,
                        'shade_sale_inv_item_price'     => $item['product_sale_price'] ?? 0,
                        'shade_whole_sale_price'        => $item['product_whole_sale_price'] ?? 0,
                        'shade_store_log_in_quantity'   => $item['purchase_prduct_quantity'],
                        'shade_store_log_out_quantity'  => 0,
                        'note_id'                       => $request->note_id ?? null,
                        'created_by'                    => Auth::id(),
                        'updated_by'                    => Auth::id(),
                        'status'                        => 1,
                    ]);
                }
            }
        }

        // Initialize variables for payment tracking
        $totalPaid = 0;


        // 4. Save Cash Payment (AcCashBook)
        if ($cashAmount > 0) {
            $cashBook = AcCashBook::create([
                'branch_id' => $request->branch_id,
                'cash_reference' => 'sale_invoice',
                'cash_reference_id' => $saleInvoice->id,
                'cash_transaction_for' => 'Party',
                'cash_transaction_for_id' => $request->party_id,
                'cash_transaction_date' => $request->sale_inv_date,
                'cash_transaction_amount_in' => $cashAmount,
                'cash_transaction_amount_out' => 0,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'cash_book_id' => $cashBook->id,
                'transaction_reference' => 'sale_invoice',
                'transaction_reference_id' => $saleInvoice->id,
                'transaction_for' => 'Party',
                'transaction_for_id' => $request->party_id,
                'transaction_date' => $request->sale_inv_date,
                'head_id' => AcHead::where('name', 'Cash')->value('id'),
                'transaction_amount_dr' => $cashAmount,
                'transaction_amount_cr' => 0,
                'note_id' => $request->note_id,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);
        }

        // 5. Save MFS Payment (AcBankBook)
        foreach ($mfsAmounts as $type => $amount) {
            if ($amount > 0 && !empty($request->mfs[$type]['transaction_number'])) {
                $mfsBook = AcBankBook::create([
                    'branch_id' => $request->branch_id,
                    'bank_ac_id' => $request->mfs[$type]['receiver_account_id'],
                    'bank_reference' => 'sale_invoice',
                    'bank_reference_id' => $saleInvoice->id,
                    'bank_transaction_for' => 'Party',
                    'bank_transaction_for_id' => $request->party_id,
                    'bank_transaction_date' => $request->sale_inv_date,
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
                    'transaction_reference' => 'sale_invoice',
                    'transaction_reference_id' => $saleInvoice->id,
                    'transaction_for' => 'Party',
                    'transaction_for_id' => $request->party_id,
                    'transaction_date' => $request->sale_inv_date,
                    'head_id' => AcHead::where('name', 'MFS')->value('id'),
                    'transaction_amount_dr' =>  $amount,
                    'transaction_amount_cr' => 0,
                    'note_id' => $request->note_id,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                ]);
            }
        }

        // 6. Save Bank Payment (AcBankBook)
        foreach ($bankAmounts as $method => $amount) {
            if ($amount > 0) {
                $bankBookData = [
                    'branch_id' => $request->branch_id,
                    'bank_ac_id' => $request->bank[$method]['receiver_account_id'],
                    'bank_reference' => 'sale_invoice',
                    'bank_reference_id' => $saleInvoice->id,
                    'bank_transaction_for' => 'Party',
                    'bank_transaction_for_id' => $request->party_id,
                    'bank_transaction_date' => $request->sale_inv_date,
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
                    $bankBookData['client_cheque_date'] = $request->sale_inv_date;
                }

                $bankBook = AcBankBook::create($bankBookData);

                AcTransaction::create([
                    'branch_id' => $request->branch_id,
                    'bank_book_id' => $bankBook->id,
                    'transaction_reference' => 'sale_invoice',
                    'transaction_reference_id' => $saleInvoice->id,
                    'transaction_for' => 'Party',
                    'transaction_for_id' => $request->party_id,
                    'transaction_date' => $request->sale_inv_date,
                    'head_id' => AcHead::where('name', 'Bank')->value('id'),
                    'transaction_amount_dr' => $amount,
                    'transaction_amount_cr' => 0,
                    'note_id' => $request->note_id,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                ]);
            }
        }


        // Due (if any) debit entry
        $dueAmount = $request->sale_inv_neet_amount - $paidAmount;

        if ($dueAmount > 0) {
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'sale_invoice',
                'transaction_reference_id' => $saleInvoice->id,
                'transaction_for' => $type,
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->sale_inv_date,
                'head_id' => AcHead::where('name', 'Customer-Receivable')->value('id'),
                'transaction_amount_dr' => $dueAmount,
                'transaction_amount_cr' => 0,
                'note_id' => null,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);
        }

        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'sale_invoice',
            'transaction_reference_id' => $saleInvoice->id,
            'transaction_for' => $type,
            'transaction_for_id' => $request->party_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->sale_inv_date,
            'head_id' => AcHead::where('name', 'Stock-Sale')->value('id'),
            'transaction_amount_dr' => 0,
            'transaction_amount_cr' => $request->sale_inv_neet_amount,
            'note_id' => null,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);

        // 8. Create Sale Invoice Payment Record
        if ($request->sale_inv_return_amount > 0) {
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'sale_invoice',
                'transaction_reference_id' => $saleInvoice->id,
                'transaction_for' => $type,
                'transaction_for_id' => $request->party_id,
                'transaction_event' => null,
                'transaction_event_id' => null,
                'transaction_date' => $request->sale_inv_date,
                'head_id' => AcHead::where('name', 'Cash')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $request->sale_inv_return_amount,
                'note_id' => null,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);

            $cashBook = AcCashBook::create([
                'branch_id' => $request->branch_id,
                'cash_reference' => 'sale_invoice',
                'cash_reference_id' => $saleInvoice->id,
                'cash_transaction_for' => 'Party',
                'cash_transaction_for_id' => $request->party_id,
                'cash_transaction_date' => $request->sale_inv_date,
                'cash_transaction_amount_in' => 0,
                'cash_transaction_amount_out' =>   $request->sale_inv_return_amount,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);
        }

        return redirect()->route('sale_invoices.index')->with('success', 'Sale invoice created successfully.');
    }

    /**
     * Calculate the average sale price for a stock item
     */
    private function calculateAverageSalePrice($stock, $item)
    {
        $currentTotalValue = $stock->average_sale_price * $stock->stock_quantity;
        $newTotalValue = $currentTotalValue + ($item['last_sale_price'] * $item['purchase_prduct_quantity']);
        $newTotalQuantity = $stock->stock_quantity + $item['purchase_prduct_quantity'];

        return $newTotalQuantity > 0 ? ($newTotalValue / $newTotalQuantity) : $stock->average_sale_price;
    }


    public function show($id)
    {
        $invoice = SaleInvoice::with([
            'branch',
            'party',
            'items.product',
            'createdBy',
            'updatedBy'
        ])->withSum(['payments' => function ($query) {
            $query->where('status', '!=', 9); // Exclude deleted payments
        }], 'sale_payment_amount')->findOrFail($id);

        // Fetch payment details from bank_book and cash_book
        $bankPaymentsSum = AcBankBook::where('bank_reference', 'sale_invoice')->where('bank_reference_id', $id)->where('bank_transaction_type', '!=', 'mfs')->sum('bank_transaction_amount_in');
        $mfsPaymentsSum = AcBankBook::where('bank_reference', 'sale_invoice')->where('bank_reference_id', $id)->where('bank_transaction_type', 'mfs')->sum('bank_transaction_amount_in');
        $cashPaymentsSum = AcCashBook::where('cash_reference', 'sale_invoice')->where('cash_reference_id', $id)->sum('cash_transaction_amount_in');
        $totalPaid = $bankPaymentsSum + $cashPaymentsSum + $mfsPaymentsSum; // Adjust based on your model
        if ($invoice->purchase_inv_neet_amount > $totalPaid) {
            $dueAmount = $invoice->purchase_inv_neet_amount - $totalPaid;
        } else {
            $dueAmount = 0;
        }

        return Inertia::render('Sales/SaleInvoiceView', [
            'invoice' => $invoice,
            'bankPayments' => $bankPaymentsSum,
            'cashPayments' => $cashPaymentsSum,
            'mfsPayments' => $mfsPaymentsSum,
            'totalPaid' => $totalPaid,
            'dueAmount' => $dueAmount,
            'loggedInUser' => Auth::user(), //
        ]);
    }

    public function destroy($id)
    {
        $invoice = SaleInvoice::findOrFail($id);

        $invoice->status = 9;
        $invoice->save();
        return redirect()->route('sale_invoices.index')->with('success', 'Sale invoice marked as deleted.');
    }
}
