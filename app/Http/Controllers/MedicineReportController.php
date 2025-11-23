<?php

namespace App\Http\Controllers;

use App\Models\Batch;
use App\Models\MedicineReport;
use App\Models\Party;
use App\Models\Product;
use App\Models\Shade;
use App\Models\User;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;


class MedicineReportController extends Controller
{

    public function index(Request $request)
    {
        $reports = MedicineReport::with([
            'batch'             => fn($q) => $q->select('id', 'batch_title'),
            'fieldOfficer'      => fn($q) => $q->select('id', 'party_name'),
            'at_six_eleven'     => fn($q) => $q->select('id', 'product_name'),
            'at_twelve_four'    => fn($q) => $q->select('id', 'product_name'),
            'at_five_ten'       => fn($q) => $q->select('id', 'product_name'),
            'with_food'         => fn($q) => $q->select('id', 'product_name'),
            'fided_by'          => fn($q) => $q->select('id', 'party_name')
        ])
            ->when($request->batch_id, fn($q) => $q->where('batch_id', $request->batch_id))
            ->when($request->from && $request->to, fn($q) =>
            $q->whereBetween('medicine_report_time', [$request->from, $request->to]))
            ->orderByDesc('medicine_report_time')
            ->get();

        $medicine = Product::whereHas('productType', function ($query) {
            $query->whereRaw('LOWER(product_category_name) = ?', ['medicine']);
        })->get();

        $batch = Batch::all();
        //$officers = User::all();

        //$officers = Party::whereHas('partyType', function ($query) {
        //    $query->whereRaw("LOWER(party_type_title) IN (?, ?)", ['employe', 'khamari']);
        //})->with(['fieldOfficer'])->get();

        $officers = Party::whereHas('partyType', function ($query) {
            $query->whereRaw("LOWER(party_type_title) IN (?, ?)", ['employe', 'khamari']);
        })
            ->with(['fieldOfficers','shade']) // ✅ now it exists
            ->get();

        return Inertia::render('DailyReport/MedicineReport', [
            'reports' => $reports,
            'medicine' => $medicine,
            'batches' => $batch,
            'officers' => $officers,
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'batch_id' => 'nullable',
            'field_officer_id' => 'required',
            'medicine_report_time' => 'required|date',
            'medicine_report_at_six_eleven_id' => 'nullable|integer',
            'medicine_report_at_six_eleven_quantity' => 'nullable|numeric',
            'medicine_report_at_twelve_four_id' => 'nullable|integer',
            'medicine_report_at_twelve_four_quantity' => 'nullable|numeric',
            'medicine_report_at_five_ten_id' => 'nullable|integer',
            'medicine_report_at_five_ten_quantity' => 'nullable|numeric',
            'medicine_report_with_food_id' => 'nullable|integer',
            'medicine_report_with_food_quantity' => 'nullable|numeric',
            'medicine_report_fided_by' => 'nullable|integer',
        ]);

        $data['created_by'] = Auth::id();
        $data['updated_by'] = Auth::id();

        MedicineReport::create($data);

        return back()->with('success', 'Medicine report created successfully.');
    }

    public function destroy($id)
    {
        $report = MedicineReport::findOrFail($id);
        $report->update(['status' => 9, 'updated_by' => Auth::id()]);

        return back()->with('success', 'Medicine report deleted.');
    }
}
