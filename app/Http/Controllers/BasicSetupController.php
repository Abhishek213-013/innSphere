<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\BasicSetup;

class BasicSetupController extends Controller
{
public function storeOrUpdate(Request $request)
{
    $validated = $request->validate([
        'language_id' => 'nullable',
        'timezone_id' => 'nullable',
        'dateformat_id' => 'nullable',
        'currency_id' => 'nullable',
        'theme_color_id' => 'nullable',
        'print_setup_id' => 'nullable',
        'invoice_setup_id' => 'nullable',
        'decimal_point_length'=> 'nullable|integer|min:0|max:10',
        'working_day'         => 'nullable|integer|min:0|max:7',
        'number_of_week'      => 'nullable|integer|min:0|max:54',
        'number_of_day_of_year'=> 'nullable|integer|min:0|max:366',
        'number_of_month'     => 'nullable|integer|min:0|max:12',
    ]);

    $setup = BasicSetup::first();

    if ($setup) {
        $setup->update($validated);
    } else {
        BasicSetup::create($validated);
    }

    return back()->with('success', 'Basic setup saved successfully.');
}
}
