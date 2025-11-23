<?php

namespace App\Http\Controllers;

use App\Models\UpcommingPayment;
use App\Models\Party;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;

class UpcommingPaymentController extends Controller
{
    public function index(Request $request)
    {
        $query = UpcommingPayment::with(['party', 'creator'])
            ->where('status', '!=', 9);

        // Apply filters
        if ($request->filled('party_id')) {
            $query->where('party_id', $request->party_id);
        }

        if ($request->filled('from_date') && $request->filled('to_date')) {
            $query->whereBetween('reminder_date', [
                $request->from_date . ' 00:00:00',
                $request->to_date . ' 23:59:59'
            ]);
        }

        $payments = $query->orderByDesc('id')->get();

        $parties = Party::select('id', 'party_name')->orderBy('party_name')->get();

        return Inertia::render('UpcommingPayment/UpcommingPayment', [
            'upcommingPayments' => $payments,
            'parties' => $parties,
            'filters' => $request->only(['party_id', 'from_date', 'to_date']),
        ]);
    }

    // 🔹 Store new payment
    public function store(Request $request)
    {
        $validated = $request->validate([
            'party_id' => 'required',
            'reminder_date' => 'required|date',
            'amount' => 'required|numeric',
            'status' => 'nullable|integer',
        ]);

        $validated['created_by'] = Auth::id();

        UpcommingPayment::create($validated);

        return redirect()->back()->with('success', 'Upcoming payment created successfully');
    }

    // 🔹 Update payment
    public function update(Request $request, $id)
    {
        $payment = UpcommingPayment::findOrFail($id);

        $validated = $request->validate([
            'party_id' => 'nullable',
            'reminder_date' => 'required|date',
            'amount' => 'required|numeric',
            'status' => 'nullable|integer',
        ]);

        $validated['updated_by'] = Auth::id();

        $payment->update($validated);

        return redirect()->back()->with('success', 'Upcoming payment updated successfully');
    }

    // 🔹 Soft delete
    public function destroy($id)
    {
        $payment = UpcommingPayment::findOrFail($id);

        $payment->update([
            'status' => 9,
            'updated_by' => Auth::id(),
        ]);

        return redirect()->back()->with('success', 'Upcoming payment deleted successfully');
    }

    
}
