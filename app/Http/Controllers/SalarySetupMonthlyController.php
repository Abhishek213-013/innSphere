<?php

namespace App\Http\Controllers;

use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\AcTransaction;
use App\Models\AdvanceMonthList;
use App\Models\EmpCurrentInfo;
use App\Models\Party;
use App\Models\SalarySetupMonthly;
use App\Models\SalaryPayAdvances;
use App\Models\SalaryPayMonthly;
use App\Models\SalarySetupDesignationWise;
use App\Models\SalarySetupEmployeeExtraBenefit;
use App\Models\CompanySetup;
use App\Models\TransportationCostSetup;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class SalarySetupMonthlyController extends Controller
{


    public function index(Request $request)
    {
        $filters = $request->only(['month', 'year']);

        // Set default month/year
        $filters['month'] = $filters['month'] ?? now()->month;
        $filters['year'] = $filters['year'] ?? now()->year;

        $employees = Party::where('status', 1)
            ->whereHas('partyType', fn($q) => $q->where('party_type_title', 'employe'))
            ->orderBy('party_name')
            ->get(['id', 'party_name']);

        $salaryData = $employees->map(function ($employee) use ($filters) {

            // Check if there is already a monthly salary record
            $monthlySalary = SalarySetupMonthly::where('employee_id', $employee->id)
                ->where('sal_setup_monthly_for_month', $filters['month'])
                ->where('sal_setup_monthly_for_year', $filters['year'])
                ->where('status', '!=', 9)
                ->first();

            // Get current info for defaults if no monthly record
            $currentInfo = EmpCurrentInfo::where('employee_id', $employee->id)->first();

            // Sum of advances for this month/year
            $advancePay = AdvanceMonthList::where('employee_id', $employee->id)
                ->where('month', $filters['month'])
                ->where('year', $filters['year'])
                ->where('status', 1)
                ->sum('amount');

            $transportationCost = TransportationCostSetup::where('party_id', $employee->id)
                ->whereMonth('billing_date', $filters['month'])
                ->whereYear('billing_date', $filters['year'])
                ->first();

            // dd(($transportationCost ?  $transportationCost->rate * $transportationCost->milage : 0.00));
            // dd($monthlySalary ? $monthlySalary->sal_setup_monthly_transport_allowence : ($currentInfo ? $currentInfo->sal_desig_transport_allowance : ($transportationCost ?  $transportationCost->rate * $transportationCost->mileage : 0.00)));

            return [
                'sal_setup_monthly_id' => $monthlySalary ? $monthlySalary->id : null,
                'employee_id' => $employee->id,
                'employee' => ['party_name' => $employee->party_name],
                'sal_setup_monthly_for_month' => $filters['month'],
                'sal_setup_monthly_for_year' => $filters['year'],
                'sal_setup_monthly_basic' => $monthlySalary ? $monthlySalary->sal_setup_monthly_basic : ($currentInfo ? $currentInfo->sal_desig_basic : 0.00),
                'sal_setup_monthly_medical' => $monthlySalary ? $monthlySalary->sal_setup_monthly_medical : ($currentInfo ? $currentInfo->sal_desig_medical : 0.00),
                'sal_setup_monthly_house_rent' => $monthlySalary ? $monthlySalary->sal_setup_monthly_house_rent : ($currentInfo ? $currentInfo->sal_desig_house_rent : 0.00),
                'sal_setup_monthly_transport_allowence' => $monthlySalary ? $monthlySalary->sal_setup_monthly_transport_allowence : ($currentInfo ? $currentInfo->sal_desig_transport_allowance : ($transportationCost ?  $transportationCost->rate * $transportationCost->milage : 0.00)),
                'sal_setup_monthly_dining_allowance' => $monthlySalary ? $monthlySalary->sal_setup_monthly_dining_allowance : ($currentInfo ? $currentInfo->sal_desig_dining_allowance : 0.00),
                'sal_setup_monthly_attendence_bonus' => $monthlySalary ? $monthlySalary->sal_setup_monthly_attendence_bonus : ($currentInfo ? $currentInfo->sal_desig_attendance_bonus : 0.00),
                'sal_setup_monthly_other_pay' => $monthlySalary ? $monthlySalary->sal_setup_monthly_other_pay : ($currentInfo ? $currentInfo->sal_desig_other_pay : 0.00),
                'sal_setup_monthly_absent_deduction' => $monthlySalary ? $monthlySalary->sal_setup_monthly_absent_deduction : 0.00,
                'sal_setup_monthly_advance_deduction' => $monthlySalary ? $monthlySalary->sal_setup_monthly_advance_deduction : ($advancePay ?? 0.00),
                'salary_pay_pf_deduction' => $monthlySalary ? $monthlySalary->salary_pay_pf_deduction : 0.00,
                'salary_pay_gratuity_deduction' => $monthlySalary ? $monthlySalary->salary_pay_gratuity_deduction : 0.00,
                'sal_setup_monthly_note' => $monthlySalary ? $monthlySalary->sal_setup_monthly_note : ($currentInfo ? $currentInfo->sal_desig_note : ''),
                'sal_setup_date' => $monthlySalary ? $monthlySalary->sal_setup_date : ($currentInfo ? $currentInfo->sal_desig_effective_from : null),
                'status' => $monthlySalary ? $monthlySalary->status : 1,
            ];
        })->toArray();

        return Inertia::render('Salary/MonthlySalarySetup', [
            'employees' => $employees,
            'salaryData' => $salaryData,
        ]);
    }


    public function store(Request $request)
    {
        //return response()->json($request->all());

        $validated = $request->validate([
            'employee_id' => 'required',
            'sal_setup_monthly_for_month' => 'nullable|integer|between:1,12',
            'sal_setup_monthly_for_year' => 'nullable|integer|min:1900|max:9999',
            'sal_setup_monthly_basic' => 'nullable|numeric|min:0',
            'sal_setup_monthly_medical' => 'nullable|numeric|min:0',
            'sal_setup_monthly_house_rent' => 'nullable|numeric|min:0',
            'sal_setup_monthly_transport_allowence' => 'nullable|numeric|min:0',
            'sal_setup_monthly_dining_allowance' => 'nullable|numeric|min:0',
            'sal_setup_monthly_attendence_bonus' => 'nullable|numeric|min:0',
            'sal_setup_monthly_other_pay' => 'nullable|numeric|min:0',
            'sal_setup_monthly_absent_deduction' => 'nullable|numeric|min:0',
            'sal_setup_monthly_advance_deduction' => 'nullable|numeric|min:0',
            'salary_pay_pf_deduction' => 'nullable|numeric|min:0',
            'salary_pay_gratuity_deduction' => 'nullable|numeric|min:0',
            'sal_setup_monthly_note' => 'nullable|string|max:256',
            'sal_setup_date' => 'nullable|date',
            'status' => 'nullable|in:0,1,2,3,9',
        ]);

        if ($validated['sal_setup_monthly_for_month'] && $validated['sal_setup_monthly_for_year']) {
            $existing = SalarySetupMonthly::where('employee_id', $validated['employee_id'])
                ->where('sal_setup_monthly_for_month', $validated['sal_setup_monthly_for_month'])
                ->where('sal_setup_monthly_for_year', $validated['sal_setup_monthly_for_year'])
                ->where('status', '!=', 9)
                ->first();

            if ($existing) {
                return redirect()->back()->withErrors(['employee_id' => 'Salary setup already exists for this employee and month/year.']);
            }
        }

        $validated['created_by'] = Auth::id();
        $validated['updated_by'] = Auth::id();

        $salary = SalarySetupMonthly::create($validated);

        return redirect()->back()->with('success', 'Monthly salary setup created successfully with ID: ' . $salary->sal_setup_monthly_id);
    }

    public function update(Request $request, $id)
    {

        //return response()->json($id);
        $salary = SalarySetupMonthly::findOrFail($id);

        //$transactionFirst = AcTransaction

        $validated = $request->validate([
            'employee_id' => 'required',
            'sal_setup_monthly_for_month' => 'nullable|integer|between:1,12',
            'sal_setup_monthly_for_year' => 'nullable|integer|min:1900|max:9999',
            'sal_setup_monthly_basic' => 'required|numeric|min:0',
            'sal_setup_monthly_medical' => 'required|numeric|min:0',
            'sal_setup_monthly_house_rent' => 'required|numeric|min:0',
            'sal_setup_monthly_transport_allowence' => 'required|numeric|min:0',
            'sal_setup_monthly_dining_allowance' => 'required|numeric|min:0',
            'sal_setup_monthly_attendence_bonus' => 'required|numeric|min:0',
            'sal_setup_monthly_other_pay' => 'required|numeric|min:0',
            'sal_setup_monthly_absent_deduction' => 'required|numeric|min:0',
            'sal_setup_monthly_advance_deduction' => 'required|numeric|min:0',
            'salary_pay_pf_deduction' => 'required|numeric|min:0',
            'salary_pay_gratuity_deduction' => 'required|numeric|min:0',
            'sal_setup_monthly_note' => 'nullable|string|max:256',
            'sal_setup_date' => 'required|date',
            'status' => 'required|in:0,1,2,3,9',
        ]);

        if ($validated['sal_setup_monthly_for_month'] && $validated['sal_setup_monthly_for_year']) {
            $existing = SalarySetupMonthly::where('employee_id', $validated['employee_id'])
                ->where('sal_setup_monthly_for_month', $validated['sal_setup_monthly_for_month'])
                ->where('sal_setup_monthly_for_year', $validated['sal_setup_monthly_for_year'])
                ->where('status', '!=', 9)
                ->where('id', '!=', $id)
                ->first();

            if ($existing) {
                return redirect()->back()->withErrors(['employee_id' => 'Salary setup already exists for this employee and month/year.']);
            }
        }

        $validated['updated_by'] = Auth::id();

        $salary->update($validated);

        return redirect()->back()->with('success', 'Monthly salary setup updated successfully with ID: ' . $id);
    }

    public function bulkStore(Request $request)
    {
        $validated = $request->validate([
            '*.employee_id' => 'required',
            '*.sal_setup_monthly_for_month' => 'required|integer|between:1,12',
            '*.sal_setup_monthly_for_year' => 'required|integer|min:1900|max:9999',
            '*.sal_setup_monthly_basic' => 'required|numeric|min:0',
            '*.sal_setup_monthly_medical' => 'required|numeric|min:0',
            '*.sal_setup_monthly_house_rent' => 'required|numeric|min:0',
            '*.sal_setup_monthly_transport_allowence' => 'required|numeric|min:0',
            '*.sal_setup_monthly_dining_allowance' => 'required|numeric|min:0',
            '*.sal_setup_monthly_attendence_bonus' => 'required|numeric|min:0',
            '*.sal_setup_monthly_other_pay' => 'required|numeric|min:0',
            '*.sal_setup_monthly_absent_deduction' => 'required|numeric|min:0',
            '*.sal_setup_monthly_advance_deduction' => 'required|numeric|min:0',
            '*.salary_pay_pf_deduction' => 'required|numeric|min:0',
            '*.salary_pay_gratuity_deduction' => 'required|numeric|min:0',
            '*.sal_setup_monthly_note' => 'nullable|string|max:256',
            '*.sal_setup_date' => 'required|date',
            '*.status' => 'required|in:0,1,2,3,9',
        ]);

        foreach ($validated as $data) {
            $existing = null;
            if ($data['sal_setup_monthly_for_month'] && $data['sal_setup_monthly_for_year']) {
                $existing = SalarySetupMonthly::where('employee_id', $data['employee_id'])
                    ->where('sal_setup_monthly_for_month', $data['sal_setup_monthly_for_month'])
                    ->where('sal_setup_monthly_for_year', $data['sal_setup_monthly_for_year'])
                    ->where('status', '!=', 9)
                    ->first();
            }

            if ($existing) {
                if ($existing->sal_setup_monthly_id == $data['sal_setup_monthly_id']) {
                    $existing->update(array_merge($data, ['updated_by' => Auth::id()]));
                }
                continue;
            }

            SalarySetupMonthly::create(array_merge($data, [
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]));
        }

        return redirect()->back()->with('success', 'Monthly salary setups saved successfully.');
    }

    public function paidStatusMonthlySalary($id, Request $request)
    {

        $salary = SalarySetupMonthly::findOrFail($id);

        $validated = $request->validate([
            'status' => 'required|in:0,1,2,3,9',
        ]);

        if ($request->status == 3) {
            return response()->json($request->all());
            $payment = SalaryPayMonthly::create([
                'employee_id' => $request->employee_id,
                'sal_setup_monthly_id' => $request->id,
                'salary_pay_for_month' => $request->salary_pay_for_month,
                'salary_pay_for_year' => $request->salary_pay_for_year,
                'salary_pay_date' => $request->date,
                'salary_pay_amount' => $request->salary_pay_amount,
                'created_by' => Auth::id(),
                'updated_by' =>  Auth::id(),
            ]);

            // Main purchase debit entry
            AcTransaction::create([
                'transaction_reference' => 'salary_payment',
                'transaction_reference_id' => $payment->id,
                'transaction_for' => 'employee',
                'transaction_for_id' => $request->employee_id,
                'transaction_date' => $request->date,
                'head_id' => AcHead::where('name', 'Salary-Expense')->value('id'),
                'transaction_amount_dr' => $request->salary_pay_amount,
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);

            // Main purchase debit entry
            AcTransaction::create([
                'transaction_reference' => 'salary_payment',
                'transaction_reference_id' => $payment->id,
                'transaction_for' => 'employee',
                'transaction_for_id' => $request->employee_id,
                'transaction_date' => $request->date,
                'head_id' => AcHead::where('name', 'Cash')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' =>  $request->salary_pay_amount,
                'note_id' => null,
            ]);
        }

        $salary->update([
            'status' => $validated['status'],
            'updated_by' => Auth::id(),
        ]);

        return redirect()->back()->with('success', 'Monthly salary status updated successfully with ID: ' . $id);
    }



    public function showPaid($id)
    {
        // Get salary setup info
        $salary = SalarySetupMonthly::findOrFail($id);

        // Get employee info
        $employee = Party::find($salary->employee_id);

        // Get any advance deductions
        $advancePay = AdvanceMonthList::where('employee_id', $salary->employee_id)
            ->where('month', $salary->sal_setup_monthly_for_month)
            ->where('year', $salary->sal_setup_monthly_for_year)
            ->sum('amount');

        //AdvanceMonthList::where('employee_id', $employee->id)
        //    ->where('month', $filters['month'])
        //    ->where('year', $filters['year'])
        //    ->where('status', 1)
        //    ->sum('amount');

        return Inertia::render('Salary/MonthlySalaryPaid', [
            'salary' => $salary,
            'employee' => $employee,
            'advancePay' => $advancePay,
            'netSalary' => $salary->sal_setup_monthly_basic
                + $salary->sal_setup_monthly_medical
                + $salary->sal_setup_monthly_house_rent
                + $salary->sal_setup_monthly_transport_allowence
                + $salary->sal_setup_monthly_dining_allowance
                + $salary->sal_setup_monthly_attendence_bonus
                + $salary->sal_setup_monthly_other_pay
                - $salary->sal_setup_monthly_absent_deduction
                - $advancePay
                - $salary->salary_pay_pf_deduction
                - $salary->salary_pay_gratuity_deduction,
        ]);
    }

    public function markPaid(Request $request, $id)
    {

        //return response()->json($request->all());

        $salary = SalarySetupMonthly::findOrFail($id);
        $salary->status = 3; // Paid
        $salary->save();


        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'salary_payment',
            'transaction_reference_id' => $id,
            'transaction_for' => 'Employee',
            'transaction_for_id' => $salary->employee_id,
            'transaction_date' => now(),
            'head_id' => AcHead::where('name', 'Salary')->value('id'),
            'transaction_amount_dr' => $request->netSalary,
            'transaction_amount_cr' => 0,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);

        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'salary_payment',
            'transaction_reference_id' =>  $id,
            'transaction_for' => 'Employee',
            'transaction_for_id' => $salary->employee_id,
            'transaction_date' => now(),
            'head_id' => AcHead::where('name', 'Cash')->value('id'),
            'transaction_amount_dr' => 0,
            'transaction_amount_cr' => $request->netSalary,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);

        AcCashBook::create([
            'branch_id' => $request->branch_id,
            'cash_reference' => 'salary_payment',
            'cash_reference_id' => $id,
            'cash_transaction_for' => 'Employee',
            'cash_transaction_for_id' => $salary->employee_id,
            'cash_transaction_date' =>  now(),
            'cash_transaction_amount_in' => 0,
            'cash_transaction_amount_out' => $request->netSalary,
            //'note_id' => $request->note_id,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
            'status' => 1,
        ]);

        return redirect()->back()->with('success', 'Salary marked as Paid!');
    }


    public function show($id)
    {
        $salary = SalarySetupMonthly::with([
            'employee', // make sure relation exists in the model
            'createdBy',
            'updatedBy'
        ])->findOrFail($id);

        // Calculate totals
        $total_earnings =
            $salary->sal_setup_monthly_basic +
            $salary->sal_setup_monthly_medical +
            $salary->sal_setup_monthly_house_rent +
            $salary->sal_setup_monthly_transport_allowence +
            $salary->sal_setup_monthly_dining_allowance +
            $salary->sal_setup_monthly_attendence_bonus +
            $salary->sal_setup_monthly_other_pay;

        $total_deductions =
            $salary->sal_setup_monthly_absent_deduction +
            $salary->sal_setup_monthly_other_deduction +
            $salary->sal_setup_monthly_advance_deduction +
            $salary->salary_pay_pf_deduction +
            $salary->salary_pay_gratuity_deduction;

        $net_salary = $total_earnings - $total_deductions;

        return Inertia::render('Salary/SalaryInvoiceView', [
            'salary' => $salary,
            'totalEarnings' => $total_earnings,
            'totalDeductions' => $total_deductions,
            'netSalary' => $net_salary,
            'loggedInUser' => Auth::user(),
            'companyName' => CompanySetup::select('company_name')->get(),
        ]);
    }
}
