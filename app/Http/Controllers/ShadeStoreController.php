<?php

namespace App\Http\Controllers;

use App\Models\Shade;
use App\Models\ShadeStore;
use App\Models\Party;
use App\Models\PartyType;

use Illuminate\Http\Request;
use Inertia\Inertia;

class ShadeStoreController extends Controller
{
    public function index(Request $request)
    {

        $filters = $request->only(['khamari_id', 'shade_id', 'date_from', 'date_to']);

        $query = ShadeStore::query()
            ->with(['branch', 'shade', 'batch', 'product', 'updatedBy'])
            ->where('status', '!=', 9); // Exclude deleted records

        if ($filters['khamari_id'] ?? false) {
            $query->whereHas('shade.khamari', function ($q) use ($filters) {
                $q->where('id', $filters['khamari_id']);
            });
        }
        if ($filters['shade_id'] ?? false) {
            $query->where('shade_id', $filters['shade_id']);
        }

        if ($filters['date_from'] ?? false) {
            $query->whereDate('updated_at', '>=', $filters['date_from']);
        }

        if ($filters['date_to'] ?? false) {
            $query->whereDate('updated_at', '<=', $filters['date_to']);
        }

        $shadeStores = $query->get();

        // Transform the data for the frontend, including all fields
        $shadeStores = $shadeStores->map(function ($shadeStore) {
            return [
                'id' => $shadeStore->id,
                'branch_id' => $shadeStore->branch_id,
                'branch_name' => $shadeStore->branch->name ?? 'N/A',
                //'shade_id' => $shadeStore->shade_id,
                'shade_name' => $shadeStore->shade->shade_name ?? 'N/A',
                'batch_title' => $shadeStore->batch?->batch_title ?? 'N/A',
                'product_id' => $shadeStore->product_id,
                'product_name' => $shadeStore->product->product_name ?? 'N/A',
                'shade_minimum_stock_quantity' => $shadeStore->shade_minimum_stock_quantity,
                'shade_average_buy_price' => $shadeStore->shade_average_buy_price,
                'shade_average_sale_price' => $shadeStore->shade_average_sale_price,
                'shade_average_mrp' => $shadeStore->shade_average_mrp,
                'shade_average_whole_sale_price' => $shadeStore->shade_average_whole_sale_price,
                'shade_last_buy_price' => $shadeStore->shade_last_buy_price,
                'shade_last_mrp' => $shadeStore->shade_last_mrp,
                'shade_last_sale_price' => $shadeStore->shade_last_sale_price,
                'shade_last_whole_sale_price' => $shadeStore->shade_last_whole_sale_price,
                'shade_stock_quantity' => $shadeStore->shade_stock_quantity,
                'updated_at' => $shadeStore->updated_at->format('d, M Y'),
                'updated_by' => $shadeStore->updatedBy->name ?? 'N/A',
                'updated_by_id' => $shadeStore->updated_by,
                'status' => $shadeStore->status == 1 ? 'Active' : ($shadeStore->status == 0 ? 'Inactive' : 'Deleted'),
            ];
        });

        // Get available shades for filter dropdown
        $shades = Shade::where('status', 1)->get();

        return Inertia::render('Store/ShadeStore', [
            'data' => $shadeStores,
            'filters' => $filters,
            'shades' => $shades,
            'khamari' =>  Party::whereHas('partyType', function ($query) {
                $query->whereRaw('LOWER(party_type_title) = ?', ['khamari']); // case-insensitive match
            })->get(),
        ]);
    }
}
