<?php

namespace App\Http\Controllers;

use App\Models\AcBank;
use App\Models\AcBankBranch;
use App\Models\Division;
use App\Models\District;
use App\Models\Upazila;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class AcBankController extends Controller
{
    public function index(Request $request)
    {
        $query = AcBank::with('branches')
            ->when($request->bank_name, function ($query, $bank_name) {
                return $query->where('bank_name', 'like', "%{$bank_name}%");
            })
            ->when($request->division_id, function ($query, $division_id) {
                return $query->where('division_id', $division_id);
            })
            ->when($request->status !== '', function ($query, $status) {
                return $query->where('status', $status);
            });

        $banks = $query->get();
        $divisions = \App\Models\Division::select('id', 'name')->get();
        $districts = \App\Models\District::select('id', 'name', 'division_id')->get();
        $upazilas = \App\Models\Upazila::select('id', 'name', 'district_id')->get();

        return inertia('Account/AcBank', [
            'banks' => $banks,
            'divisions' => $divisions,
            'districts' => $districts,
            'upazilas' => $upazilas
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'bank_name' => 'required|string|max:127',
            'bank_head_office_address' => 'nullable|string|max:127',
            'bank_web_address' => 'nullable|url|max:127',
            'bank_swift_code' => 'nullable|string|max:55',
            'division_id' => 'nullable',
            'district_id' => 'nullable',
            'upazila_id' => 'nullable',
            'status' => 'in:0,1'
        ]);

        $validated['created_by'] = Auth::id();
        $bank = AcBank::create($validated);

        AcBankBranch::create([
            'bank_id' => $bank->id,
            'bank_branch_name' => 'Main-branch',
            'division_id' => $request->division_id,
            'district_id' => $request->district_id,
            'upazila_id' => $request->upazila_id,
            'created_by' => Auth::id(),
            'updated_by' =>  Auth::id(),
        ]);

        return redirect()->route('banks.index')->with('success', 'Bank created successfully');
    }

    public function update(Request $request, $id)
    {
        $validated = $request->validate([
            'bank_name' => 'required|string|max:127',
            'bank_head_office_address' => 'nullable|string|max:127',
            'bank_web_address' => 'nullable|url|max:127',
            'bank_swift_code' => 'nullable|string|max:55',
            'division_id' => 'nullable',
            'district_id' => 'nullable',
            'upazila_id' => 'nullable',
            'status' => 'in:0,1'
        ]);

        $bank = AcBank::findOrFail($id);
        $validated['updated_by'] = Auth::id();
        $bank->update($validated);

        return redirect()->route('banks.index')->with('success', 'Bank updated successfully');
    }

    public function destroy($id)
    {
        $bank = AcBank::findOrFail($id);
        $bank->update(['status' => 9]); // Soft delete
        return redirect()->route('banks.index')->with('success', 'Bank deleted successfully');
    }
}
