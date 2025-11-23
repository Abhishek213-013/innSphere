<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use App\Models\Batch;
use App\Models\EggCollection;
use App\Models\EggSale;
use App\Models\Product;
use App\Models\PurchaseReturn;
use App\Models\Shade;
use App\Models\SaleReturnItem;
use App\Models\SaleReturn;
use App\Models\SaleInvoice;
use App\Models\SaleInvoiceItem;
use App\Models\PurchaseInvoice;
use App\Models\StoreLog;
use App\Models\AcCashBook;
use App\Models\AcBankBook;
use App\Models\FeedReport;
use App\Models\ShadeStore;
use App\Models\ShadeStoreLog;
use App\Models\AcTransaction;
use App\Models\AcHead;
use App\Models\IncomeVoucher;
use App\Models\ExpenseVoucher;

use App\Models\Store;
use Carbon\Carbon;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;


class BatchController extends Controller
{
    public function index()
    {
        $batches = Batch::where('status', '!=', 9)->latest()->get();
        $shades = Shade::select('id', 'shade_name', 'khamari_id')->get(); // for dropdown if needed

        return Inertia::render('Batch/Batch', [
            'batches' => $batches,
            'shades' => $shades,
        ]);
    }



    public function store(Request $request)
    {
        // You can directly collect only the fields you want
        $data = $request->only([
            'shade_id',
            'batch_number',
            'batch_title',
            'batch_note',
            'production_item_type',
            'batch_standard_quantity',
            'batch_fixed_production_cost',
            'batch_fixed_cost_for_meat',
            'batch_processing_fee',
            'batch_khamari_incentive',
            'batch_khamari_profit_share',
            'batch_khamari_processing_fee_share',
            'batch_khamari_loss_share',
            'batch_start_date',
            'batch_end_date',
            'batch_duration',
        ]);

        // Add or override additional fields
        $data['status'] = 1;
        $data['created_by'] = Auth::id();

        // Create the record
        Batch::create($data);

        return redirect()->back()->with('success', 'Batch created successfully.');
    }

    public function update(Request $request, $id)
    {
        $batch = Batch::findOrFail($id);

        $data = $request->validate([
            'shade_id' => 'required',
            'batch_number' => 'required|string|max:55',
            'batch_title' => 'required|string|max:127',
            'batch_note' => 'nullable|string|max:256',
            'production_item_type' => 'required',
            'batch_standard_quantity' => 'required|integer',
            'batch_fixed_production_cost' => 'nullable|numeric',
            'batch_fixed_cost_for_meat' => 'nullable|numeric',
            'batch_processing_fee' => 'nullable|numeric',
            'batch_khamari_incentive' => 'nullable|numeric',
            'batch_khamari_profit_share' => 'nullable|numeric',
            'batch_khamari_processing_fee_share' => 'nullable|numeric',
            'batch_khamari_loss_share' => 'nullable|numeric',
            'batch_start_date' => 'required|date',
            'batch_end_date' => 'nullable|date',
            'batch_duration' => 'nullable|integer',
            'created_by' => 'nullable|integer',
            'status' => 'nullable|integer',
        ]);

        $batch->update($data);

        return redirect()->back()->with('success', 'Batch updated successfully.');
    }

    public function destroy($id)
    {
        $batch = Batch::findOrFail($id);
        $batch->update(['status' => 9]);

        return redirect()->back()->with('success', 'Batch deleted.');
    }

