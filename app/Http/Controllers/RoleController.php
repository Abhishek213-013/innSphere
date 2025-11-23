<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;

use Spatie\Permission\Models\Role;
use Spatie\Permission\Models\Permission;
use App\Models\TenantInfo;


class RoleController extends Controller
{

    public function index(Request $request)
    {

        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();

        if (!$tenantInfo) {
            return Inertia::render('AdminSetup/Role', [
                'roles' => Role::select('id', 'name')->get(),
                'roleToEdit' => $request->role_id ? Role::find($request->role_id) : null,
            ]);
        }

        // Dynamically switch to tenant DB
        config(['database.connections.tenant.database' => $tenantInfo->database]);
        DB::purge('tenant');
        DB::reconnect('tenant');

        // Now safely query Role model on tenant DB
        $roles = (new \Spatie\Permission\Models\Role)->setConnection('tenant')->select('id', 'name')->get();

        return Inertia::render('AdminSetup/Role', [
            'roles' => $roles,
            'roleToEdit' => $request->role_id
                ? (new \Spatie\Permission\Models\Role)->setConnection('tenant')->find($request->role_id)
                : null,
        ]);
    }


    public function store(Request $request)
    {
        // Step 1: Get tenant DB info
        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();

        if (!$tenantInfo) {
            $request->validate(['name' => 'required|unique:roles,name']);
            Role::create(['name' => $request->name]);
            return redirect()->back()->with('success', 'Role created.');
        }

        // Step 2: Switch to tenant DB
        config(['database.connections.tenant.database' => $tenantInfo->database]);
        DB::purge('tenant');
        DB::reconnect('tenant');

        // Step 3: Validate role name (in tenant DB's `roles` table)
        $request->validate([
            'name' => 'required|unique:roles,name',
        ]);

        //// Step 4: Create Role in tenant DB
        $role = (new Role())->setConnection('tenant');
        $role->name = $request->name;
        $role->save();

        return redirect()->back()->with('success', 'Role created successfully.');
    }


    public function update(Request $request, $id)
    {
        // Step 1: Check if user has a tenant
        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();

        if (!$tenantInfo) {
            // No tenant: default DB logic
            $role = Role::findOrFail($id);

            $request->validate([
                'name' => 'required|unique:roles,name,' . $role->id,
            ]);

            $role->update(['name' => $request->name]);

            return redirect()->back()->with('success', 'Role updated (central DB).');
        }

        // Step 2: Use tenant DB
        config(['database.connections.tenant.database' => $tenantInfo->database]);
        DB::purge('tenant');
        DB::reconnect('tenant');

        // Step 3: Get role from tenant DB
        $role = (new Role())->setConnection('tenant')->findOrFail($id);

        // Step 4: Validate uniqueness within tenant DB
        $exists = (new Role())
            ->setConnection('tenant')
            ->where('name', $request->name)
            ->where('id', '!=', $role->id)
            ->exists();

        if ($exists) {
            return back()->withErrors(['name' => 'This role name already exists in tenant.'])->withInput();
        }

        // Step 5: Update
        $role->name = $request->name;
        $role->save();

        return redirect()->back()->with('success', 'Role updated successfully (tenant DB).');
    }


    public function destroy($id)
    {
        // Step 1: Check if the current user has a tenant
        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();

        if (!$tenantInfo) {
            // Central DB (default)
            $role = Role::findOrFail($id);
            $role->delete();

            return redirect()->back()->with('success', 'Role deleted (central DB).');
        }

        // Step 2: Switch to tenant DB
        config(['database.connections.tenant.database' => $tenantInfo->database]);
        DB::purge('tenant');
        DB::reconnect('tenant');

        // Step 3: Fetch and delete from tenant DB
        $role = (new Role())->setConnection('tenant')->findOrFail($id);
        $role->delete();

        return redirect()->back()->with('success', 'Role deleted successfully (tenant DB).');
    }

    public function getAllRole()
    {
        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();

        if (!$tenantInfo) {

            return response()->json([
                'success' => true,
                'roles' => Role::all()
            ]);
        }

        // Dynamically switch to tenant DB
        config(['database.connections.tenant.database' => $tenantInfo->database]);
        DB::purge('tenant');
        DB::reconnect('tenant');

        // Now safely query Role model on tenant DB
        $roles = (new \Spatie\Permission\Models\Role)->setConnection('tenant')->select('id', 'name')->get();

        return response()->json([
            'success' => true,
            'roles' => $roles
        ]);
    }
}
