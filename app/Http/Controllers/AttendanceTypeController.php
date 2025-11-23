<?php

namespace App\Http\Controllers;

use App\Models\AttendanceType;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class AttendanceTypeController extends Controller
{
    public function index(Request $request)
    {
        $query = AttendanceType::with(['createdBy', 'updatedBy']);

        if ($request->has('search') && $request->search) {
            $query->whereRaw('LOWER(attendence_type) LIKE ?', ['%' . strtolower($request->search) . '%']);
        }
        if ($request->has('status') && $request->status !== '') {
            $query->where('status', $request->status);
        }

        $attendanceTypes = $query->orderBy('id', 'desc')->get();
        $users = User::orderBy('id', 'desc')->get();

        return Inertia::render('Attendance/AttendanceType', [
            'attendanceTypes' => $attendanceTypes,
            'users' => $users,
            'filters' => $request->only(['search', 'status']),
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'attendence_type' => 'required|string|max:57',
            'status' => 'required|integer|in:0,1,2,9',
        ]);

        $validated['created_by'] = Auth::id();
        AttendanceType::create($validated);

        return redirect()->back()->with('success', 'Attendance Type created successfully.');
    }

    public function update(Request $request, $id)
    {
        $attendanceType = AttendanceType::findOrFail($id);

        $validated = $request->validate([
            'attendence_type' => 'required|string|max:57',
            'status' => 'required|integer|in:0,1,2,9',
        ]);

        $validated['updated_by'] = Auth::id();
        $attendanceType->update($validated);

        return redirect()->back()->with('success', 'Attendance Type updated successfully.');
    }

    public function destroy($id)
    {
        $attendanceType = AttendanceType::findOrFail($id);
        $attendanceType->update(['status' => 9]); // Soft delete by setting status to 9

        return redirect()->back()->with('success', 'Attendance Type deleted successfully.');
    }
}