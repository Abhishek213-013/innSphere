<?php

namespace App\Http\Controllers;

use App\Models\ShadeStoreLog;
use App\Models\Shade;
use Inertia\Inertia;
use Illuminate\Http\Request;

class ShadeStoreLogController extends Controller
{
    public function index(Request $request)
    {
        $query = ShadeStoreLog::with('shade','product','batch');

        // Apply filters
        if ($request->has('shade_id') && $request->shade_id) {
            $query->where('shade_id', $request->shade_id);
        }

        if ($request->has('date_from') && $request->date_from) {
            $query->whereDate('created_at', '>=', $request->date_from);
        }

        if ($request->has('date_to') && $request->date_to) {
            $query->whereDate('created_at', '<=', $request->date_to);
        }

        $logs = $query->get();
        $shades = Shade::select('id', 'shade_name as name')->get();

        return Inertia::render('Store/ShadeStoreLog', [
            'logs' => $logs,
            'shades' => $shades,
            'filters' => $request->only(['shade_id', 'date_from', 'date_to']),
        ]);
    }
}