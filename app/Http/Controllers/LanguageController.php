<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;


use App\Models\Language;

class LanguageController extends Controller
{
    public function index(Request $request)
    {
        $language = Language::all();

        return Inertia::render('BasicSetup/Language', [
            'languages' => $language,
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
            'status' => 'required|boolean',
        ]);

        Language::create($request->only('name', 'status'));

        return redirect()->route('languages.index')
            ->with('success', 'Language created successfully.');
    }

    public function update(Request $request, $id)
    {
        $language = Language::findOrFail($id);

        $request->validate([
            'name' => 'required|string|unique:languages,name,' . $language->id,
            //'value' => 'required|string',
            'status' => 'required|boolean',
        ]);

        $language->update($request->only('name', 'status'));

        return redirect()->route('languages.index')
            ->with('success', 'Language updated successfully.');
    }
    public function destroy($id)
    {
        $language = Language::findOrFail($id);
        $language->delete();

        return redirect()->route('languages.index')
            ->with('success', 'Language deleted successfully.');
    }
}
