<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

use Inertia\Inertia;
use App\Models\Product;
use App\Models\Unit;
use App\Models\Branch;
use App\Models\Store;
use App\Models\ProductCategory;
use App\Models\Manufacturer;
use App\Models\Brand;


class ProductController extends Controller
{
    //public function index(Request $request)
    //{
    //    $query = Product::query()->where('status', '!=', 9);

    //    if ($request->filled('product_name')) {
    //        $query->where('product_name', 'like', '%' . $request->product_name . '%');
    //    }

    //    if ($request->filled('product_color')) {
    //        $query->where('product_color', 'like', '%' . $request->product_color . '%');
    //    }

    //    if ($request->filled('product_waranty')) {
    //        $query->where('product_waranty', $request->product_waranty);
    //    }

    //    $products = $query->latest()->get();

    //    return Inertia::render('Product/Product', [
    //        'products' => $products,
    //        'filters' => $request->only(['product_name', 'product_color', 'product_waranty']),
    //    ]);
    //}

    public function index(Request $request)
    {
        $query = Product::query()->where('status', '!=', 9)->with(['brand']);
        if ($request->branch_id) {
            $query->where('branch_id', $request->branch_id);
        }

        if ($request->product_type_id) {
            $query->where('product_type_id', $request->product_type_id);
        }

        if ($request->product_unit_id) {
            $query->where('product_unit_id', $request->product_unit_id);
        }
          if ($request->brand_id) {
            $query->where('brand_id', $request->brand_id);
        }

        if ($request->product_manuf_id) {
            $query->where('product_manuf_id', $request->product_manuf_id);
        }

        if ($request->product_name) {
            $query->where('product_name', 'like', '%' . $request->product_name . '%');
        }

        return Inertia::render('BasicSetup/Product', [
            'products' => $query->orderBy('id', 'desc')->get(),
            'filters' => $request->all(),
            'branches' => Branch::select('id', 'branch_name as label')->get(),
            'types' => ProductCategory::select('id', 'product_category_name as label')->get(),
            'units' => Unit::select('id', 'unit_name as label')->get(),
            'manufacturers' => Manufacturer::select('id', 'manuf_name as label')->get(),
            'brand' => Brand::select('id', 'name')->get(),
        ]);
    }


    public function store(Request $request)
    {
        $data = $request->validate([
            'product_name' => 'required|string|max:127',
            'product_detail' => 'nullable|string|max:256',
            'product_weight' => 'nullable|numeric',
            'product_color' => 'nullable|string|max:255',
            'product_waranty' => 'nullable',
            'proudct_warnaty_duration' => 'nullable|string|max:55',
            'branch_id' => 'nullable',
            'brand_id' => 'nullable',
            'product_type_id' => 'nullable',
            'product_manuf_id' => 'nullable',
            'product_unit_id' => 'nullable',
        ]);

        $data['created_by'] = Auth::id();
        $data['status'] = 1;

        $product = Product::create($data);

        Store::create([
            'product_id' => $product->id,
            'minimum_stock_quantity' => 5,
        ]);

        return redirect()->back()->with('success', 'Product created successfully.');
    }

    public function update(Request $request, $id)
    {
        $product = Product::findOrFail($id);

        $data = $request->validate([
            'product_name' => 'required|string|max:127',
            'product_detail' => 'nullable|string|max:256',
            'product_weight' => 'nullable|numeric',
            'product_color' => 'nullable|string|max:255',
            'product_waranty' => 'required|boolean',
            'proudct_warnaty_duration' => 'nullable|string|max:55',
            'brand_id' => 'nullable',
            'branch_id' => 'nullable|integer',
            'product_type_id' => 'nullable|integer',
            'product_manuf_id' => 'nullable|integer',
            'product_unit_id' => 'nullable|integer',
        ]);

        $data['updated_by'] = Auth::id();

        $product->update($data);

        return redirect()->back()->with('success', 'Product updated successfully.');
    }

    public function destroy($id)
    {
        $product = Product::findOrFail($id);
        $product->delete();

        //$product->update([
        //    'status' => 9,
        //    'updated_by' => Auth::id(),
        //]);

        return redirect()->back()->with('success', 'Product deleted successfully.');
    }
}
