<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

use App\Models\Manufacturer;
use App\Models\Division;
use App\Models\District;
use App\Models\Upazila;

class ManufacturerController extends Controller
{
public function index(Request $request)
{
    $manufacturers = Manufacturer::where('status', '!=', 9)
        ->when($request->name, fn($q) => $q->where('manuf_name', 'like', '%' . $request->name . '%'))
        ->when($request->manuf_phone, fn($q) => $q->where('manuf_phone', 'like', '%' . $request->manuf_phone . '%'))
        ->when($request->manuf_email, fn($q) => $q->where('manuf_email', 'like', '%' . $request->manuf_email . '%'))
        ->when($request->division_id, fn($q) => $q->where('division_id', $request->division_id))
        ->when($request->district_id, fn($q) => $q->where('district_id', $request->district_id))
        ->when($request->upazila_id, fn($q) => $q->where('upazila_id', $request->upazila_id))
        ->latest()
        ->get();

    $divisions = Division::select('id', 'name')->get();
    $districts = District::select('id', 'name')->get();
    $upazilas = Upazila::select('id', 'name')->get();

    return Inertia::render('BasicSetup/Manufacturer', [
        'manufacturers' => $manufacturers,
        'divisions' => $divisions,
        'districts' => $districts,
        'upazilas' => $upazilas,
        'filters' => [
            'manuf_name' => $request->name ?? '',
            'manuf_phone' => $request->manuf_phone ?? '',
            'manuf_email' => $request->manuf_email ?? '',
            'division_id' => $request->division_id ?? null,
            'district_id' => $request->district_id ?? null,
            'upazila_id' => $request->upazila_id ?? null,
        ],
    ]);
}


    public function store(Request $request)
    {
        $request->validate([
            'manuf_name' => 'required|string|max:127',
            'manuf_address' => 'nullable|string|max:127',
            'division_id' => 'nullable',
            'district_id' => 'nullable',
            'upazila_id' => 'nullable',
            'manuf_origin' => 'nullable|string|max:127',
            'manuf_phone' => 'nullable|string|max:27',
            'manuf_email' => 'nullable|email|max:55',
            'manuf_web_address' => 'nullable|string|max:127',
            'manuf_note' => 'nullable|string|max:256',
        ]);

        Manufacturer::create([
            'manuf_name' => $request->manuf_name,
            'manuf_address' => $request->manuf_address,
            'division_id' => $request->division_id,
            'district_id' => $request->district_id,
            'upazila_id' => $request->upazila_id,
            'manuf_origin' => $request->manuf_origin,
            'manuf_phone' => $request->manuf_phone,
            'manuf_email' => $request->manuf_email,
            'manuf_web_address' => $request->manuf_web_address,
            'manuf_note' => $request->manuf_note,
            'created_by' => Auth::id(),
            'status' => 1,
        ]);

        return redirect()->back()->with('success', 'Manufacturer added successfully.');
    }

    public function update(Request $request, $id)
    {

        $request->validate([
            'manuf_name' => 'required|string|max:127',
            'manuf_address' => 'nullable|string|max:127',
            'division_id' => 'nullable',
            'district_id' => 'nullable',
            'upazila_id' => 'nullable',
            'manuf_origin' => 'nullable|string|max:127',
            'manuf_phone' => 'nullable|string|max:27',
            'manuf_email' => 'nullable|email|max:55',
            'manuf_web_address' => 'nullable|string|max:127',
            'manuf_note' => 'nullable|string|max:256',
        ]);

        $manufacturer = Manufacturer::findOrFail($id);

        $manufacturer->update([
            'manuf_name' => $request->manuf_name,
            'manuf_address' => $request->manuf_address,
            'division_id' => $request->division_id,
            'district_id' => $request->district_id,
            'upazila_id' => $request->upazila_id,
            'manuf_origin' => $request->manuf_origin,
            'manuf_phone' => $request->manuf_phone,
            'manuf_email' => $request->manuf_email,
            'manuf_web_address' => $request->manuf_web_address,
            'manuf_note' => $request->manuf_note,
            'updated_by' => Auth::id(),
        ]);


        return redirect()->back()->with('success', 'Manufacturer updated successfully.');
    }

    public function destroy($id)
    {
        $manufacturer = Manufacturer::findOrFail($id);
        $manufacturer->update(['status' => 9]);

        return redirect()->back()->with('success', 'Manufacturer deleted.');
    }
}
