<?php

namespace App\Http\Controllers;

use App\Models\SubModuleSetup;
use Illuminate\Http\Request;

class SubModuleSetupController extends Controller
{
    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
            'module_id' => 'required',
        ]);

        SubModuleSetup::create($request->only('title', 'description', 'module_id'));

        return back()->with('success', 'Submodule created.');
    }

    public function update(Request $request, $id)
    {
        $submodule = SubModuleSetup::findOrFail($id);

        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
        ]);

        $submodule->update($request->only('title', 'description'));

        return back()->with('success', 'Submodule updated.');
    }

    public function destroy($id)
    {
        $submodule = SubModuleSetup::findOrFail($id);
        $submodule->delete();

        return back()->with('success', 'Submodule deleted.');
    }
}
