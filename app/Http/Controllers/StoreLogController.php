<?php

namespace App\Http\Controllers;

use App\Models\Store;
use App\Models\StoreLog;
use App\Models\Branch;
use App\Models\Product;
use App\Models\Shade;
use App\Models\User;
use Illuminate\Http\Request;
use Inertia\Inertia;


class StoreLogController extends Controller
{
    public function index(Request $request)
    {
        $filters = $request->only(['branch_id', 'product_id', 'status', 'store_log_reference']);

        $query = StoreLog::query()
            ->with(['branch', 'product', 'createdBy', 'updatedBy'])
            ->when($filters['branch_id'] ?? null, fn($q, $branchId) => $q->where('branch_id', $branchId))
            ->when($filters['product_id'] ?? null, fn($q, $productId) => $q->where('product_id', $productId))
            ->when($filters['status'] ?? null, fn($q, $status) => $q->where('status', $status))
            ->when($filters['store_log_reference'] ?? null, fn($q, $reference) => $q->where('store_log_reference', $reference));

        $storeLogs = $query->get();

        return Inertia::render('Store/StoreLog', [
            'data' => $storeLogs,
            'branches' => Branch::select('id', 'branch_name as name')->get(),
            'products' => Product::select('id', 'product_name as name')->get(),
            'users' => User::select('id', 'name')->get(),
            'filters' => $filters,
        ]);
    }
}
