<?php

namespace App\Http\Controllers;

use App\Models\AcBankAccount;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\AcTransaction;
use App\Models\SaleInvoicePayment;
use App\Models\EggSale;
use App\Models\Batch;
use App\Models\Product;
use App\Models\ShadeStore;
use App\Models\EggCollection;
use App\Models\Party;
use App\Models\PurchaseInvoice;
use App\Models\PurchaseInvoiceItem;
use App\Models\SaleInvoice;
use App\Models\SaleInvoiceItem;
use App\Models\Shade;
use App\Models\ShadeStoreLog;
use App\Models\Store;
use App\Models\StoreLog;
use App\Models\User;
use App\Models\CompanySetup;
use App\Models\EggSaleList;


use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;


class EggSaleController extends Controller
{
    public function index(Request $request)
    {

        $eggSale = EggSale::with(['shade', 'batch', 'party', 'deliveryBy', 'seller', 'product'])->get();

        $products = Product::whereHas('productType', function ($query) {
            $query->whereRaw('LOWER(product_category_name) = ?', ['harvest']);
        })->get();

        //if ($products->isEmpty()) {
        //    return response()->json(['message' => 'No products found with product type "harvest"'], 404);
        //}

        // Fetch all shades and map them
        $shades = Shade::select('id', 'shade_name')
            ->get()
            ->map(function ($shade) use ($products) {
                // Initialize result for this shade
                $result = [
                    'id' => $shade->id,
                    'shade_name' => $shade->shade_name,
                    'products' => []
                ];

                // Define possible egg types
                $eggTypes = ['A', 'B', 'C', 'D', 'E', 'F'];


                foreach ($products as $product) {
                    // Fetch all ShadeStore records for this shade + product (batchwise)
                    $shadeStores = ShadeStore::where('shade_id', $shade->id)
                        ->where('product_id', $product->id)
                        ->get();

                    // If no batch records, still add one "null batch" entry
                    if ($shadeStores->isEmpty()) {
                        $result['products'][] = [
                            'product_id' => $product->id,
                            'product_name' => $product->product_name,
                            'batch_id' => null,
                            'egg_quantity' => 0,
                            'shade_last_sale_price' => null,
                            'egg_quantities_by_type' => array_fill_keys($eggTypes, 0),
                        ];
                    } else {
                        foreach ($shadeStores as $shadeStore) {
                            // Get egg type quantities for this batch
                            $quantitiesByType = ShadeStoreLog::where('shade_id', $shade->id)
                                ->where('product_id', $product->id)
                                ->where('batch_id', $shadeStore->batch_id) // batch-wise
                                ->whereIn('product_type', $eggTypes)
                                ->groupBy('product_type')
                                ->selectRaw('product_type, SUM(shade_store_log_in_quantity - shade_store_log_out_quantity) as total_quantity')
                                ->pluck('total_quantity', 'product_type')
                                ->toArray();

                            // Initialize egg quantities
                            $eggQuantities = array_fill_keys($eggTypes, 0);
                            foreach ($quantitiesByType as $type => $quantity) {
                                $eggQuantities[$type] = (int) $quantity;
                            }

                            // Add batchwise product entry
                            $result['products'][] = [
                                'product_id' => $product->id,
                                'product_name' => $product->product_name,
                                'batch_id' => $shadeStore->batch_id,
                                'egg_quantity' => $shadeStore->shade_stock_quantity,
                                'shade_last_sale_price' => $shadeStore->shade_last_sale_price,
                                'egg_quantities_by_type' => $eggQuantities,
                            ];
                        }
                    }
                }

                return $result;
            });

        $batches = Batch::select('id', 'batch_title', 'production_item_type', 'shade_id')->get();
        $users = User::select('id', 'name')->get();
        $parties = Party::whereHas('partyType', function ($query) {
            $query->where('party_type_title', 'Customer')
                ->orWhere('party_type_title', 'customer');
        })->get();
        $products = Product::whereHas('productType', function ($query) {
            $query->whereRaw('LOWER(product_category_name) = ?', ['harvest']);
        })->get();
        $bankAccount = AcBankAccount::with('bank')->get();

        return Inertia::render('Harvest/HarvestSale', [
            'eggSale' => $eggSale,
            'shades' => $shades,
            'batches' => $batches,
            'users' => $users,
            'parties' => $parties,
            'bankAccount' => $bankAccount,
            'products' => $products,
        ]);
    }

