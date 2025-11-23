<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

use App\Models\Shade;
use App\Models\Division;
use App\Models\District;
use App\Models\Party;
use App\Models\Upazila;
use App\Models\Union;


use App\Helpers\BatchProfitHelper;
use App\Models\Batch;

class ShadeController extends Controller
{
    public function index(Request $request)
    {

        $query = Shade::with(['khamari', 'district', 'upazila']);

        // Apply filters from request
        if ($request->has('khamari_id') && $request->khamari_id) {
            $query->where('khamari_id', $request->khamari_id);
        }

        if ($request->has('shade_district_id') && $request->shade_district_id) {
            $query->where('shade_district_id', $request->shade_district_id);
        }

        if ($request->has('shade_upazila_id') && $request->shade_upazila_id) {
            $query->where('shade_upazila_id', $request->shade_upazila_id);
        }

        if ($request->has('shade_name') && $request->shade_name) {
            $query->whereRaw('LOWER(shade_name) LIKE ?', ['%' . strtolower($request->shade_name) . '%']);
        }

        // Execute the query
        $shades = $query->get();
        // dd($shades);
        $khamaris = Party::whereHas('partyType', function ($query) {
            $query->whereRaw('LOWER(party_type_title) = ?', ['khamari']); // case-insensitive match
        })->get();

        $districts = District::orderBy('name')->get();
        $upazilas = Upazila::orderBy('name')->get();

        return Inertia::render('Shade/Shade', [
            'districts' => $districts,
            'upazilas' => $upazilas,
            'shades' => $shades,
            'khamaris' => $khamaris,

        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'khamari_id' => 'required',
            'shade_name' => 'required|string|max:155',
            'shade_address' => 'nullable|string|max:227',
            'shade_upazila_id' => 'nullable',
            'shade_district_id' => 'nullable',
            'shade_width' => 'nullable|integer',
            'shade_length' => 'nullable|integer',
            'shade_height' => 'nullable|integer',
            'shade_capacity' => 'nullable|integer',
            'shade_condition' => 'nullable|string|max:127',
        ]);

        $data['created_by'] = Auth::id();
        $data['updated_by'] = Auth::id();

        Shade::create($data);

        return back()->with('success', 'Shade created successfully.');
    }

    public function update(Request $request, $id)
    {
        $shade = Shade::findOrFail($id);

        $request->validate([
            'shade_name' => 'required|string|max:155',
            'shade_address' => 'nullable|string|max:227',
            'shade_district_id' => 'nullable|exists:districts,id',
            'shade_upazila_id' => 'nullable|exists:upazilas,id',
            'shade_width' => 'required|integer',
            'shade_length' => 'required|integer',
            'shade_height' => 'required|integer',
            'shade_capacity' => 'required|integer',
            'shade_condition' => 'nullable|string|max:127',
            'status' => 'nullable|integer|in:0,1,2,3,4',
        ]);

        $shade->update($request->only([
            'shade_name',
            'shade_address',
            'shade_district_id',
            'shade_upazila_id',
            'shade_width',
            'shade_length',
            'shade_height',
            'shade_capacity',
            'shade_condition',
            'status',
        ]));

        return redirect()->back()->with('success', 'Shade updated successfully.');
    }

    public function show(Request $request, $id)
    {
        $shade = Shade::with(['district:id,name', 'upazila:id,name', 'khamari:id,party_name,party_mobile,party_email'])->findOrFail($id);

        // Get batches for this shade
        $batches = Batch::where('shade_id', $id)
            ->where('status', '!=', 9) // optional: exclude deleted batches
            ->latest()
            ->get();
        $shadeCount = Shade::where('khamari_id', $shade->khamari_id)->count();

        // Calculate gross profit for each batch
        $batchProfits = $batches->map(function ($batch) use ($id) {
            return [
                'batch_id' => $batch->id,
                'batch_title' => $batch->batch_title ?? 'N/A', // optional field
                'gross_profit' => BatchProfitHelper::calculateGrossProfit($id, $batch->id),
            ];
        });


        return Inertia::render('Shade/ShadeDetails', [
            'shade' => $shade,
            'batches' => $batches,
            'batchProfits' => $batchProfits,
            'shadeCount' => $shadeCount,
        ]);
    }

    public function getAllShade(Request $request)
    {
        $query = Shade::where('status', '!=', 9)
            ->select('id', 'shade_name')
            ->latest();

        if ($request->has('khamari_id') && !empty($request->khamari_id)) {
            $query->where('khamari_id', $request->khamari_id);
        }

        $shades = $query->get();

        return response()->json([
            'shades' => $shades,
        ]);
    }
}