    public function batchCostingSheet(Request $request)
    {
        $shadeId = $request->query('shade_id');
        $batchId = $request->query('batch_id');

        $batchInfo = $batchId ? Batch::where('id', $batchId)->first() : [];

        $batches = Batch::with('shade')->where('status', '!=', 9)->latest()->get();
        $shades = Shade::where('status', '!=', 9)->latest()->get();

        $productQuantities = ShadeStore::select('product_id', 'shade_stock_quantity')
            ->when($batchId, function ($query) use ($batchId) {
                return $query->where('batch_id', $batchId);
            })
            ->when($shadeId, function ($query) use ($shadeId) {
                return $query->where('shade_id', $shadeId);
            })
            ->whereHas('product.productType', function ($q) {
                $q->whereRaw('LOWER(product_category_name) = ?', ['harvest']);
            })
            ->groupBy('product_id')
            ->get()
            ->map(function ($item) {
                $product = Product::find($item->product_id);
                return [
                    'product_id' => $item->product_id,
                    'product_name' => $product ? $product->product_name : 'Unknown (ID: ' . $item->product_id . ')',
                    'total_quantity' => $item->shade_stock_quantity,
                ];
            });


        $expenses = SaleInvoice::where('batch_id', $batchId)->get();
        $incomes  = EggSale::where('batch_id', $batchId)->get();

        $data = [];
        $harvestCollection = [];


        if (!$batchId) {
            return Inertia::render('Report/BatchCostingSheet', [
                'batches' => $batches,
                'shades' => $shades,
                'batchInfo' => [],
                'quantity' => [],
                'data'         => $data,
                'profitInfo'         => [],
            ]);
        }


        // Map expenses
        foreach ($expenses as $expense) {
            $data[] = [
                'date'       => $expense->sale_inv_date,
                'module'     => 'Expense',
                'ref'        => 'sale_invoice',
                'id'         => $expense->id,
                'income'     => 0,
                'expense'    => $expense->sale_inv_neet_amount,
            ];
        }

        // Map incomes
        foreach ($incomes as $income) {
            $data[] = [
                'date'       => $income->egg_sale_date,
                'module'     => 'Income',
                'ref'        => 'harvest_sale',
                'id'         => $income->id,
                'income'     => $income->egg_sale_collection_amount,
                'expense'    => 0,
            ];
        }

        // Sort by date ascending
        $data = collect($data)->sortBy('date')->values();

        // Calculate totals if needed
        $totalIncome  = $data->sum('income');
        $totalExpense = $data->sum('expense');

        $profitInfo = [
            'total_income' => $totalIncome,
            'total_expense' => $totalExpense,
        ];


        return Inertia::render('Report/BatchCostingSheet', [
            'harvestCollection' => $harvestCollection,
            'profitInfo'         => $profitInfo,
            'batches' => $batches,
            'shades' => $shades,
            'batchInfo' => $batchInfo,
            'quantity' => $productQuantities,
            'data'         => $data,
            //'totalHarvestAmount' => $totalHarvestAmount,
        ]);
    }

    public function getAllBatch(Request $request)
    {
        $query = Batch::where('status', '!=', 9)
            ->select('id', 'batch_title')
            ->latest();

        if ($request->has('shade_id') && !empty($request->shade_id)) {
            $query->where('shade_id', $request->shade_id);
        }

        $batches = $query->get();

        return response()->json([
            'batches' => $batches,
        ]);
    }


