<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

use Inertia\Inertia;
use App\Models\ProductCategory;

class ProductCategoryController extends Controller
{
   public function index()
    {
        $productCategories = ProductCategory::where('status', '!=', 9)
            ->orderByDesc('id')
            ->get();

        return Inertia::render('BasicSetup/ProductCategory', [
            'productCategories' => $productCategories,
        ]);
    }

    /**
     * Store a newly created product category in storage.
     */
    public function store(Request $request)
    {
        $data = $request->validate([
            'product_category_name' => 'required|string|max:127',
            'product_category_note' => 'nullable|string|max:256',
        ]);

        $data['created_by'] = Auth::id();
        $data['status'] = 1;

        ProductCategory::create($data);

        return back()->with('success', 'Product category created successfully.');
    }

    /**
     * Update the specified product category in storage.
     */
    public function update(Request $request, $id)
    {
        $productCategory = ProductCategory::findOrFail($id);

        $data = $request->validate([
            'product_category_name' => 'required|string|max:127',
            'product_category_note' => 'nullable|string|max:256',
        ]);

        $data['updated_by'] = Auth::id();

        $productCategory->update($data);

        return back()->with('success', 'Product category updated successfully.');
    }

    /**
     * Remove the specified product category from storage.
     * (Soft delete using `status` field)
     */
    public function destroy($id)
    {
        $productCategory = ProductCategory::findOrFail($id);

        $productCategory->update([
            'status' => 9,
            'updated_by' => Auth::id(),
        ]);

        return back()->with('success', 'Product category deleted successfully.');
    }
}
