<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use App\Models\User;
use App\Models\TenantInfo;
use Illuminate\Support\Facades\Hash;
use Spatie\Permission\Models\Role;
use Inertia\Inertia;


use App\Http\Controllers\Controller;
use App\Models\Branch;
use App\Models\CompanySetup;
use Illuminate\Auth\Events\Registered;
use Illuminate\Http\RedirectResponse;
use Illuminate\Validation\Rules;
use Inertia\Response;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Artisan;


class UserController extends Controller
{
    public function index()
    {
        $users = User::all();
        $branch = Branch::all();

        return Inertia::render('User/AllUser', [
            'allUsers' => $users,
            'branch' => $branch,
        ]);
    }
    //public function store(Request $request)
    //{

    //    $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();
    //    if (!$tenantInfo) {
    //        return;
    //    }
    //    $validated = $request->validate([
    //        'name' => 'required|string|max:255',
    //        'role' => 'nullable',
    //        'email' => 'required|string|lowercase|email|max:255|unique:users,email',
    //        'password' => ['required'],
    //    ]);

    //    $user = (new User)->setConnection('mysql')->create([
    //        'name'     => $request->name,
    //        'email'    => $request->email,
    //        'role'    => $request->role,
    //        'password' => Hash::make($request->password),
    //    ]);

    //    event(new Registered($user));

    //    $tenant = new TenantInfo();
    //    $tenant->user_id = $user->id;
    //    $tenant->name = $request->name;
    //    $tenant->domain = $tenantInfo->domain;
    //    $tenant->database = $tenantInfo->database;
    //    $tenant->save();


    //    config(['database.connections.tenant.database' => $tenantInfo->database]);
    //    DB::purge('tenant');
    //    DB::reconnect('tenant');

    //    $TenantUser = (new User())->setConnection('tenant');
    //    $TenantUser->id = $user->id;
    //    $TenantUser->name = $user->name;
    //    $TenantUser->email = $user->email;
    //    $TenantUser->password = $user->password;
    //    $TenantUser->role = $user->role;
    //    $TenantUser->branch_id = $request->branch_id;
    //    $TenantUser->save();

    //    return redirect()->back()
    //        ->with('success', ' created successfully.');
    //}

    public function store(Request $request)
    {
        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();
        if (!$tenantInfo) {
            return response()->json(['error' => 'Tenant not found'], 404);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'role' => 'nullable',
            'email' => 'required|string|lowercase|email|max:255|unique:users,email',
            'password' => ['required'],
        ]);

        $user = (new User)->setConnection('mysql')->create([
            'name'     => $request->name,
            'email'    => $request->email,
            'role'     => $request->role,
            'password' => Hash::make($request->password),
        ]);

        event(new Registered($user));

        $tenant = new TenantInfo();
        $tenant->user_id = $user->id;
        $tenant->name = $request->name;
        $tenant->domain = $tenantInfo->domain;
        $tenant->database = $tenantInfo->database;
        $tenant->save();

        config(['database.connections.tenant.database' => $tenantInfo->database]);
        DB::purge('tenant');
        DB::reconnect('tenant');

        $TenantUser = (new User())->setConnection('tenant');
        $TenantUser->id = $user->id;
        $TenantUser->name = $user->name;
        $TenantUser->email = $user->email;
        $TenantUser->password = $user->password;
        $TenantUser->role = $user->role;
        $TenantUser->branch_id = $request->branch_id;
        $TenantUser->save();

        // ✅ return JSON for axios
        return response()->json([
            'success' => true,
            'user' => $TenantUser
        ]);
    }


    public function updateRole(Request $request, $id)
    {
        $request->validate([
            'role' => 'required|string',
        ]);

        $user = User::findOrFail($id);
        $connection = session('connection') ?? config('database.default');

        DB::beginTransaction();
        try {
            if ($connection === 'tenant') {
                config(['database.connections.tenant.database' => session('database')]);
                DB::purge('tenant');
                DB::reconnect('tenant');

                // Remove existing roles
                DB::connection('tenant')->table('model_has_roles')
                    ->where('model_id', $user->id)
                    ->where('model_type', get_class($user))
                    ->delete();

                // Assign new role
                $roleId = DB::connection('tenant')->table('roles')
                    ->where('name', $request->role)
                    ->value('id');

                if (!$roleId) {
                    return response()->json(['error' => 'Role not found'], 404);
                }

                DB::connection('tenant')->table('model_has_roles')->insert([
                    'role_id' => $roleId,
                    'model_type' => get_class($user),
                    'model_id' => $user->id,
                ]);
            } else {
                $user->syncRoles([$request->role]);
            }

            DB::commit();
            $user->role = $request->role;
            $user->save();


            return response()->json([
                'message' => 'Role updated successfully',
                'user' => [
                    'id' => $user->id,
                    'name' => $user->name,
                    'email' => $user->email,
                    'role' => $request->role,
                ],
            ]);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['error' => 'Failed to update role'], 500);
        }
    }
    public function getAllRole()
    {
        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();

        if (!$tenantInfo) {
            //return Inertia::render('AdminSetup/Role', [
            //    'roles' => Role::select('id', 'name')->get(),
            //]);
            return response()->json(['roles' => Role::select('id', 'name')->get()], 200);
        }

        // Dynamically switch to tenant DB
        config(['database.connections.tenant.database' => $tenantInfo->database]);
        DB::purge('tenant');
        DB::reconnect('tenant');

        // Now safely query Role model on tenant DB
        $roles = (new \Spatie\Permission\Models\Role)->setConnection('tenant')->select('id', 'name')->get();
        return response()->json(['roles' => $roles], 200);
    }
}