    public function store(Request $request)
    {

        $khamari = Shade::where('id', $request->shade_id)->first();
        $batch = Batch::where('id', $request->batch_id)->first();
        $product = Product::where('id', $request->product_id)->first();
        $totalPaid = 0;
        $paidAmount =  ($request->bank['amount'] + $request->cash['amount'] + $request->mfs['amount']);

        $eggProduct = Product::where('id', $request->product_id)->first();

        $data = $request->validate([
            'shade_id' => 'required',
            'batch_id' => 'nullable',
            'party_id' => 'required',
            'product_id' => 'required',
            'egg_sale_date' => 'required|date',
            'egg_sale_category' => 'nullable|string|in:A,B,C,D,E,F',
            'egg_sale_quantity' => 'required|integer|min:0|max:9999999',
            'meat_weight' => 'nullable',
            'egg_sale_rate' => 'required|numeric|min:0',
            'egg_sale_collection_amount' => 'required|numeric|min:0',
            'egg_sale_by' => 'nullable',
            'branch_id' => 'nullable',
            'shade_minimum_stock_quantity' => 'nullable|integer|min:0',
            'shade_average_buy_price' => 'nullable|numeric|min:0',
            'shade_average_sale_price' => 'nullable|numeric|min:0',
            'shade_average_mrp' => 'nullable|numeric|min:0',
            'shade_average_whole_sale_price' => 'nullable|numeric|min:0',
            'shade_last_buy_price' => 'nullable|numeric|min:0',
            'shade_last_mrp' => 'nullable|numeric|min:0',
            'shade_last_sale_price' => 'nullable|numeric|min:0',
            'shade_last_whole_sale_price' => 'nullable|numeric|min:0',
        ]);
        // Create EggSale record
        $data['created_by'] = Auth::id();
        $data['updated_by'] = Auth::id();
        $data['status'] = 1;

        $purchaseInvoice = new PurchaseInvoice();
        $purchaseInvoice->supplier_id = $khamari->khamari_id;
        $purchaseInvoice->purhcase_chalan_date = $request->egg_sale_date;
        $purchaseInvoice->shade_id = $request->shade_id;
        $purchaseInvoice->batch_id = $request->batch_id;
        $purchaseInvoice->purchase_inv_date = $request->egg_sale_date;
        $purchaseInvoice->purchase_inv_gross_amount = $request->meat_weight * $batch->batch_fixed_cost_for_meat;
        $purchaseInvoice->purchase_inv_neet_amount = $request->meat_weight * $batch->batch_fixed_cost_for_meat;
        $purchaseInvoice->save();

        $invoiceItem = new PurchaseInvoiceItem();
        $invoiceItem->purchase_inv_id = $purchaseInvoice->id;
        $invoiceItem->product_id = $eggProduct->id;
        $invoiceItem->purchase_prduct_quantity = $request->egg_sale_quantity;
        $invoiceItem->meat_weight = $request->meat_weight;
        $invoiceItem->purchase_price = $batch->batch_fixed_cost_for_meat;
        $invoiceItem->product_mrp = 0;
        $invoiceItem->product_sale_price = 0;
        $invoiceItem->product_whole_sale_price = 0;
        $invoiceItem->created_by = Auth::id();
        $invoiceItem->updated_by = Auth::id();
        $invoiceItem->status = 1;
        $invoiceItem->save();



        $eggSale = EggSale::create($data);

        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'purchase_invoice',
            'transaction_reference_id' => $purchaseInvoice->id,
            'transaction_for' => 'supplier',
            'transaction_for_id' => $khamari->khamari_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->egg_sale_date,
            'head_id' => AcHead::where('name', 'Stock-Purchase')->value('id'),
            'transaction_amount_dr' =>   $request->meat_weight * $batch->batch_fixed_cost_for_meat,
            'transaction_amount_cr' => 0,
            'note_id' => null,
        ]);
        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'purchase_invoice',
            'transaction_reference_id' => $purchaseInvoice->id,
            'transaction_for' => 'supplier',
            'transaction_for_id' => $khamari->khamari_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->egg_sale_date,
            'head_id' => AcHead::where('name', 'Supplier-Payable')->value('id'),
            'transaction_amount_dr' => 0,
            'transaction_amount_cr' => $request->meat_weight * $batch->batch_fixed_cost_for_meat,
            'note_id' => null,
        ]);


        $store = Store::where('product_id', $eggProduct->id)
            ->first();

        // MAIN STORE IN INFO
        if (!$store) {

            $store = new Store();
            $store->branch_id = $request->branch_id;
            $store->product_id = $eggProduct->id;
            $store->minimum_stock_quantity = 5;
            $store->stock_quantity = 0;
            $store->last_buy_price = $request->egg_sale_rate;
            $store->last_mrp = 0;
            $store->last_sale_price =  $request->egg_sale_rate;
            $store->last_whole_sale_price = $request->egg_sale_rate;
            $store->average_buy_price = $request->egg_sale_rate;
            $store->average_mrp = 0;
            $store->average_sale_price = 0;
            $store->average_whole_sale_price = 0;
            $store->status = 1;
            $store->save();


            $storeLog = new StoreLog();
            $storeLog->branch_id = $store->branch_id;
            $storeLog->product_id = $store->product_id;
            $storeLog->store_log_reference = 'purchase_invoice';
            $storeLog->store_log_reference_id = $purchaseInvoice->id;
            $storeLog->store_log_event = 'create';
            $storeLog->store_log_event_id = $store->id;
            $storeLog->store_log_in_quantity = $request->egg_sale_quantity;
            $storeLog->store_log_out_quantity = 0;
            $storeLog->product_mrp = $batch->batch_fixed_cost_for_meat;
            $storeLog->average_buy_price = $batch->batch_fixed_cost_for_meat;
            $storeLog->sale_inv_item_price = $batch->batch_fixed_cost_for_meat;
            $storeLog->whole_sale_price =  0;
            $storeLog->created_by = Auth::id();
            $storeLog->updated_by = Auth::id();
            $storeLog->status = 2;
            $storeLog->save();
        } else {

            $oldQty = $store->stock_quantity;
            $oldBuyPrice = $store->average_buy_price ?? 0;

            $newQty = $oldQty + $request->egg_sale_quantity;
            $newAvgBuyPrice = $newQty > 0
                ? (($oldBuyPrice * $oldQty) + ($batch->batch_fixed_cost_for_meat * $request->egg_sale_quantity)) / $newQty
                : $request->egg_sale_rate;

            $store->last_buy_price = $batch->batch_fixed_cost_for_meat;
            $store->last_mrp =  0;
            $store->average_buy_price = $newAvgBuyPrice;
            $store->save();

            $storeLog = new StoreLog();
            $storeLog->branch_id = $store->branch_id;
            $storeLog->product_id = $store->product_id;
            //$storeLog->product_type = $request->egg_sale_category ?? null;
            $storeLog->store_log_reference = 'purchase_invoice';
            $storeLog->store_log_reference_id = $purchaseInvoice->id;
            $storeLog->store_log_event = 'update';
            $storeLog->store_log_event_id = $store->id;
            $storeLog->store_log_in_quantity =  $request->egg_sale_quantity;
            $storeLog->product_mrp = $batch->batch_fixed_cost_for_meat;
            $storeLog->store_log_out_quantity = 0;
            $storeLog->average_buy_price = $newAvgBuyPrice;
            $storeLog->created_by = Auth::id();
            $storeLog->updated_by = Auth::id();
            $storeLog->status = 2;
            $storeLog->save();
        }

        // SHADE STORE UPDATE 

        $shadeStore = ShadeStore::where('product_id', $eggProduct->id)
            ->where('shade_id', $request->shade_id)
            ->when($request->batch_id, function ($query) use ($request) {
                $query->where('batch_id', $request->batch_id);
            }, function ($query) {
                $query->whereNull('batch_id');
            })
            ->first();

        if (!$shadeStore) {
            return back()->withErrors(['egg_sale_quantity' => 'Insufficient egg stock in selected shade.']);
        }
        $updatedStok = $shadeStore->shade_stock_quantity - $request->egg_sale_quantity;

        $shadeStore->update([
            'shade_stock_quantity' => $updatedStok,
            'shade_last_sale_price' =>  $eggSale->egg_sale_rate,
            'updated_by' => Auth::id(),
        ]);

        ShadeStoreLog::create([
            'shade_id' => $request->shade_id,
            'batch_id' => $request->batch_id,
            'product_id' => $eggProduct->id,
            'product_type' => $request->egg_sale_category,
            'shade_store_log_reference' => 'harvest_sale',
            'store_log_reference_id' => $eggSale->id,
            'shade_store_log_in_quantity' => 0,
            'shade_store_log_out_quantity' => $request->egg_sale_quantity,
            'shade_sale_inv_item_price' => $eggSale->egg_sale_rate,
            'shade_product_mrp' =>  $eggSale->egg_sale_rate,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);

        $saleInvoice = new SaleInvoice();
        $saleInvoice->party_id = $request->party_id;
        $saleInvoice->sale_inv_date = $request->egg_sale_date;
        $saleInvoice->sale_inv_gross_amount = $request->egg_sale_collection_amount;
        $saleInvoice->sale_inv_neet_amount = $request->egg_sale_collection_amount;
        $saleInvoice->sale_inv_paid_amount = ($paidAmount - $request->egg_sale_collection_amount) < 0 ? $paidAmount : $request->egg_sale_collection_amount;
        $saleInvoice->created_by = Auth::id();
        $saleInvoice->updated_by = Auth::id();
        $saleInvoice->save();

        $saleInvoiceItem = new SaleInvoiceItem();
        $saleInvoiceItem->sale_inv_id = $saleInvoice->id;
        $saleInvoiceItem->product_id = $eggProduct->id;
        $saleInvoiceItem->product_unit = $eggProduct->product_unit_id;
        $saleInvoiceItem->product_quantity = $request->egg_sale_quantity;
        $saleInvoiceItem->meat_weight = $request->meat_weight;
        $saleInvoiceItem->sale_inv_item_price = $request->egg_sale_rate;
        $saleInvoiceItem->created_by = Auth::id();
        $saleInvoiceItem->updated_by = Auth::id();
        $saleInvoiceItem->status = 1;
        $saleInvoiceItem->save();

        $storeLog = new StoreLog();
        $storeLog->branch_id = $store->branch_id;
        $storeLog->product_id = $store->product_id;
        $storeLog->store_log_reference = 'sale_invoice';
        $storeLog->store_log_reference_id = $saleInvoice->id;
        $storeLog->store_log_event = 'sale';
        $storeLog->store_log_event_id = $store->id;
        $storeLog->store_log_in_quantity = 0;
        $storeLog->store_log_out_quantity = $request->egg_sale_quantity;
        $storeLog->average_buy_price = $request->egg_sale_rate;
        $storeLog->sale_inv_item_price = $request->egg_sale_rate;
        $storeLog->product_mrp = $batch->batch_fixed_cost_for_meat;
        $storeLog->created_by = Auth::id();
        $storeLog->updated_by = Auth::id();
        $storeLog->status = 2;
        $storeLog->save();


        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'sale_invoice',
            'transaction_reference_id' => $saleInvoice->id,
            'transaction_for' => 'customer',
            'transaction_for_id' => $request->party_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->cash['date'],
            'head_id' => AcHead::where('name', 'Customer-Receivable')->value('id'),
            'transaction_amount_dr' =>    $request->egg_sale_collection_amount,
            'transaction_amount_cr' => 0,
        ]);


        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'sale_invoice',
            'transaction_reference_id' => $saleInvoice->id,
            'transaction_for' => 'customer',
            'transaction_for_id' => $request->party_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->cash['date'],
            'head_id' => AcHead::where('name', 'Stock-Sale')->value('id'),
            'transaction_amount_dr' => 0,
            'transaction_amount_cr' =>  $request->egg_sale_collection_amount,
        ]);

        return back()->with('success', 'Egg sale created successfully.');
    }

    public function eggStore(Request $request)
    {
        //return response()->json($request->all());

        $khamari = Shade::where('id', $request->shade_id)->first();
        $batch = Batch::where('id', $request->batch_id)->first();
        $product = Product::where('id', $request->product_id)->first();
        $totalPaid = 0;
        $paidAmount =  ($request->bank['amount'] + $request->cash['amount'] + $request->mfs['amount']);

        $eggProduct = Product::where('id', $request->product_id)->first();

        $data = $request->validate([
            'shade_id' => 'required',
            'batch_id' => 'nullable',
            'party_id' => 'required',
            'product_id' => 'required',
            'egg_sale_date' => 'required|date',
            'egg_sale_category' => 'nullable|string|in:A,B,C,D,E,F',
            'meat_weight' => 'nullable',
            'egg_sale_by' => 'nullable',
            'branch_id' => 'nullable',
            'shade_minimum_stock_quantity' => 'nullable|integer|min:0',
            'shade_average_buy_price' => 'nullable|numeric|min:0',
            'shade_average_sale_price' => 'nullable|numeric|min:0',
            'shade_average_mrp' => 'nullable|numeric|min:0',
            'shade_average_whole_sale_price' => 'nullable|numeric|min:0',
            'shade_last_buy_price' => 'nullable|numeric|min:0',
            'shade_last_mrp' => 'nullable|numeric|min:0',
            'shade_last_sale_price' => 'nullable|numeric|min:0',
            'shade_last_whole_sale_price' => 'nullable|numeric|min:0',
        ]);

        // Create EggSale record
        $data['created_by'] = Auth::id();
        $data['updated_by'] = Auth::id();
        $data['egg_sale_rate'] = $request->avgRate;
        $data['egg_sale_collection_amount'] = $request->grandTotal;
        $data['egg_sale_quantity'] = $request->totalEgg;
        $data['status'] = 1;

        $purchaseInvoice = new PurchaseInvoice();
        $purchaseInvoice->supplier_id = $khamari->khamari_id;
        $purchaseInvoice->purhcase_chalan_date = $request->egg_sale_date;
        $purchaseInvoice->shade_id = $request->shade_id;
        $purchaseInvoice->batch_id = $request->batch_id;
        $purchaseInvoice->purchase_inv_date = $request->egg_sale_date;
        $purchaseInvoice->purchase_inv_gross_amount = $request->grandTotal;
        $purchaseInvoice->purchase_inv_neet_amount =  $request->grandTotal;
        $purchaseInvoice->save();



        $eggSale = EggSale::create($data);


        foreach ($request->egg_sale_details as $detail) {
            EggSaleList::create([
                'egg_sale_inv_id' => $eggSale->id,
                'category' => $detail['category'],
                'quantity' => $detail['quantity'],
                'rate' => $detail['rate'],
                'total' => $detail['total'],
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);

            ShadeStoreLog::create([
                'shade_id' => $request->shade_id,
                'batch_id' => $request->batch_id,
                'product_id' => $eggProduct->id,
                'product_type' =>  $detail['category'],
                'shade_store_log_reference' => 'harvest_sale',
                'store_log_reference_id' => $eggSale->id,
                'shade_store_log_in_quantity' => 0,
                'shade_store_log_out_quantity' => $detail['quantity'],
                'shade_sale_inv_item_price' => $detail['rate'],
                'shade_product_mrp' =>  $detail['rate'],
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);

            $invoiceItem = new PurchaseInvoiceItem();
            $invoiceItem->purchase_inv_id = $purchaseInvoice->id;
            $invoiceItem->product_id = $eggProduct->id;
            $invoiceItem->purchase_prduct_quantity = $detail['quantity'];
            $invoiceItem->purchase_price =  $detail['rate'];
            $invoiceItem->product_mrp = $detail['rate'];
            $invoiceItem->product_sale_price = $detail['rate'];
            $invoiceItem->product_whole_sale_price = 0;
            $invoiceItem->created_by = Auth::id();
            $invoiceItem->updated_by = Auth::id();
            $invoiceItem->status = 1;
            $invoiceItem->save();

            $storeLog = new StoreLog();
            $storeLog->product_id = $eggProduct->id;
            $storeLog->store_log_reference = 'purchase_invoice';
            $storeLog->store_log_reference_id = $purchaseInvoice->id;
            $storeLog->store_log_in_quantity = $detail['quantity'];
            $storeLog->store_log_out_quantity = 0;
            $storeLog->product_mrp = $detail['rate'];
            $storeLog->average_buy_price = $detail['rate'];
            $storeLog->sale_inv_item_price =  $detail['rate'];
            $storeLog->whole_sale_price =  0;
            $storeLog->created_by = Auth::id();
            $storeLog->updated_by = Auth::id();
            $storeLog->status = 2;
            $storeLog->save();
        }
        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'purchase_invoice',
            'transaction_reference_id' => $purchaseInvoice->id,
            'transaction_for' => 'supplier',
            'transaction_for_id' => $khamari->khamari_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->egg_sale_date,
            'head_id' => AcHead::where('name', 'Stock-Purchase')->value('id'),
            'transaction_amount_dr' =>   $request->grandTotal,
            'transaction_amount_cr' => 0,
            'note_id' => null,
        ]);
        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'purchase_invoice',
            'transaction_reference_id' => $purchaseInvoice->id,
            'transaction_for' => 'supplier',
            'transaction_for_id' => $khamari->khamari_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->egg_sale_date,
            'head_id' => AcHead::where('name', 'Supplier-Payable')->value('id'),
            'transaction_amount_dr' => 0,
            'transaction_amount_cr' => $request->grandTotal,
            'note_id' => null,
        ]);


        $store = Store::where('product_id', $eggProduct->id)
            ->first();

        // MAIN STORE IN INFO
        if (!$store) {
            $store = new Store();
            $store->branch_id = $request->branch_id;
            $store->product_id = $eggProduct->id;
            $store->minimum_stock_quantity = 5;
            $store->stock_quantity = 0;
            $store->last_buy_price = $request->avgRate;
            $store->last_mrp = 0;
            $store->last_sale_price =  $request->avgRate;
            $store->last_whole_sale_price = $request->avgRate;
            $store->average_buy_price = $request->avgRate;
            $store->average_mrp = 0;
            $store->average_sale_price = 0;
            $store->average_whole_sale_price = 0;
            $store->status = 1;
            $store->save();
        } else {

            $oldQty = $store->stock_quantity;
            $oldBuyPrice = $store->average_buy_price ?? 0;

            $newQty = $oldQty + $request->totalEgg;
            $newAvgBuyPrice = $newQty > 0
                ? (($oldBuyPrice * $oldQty) + ($request->avgRate * $request->avgRate)) / $newQty
                : $request->avgRate;
            $store->last_buy_price = $request->avgRate;
            $store->last_mrp =  0;
            $store->average_buy_price = $newAvgBuyPrice;
            $store->save();

            $storeLog = new StoreLog();
            $storeLog->branch_id = $store->branch_id;
            $storeLog->product_id = $store->product_id;
            $storeLog->store_log_reference = 'purchase_invoice';
            $storeLog->store_log_reference_id = $purchaseInvoice->id;
            $storeLog->store_log_event = 'update';
            $storeLog->store_log_event_id = $store->id;
            $storeLog->product_mrp = $request->avgRate;
            $storeLog->store_log_in_quantity =  $request->totalEgg;
            $storeLog->store_log_out_quantity = 0;
            $storeLog->average_buy_price = $newAvgBuyPrice;
            $storeLog->created_by = Auth::id();
            $storeLog->updated_by = Auth::id();
            $storeLog->status = 2;
            $storeLog->save();
        }

        // SHADE STORE UPDATE 
        $shadeStore = ShadeStore::where('product_id', $eggProduct->id)
            ->where('shade_id', $request->shade_id)
            ->when($request->batch_id, function ($query) use ($request) {
                $query->where('batch_id', $request->batch_id);
            }, function ($query) {
                $query->whereNull('batch_id');
            })
            ->first();

        if (!$shadeStore) {
            return back()->withErrors(['egg_sale_quantity' => 'Insufficient egg stock in selected shade.']);
        }
        $updatedStok = $shadeStore->shade_stock_quantity - $request->totalEgg;

        $shadeStore->update([
            'shade_stock_quantity' => $updatedStok,
            'shade_last_sale_price' =>  $eggSale->avgRate,
            'updated_by' => Auth::id(),
        ]);

        $saleInvoice = new SaleInvoice();
        $saleInvoice->party_id = $request->party_id;
        $saleInvoice->sale_inv_date = $request->egg_sale_date;
        $saleInvoice->sale_inv_gross_amount = $request->grandTotal;
        $saleInvoice->sale_inv_neet_amount = $request->grandTotal;
        $saleInvoice->sale_inv_paid_amount = 0;
        $saleInvoice->created_by = Auth::id();
        $saleInvoice->updated_by = Auth::id();
        $saleInvoice->save();

        $saleInvoiceItem = new SaleInvoiceItem();
        $saleInvoiceItem->sale_inv_id = $saleInvoice->id;
        $saleInvoiceItem->product_id = $eggProduct->id;
        $saleInvoiceItem->product_unit = $eggProduct->product_unit_id;
        $saleInvoiceItem->product_quantity = $request->totalEgg;
        //$saleInvoiceItem->meat_weight = $request->meat_weight;
        $saleInvoiceItem->sale_inv_item_price = $request->avgRate;
        $saleInvoiceItem->created_by = Auth::id();
        $saleInvoiceItem->updated_by = Auth::id();
        $saleInvoiceItem->status = 1;
        $saleInvoiceItem->save();

        $storeLog = new StoreLog();
        $storeLog->branch_id = $store->branch_id;
        $storeLog->product_id = $store->product_id;
        $storeLog->store_log_reference = 'sale_invoice';
        $storeLog->store_log_reference_id = $saleInvoice->id;
        $storeLog->store_log_event = 'sale';
        $storeLog->store_log_event_id = $store->id;
        $storeLog->store_log_in_quantity = 0;
        $storeLog->store_log_out_quantity = $request->totalEgg;
        $storeLog->average_buy_price = $request->avgRate;
        $storeLog->product_mrp = $request->avgRate;
        $storeLog->sale_inv_item_price = $request->avgRate;
        $storeLog->created_by = Auth::id();
        $storeLog->updated_by = Auth::id();
        $storeLog->status = 2;
        $storeLog->save();


        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'sale_invoice',
            'transaction_reference_id' => $saleInvoice->id,
            'transaction_for' => 'customer',
            'transaction_for_id' => $request->party_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->cash['date'],
            'head_id' => AcHead::where('name', 'Customer-Receivable')->value('id'),
            'transaction_amount_dr' =>    $request->grandTotal,
            'transaction_amount_cr' => 0,
        ]);


        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'sale_invoice',
            'transaction_reference_id' => $saleInvoice->id,
            'transaction_for' => 'customer',
            'transaction_for_id' => $request->party_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->cash['date'],
            'head_id' => AcHead::where('name', 'Stock-Sale')->value('id'),
            'transaction_amount_dr' => 0,
            'transaction_amount_cr' =>  $request->grandTotal,
        ]);

        return back()->with('success', 'Egg sale created successfully.');



        return back()->with('success', 'Egg sale created successfully.');
    }

    public function deliver(Request $request)
    {

        $data = EggSale::where('id', $request->id)->first();

        $data->egg_sale_delivery_by = $request->egg_sale_delivery_by;
        $data->egg_sale_delivery_date = $request->egg_sale_delivery_date;
        $data->egg_sale_delivery_quantity = $request->egg_sale_delivery_quantity;
        $data->save();

        return back()->with('success', 'Egg sale created successfully.');
    }

    public function show($id)
    {
        // Fetch the sale record with related data
        $sale = EggSale::with([
            'shade',
            'batch',
            'party',
            'product',
            'seller',
            'deliveryBy',
            'creator'
        ])->findOrFail($id);

        // Calculate total sale amount for this sale
        $totalSaleAmount = $sale->egg_sale_quantity * $sale->egg_sale_rate;

        // Fetch party details for the sale's party_id
        $parties = Party::where('id', $sale->party_id)
            ->get()
            ->map(function ($party) use ($sale, $id) {
                // Fetch EggSale records for the party where status != 9
                $sales = EggSale::where('party_id', $party->id)
                    ->where('status', '!=', 9)
                    ->get();

                // Calculate total invoice amount by summing quantity * rate in PHP
                $totalInvoiceAmount = $sales->sum(function ($sale) {
                    return $sale->egg_sale_quantity * $sale->egg_sale_rate;
                });

                // Sum of egg_sale_collection_amount for the current sale and previous sales for the same party
                $totalPaidAmount = EggSale::where('party_id', $party->id)
                    ->where('status', '!=', 9)
                    ->where('id', '<=', $id) // Include current sale and previous sales
                    ->sum('egg_sale_collection_amount');

                return [
                    'id' => $party->id,
                    'party_name' => $party->party_name,
                    'total_invoice_amount' => $totalInvoiceAmount,
                    'total_paid_amount' => $totalPaidAmount,
                    'due_amount' => $totalInvoiceAmount - $totalPaidAmount,
                ];
            });

        // Calculate payment summaries for the specific sale
        $totalPaid = EggSale::where('id', $sale->id)
            ->where('status', '!=', 9)
            ->sum('egg_sale_collection_amount');

        $dueAmount = $totalSaleAmount - $totalPaid;

        // Get company details
        $companyName = CompanySetup::select('company_name')->get();

        // Get logged-in user
        $loggedInUser = Auth::user();

        return Inertia::render('Harvest/HarvestSaleView', [
            'sale' => $sale,
            'parties' => $parties,
            'totalSaleAmount' => $totalSaleAmount,
            'totalPaid' => $totalPaid,
            'dueAmount' => $dueAmount,
            'loggedInUser' => $loggedInUser,
            'companyName' => $companyName
        ]);
    }
}
