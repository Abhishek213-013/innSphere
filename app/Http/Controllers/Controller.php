<?php

namespace App\Http\Controllers;

use Illuminate\Foundation\Auth\Access\AuthorizesRequests;
use Illuminate\Foundation\Validation\ValidatesRequests;
use Illuminate\Routing\Controller as BaseController;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;


abstract class Controller extends BaseController
{
    use AuthorizesRequests, ValidatesRequests;

    /**
     * Check user permission across tenant or main DB.
     *
     * @param string $permission
     * @return void
     */

    protected function checkPermission(string $permission): void
    {
        if (session('connection') === 'tenant') {
            // 🔹 Switch to tenant database
            config(['database.connections.tenant.database' => session('database')]);
            DB::purge('tenant');
            DB::reconnect('tenant');

            $user = Auth::user();

            $hasPermission = DB::connection('tenant')
                ->table('role_has_permissions')
                ->join('model_has_roles', 'model_has_roles.role_id', '=', 'role_has_permissions.role_id')
                ->join('permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
                ->where('model_has_roles.model_id', $user->getKey())
                ->where('permissions.name', $permission)
                ->exists();

            if (!$hasPermission) {
                abort(403, 'Unauthorized: Missing ' . $permission . ' permission.');
            }
        } else {
            // 🔹 Use Spatie directly for main DB
            if (!Auth::user()?->can($permission)) {
                abort(403, 'Unauthorized: Missing ' . $permission . ' permission.');
            }
        }
    }
}
