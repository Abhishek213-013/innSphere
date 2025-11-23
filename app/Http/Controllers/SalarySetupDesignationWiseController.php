<?php

namespace App\Http\Controllers;

use App\Models\SalarySetupDesignationWise;
//SalarySetupDesinationWise
use App\Models\Designation; 
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class SalarySetupDesignationWiseController extends Controller
{
    public function index(Request $request)
    {
        $defaultFromDate = date('Y-m-d'); // Default to today: 2025-08-07

        $query = SalarySetupDesignationWise::with(['designation', 'createdBy', 'updatedBy'])
            ->where('status', '!=', 9);

        if ($request->has('designition_id') && $request->designition_id) {
            $query->where('designition_id', $request->designition_id);
        }
        $designationWises = $query->orderBy('id', 'desc')->get();
        $designations = Designation::where('status', 1)->orderBy('designation_title')->get(['id', 'designation_title']);

        return Inertia::render('Salary/SalarySetupDesignationWise', [
            'designationWises' => $designationWises,
            'designations' => $designations,
            'filters' => $request->only(['designition_id', 'status', 'sal_desig_effective_from']) + ['sal_desig_effective_from' => $defaultFromDate],
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'designition_id' => 'required',
            'sal_desig_basic' => 'required|numeric',
            'sal_desig_medical' => 'required|numeric',
            'sal_desig_house_rent' => 'required|numeric',
            'sal_desig_transport_allowence' => 'required|numeric',
            'sal_desig_dining_allowance' => 'required|numeric',
            'sal_desig_attendence_bounus' => 'required|numeric',
            'sal_desig_other_pay' => 'required|numeric',
            'sal_desig_effective_from' => 'required|date',
            'sal_desig_effective_to' => 'nullable|date|after_or_equal:sal_desig_effective_from',
            'sal_desig_note' => 'nullable|string|max:256',
            'status' => 'required|integer|in:0,1,2,9',
        ]);

        $validated['created_by'] = Auth::id();
        SalarySetupDesignationWise::create($validated);

        return redirect()->back()->with('success', 'Designation salary setup created successfully.');
    }

    public function update(Request $request, $id)
    {
        $designationWise = SalarySetupDesignationWise::findOrFail($id);

        $validated = $request->validate([
            'designition_id' => 'required',
            'sal_desig_basic' => 'required|numeric',
            'sal_desig_medical' => 'required|numeric',
            'sal_desig_house_rent' => 'required|numeric',
            'sal_desig_transport_allowence' => 'required|numeric',
            'sal_desig_dining_allowance' => 'required|numeric',
            'sal_desig_attendence_bounus' => 'required|numeric',
            'sal_desig_other_pay' => 'required|numeric',
            'sal_desig_effective_from' => 'required|date',
            'sal_desig_effective_to' => 'nullable|date',
            'sal_desig_note' => 'nullable|string|max:256',
            'status' => 'required|integer|in:0,1,2,9',
        ]);

        $validated['updated_by'] = Auth::id();
        $designationWise->update($validated);

        return redirect()->back()->with('success', 'Designation salary setup updated successfully.');
    }

    public function destroy($id)
    {
        $designationWise = SalarySetupDesignationWise::findOrFail($id);
        $designationWise->update(['status' => 9]);

        return redirect()->back()->with('success', 'Designation salary setup deleted successfully.');
    }
}