    public function show(Request $request, $id)
    {
        $batchInfo = Batch::with(['shade.khamari'])->findOrFail($id);

        $liveStockTotal = ShadeStoreLog::where('batch_id', $id)
            ->whereHas('product', function ($q) {
                $q->whereRaw('LOWER(product_name) LIKE ?', ['%chicks%']);
            })
            ->sum('shade_store_log_in_quantity');

        $expenses = SaleInvoice::with(['items.product:id,product_name'])
            ->where('batch_id', $id)
            ->get()
            ->flatMap(function ($invoice) {
                return $invoice->items->map(function ($item) use ($invoice) {
                    return [
                        'product_name' => $item->product->product_name,
                        'date'         => $invoice->sale_inv_date,
                        'sale_inv_id'  => $invoice->id,
                        'quantity'     => $item->product_quantity,
                        'weight'       => $item->product_weight,
                        'rate'         => $item->sale_inv_item_price,
                    ];
                });
            })
            ->values();


        $income = EggSale::where('batch_id', $id)
            ->with(['product', 'eggSaleList']) // eager load relationship
            ->get()
            ->flatMap(function ($sale) use ($batchInfo) {
                $productName = strtolower($sale->product->product_name ?? '');

                // If product is egg, fetch details from EggSaleList
                if ($productName == 'egg') {
                    return collect($sale->eggSaleList ?? [])->map(function ($list) use ($sale, $batchInfo) {
                        return [
                            'product_id'     => $sale->product_id,
                            'ref_inv'        => $sale->id,
                            'egg_sale_date'  => $sale->egg_sale_date,
                            'category'       => $list->category,
                            'quantity'       => $list->quantity,
                            'rate'           => $list->rate,
                            'total'          => $list->total,
                            'setup_rate'     => $batchInfo->batch_fixed_production_cost,
                            'actual'         => $list->rate *  $list->quantity,
                            'company_total'  => $list->quantity * $list->rate,
                            'product_name'   => $sale->product->product_name ?? null,
                        ];
                    });
                }

                return [
                    [
                        'product_id'     => $sale->product_id,
                        'ref_inv'        => $sale->id,
                        'egg_sale_date'  => $sale->egg_sale_date,
                        'category'       => $sale->category,
                        'quantity'       => $sale->egg_sale_quantity,
                        'weight'         => $sale->meat_weight,
                        'amount'         => $sale->meat_weight * $sale->egg_sale_rate,
                        'rate'           => $sale->egg_sale_rate,
                        'setup_rate'     => $batchInfo->batch_fixed_cost_for_meat,
                        'actual'         => $sale->meat_weight * $batchInfo->batch_fixed_cost_for_meat,
                        'company_total'  => $sale->meat_weight * $sale->egg_sale_rate,
                        'product_name'   => $sale->product->product_name ?? null,
                    ]
                ];
            })
            ->values();


        $collections = EggCollection::where('batch_id', $id)
            ->select('product_id')
            ->selectRaw('SUM(egg_collection_quantity) as total_qty')
            ->selectRaw('SUM(meat_weight) as total_weight')
            ->groupBy('product_id')
            ->with('product')
            ->get();

        $totalExpense = SaleInvoice::where('batch_id', $id)
            ->sum('sale_inv_neet_amount');



        $totalIncome  = $income->sum('company_total');
        $totalCollectedQuantity =  $collections->sum('total_qty');
        $totalCollectedWeight =  $income->sum('weight');
        $totalSaleQuantity =  $income->sum('quantity');




        $totalIncome  = $income->sum('amount');
        $actualIncome  = $income->sum('actual');
        $profit       = $totalIncome;
        $totalDeathCount = FeedReport::where('batch_id', $id)
            ->sum('feed_report_deth_count');


        $shadeStore = ShadeStore::where('batch_id', $id)
            ->select('id', 'batch_id', 'product_id', 'shade_average_buy_price', 'shade_average_sale_price', 'shade_last_buy_price', 'shade_last_mrp', 'shade_last_sale_price', 'shade_stock_quantity')
            ->with(['product'])
            ->get();

        //$returnInv = SaleReturn::where('batch_id', $id)
        //    ->get();
        $returnInv = SaleReturn::with(['items.product:id,product_name'])
            ->where('batch_id', $id)
            ->get()
            ->flatMap(function ($invoice) {
                return $invoice->items->map(function ($item) use ($invoice) {
                    return [
                        'product_name' => $item->product->product_name,
                        'date'         => $invoice->sale_return_date,
                        'sale_inv_id'  => $invoice->id,
                        'quantity'     => $item->sale_return_product_quantity,
                        'weight'       => $item->product_weight,
                        'rate'         => $item->sale_return_product_price,
                        'neet_amount'  => $invoice->sale_return_amount
                    ];
                });
            })
            ->values();
        $totalReturnAmount =  $returnInv->sum('neet_amount');



        $incomeVoucher = IncomeVoucher::where('batch_id', $id)->get();
        $expenseVoucher = ExpenseVoucher::where('batch_id', $id)->get();

        // dd($incomeVoucher);

        return Inertia::render('Batch/BatchDetails', [
            'batchInfo'     => $batchInfo,
            'shadeInfo'     => $batchInfo->shade,
            'khamariInfo'   => $batchInfo->shade?->khamari,
            'expenses'      => $expenses,
            'collections'   => $collections,
            'income'         => $income,
            'totalPurchaseAmount'         => $totalExpense - $totalReturnAmount,
            'totalSaleAmount'         => $totalIncome,
            'totalExpenseVoucherAmount'         => $expenseVoucher->sum('exp_voucerh_amount'),
            'totalIncomeVoucherAmount'         => $incomeVoucher->sum('inc_voucerh_amount'),

            'totalExpense'  => $totalExpense - $totalReturnAmount + $expenseVoucher->sum('exp_voucerh_amount'),
            'totalIncome'   => $totalIncome + $incomeVoucher->sum('inc_voucerh_amount'),

            'profit'        => $profit,
            'totalCollectedQuantity'        => $totalCollectedQuantity,
            'totalCollectedWeight'        => $totalCollectedWeight,
            'totalSaleQuantity'        => $totalSaleQuantity,
            'liveStockTotal'        => $liveStockTotal,
            'totalDeathCount'        => $totalDeathCount,
            'actualIncome'        => $actualIncome + $incomeVoucher->sum('inc_voucerh_amount'),
            'shadeStore'        => $shadeStore,
            'returnInv'        => $returnInv,
            'expenseVoucher'        => $expenseVoucher,
            'incomeVoucher'        => $incomeVoucher,
        ]);
    }


