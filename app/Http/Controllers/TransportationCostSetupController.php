<?php

namespace App\Http\Controllers;

use App\Models\TransportationCostSetup;
use App\Models\Party;
use Illuminate\Http\Request;
use Inertia\Inertia;

class TransportationCostSetupController extends Controller
{


    public function index(Request $request)
    {
        $query = TransportationCostSetup::with('party:id,party_name')
            ->latest();

        if ($request->party_id) {
            $query->where('party_id', $request->party_id);
        }

        if ($request->vehicle_type) {
            $query->where('vehicle_type', $request->vehicle_type);
        }

        if ($request->start_date && $request->end_date) {
            $query->whereBetween('start_date', [$request->start_date, $request->end_date]);
        }

        $setups = $query->get();
        $parties = Party::select('id', 'party_name')->get();

        return Inertia::render('BasicSetup/TransportationCostSetup', [
            'setups'  => $setups,
            'parties' => $parties,
            'filters' => $request->only(['party_id', 'vehicle_type', 'start_date', 'end_date']),
        ]);
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

        $request->validate([
            'party_id' => 'nullable',
            'vehicle_type' => 'required',
            'rate' => 'required',
            'milage' => 'nullable',
            'start_date' => 'nullable',
            'end_date' => 'nullable',
            'billing_date' => 'nullable',
            'note' => 'nullable',
        ]);

        TransportationCostSetup::create($request->all());

        return redirect()->route('transportation-cost-setup.index')
            ->with('success', 'Transportation cost setup created successfully.');
    }

    // Update by ID
    public function update(Request $request, $id)
    {
        $setup = TransportationCostSetup::findOrFail($id);

        $request->validate([
            'party_id' => 'nullable',
            'vehicle_type' => 'required|string|max:255',
            'rate' => 'required|numeric',
            'milage' => 'nullable|numeric',
            'start_date' => 'nullable|date',
            'end_date' => 'nullable|date|after_or_equal:start_date',
            'note' => 'nullable|string',
        ]);

        $setup->update($request->all());

        return redirect()->route('transportation-cost-setup.index')
            ->with('success', 'Transportation cost setup updated successfully.');
    }

    // Delete by ID
    public function destroy($id)
    {
        $setup = TransportationCostSetup::findOrFail($id);
        $setup->delete();

        return redirect()->route('transportation-cost-setup.index')
            ->with('success', 'Transportation cost setup deleted successfully.');
    }
}
