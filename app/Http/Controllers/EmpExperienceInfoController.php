<?php

namespace App\Http\Controllers;

use App\Models\EmpCurrentInfo;
use App\Models\EmpEducationInfo;
use App\Models\EmpExperienceInfo;
use App\Models\Party;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;

class EmpExperienceInfoController extends Controller
{
    public function store(Request $request, $employeeId)
    {
        $validated = $request->validate([
            'company_name' => 'required|string|max:255',
            'position'     => 'required|string|max:255',
            'start_date'   => 'required|date',
            'end_date'     => 'nullable|date|after_or_equal:start_date',
            'description'  => 'nullable|string',
        ]);

        $validated['employee_id'] = $employeeId;

        EmpExperienceInfo::create($validated);

        return back()->with('success', 'Experience added successfully!');
    }

    /**
     * Update experience by ID
     */
    public function update(Request $request, $id)
    {
        $validated = $request->validate([
            'company_name' => 'required|string|max:255',
            'position'     => 'required|string|max:255',
            'start_date'   => 'required|date',
            'end_date'     => 'nullable|date|after_or_equal:start_date',
            'description'  => 'nullable|string',
        ]);

        $experience = EmpExperienceInfo::findOrFail($id);
        $experience->update($validated);

        return back()->with('success', 'Experience updated successfully!');
    }

    /**
     * Delete experience by ID
     */
    public function destroy($id)
    {
        $experience = EmpExperienceInfo::findOrFail($id);
        $experience->delete();

        return back()->with('success', 'Experience deleted successfully!');
    }
}
