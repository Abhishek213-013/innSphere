<?php

namespace App\Http\Controllers;


use App\Models\EmpCurrentInfo;
use App\Models\EmpEducationInfo;
use App\Models\EmpExperienceInfo;
use App\Models\Party;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;

class EmpEducationInfoController extends Controller
{
    public function store(Request $request, $employeeId)
    {
        $validated = $request->validate([
            'examination' => 'required|string|max:255',
            'year'        => 'nullable',
            'gpa'         => 'nullable',
            'institution' => 'nullable',
            'board'       => 'nullable|string|max:255',
        ]);

        $validated['employee_id'] = $employeeId;

        EmpEducationInfo::create($validated);

        return back()->with('success', 'Education added successfully.');
    }

    public function update(Request $request, $id)
    {
        $validated = $request->validate([
            'examination' => 'required|string|max:255',
            'year'        => 'nullable',
            'gpa'         => 'nullable',
            'institution' => 'nullable',
            'board'       => 'nullable',
        ]);

        $education = EmpEducationInfo::findOrFail($id);
        $education->update($validated);

        return back()->with('success', 'Education updated successfully.');
    }

    public function destroy($id)
    {
        $education = EmpEducationInfo::findOrFail($id);
        $education->delete();

        return back()->with('success', 'Education deleted successfully.');
    }
}
