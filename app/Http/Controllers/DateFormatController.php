<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;

use App\Models\DateFormat;


class DateFormatController extends Controller
{
    public function index(Request $request)
    {
        $dateFormat = DateFormat::all();

        return Inertia::render('BasicSetup/DateFormat', [
            'dateFormats' => $dateFormat,
            'flash' => [
                'success' => session('success'),
                'error' => session('error'),
            ],
        ]);
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|string',
            'value' => 'required|string',
            'status' => 'required|boolean',
        ]);

        DateFormat::create($request->only('name','value', 'status'));

        return redirect()->route('dateformats.index')
            ->with('success', 'DateFormat created successfully.');
    }

    public function update(Request $request, $id)
    {
        $dateFormat = DateFormat::findOrFail($id);

        $request->validate([
            'name' => 'required|string|unique:date_formats,name,' . $dateFormat->id,
            'value' => 'required|string',
            'status' => 'required|boolean',
        ]);

        $dateFormat->update($request->only('name', 'value', 'status'));

        return redirect()->route('dateformats.index')
            ->with('success', 'DateFormat updated successfully.');
    }

    public function destroy($id)
    {
        $dateFormat = DateFormat::findOrFail($id);
        $dateFormat->delete();

        return redirect()->route('dateformats.index')
            ->with('success', 'DateFormat deleted successfully.');
    }
}
