<?php

namespace App\Http\Controllers;

use App\Models\Unit;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;

class UnitController extends Controller
{
    public function index(Request $request)
    {
        $units = Unit::query()
            ->when($request->name, fn($query) => $query->where('unit_name', 'like', '%' . $request->name . '%'))
            ->latest()
            ->get();

        return Inertia::render('BasicSetup/Unit', [
            'units' => $units,
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'unit_name' => 'required|string|max:55',
            'unit_note' => 'nullable|string|max:127',
        ]);

        Unit::create([
            'unit_name' => $validated['unit_name'],
            'unit_note' => $validated['unit_note'],
            'created_by' => Auth::id(),
            'status' => 1,
        ]);

        return redirect()->route('units.index')->with('success', 'Unit created successfully.');
    }

    public function update(Request $request, Unit $unit)
    {
        $validated = $request->validate([
            'unit_name' => 'required|string|max:55',
            'unit_note' => 'nullable|string|max:127',
        ]);

        $unit->update([
            'unit_name' => $validated['unit_name'],
            'unit_note' => $validated['unit_note'],
            'updated_by' => Auth::id(),
        ]);

        return redirect()->route('units.index')->with('success', 'Unit updated successfully.');
    }

    public function destroy(Unit $unit)
    {
        $unit->update(['status' => 9]); // Soft delete by setting status to 9

        return redirect()->route('units.index')->with('success', 'Unit deleted successfully.');
    }
}