<?php

namespace App\Http\Controllers;

use App\Models\Designation;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Str;
use Inertia\Inertia;

class DesignationController extends Controller
{
    public function index(Request $request)
    {
        $query = Designation::with(['createdBy', 'updatedBy']);

        if ($request->has('search') && $request->search) {
            $query->whereRaw('LOWER(designation_title) LIKE ?', ['%' . strtolower($request->search) . '%']);
        }
        if ($request->has('designation_type') && Str::lower($request->designation_type) === 'employee') {
            $query->where('designation_type', 'employee');
        }
        if ($request->has('status') && $request->status !== '') {
            $query->where('status', $request->status);
        }

        $designations = $query->orderBy('id', 'desc')->get();
        $users = User::orderBy('id', 'desc')->get();

        return Inertia::render('Salary/Designation', [
            'designations' => $designations,
            'users' => $users,
            'filters' => $request->only(['search', 'designation_type', 'status']),
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'designation_title' => 'required|string|max:127',
            'designation_type' => 'required|string|in:employee,director,shareholder,beneficiary',
            'designation_note' => 'nullable|string|max:256',
            'status' => 'required|integer|in:0,1,2,9',
        ]);

        $validated['created_by'] = Auth::id();
        Designation::create($validated);

        return redirect()->back()->with('success', 'Designation created successfully.');
    }

    public function update(Request $request, $id)
    {
        $designation = Designation::findOrFail($id);

        $validated = $request->validate([
            'designation_title' => 'required|string|max:127',
            'designation_type' => 'required|string|in:employee,director,shareholder,beneficiary',
            'designation_note' => 'nullable|string|max:256',
            'status' => 'required|integer|in:0,1,2,9',
        ]);

        $validated['updated_by'] = Auth::id();
        $designation->update($validated);

        return redirect()->back()->with('success', 'Designation updated successfully.');
    }

    public function destroy($id)
    {
        $designation = Designation::findOrFail($id);
        $designation->update(['status' => 9]); // Soft delete by setting status to 9

        return redirect()->back()->with('success', 'Designation deleted successfully.');
    }
}