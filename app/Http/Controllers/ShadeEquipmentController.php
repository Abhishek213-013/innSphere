<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use App\Models\ShadeEquipment;
use Illuminate\Support\Facades\Auth;

class ShadeEquipmentController extends Controller
{
    public function index(Request $request)
    {
        //$equipments = ShadeEquipment::where('status', '!=', 9)->latest()->get();

        $query = ShadeEquipment::query();

        // Apply filters
        if ($request->has('shade_equipment_number') && $request->shade_equipment_number) {
            $query->whereRaw('LOWER(shade_equipment_number) LIKE ?', ['%' . strtolower($request->shade_equipment_number) . '%']);
        }

        if ($request->has('shade_equipment_name') && $request->shade_equipment_name) {
            $query->whereRaw('LOWER(shade_equipment_name) LIKE ?', ['%' . strtolower($request->shade_equipment_name) . '%']);
        }

        if ($request->has('status') && !is_null($request->status)) {
            $query->where('status', $request->status);
        }

        $shadeEquipments = $query->get();

        return Inertia::render('Shade/ShadeEquipment', [
            'shadeEquipments' => $shadeEquipments,
        ]);
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

        $data = $request->validate([
            'shade_equipment_number' => 'required|string|max:255',
            'shade_equipment_name' => 'required|string|max:255',
            'shade_equipment_add_date' => 'nullable|date',
            'shade_equipment_warenty' => 'nullable|in:0,1',
            'shade_equipment_gauranty' => 'nullable|in:0,1',
            'shade_equipment_expirity_date' => 'nullable|date',
            'status' => 'nullable|in:0,1',
        ]);

        $data['created_by'] = Auth::id();
        $data['updated_by'] = Auth::id();

        ShadeEquipment::create($data);

        return back()->with('success', 'Shade Equipment created successfully.');
    }

    public function update(Request $request, $id)
    {
        $equipment = ShadeEquipment::findOrFail($id);
        $data = $request->validate([
            'shade_equipment_number' => 'required|string|max:255',
            'shade_equipment_name' => 'required|string|max:255',
            'shade_equipment_add_date' => 'nullable|date',
            'shade_equipment_warenty' => 'nullable|in:0,1',
            'shade_equipment_gauranty' => 'nullable|in:0,1',
            'shade_equipment_expirity_date' => 'nullable|date',
            'status' => 'nullable|in:0,1',
        ]);

        $data['updated_by'] = Auth::id();

        $equipment->update($data);

        return back()->with('success', 'Shade Equipment updated successfully.');
    }

    public function destroy($id)
    {
        $equipment = ShadeEquipment::findOrFail($id);
        $equipment->delete();

        return back()->with('success', 'Shade Equipment deleted successfully.');
    }
}