    public function BatchStockReturn(Request $request)
    {
        //return response()->json($request->all());
        $request->validate([
            'shade_id' => 'required',
            'batch_id' => 'required',
            'party_id' => 'required',
            'items' => 'required|array',
            'discount_amount' => 'nullable|numeric',
            'due_adjustment' => 'nullable|numeric',
        ]);

        DB::beginTransaction();
        try {
            // 1️⃣ Create SaleReturn invoice
            $saleReturn = SaleReturn::create([
                'branch_id' => Auth::user()->branch_id ?? null,
                'shade_id' => $request->shade_id,
                'batch_id' => $request->batch_id,
                'party_id' => $request->party_id,
                'sale_return_date' => $request->date,
                'sale_return_amount' => $request->total_return_amount - $request->discount_amount,
                'sale_return_discount_amount' => $request->discount_amount ?? 0,
                'sale_return_adj_amount' => $request->due_adjustment ?? 0,
                'sale_return_return_amount' => 0, // after discount & adj
                'sale_return_paid_amount' => 0, // optional
                'sale_return_due_amount' => 0, // optional
                'created_by' => Auth::id(),   // ✅ Fix
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);

            // 2️⃣ Loop through items
            foreach ($request->items as $item) {
                $returnItem =  SaleReturnItem::create([
                    'sale_return_id' =>  $saleReturn->id,
                    'product_id' =>   $item['product_id'],
                    'sale_return_product_quantity' => $item['return_qty'],
                    'sale_return_product_price' => $item['price'],
                    'sale_return_item_discount' => 0,
                    'created_by' => Auth::id(),
                    'updated_by' => Auth::id(),
                    'status' =>  1
                ]);

                $store = Store::where('product_id', $item['product_id'])
                    ->first();

                $shadeStore = ShadeStore::where('id', $item['shade_store_id'])
                    ->first();

                if (!$shadeStore) {
                    throw new \Exception("Stock not found for product ID {$item['product_id']}");
                }

                if ($store) {
                    //update store
                    $store->stock_quantity += $item['return_qty'];
                    //$store->updated_by = Auth::id();
                    $store->save();
                }



                // Update ShadeStore stock
                $shadeStore->shade_stock_quantity -= $item['return_qty'];
                //$shadeStore->updated_by = Auth::id();
                $shadeStore->save();

                // 3️⃣ Create ShadeStoreLog
                ShadeStoreLog::create([
                    'branch_id' => $shadeStore->branch_id,
                    'shade_id' => $shadeStore->shade_id,
                    'batch_id' => $shadeStore->batch_id,
                    'product_id' => $shadeStore->product_id,
                    'product_type' => 'return',
                    'shade_store_log_reference' => 'sale_return',
                    'store_log_reference_id' => $saleReturn->id,
                    'shade_average_buy_price' => $shadeStore->shade_average_buy_price,
                    'shade_product_mrp' => $shadeStore->shade_last_mrp,
                    'shade_sale_inv_item_price' => $shadeStore->shade_last_sale_price,
                    'shade_whole_sale_price' => $shadeStore->shade_average_whole_sale_price ?? 0,
                    'shade_store_log_in_quantity' => 0,
                    'shade_store_log_out_quantity' =>  $item['return_qty'],
                    'note_id' => null,
                    'created_by' => Auth::id(),
                    'status' => 1,
                ]);
                // 3️⃣ Create StoreLog
                StoreLog::create([
                    'branch_id' => $store->branch_id,
                    'product_id' => $store->product_id,
                    'store_log_reference' => 'sale_return',
                    'store_log_reference_id' => $saleReturn->id,
                    'average_buy_price' => $store->average_buy_price,
                    'product_mrp' => $store->product_mrp,
                    'sale_inv_item_price' => $store->sale_inv_item_price,
                    'whole_sale_price' => $store->whole_sale_price ?? 0,
                    'store_log_in_quantity' => $item['return_qty'],
                    'store_log_out_quantity' => 0,
                    'note_id' => null,
                    'created_by' => Auth::id(),
                    'status' => 1,
                ]);
            }

            // Main sale return debit entry (receivable reduction)
            AcTransaction::create([
                'transaction_reference' => 'sale_return',
                'transaction_reference_id' => $saleReturn->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $request->party_id,
                'transaction_date' => $request->date,
                'head_id' => AcHead::where('name', 'stock-sale-return')->value('id'),
                'transaction_amount_dr' => ($request->total_return_amount),
                'transaction_amount_cr' => 0,
            ]);


            AcTransaction::create([
                'transaction_reference' => 'sale_return',
                'transaction_reference_id' => $saleReturn->id,
                'transaction_for' => 'party',
                'transaction_for_id' => $request->party_id,
                'transaction_date' => $request->date,
                'head_id' => AcHead::where('name', 'Customer-Receivable')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $request->due_adjustment,
            ]);

            if ($request->discount_amount > 0) {
                AcTransaction::create([
                    'transaction_reference' => 'sale_return',
                    'transaction_reference_id' => $saleReturn->id,
                    'transaction_for' => 'party',
                    'transaction_for_id' => $request->party_id,
                    'transaction_date' => $request->date,
                    'head_id' =>  AcHead::where('name', 'Cash')->value('id'),
                    'transaction_amount_dr' =>  0,
                    'transaction_amount_cr' => $request->discount_amount,
                ]);
            }

            DB::commit();
            return redirect()->back()->with('success', 'Returned.');
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['message' => 'Error: ' . $e->getMessage()], 500);
        }
    }


