<?php

namespace App\Http\Controllers;

use App\Models\Batch;
use App\Models\EggCollection;
use App\Models\Party;
use App\Models\Product;
use App\Models\Shade;
use App\Models\ShadeStore;
use App\Models\ShadeStoreLog;
use App\Models\FieldOfficer;
use App\Models\User;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;

class EggCollectionController extends Controller
{
    public function index(Request $request)
    {
        $eggCollections = EggCollection::with([
            'shade' => fn($q) => $q->select('id', 'shade_name'),
            'batch' => fn($q) => $q->select('id', 'batch_title'),
            'fieldOfficer' => fn($q) => $q->select('id', 'name'),
            'eggCollectionBy' => fn($q) => $q->select('id', 'party_name'),
            'product'
        ])
            ->when($request->shade_id, fn($q) => $q->where('shade_id', $request->shade_id))
            ->when($request->batch_id, fn($q) => $q->where('batch_id', $request->batch_id))
            ->when($request->from && $request->to, fn($q) =>
            $q->whereBetween('egg_collection_date', [$request->from, $request->to]))
            ->where('status', 1) // Only active records
            ->orderByDesc('egg_collection_date')
            ->get();

        $shades = Shade::select('id', 'shade_name')->get();
        $batches = Batch::select('id', 'batch_title', 'production_item_type', 'shade_id')->get();
        $users = User::select('id', 'name')->get();
        //$officers = FieldOfficer::with(['officer:id,party_name'])->select('id','shade_id','officer.party_name')->get();
        $officers = FieldOfficer::with(['officer:id,party_name'])
        ->whereNotIn('status', [2, 9]) 
    ->select('id', 'shade_id', 'officer_id') // select only columns from FieldOfficer
    ->get();
        $parties =  Party::whereHas('partyType', function ($query) {
            $query->where('party_type_title', 'Khamari')
                ->orWhere('party_type_title', 'khamari');
        })->select('id','party_name')->get();

        $products = Product::whereHas('productType', function ($query) {
            $query->whereRaw('LOWER(product_category_name) = ?', ['harvest']);
        })->get();
        return Inertia::render('Harvest/HarvestCollection', [
            'eggCollections' => $eggCollections,
            'shades' => $shades,
            'batches' => $batches,
            'users' => $users,
            'officers' => $officers,
            'parties' => $parties,
            'products' => $products,
        ]);
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

        $data = $request->validate([
            'shade_id' => 'nullable',
            'batch_id' => 'nullable',
            'product_id' => 'nullable',
            'field_officer_id' => 'nullable',
            'egg_collection_date' => 'required|date',
            'egg_category' => 'nullable|string|in:A,B,C,D,E,F',
            'egg_collection_quantity' => 'required|integer|min:0',
            'egg_collection_on_live_chicken' => 'nullable|integer|min:0',
            'meat_weight' => 'nullable|integer|min:0',
            'egg_collection_by' => 'nullable',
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


        $eggProduct = Product::where('id', $request->product_id)->first();

        // Create EggCollection record
        $data['created_by'] = Auth::id();
        $data['updated_by'] = Auth::id();
        $data['status'] = 1;

        //$eggColected = EggCollection::create($data);
        $eggColected = EggCollection::create([
            'shade_id' => $request->shade_id ,
            'batch_id' => $request->batch_id ,
            'product_id' => $request->product_id ,
            'field_officer_id' => $request->field_officer_id ,
            'egg_collection_date' => $request->egg_collection_date ,
            'egg_category' =>$request->egg_category ,
            'egg_collection_on_live_chicken' => $request->egg_collection_on_live_chicken ,
            'egg_collection_quantity' => $request->egg_collection_quantity ,
            'egg_collection_by' => $request->egg_collection_by ,
            'branch_id' => $request->branch_id ,
            'shade_minimum_stock_quantity' => $request->shade_minimum_stock_quantity ,
            'shade_average_buy_price' => $request->shade_average_buy_price ,
            'shade_average_sale_price' =>$request->shade_average_sale_price ,
            'shade_average_mrp' => $request->shade_average_mrp ,
            'shade_average_whole_sale_price' =>$request->shade_average_whole_sale_price ,
            'shade_last_buy_price' =>$request->shade_last_buy_price ,
            'shade_last_mrp' => $request->shade_last_mrp ,
            'shade_last_sale_price' => $request->shade_last_sale_price ,
            'shade_last_whole_sale_price' =>$request->shade_last_whole_sale_price ,
        ]);

        // Check if ShadeStore record exists for shade_id and egg product
        //$shadeStore = ShadeStore::where('shade_id', $request->shade_id)
        //    ->where('product_id', $eggProduct->id)
        //    ->first();

        $shadeStore = ShadeStore::where('shade_id', $request->shade_id)
            ->where('product_id', $eggProduct->id)
            ->when($request->batch_id, function ($query) use ($request) {
                $query->where('batch_id', $request->batch_id);
            }, function ($query) {
                $query->whereNull('batch_id');
            })
            ->first();

        if ($shadeStore) {
            // Update existing ShadeStore record
            $shadeStore->update([
                'shade_stock_quantity' => $shadeStore->shade_stock_quantity + $request->egg_collection_quantity,
                'updated_by' => Auth::id(),
            ]);

            // Create ShadeStoreLog for update
            ShadeStoreLog::create([
                'branch_id' => $shadeStore->branch_id,
                'shade_id' => $shadeStore->shade_id,
                'batch_id' => $request->batch_id,
                'product_id' => $shadeStore->product_id,
                'product_type' => $request->egg_category,
                'shade_store_log_reference' => 'shade_store_update',
                'store_log_reference_id' => $shadeStore->id,
                'shade_store_log_event' => 'stock_added',
                'shade_store_log_event_id' => $shadeStore->id,
                'shade_average_buy_price' => $shadeStore->shade_average_buy_price,
                'shade_store_log_in_quantity' => $request->egg_collection_quantity,
                'shade_store_log_out_quantity' => 0,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 'active'
            ]);
        } else {
            // Create new ShadeStore record
            $shadeStoreCreate = ShadeStore::create([
                'branch_id' => $request->branch_id ?? null,
                'shade_id' => $request->shade_id,
                'batch_id' => $request->batch_id,
                'product_id' => $eggProduct->id,
                'shade_minimum_stock_quantity' => $request->shade_minimum_stock_quantity ?? 0,
                'shade_average_buy_price' => $request->shade_average_buy_price ?? 0,
                'shade_average_sale_price' => $request->shade_average_sale_price ?? 0,
                'shade_average_mrp' => $request->shade_average_mrp ?? 0,
                'shade_average_whole_sale_price' => $request->shade_average_whole_sale_price ?? 0,
                'shade_last_buy_price' => $request->shade_last_buy_price ?? 0,
                'shade_last_mrp' => $request->shade_last_mrp ?? 0,
                'shade_last_sale_price' => $request->shade_last_sale_price ?? 0,
                'shade_last_whole_sale_price' => $request->shade_last_whole_sale_price ?? 0,
                'shade_stock_quantity' => $request->egg_collection_quantity,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);

            ShadeStoreLog::create([
                'branch_id' => $request->branch_id ?? null,
                'shade_id' => $request->shade_id,
                'batch_id' => $request->batch_id,
                'product_id' => $eggProduct->id,
                'product_type' => $request->egg_category,
                'shade_store_log_reference' => 'product_add',
                'store_log_reference_id' => $shadeStoreCreate->id,
                'shade_store_log_in_quantity' => $request->egg_collection_quantity,
                'shade_store_log_out_quantity' => 0,
            ]);
        }



        return back()->with('success', 'Egg collection created successfully.');
    }

    public function destroy($id)
    {
        $eggCollection = EggCollection::findOrFail($id);
        $eggCollection->update(['status' => 9, 'updated_by' => Auth::id()]);

        return back()->with('success', 'Egg collection deleted.');
    }
}
