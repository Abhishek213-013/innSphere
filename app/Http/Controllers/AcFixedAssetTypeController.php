<?php

namespace App\Http\Controllers;

use App\Models\AcFixedAssetType;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class AcFixedAssetTypeController extends Controller
{
    public function index()
    {
        $fixedAssetTypes = AcFixedAssetType::where('status', '!=', 9)->get();
        return Inertia::render('Account/AcFixedAssetType', [
            'fixedAssetTypes' => $fixedAssetTypes,
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'fixed_asset_type_title' => 'required|string|max:127',
            'status' => 'integer|in:0,1,9',
        ]);

        $fixedAssetType = AcFixedAssetType::create([
            'fixed_asset_type_title' => $validated['fixed_asset_type_title'],
            'status' => $validated['status'] ?? 1,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);

        return redirect()->back()->with('success', 'Fixed Asset Type created successfully.');
    }

    public function show($id)
    {
        $fixedAssetType = AcFixedAssetType::where('status', '!=', 9)->findOrFail($id);
        return Inertia::render('FixedAssetTypes/Show', [
            'fixedAssetType' => $fixedAssetType,
        ]);
    }

    public function update(Request $request, $id)
    {
        $fixedAssetType = AcFixedAssetType::where('status', '!=', 9)->findOrFail($id);

        $validated = $request->validate([
            'fixed_asset_type_title' => 'string|max:127',
            'status' => 'integer|in:0,1,9',
        ]);

        $fixedAssetType->update([
            'fixed_asset_type_title' => $validated['fixed_asset_type_title'] ?? $fixedAssetType->fixed_asset_type_title,
            'status' => $validated['status'] ?? $fixedAssetType->status,
            'updated_by' => Auth::id(),
        ]);

        return redirect()->back()->with('success', 'Fixed Asset Type updated successfully.');
    }

    public function destroy($id)
    {
        $fixedAssetType = AcFixedAssetType::where('status', '!=', 9)->findOrFail($id);
        $fixedAssetType->update([
            'status' => 9,
            'updated_by' => Auth::id(),
        ]);

        return redirect()->route('fixed-asset-types.index')->with('success', 'Fixed Asset Type deleted successfully.');
    }
}
