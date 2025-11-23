<?php

namespace App\Http\Controllers;

use App\Models\SalarySetupEmployeeExtraBenefit;
use App\Models\Party;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class SalarySetupEmployeeExtraBenefitController extends Controller
{
    public function index(Request $request)
    {
        $defaultDate = date('Y-m-d'); // Default to today: 2025-08-07

        $query = SalarySetupEmployeeExtraBenefit::with(['employee', 'createdBy', 'updatedBy'])
            ->where('status', '!=', 9);

        if ($request->has('employee_id') && $request->employee_id) {
            $query->where('employee_id', $request->employee_id);
        }

        
        $employeeBenefits = $query->orderBy('id', 'desc')->get();
        $employees = Party::where('status', 1)
            ->whereHas('partyType', function ($q) {
                $q->where('party_type_title', 'employe');
            })->orderBy('party_name')->get(['id', 'party_name']);

        return Inertia::render('Salary/EmployeeExtraBenefit', [
            'employeeBenefits' => $employeeBenefits,
            'employees' => $employees,
            'filters' => $request->only(['employee_id', 'status']),
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'employee_id' => 'required',
            'sal_emp_ext_benifit_transport_allowence' => 'required|numeric',
            'sal_emp_ext_benifit_dining_allowance' => 'required|numeric',
            'sal_emp_ext_benifit_attendence_bonus' => 'required|numeric',
            'sal_emp_ext_benifit_other_pay' => 'required|numeric',
            'status' => 'required|integer|in:0,1,2,9',
        ]);

        $validated['created_by'] = Auth::id();
        SalarySetupEmployeeExtraBenefit::create($validated);

        return redirect()->back()->with('success', 'Employee extra benefits setup created successfully.');
    }

    public function update(Request $request, $id)
    {
        $employeeBenefit = SalarySetupEmployeeExtraBenefit::findOrFail($id);

        $validated = $request->validate([
            'employee_id' => 'required',
            'sal_emp_ext_benifit_transport_allowence' => 'required|numeric',
            'sal_emp_ext_benifit_dining_allowance' => 'required|numeric',
            'sal_emp_ext_benifit_attendence_bonus' => 'required|numeric',
            'sal_emp_ext_benifit_other_pay' => 'required|numeric',
            'status' => 'required|integer|in:0,1,2,9',
        ]);

        $validated['updated_by'] = Auth::id();
        $employeeBenefit->update($validated);

        return redirect()->back()->with('success', 'Employee extra benefits setup updated successfully.');
    }

    public function destroy($id)
    {
        $employeeBenefit = SalarySetupEmployeeExtraBenefit::findOrFail($id);
        $employeeBenefit->update(['status' => 9]);

        return redirect()->back()->with('success', 'Employee extra benefits setup deleted successfully.');
    }
}
