<?php

namespace App\Http\Controllers;

use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\AcTransaction;
use App\Models\Party;
use App\Models\SalaryPayAdvances;
use App\Models\AdvanceMonthList;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class SalaryPayAdvancesController extends Controller
{
    public function index(Request $request)
    {
        $filters = $request->only(['created_by', 'status']);

        $payAdvances = SalaryPayAdvances::with('employee')
            ->when($filters['created_by'] ?? null, function ($query, $created_by) {
                $query->where('created_by', $created_by);
            })
            ->where('status', '!=', 9)
            ->latest('id')
            ->get();

        $employees = Party::where('status', 1)
            ->whereHas('partyType', function ($q) {
                $q->where('party_type_title', 'employe');
            })->orderBy('party_name')->get(['id', 'party_name']);

        return Inertia::render('Salary/SalaryPayAdvance', [
            'payAdvances' => $payAdvances,
            'employees' => $employees,
            'filters' => $filters,
        ]);
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

        $request->validate([
            'employee_id' => 'required',
            'sal_pay_advance_date' => 'required|date',
            'sal_pay_advance_amount' => 'required|numeric|min:1',
            'number_of_month_payment' => 'required|integer|min:1',
            'rows' => 'required|array|min:1',
        ]);

        DB::transaction(function () use ($request) {
            $advance = SalaryPayAdvances::create([
                'employee_id' => $request->employee_id,
                'date' => $request->sal_pay_advance_date,
                'sal_pay_advance_amount' => $request->sal_pay_advance_amount,
                'sal_pay_advance_note' => $request->sal_pay_advance_note,
                'number_of_month_payment' => $request->number_of_month_payment,
                'status' => 1,
                'created_by' => Auth::id(),
            ]);

            foreach ($request->rows as $row) {
                AdvanceMonthList::create([
                    'salary_pay_advance_id' => $advance->id,
                    'employee_id' =>  $request->employee_id,
                    'month' => $row['month'],
                    'year' => $row['year'],
                    'amount' => $row['amount'],
                    'created_by' =>  Auth::id(),
                ]);
            }

            AcCashBook::create([
                'branch_id' => $request->branch_id,
                'cash_reference' => 'advance_salary',
                'cash_reference_id' => $advance->id,
                'cash_transaction_for' => 'Employee',
                'cash_transaction_for_id' => $request->employee_id,
                'cash_transaction_date' => $request->sal_pay_advance_date,
                'cash_transaction_amount_in' => 0,
                'cash_transaction_amount_out' => $request->sal_pay_advance_amount,
                //'note_id' => $request->note_id,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
                'status' => 1,
            ]);

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'advance_salary',
                'transaction_reference_id' => $advance->id,
                'transaction_for' => 'Employee',
                'transaction_for_id' => $request->employee_id,
                'transaction_date' => $request->sal_pay_advance_date,
                'head_id' => AcHead::where('name', 'Salary-Advance')->value('id'),
                'transaction_amount_dr' => $request->sal_pay_advance_amount,
                'transaction_amount_cr' => 0,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'advance_salary',
                'transaction_reference_id' => $advance->id,
                'transaction_for' => 'Employee',
                'transaction_for_id' => $request->employee_id,
                'transaction_date' => $request->sal_pay_advance_date,
                'head_id' => AcHead::where('name', 'Cash')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $request->sal_pay_advance_amount,
                'created_by' => Auth::id(),
                'updated_by' => Auth::id(),
            ]);
        });

        return back()->with('success', 'Salary advance saved successfully');
    }

    public function show($id)
    {
        // Fetch the main advance info
        $advance = SalaryPayAdvances::findOrFail($id);
        $employee = Party::where('id', $advance->employee_id)->select('id', 'party_name')->first();

        // Fetch monthly breakdowns separately
        $monthlyBreakdowns = AdvanceMonthList::where('salary_pay_advance_id', $id)
            ->orderBy('year')
            ->orderBy('month')
            ->get();

        return Inertia::render('Salary/SalaryPayAdvanceDetails', [
            'employee' => $employee,
            'advance' => $advance,
            'monthlyBreakdowns' => $monthlyBreakdowns,
        ]);
    }

    public function updateMonthly(Request $request, $id)
    {
        $request->validate([
            'rows' => 'required|array|min:1',
            'rows.*.id' => 'required|integer|exists:advance_month_lists,id',
            'rows.*.month' => 'required|integer|min:1|max:12',
            'rows.*.year' => 'required|integer',
            'rows.*.amount' => 'required|numeric|min:0',
        ]);

        $advance = SalaryPayAdvances::findOrFail($id);

        $total = collect($request->rows)->sum('amount');

        if ($total != $advance->sal_pay_advance_amount) {
            return back()->withErrors(['rows' => 'Total of monthly amounts must equal the advance amount.']);
        }

        foreach ($request->rows as $rowData) {
            $row = AdvanceMonthList::find($rowData['id']);
            if ($row) {
                $currentMonth = now()->month;
                // Only update rows where the month >= current month
                if ($rowData['month'] >= $currentMonth) {
                    $row->month = $rowData['month'];
                    $row->year = $rowData['year'];
                    $row->amount = $rowData['amount'];
                    $row->updated_by = Auth::id();
                    $row->save();
                }
            }
        }

        return back()->with('success', 'Monthly breakdown updated successfully.');
    }


    public function destroy($id)
    {
        // Find the salary advance
        $payAdvance = SalaryPayAdvances::find($id);

        if (!$payAdvance) {
            return response()->json([
                'message' => 'Salary advance not found.'
            ], 404);
        }

        // Delete related transactions
        AcTransaction::where('transaction_reference', 'advance_salary')
            ->where('transaction_reference_id', $id)
            ->delete();

        // Delete the salary advance
        $payAdvance->delete();

        return redirect()->back()->with('success', 'Salary advance and related transactions deleted successfully.');
    }
}
