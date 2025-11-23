<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;

class TenantPermissionMiddleware
{
    public function handle($request, Closure $next, $permissions)
    {
        // If we are in tenant mode
        if (session('connection') === 'tenant') {
            // Switch tenant DB
            config(['database.connections.tenant.database' => session('database')]);
            DB::purge('tenant');
            DB::reconnect('tenant');

            // Force Spatie models to use tenant connection
            app(Role::class)->setConnection('tenant');
            app(Permission::class)->setConnection('tenant');

            $user = Auth::user();

            if ($user) {
                $user->setConnection('tenant'); // switch user model to tenant db
            }

            // Multiple permissions can be passed with "|" separator
            $permissionArray = explode('|', $permissions);

            // Ensure permission exists in tenant DB
            $existingPermissions = Permission::on('tenant')
                ->whereIn('name', $permissionArray)
                ->pluck('name')
                ->toArray();

            if (empty($existingPermissions)) {
                return response()->json([
                    'message' => "No such permission(s) found in tenant: {$permissions}",
                ], 404);
            }

            // ✅ Let Spatie check permissions now
            foreach ($existingPermissions as $perm) {
                if ($user && $user->hasPermissionTo($perm, 'web')) {
                    return $next($request);
                }
            }

            return response()->json([
                'message' => "Forbidden. User lacks required tenant permission(s): {$permissions}",
            ], 403);
        }

        // If main DB
        $user = Auth::user();
        $permissionArray = explode('|', $permissions);

        $existingPermissions = Permission::whereIn('name', $permissionArray)
            ->pluck('name')
            ->toArray();

        if (empty($existingPermissions)) {
            return response()->json([
                'message' => "No such permission(s) found in main DB: {$permissions}",
            ], 404);
        }

        foreach ($existingPermissions as $perm) {
            if ($user && $user->hasPermissionTo($perm, 'web')) {
                return $next($request);
            }
        }

        return response()->json([
            'message' => "Forbidden. User lacks required permission(s): {$permissions}",
        ], 403);
    }
}
