<?php
namespace App\Http\Controllers;

use App\Models\ModuleSetup;
use Illuminate\Http\Request;
use Inertia\Inertia;

class ModuleSetupController extends Controller
{
    public function index()
    {
        $modules = ModuleSetup::with('submodules.permissions')->get();
        return Inertia::render('AdminSetup/ModuleSetup', ['modules' => $modules]);
    }

    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
        ]);

        ModuleSetup::create($request->only('title', 'description'));

        return back()->with('success', 'Module created.');
    }

    public function update(Request $request, $id)
    {
        $module = ModuleSetup::findOrFail($id);

        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'nullable|string',
        ]);

        $module->update($request->only('title', 'description'));

        return back()->with('success', 'Module updated.');
    }

    public function destroy($id)
    {
        $module = ModuleSetup::findOrFail($id);
        $module->delete();

        return back()->with('success', 'Module deleted.');
    }
}
