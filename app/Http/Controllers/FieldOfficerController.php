<?php

namespace App\Http\Controllers;

use App\Models\FieldOfficer;
use App\Models\Party;
use App\Models\Shade;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;

class FieldOfficerController extends Controller
{
     public function index(Request $request)
    {
        $filters = $request->only(['officer_id', 'status']);

        $fieldOfficers = FieldOfficer::with(['officer', 'shade'])
        ->whereNotIn('status',[9,2])
            ->when($filters['officer_id'] ?? null, fn($query, $officer_id) => $query->where('officer_id', $officer_id))
            ->when($filters['status'] ?? null, fn($query, $status) => $query->where('status', $status))
            
            ->latest()->get();

        return Inertia::render('Shade/FieldOfficer', [
            'fieldOfficers' => $fieldOfficers,
            'officers' => Party::whereHas('partyType', function ($query) {
            $query->whereRaw('LOWER(party_type_title) = ?', ['employe']);
        })->get(),
            'shades' => Shade::select('id', 'shade_name')->get(),
            'filters' => $filters,
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'officer_id' => 'required',
            'shade_id' => 'nullable',
            'assigned_date' => 'nullable|date',
            'status' => 'required|in:0,1,2,9',
        ]);

        $validated['created_by'] = Auth::id();
        $validated['updated_by'] = Auth::id();

        FieldOfficer::create($validated);

        return redirect()->route('field_officers.index')->with('success', 'Field Officer created successfully.');
    }

    public function update(Request $request, $id)
    {
        $fieldOfficer = FieldOfficer::findOrFail($id);

        $validated = $request->validate([
            'officer_id' => 'required',
            'shade_id' => 'nullable',
            'assigned_date' => 'nullable|date',
            'status' => 'required|in:0,1,2,9',
        ]);

        $validated['updated_by'] = Auth::id();

        $fieldOfficer->update($validated);

        return redirect()->route('field_officers.index')->with('success', 'Field Officer updated successfully.');
    }

    public function destroy($id)
    {
        $fieldOfficer = FieldOfficer::findOrFail($id);

        $fieldOfficer->update(['status' => 9, 'updated_by' => Auth::id()]);

        return redirect()->route('field_officers.index')->with('success', 'Field Officer deleted successfully.');
    }

    public function updateStatus(Request $request, $id)
    {
        $fieldOfficer = FieldOfficer::findOrFail($id);

        $request->validate([
            'status' => 'required|in:0,1,2,9',
        ]);

        $fieldOfficer->update([
            'status' => $request->status,
            'updated_by' => Auth::id(),
        ]);

        return redirect()->route('field_officers.index')->with('success', 'Status updated successfully.');
    }
}
