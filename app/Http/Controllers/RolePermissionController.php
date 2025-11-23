<?php

namespace App\Http\Controllers;

use App\Models\SubModuleSetup;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;


use Spatie\Permission\Models\Permission;
use App\Models\TenantInfo;
use Spatie\Permission\Models\Role;

//class RolePermissionController extends Controller
//{
//    public function index()
//    {
//        $roles = Role::orderBy('name')->get();
//        $permissions = Permission::orderBy('name')->get();

//        // Prepare a map: permission_id => [role_id => true/false]
//        $rolePermissionsMap = [];

//        foreach ($permissions as $permission) {
//            $rolePermissionsMap[$permission->id] = [];
//            foreach ($roles as $role) {
//                $rolePermissionsMap[$permission->id][$role->id] = $role->hasPermissionTo($permission->name);
//            }
//        }

//        return Inertia::render('RolePermissionMatrix', [
//            'roles' => $roles,
//            'permissions' => $permissions,
//            'rolePermissionsMap' => $rolePermissionsMap,
//            'flash' => [
//                'success' => session('success'),
//                'error' => session('error'),
//            ],
//        ]);
//    }

//    public function update(Request $request)
//    {
//        // Validate inputs: role_id, permission_id, value (true/false)
//        $data = $request->validate([
//            'role_id' => 'required|exists:roles,id',
//            'permission_id' => 'required|exists:permissions,id',
//            'value' => 'required|boolean',
//        ]);

//        $role = Role::findOrFail($data['role_id']);
//        $permission = Permission::findOrFail($data['permission_id']);

//        if ($data['value']) {
//            $role->givePermissionTo($permission->name);
//        } else {
//            $role->revokePermissionTo($permission->name);
//        }

//        return response()->json(['message' => 'Permission updated.']);
//    }
//}


