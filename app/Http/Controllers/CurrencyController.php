<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;


use App\Models\Currency;

class CurrencyController extends Controller
{
    public function index(Request $request)
    {
        $currency = Currency::all();

        return Inertia::render('BasicSetup/Currency', [
            'currency' => $currency,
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

        Currency::create($request->only('name','value', 'status'));

        return redirect()->route('currency.index')
            ->with('success', 'Currency created successfully.');
    }

    public function update(Request $request, $id)
    {
        $currency = Currency::findOrFail($id);

        $request->validate([
            'name' => 'required|string|unique:currencies,name,' . $currency->id,
            'value' => 'required|string',
            'status' => 'required|boolean',
        ]);

        $currency->update($request->only('name', 'value', 'status'));

        return redirect()->route('currency.index')
            ->with('success', 'Currency updated successfully.');
    }

    public function destroy($id)
    {
        $currency = Currency::findOrFail($id);
        $currency->delete();

        return redirect()->route('currency.index')
            ->with('success', 'Currency deleted successfully.');
    }
}
