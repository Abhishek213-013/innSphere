<?php

namespace App\Http\Controllers;

use App\Models\Store;
use App\Models\Branch;
use App\Models\Product;
use App\Models\Shade;
use Illuminate\Http\Request;
use Inertia\Inertia;

class StoreController extends Controller
{
    public function index(Request $request)
    {
        $filters = $request->only(['branch_id', 'product_id', 'shade_id', 'status']);

        $query = Store::query()
            ->where('status', '!=', 9)
            ->with(['branch', 'product', 'shade'])
            ->when($filters['branch_id'] ?? null, fn($q, $branch_id) => $q->where('branch_id', $branch_id))
            ->when($filters['product_id'] ?? null, fn($q, $product_id) => $q->where('product_id', $product_id))
            ->when($filters['shade_id'] ?? null, fn($q, $shade_id) => $q->where('shade_id', $shade_id))
            ->when($filters['status'] ?? null, fn($q, $status) => $q->where('status', $status));

        $stores = $query->get();

        return Inertia::render('Store/Store', [
            'data' => $stores,
            'branches' => Branch::select('id', 'branch_name as name')->get(),
            'products' => Product::select('id', 'product_name as name')->get(),
            'shades' => Shade::select('id', 'shade_name as name')->get(),
            'filters' => $filters,
        ]);
    }
}
