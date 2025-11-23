<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;


use Spatie\Permission\Models\Permission;
use App\Models\TenantInfo;


class PermissionController extends Controller
{
    protected function useTenantConnection(): bool
    {
        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();

        if ($tenantInfo) {
            config(['database.connections.tenant.database' => $tenantInfo->database]);
            DB::purge('tenant');
            DB::reconnect('tenant');
            return true;
        }

        return false;
    }

    public function index(Request $request)
    {
        $isTenant = $this->useTenantConnection();

        $PermissionModel = new Permission();
        if ($isTenant) {
            $PermissionModel->setConnection('tenant');
        }

        $permissions = $PermissionModel->orderBy('name')->get();

        $permissionToEdit = null;
        if ($request->has('edit')) {
            $permissionToEdit = $PermissionModel->find($request->query('edit'));
        }

        return Inertia::render('AdminSetup/Permission', [
            'permissions' => $permissions,
            'permissionToEdit' => $permissionToEdit,
            'flash' => [
                'success' => session('success'),
            ],
        ]);
    }

    public function store(Request $request, $submoduleId)
    {
        $request->validate([
            'name' => 'required|string|unique:permissions,name',
        ]);

        // Step 1: Find tenant DB info
        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();

        if (!$tenantInfo) {
            // No tenant — use central DB
            Permission::create([
                'name' => $request->name,
                'guard_name' => 'web',
                'submodule_id' => $submoduleId,
            ]);

            return redirect()->back()->with('success', 'Permission created.');
        }

        // Step 2: Switch to tenant DB
        config(['database.connections.tenant.database' => $tenantInfo->database]);
        DB::purge('tenant');
        DB::reconnect('tenant');

        // Step 3: Create permission in tenant DB
        $permission = (new Permission())->setConnection('tenant');
        $permission->name = $request->name;
        $permission->guard_name = 'web';
        $permission->submodule_id = $submoduleId;
        $permission->save();

        return redirect()->back()->with('success', 'Permission created in tenant DB.');
    }

    // Redirect to edit form
    public function edit($id)
    {
        return redirect()->route('permissions.index', ['edit' => $id]);
    }

    // Update a permission
    public function update(Request $request, $id)
    {
        $isTenant = $this->useTenantConnection();

        $PermissionModel = new Permission();
        if ($isTenant) {
            $PermissionModel->setConnection('tenant');
        }

        $permission = (clone $PermissionModel)->findOrFail($id);

        $duplicate = (clone $PermissionModel)
            ->where('name', $request->name)
            ->where('id', '!=', $id)
            ->exists();

        if ($duplicate) {
            return back()->withErrors(['name' => 'Permission name already taken.'])->withInput();
        }

        $permission->name = $request->name;
        $permission->save();

        return redirect()->route('permissions.index')
            ->with('success', 'Permission updated successfully.');
    }

    // Delete a permission
    public function destroy($id)
    {
        $isTenant = $this->useTenantConnection();

        $PermissionModel = new Permission();
        if ($isTenant) {
            $PermissionModel->setConnection('tenant');
        }

        $permission = (clone $PermissionModel)->findOrFail($id);
        $permission->delete();

        return redirect()->route('permissions.index')
            ->with('success', 'Permission deleted successfully.');
    }
}
