<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;


use App\Models\PartyType;

class PartyTypeController extends Controller
{
    public function index()
    {
        return Inertia::render('Party/PartyTypeSetup', [
            'partyTypes' => PartyType::latest()->get()
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'party_type_title' => 'required|string|max:255',
            'status' => 'boolean',
        ]);

        PartyType::create([
            ...$validated,
            'created_by_id' => Auth::id(),
        ]);

        return redirect()->back()->with('success', 'Party type created.');
    }

    public function update(Request $request, PartyType $partyType)
    {
        $validated = $request->validate([
            'party_type_title' => 'required|string|max:255',
            'status' => 'boolean',
        ]);

        $partyType->update([
            ...$validated,
            'updated_by_id' => Auth::id(),
        ]);

        return redirect()->back()->with('success', 'Party type updated.');
    }

    public function destroy(PartyType $partyType)
    {
        $partyType->delete();

        return redirect()->back()->with('success', 'Party type deleted.');
    }
}
