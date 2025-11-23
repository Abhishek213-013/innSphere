<?php

namespace App\Http\Controllers;

use App\Models\EmployeDailyAttendance;
use App\Models\Party;
use App\Models\AttendanceType;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class EmployeDailyAttendanceController extends Controller
{
    public function index(Request $request)
    {
        $defaultDate = date('Y-m-d'); // Default to today: 2025-08-06

        $query = EmployeDailyAttendance::with([
            'party' => fn($q) => $q->select('id', 'party_name')->where('party_type_id', function ($subQuery) {
                $subQuery->select('id')
                    ->from('party_types')
                    ->whereRaw('LOWER(party_type_title) = ?', ['employe']);
            }),
        ]);

  
        if ($request->has('emp_att_date') && $request->emp_att_date) {
            $query->whereDate('emp_att_date', $request->emp_att_date);
        } else {
            $query->whereDate('emp_att_date', $defaultDate); 
        }

        $attendances = $query->orderBy('id', 'desc')->get();
        $parties = Party::where('status', 1)
            ->whereHas('partyType', function ($q) {
                $q->whereRaw('LOWER(party_type_title) = ?', ['employe']);
            })
            ->orderBy('party_name')
            ->get(['id', 'party_name']);
        $attendanceTypes = AttendanceType::where('status', 1)->orderBy('attendence_type')->get(['id', 'attendence_type']);
        $users = User::orderBy('name')->get(['id', 'name']);

        return Inertia::render('Attendance/EmployeDailyAttendance', [
            'attendances' => $attendances,
            'parties' => $parties,
            'attendanceTypes' => $attendanceTypes,
            'users' => $users,
            'filters' => $request->only(['search', 'party_id', 'attendence_type_id', 'status', 'emp_att_date']) + ['emp_att_date' => $defaultDate],
        ]);
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

        $validated = $request->validate([
            'party_id' => 'required',
            'emp_att_date' => 'required|date',
            'attendence_type_id' => 'required',
            'status' => 'required|integer|in:0,1,2,9',
        ]);

        $validated['created_by'] = Auth::id();
        $attendance = EmployeDailyAttendance::create($validated);

        return redirect()->back()->with('success', 'Attendance record created successfully.')
            ->with([
                'attendances' => EmployeDailyAttendance::where('party_id', $validated['party_id'])
                    ->whereDate('emp_att_date', $validated['emp_att_date'])
                    ->with(['party', 'attendanceType', 'createdBy', 'updatedBy'])->get(),
            ]);
    }

    public function update(Request $request, $id)
    {
        $attendance = EmployeDailyAttendance::findOrFail($id);

        $validated = $request->validate([
            'party_id' => 'required',
            'emp_att_date' => 'required|date',
            'attendence_type_id' => 'required',
            'status' => 'required|integer|in:0,1,2,9',
        ]);

        $validated['updated_by'] = Auth::id();
        $attendance->update($validated);

        return redirect()->back()->with('success', 'Attendance record updated successfully.')
            ->with([
                'attendances' => EmployeDailyAttendance::where('party_id', $validated['party_id'])
                    ->whereDate('emp_att_date', $validated['emp_att_date'])
                    ->with(['party', 'attendanceType', 'createdBy', 'updatedBy'])->get(),
            ]);
    }

    public function destroy($id)
    {
        $attendance = EmployeDailyAttendance::findOrFail($id);
        $attendance->update(['status' => 9]); // Soft delete by setting status to 9

        return redirect()->back()->with('success', 'Attendance record deleted successfully.');
    }
}
