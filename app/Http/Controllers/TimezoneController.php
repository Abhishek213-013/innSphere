<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;


use App\Models\Timezone;


class TimezoneController extends Controller
{

    public function index(Request $request)
    {
        $timezones = Timezone::all();

        return Inertia::render('BasicSetup/Timezone', [
            'timezones' => $timezones,
            'flash' => [
                'success' => session('success'),
                'error' => session('error'),
            ],
        ]);
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|string|unique:timezones,name',
            'value' => 'required|string',
            'status' => 'required|boolean',
        ]);

        Timezone::create($request->only('name', 'value', 'status'));

        return redirect()->route('timezones.index')
            ->with('success', 'Timezone created successfully.');
    }

    public function update(Request $request, $id)
    {
        $timezone = Timezone::findOrFail($id);

        $request->validate([
            'name' => 'required|string|unique:timezones,name,' . $timezone->id,
            'value' => 'required|string',
            'status' => 'required|boolean',
        ]);

        $timezone->update($request->only('name', 'value', 'status'));

        return redirect()->route('timezones.index')
            ->with('success', 'Timezone updated successfully.');
    }

    public function destroy($id)
    {
        $timezone = Timezone::findOrFail($id);
        $timezone->delete();

        return redirect()->route('timezones.index')
            ->with('success', 'Timezone deleted successfully.');
    }
    
}
