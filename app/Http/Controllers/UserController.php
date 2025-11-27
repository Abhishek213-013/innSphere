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
use Illuminate\Support\Facades\Storage;

use App\Http\Controllers\Controller;
use App\Models\Branch;
use App\Models\CompanySetup;
use Illuminate\Auth\Events\Registered;
use Illuminate\Http\RedirectResponse;
use Illuminate\Validation\Rules;
use Inertia\Response;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Log;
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

    public function store(Request $request)
    {
        Log::info('User store request received', $request->all());

        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();
        if (!$tenantInfo) {
            return response()->json(['error' => 'Tenant not found'], 404);
        }

        // Debug: Log the incoming request data
        Log::info('Request data:', [
            'name' => $request->name,
            'email' => $request->email,
            'role' => $request->role,
            'branch_id' => $request->branch_id,
            'has_original_image' => $request->hasFile('original_image'),
            'has_cropped_image' => $request->hasFile('cropped_image'),
        ]);

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'role' => 'required|string',
            'email' => 'required|string|lowercase|email|max:255|unique:users,email',
            'password' => 'required|string|min:8',
            'branch_id' => 'required|exists:branches,id',
            'original_image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:5120',
            'cropped_image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:5120',
        ]);

        Log::info('Validation passed', $validated);

        DB::beginTransaction();

        try {
            $user = (new User)->setConnection('mysql')->create([
                'name'     => $request->name,
                'email'    => $request->email,
                'role'     => $request->role,
                'password' => Hash::make($request->password),
                'branch_id' => $request->branch_id,
            ]);

            Log::info('User created in main database', ['user_id' => $user->id]);

            // Handle image uploads
            $originalImagePath = null;
            $croppedImagePath = null;

            // Store original image if provided
            if ($request->hasFile('original_image')) {
                $originalImagePath = $request->file('original_image')->store('users/main', 'public');
                Log::info('Original image stored', ['path' => $originalImagePath]);
            }

            // Store cropped image if provided (this will be used as profile picture)
            if ($request->hasFile('cropped_image')) {
                $croppedImagePath = $request->file('cropped_image')->store('users/pictures', 'public');
                $user->photo = $croppedImagePath;
                Log::info('Cropped image stored and set as profile picture', ['path' => $croppedImagePath]);
            } elseif ($request->hasFile('original_image')) {
                // If no cropped image but original image exists, use original as profile picture
                $user->photo = $originalImagePath;
                Log::info('Original image set as profile picture', ['path' => $originalImagePath]);
            }

            $user->save();
            Log::info('User saved with photo', ['photo_path' => $user->photo]);

            event(new Registered($user));

            $tenant = new TenantInfo();
            $tenant->user_id = $user->id;
            $tenant->name = $request->name;
            $tenant->domain = $tenantInfo->domain;
            $tenant->database = $tenantInfo->database;
            $tenant->save();

            Log::info('Tenant info created', ['tenant_id' => $tenant->id]);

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
            $TenantUser->photo = $user->photo;
            $TenantUser->save();

            Log::info('User created in tenant database', ['user_id' => $TenantUser->id]);

            DB::commit();

            return response()->json([
                'success' => true,
                'user' => $TenantUser,
                'message' => 'User created successfully'
            ]);

        } catch (\Exception $e) {
            DB::rollBack();
            
            // Clean up uploaded files if transaction fails
            if (isset($originalImagePath) && Storage::disk('public')->exists($originalImagePath)) {
                Storage::disk('public')->delete($originalImagePath);
            }
            if (isset($croppedImagePath) && Storage::disk('public')->exists($croppedImagePath)) {
                Storage::disk('public')->delete($croppedImagePath);
            }

            Log::error('User creation failed: ' . $e->getMessage(), [
                'exception' => $e,
                'trace' => $e->getTraceAsString(),
                'request_data' => $request->except(['password', 'original_image', 'cropped_image'])
            ]);

            return response()->json([
                'error' => 'Failed to create user: ' . $e->getMessage()
            ], 500);
        }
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
            Log::error('Role update failed: ' . $e->getMessage(), [
                'user_id' => $id,
                'requested_role' => $request->role
            ]);
            return response()->json(['error' => 'Failed to update role'], 500);
        }
    }

    public function getAllRole()
    {
        $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();

        if (!$tenantInfo) {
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

    /**
     * Get user profile picture
     */
    public function getProfilePicture($filename)
    {
        $path = storage_path('app/public/users/pictures/' . $filename);
        
        if (!Storage::disk('public')->exists('users/pictures/' . $filename)) {
            $path = storage_path('app/public/users/main/' . $filename);
        }

        if (!file_exists($path)) {
            // Return default avatar if image not found
            $path = public_path('default-avatar.png');
            if (!file_exists($path)) {
                abort(404);
            }
        }

        return response()->file($path);
    }

    /**
     * Update user profile picture
     */
    public function updateProfilePicture(Request $request, $id)
    {
        $request->validate([
            'original_image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:5120',
            'cropped_image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:5120',
        ]);

        $user = User::findOrFail($id);

        DB::beginTransaction();

        try {
            $originalImagePath = null;
            $croppedImagePath = null;

            // Store old photo path for cleanup
            $oldPhotoPath = $user->photo;

            if ($request->hasFile('original_image')) {
                $originalImagePath = $request->file('original_image')->store('users/main', 'public');
            }

            if ($request->hasFile('cropped_image')) {
                $croppedImagePath = $request->file('cropped_image')->store('users/pictures', 'public');
                $user->photo = $croppedImagePath;
            } elseif ($request->hasFile('original_image')) {
                // If no cropped image but original image exists, use original as profile picture
                $user->photo = $originalImagePath;
            }

            $user->save();

            // Update in tenant database as well
            $tenantInfo = TenantInfo::where('user_id', $user->id)->first();
            if ($tenantInfo) {
                config(['database.connections.tenant.database' => $tenantInfo->database]);
                DB::purge('tenant');
                DB::reconnect('tenant');

                DB::connection('tenant')->table('users')
                    ->where('id', $user->id)
                    ->update(['photo' => $user->photo]);
            }

            // Delete old photo if it exists and new photo was successfully saved
            if ($oldPhotoPath && Storage::disk('public')->exists($oldPhotoPath)) {
                Storage::disk('public')->delete($oldPhotoPath);
            }

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'Profile picture updated successfully',
                'photo_url' => $user->photo ? Storage::disk('public')->url($user->photo) : null
            ]);

        } catch (\Exception $e) {
            DB::rollBack();
            
            // Clean up uploaded files if transaction fails
            if (isset($originalImagePath) && Storage::disk('public')->exists($originalImagePath)) {
                Storage::disk('public')->delete($originalImagePath);
            }
            if (isset($croppedImagePath) && Storage::disk('public')->exists($croppedImagePath)) {
                Storage::disk('public')->delete($croppedImagePath);
            }

            Log::error('Profile picture update failed: ' . $e->getMessage(), [
                'user_id' => $id,
                'exception' => $e
            ]);

            return response()->json([
                'error' => 'Failed to update profile picture: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Delete user and associated images
     */
    public function destroy($id)
    {
        $user = User::findOrFail($id);

        DB::beginTransaction();

        try {
            // Store photo path for cleanup
            $photoPath = $user->photo;

            // Get tenant info before deleting user
            $tenantInfo = TenantInfo::where('user_id', $user->id)->first();

            // Delete user from main database
            $user->delete();

            // Delete from tenant database if exists
            if ($tenantInfo) {
                config(['database.connections.tenant.database' => $tenantInfo->database]);
                DB::purge('tenant');
                DB::reconnect('tenant');

                DB::connection('tenant')->table('users')->where('id', $id)->delete();
                
                // Delete tenant info
                $tenantInfo->delete();
            }

            // Delete associated images
            if ($photoPath && Storage::disk('public')->exists($photoPath)) {
                Storage::disk('public')->delete($photoPath);
            }

            // Try to delete original image if it exists in main folder
            $fileName = basename($photoPath);
            $originalPath = 'users/main/' . $fileName;
            if (Storage::disk('public')->exists($originalPath)) {
                Storage::disk('public')->delete($originalPath);
            }

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'User deleted successfully'
            ]);

        } catch (\Exception $e) {
            DB::rollBack();
            
            Log::error('User deletion failed: ' . $e->getMessage(), [
                'user_id' => $id,
                'exception' => $e
            ]);

            return response()->json([
                'error' => 'Failed to delete user: ' . $e->getMessage()
            ], 500);
        }
    }
}