class RolePermissionController extends Controller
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


    public function index()
    {
        $isTenant = $this->useTenantConnection();

        $RoleModel = new Role();
        $PermissionModel = new Permission();

        // Set connections only if tenant exists
        if ($isTenant) {
            $RoleModel->setConnection('tenant');
            $PermissionModel->setConnection('tenant');
        }

        // Fetch roles
        $roles = $RoleModel->orderBy('name')->get();

        // Load permissions relation per role (respecting connection)
        foreach ($roles as $role) {
            if ($isTenant) {
                $role->setConnection('tenant'); // only apply in tenant mode
            }
            $role->load('permissions');
        }


        //// Fetch all permissions grouped by submodule_id
        //$permissions = $PermissionModel->orderBy('submodule_id')
        //    ->orderBy('name')
        //    ->get()
        //    ->groupBy('submodule_id');

        //// Build rolePermissionsMap as before but grouped
        //$rolePermissionsMap = [];
        //foreach ($permissions as $submoduleId => $subPermissions) {
        //    foreach ($subPermissions as $permission) {
        //        $rolePermissionsMap[$permission->id] = [];
        //        foreach ($roles as $role) {
        //            $rolePermissionsMap[$permission->id][$role->id] =
        //                $role->permissions->contains('name', $permission->name);
        //        }
        //    }
        //}

        $permissions = DB::connection($isTenant ? 'tenant' : 'mysql')
            ->table('permissions')
            ->leftJoin('sub_module_setups', 'permissions.submodule_id', '=', 'sub_module_setups.id')
            ->select('permissions.*', 'sub_module_setups.title as submodule_name')
            ->orderBy('submodule_id')
            ->orderBy('permissions.name')
            ->get()
            ->groupBy('submodule_id');

        // Fetch submodules (id -> name mapping)
        //$submodules = SubModuleSetup::pluck('name', 'id');

        // Build matrix
        $rolePermissionsMap = [];
        foreach ($permissions->flatten() as $permission) {
            $rolePermissionsMap[$permission->id] = [];
            foreach ($roles as $role) {
                $rolePermissionsMap[$permission->id][$role->id] =
                    $role->permissions->contains('name', $permission->name);
            }
        }


        return Inertia::render('AdminSetup/RolePermissionMatrix', [
            'roles' => $roles,
            'permissions' => $permissions,
            'rolePermissionsMap' => $rolePermissionsMap,
            'flash' => [
                'success' => session('success'),
                'error' => session('error'),
            ],
        ]);
    }


    public function update(Request $request)
    {
        $isTenant = $this->useTenantConnection();

        $request->validate([
            'role_id' => 'required|integer',
            'permission_id' => 'required|integer',
            'value' => 'required|boolean',
        ]);

        $connection = $isTenant ? 'tenant' : 'mysql';

        // Load role and permission from the correct DB
        $role = (new Role())->setConnection($connection)->findOrFail($request->role_id);
        $permission = (new Permission())->setConnection($connection)->findOrFail($request->permission_id);

        // Pivot table: role_has_permissions
        $pivotTable = config('permission.table_names.role_has_permissions');

        if ($request->value) {
            // Assign permission
            DB::connection($connection)->table($pivotTable)->updateOrInsert([
                'role_id' => $role->id,
                'permission_id' => $permission->id,
            ]);
        } else {
            // Revoke permission
            DB::connection($connection)->table($pivotTable)->where([
                'role_id' => $role->id,
                'permission_id' => $permission->id,
            ])->delete();
        }

        return response()->json(['message' => 'Permission updated successfully.']);
    }



    //public function bulkUpdate(Request $request)
    //{
    //    $isTenant = $this->useTenantConnection();

    //    $request->validate([
    //        'role_id' => 'required|integer',
    //        'permissions' => 'required|array',
    //        'permissions.*.id' => 'required|integer',
    //        'permissions.*.value' => 'required|boolean',
    //    ]);

    //    $connection = $isTenant ? 'tenant' : 'mysql';
    //    $pivotTable = config('permission.table_names.role_has_permissions');

    //    $roleId = $request->role_id;
    //    $permissions = $request->permissions;

    //    $assign = [];
    //    $remove = [];

    //    foreach ($permissions as $perm) {
    //        if ($perm['value']) {
    //            $assign[] = [
    //                'role_id' => $roleId,
    //                'permission_id' => $perm['id'],
    //            ];
    //        } else {
    //            $remove[] = $perm['id'];
    //        }
    //    }

    //    // Insert assigned ones (ignore duplicates)
    //    if (!empty($assign)) {
    //        DB::connection($connection)->table($pivotTable)->upsert(
    //            $assign,
    //            ['role_id', 'permission_id'],
    //            []
    //        );
    //    }

    //    // Remove revoked ones
    //    if (!empty($remove)) {
    //        DB::connection($connection)->table($pivotTable)
    //            ->where('role_id', $roleId)
    //            ->whereIn('permission_id', $remove)
    //            ->delete();
    //    }

    //    return response()->json(['message' => 'Bulk permissions updated successfully.']);
    //}


    public function bulkUpdate(Request $request)
    {
        $isTenant = $this->useTenantConnection();

        $request->validate([
            'role_id' => 'required|integer',
            'permissions' => 'required|array',
            'permissions.*.id' => 'required|integer',
            'permissions.*.value' => 'required|boolean',
        ]);

        $connection = $isTenant ? 'tenant' : 'mysql';
        $pivotTable = config('permission.table_names.role_has_permissions');

        $roleId = $request->role_id;
        $permissions = $request->permissions;

        $assign = [];
        $remove = [];

        foreach ($permissions as $perm) {
            if ($perm['value']) {
                // ✅ Prepare assignments
                $assign[] = [
                    'role_id' => $roleId,
                    'permission_id' => $perm['id'],
                ];
            } else {
                // ✅ Track which to remove
                $remove[] = $perm['id'];
            }
        }

        // ✅ Insert new permissions (ignore duplicates)
        if (!empty($assign)) {
            DB::connection($connection)
                ->table($pivotTable)
                ->insertOrIgnore($assign);
        }

        // ✅ Remove unchecked permissions
        if (!empty($remove)) {
            DB::connection($connection)->table($pivotTable)
                ->where('role_id', $roleId)
                ->whereIn('permission_id', $remove)
                ->delete();
        }

        return response()->json([
            'message' => 'Bulk permissions updated successfully.'
        ]);
    }
}