    public function BatchClosing(Request $request, $id)
    {


        // Access posted data
        $khamariGrossProfit = $request->khamari_gross_profit;
        $companyProfit      = $request->company_profit;
        $totalProfit        = $request->total_profit;

        $income  = null;
        $expense = null;

        // create voucher based on profit/loss
        if ($companyProfit > 0) {
            $income = IncomeVoucher::create([
                'party_id'          => $request->khamari_id,
                'head_id'           => AcHead::where('name', 'Batch-Closing-Profit')->value('id'),
                'inc_voucher_date'  => $request->date,
                'inc_voucerh_amount' => abs($companyProfit),
                'created_by'        => Auth::id(),
                'updated_by'        => Auth::id(),
                'status'            => 1,
            ]);

            // AcTransaction - Khamari Payable
            AcTransaction::create([
                'branch_id'              => $request->branch_id,
                'transaction_reference'  => 'batch_closing_profit',
                'transaction_reference_id' => $income->id,
                'transaction_for'        => 'khamari',
                'transaction_for_id'     => $request->khamari_id,
                'transaction_event'      => null,
                'transaction_event_id'   => null,
                'transaction_date'       => $request->date,
                'head_id'                => AcHead::where('name', 'Customer-Receivable')->value('id'),
                'transaction_amount_dr'  => abs($companyProfit),
                'transaction_amount_cr'  => 0,
            ]);

            // AcTransaction - Profit or Loss
            AcTransaction::create([
                'branch_id'              => $request->branch_id,
                'transaction_reference'  => 'batch_closing_profit',
                'transaction_reference_id' => $income->id,
                'transaction_for'        => 'khamari',
                'transaction_for_id'     => $request->khamari_id,
                'transaction_event'      => null,
                'transaction_event_id'   => null,
                'transaction_date'       => $request->date,
                'head_id'                => AcHead::where('name', 'Batch-Closing-Profit')->value('id'),
                'transaction_amount_dr'  => 0,
                'transaction_amount_cr'  => abs($companyProfit),
            ]);
        }

        if ($companyProfit < 0) {
            $expense = ExpenseVoucher::create([
                'party_id'          => $request->khamari_id,
                'head_id'           => AcHead::where('name', 'Batch-Closing-Loss')->value('id'),
                'exp_voucher_date'  => $request->date,
                'exp_voucerh_amount' => abs($companyProfit),
                'created_by'        => Auth::id(),
                'updated_by'        => Auth::id(),
                'status'            => 1,
            ]);
            // AcTransaction - Profit or Loss
            AcTransaction::create([
                'branch_id'              => $request->branch_id,
                'transaction_reference'  => 'batch_closing_loss',
                'transaction_reference_id' => $expense->id,
                'transaction_for'        => 'khamari',
                'transaction_for_id'     => $request->khamari_id,
                'transaction_event'      => null,
                'transaction_event_id'   => null,
                'transaction_date'       => $request->date,
                'head_id'                => AcHead::where('name', 'Batch-Closing-Loss')->value('id'),
                'transaction_amount_dr'  => abs($companyProfit),
                'transaction_amount_cr'  => 0,
            ]);
            // AcTransaction - Khamari Payable
            AcTransaction::create([
                'branch_id'              => $request->branch_id,
                'transaction_reference'  => 'batch_closing_loss',
                'transaction_reference_id' => $expense->id,
                'transaction_for'        => 'khamari',
                'transaction_for_id'     => $request->khamari_id,
                'transaction_event'      => null,
                'transaction_event_id'   => null,
                'transaction_date'       => $request->date,
                'head_id'                => AcHead::where('name', 'Khamari-Payable')->value('id'),
                'transaction_amount_dr'  => 0,
                'transaction_amount_cr'  => abs($companyProfit),
            ]);
        }



        // Update Batch status
        $batch = Batch::findOrFail($id);
        $batch->status = 4;
        $batch->save();

        DB::commit();

        return redirect()->back()->with('success', 'Batch closed successfully.');
        // } catch (\Exception $e) {
        //     DB::rollBack();
        //     return redirect()->back()->with('error', 'Failed to close batch: ' . $e->getMessage());
        // }
    }

    public function BatchCloseApprove($id)
    {
        $batch = Batch::findOrFail($id);
        $batch->status = 5;
        $batch->save();

        return redirect()->back()->with('success', 'Batch goes for appprove successfully.');
    }
}
