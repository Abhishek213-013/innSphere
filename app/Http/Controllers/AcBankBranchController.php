<?php

namespace App\Http\Controllers;

use App\Models\AcBankBranch;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class AcBankBranchController extends Controller
{
    public function store(Request $request)
    {
        $validated = $request->validate([
            'bank_id' => 'required',
            'branch_address' => 'required|string|max:127',
            'branch_swift_code' => 'required|string|max:55',
            'division_id' => 'nullable',
            'district_id' => 'nullable',
            'upazila_id' => 'nullable',
        ]);

        $validated['created_by'] = Auth::id();
        AcBankBranch::create($validated);

        return redirect()->back()->with('success', 'Company info saved.');

    }

    public function update(Request $request, AcBankBranch $branch)
    {
        $validated = $request->validate([
            'bank_id' => 'required|exists:ac_banks,id',
            'branch_address' => 'required|string|max:127',
            'branch_swift_code' => 'required|string|max:55',
            'division_id' => 'nullable|exists:divisions,id',
            'district_id' => 'nullable|exists:districts,id',
            'upazila_id' => 'nullable|exists:upazilas,id',
            'status' => 'in:0,1'
        ]);

        $validated['updated_by'] = Auth::id();
        $branch->update($validated);
        
        return redirect()->back()->with('success', 'Company info saved.');

    }

    public function destroy(AcBankBranch $branch)
    {
        $branch->update(['status' => 9]);
        return redirect()->route('banks.index')->with('success', 'Branch deleted successfully');
    }
}