<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Models\CompanySetup;
use App\Models\Branch;
use App\Models\User;
use Illuminate\Auth\Events\Registered;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rules;
use Inertia\Inertia;
use Inertia\Response;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Artisan;
use Spatie\Permission\Models\Role;
use Spatie\Permission\Models\Permission;




use App\Models\SubscriptionRequest;
use App\Models\Tenant;
use App\Models\TenantInfo;

class RegisteredUserController extends Controller
{
    /**
     * Display the registration view.
     */
    public function create(): Response
    {
        return Inertia::render('Auth/Register');
    }

    /**
     * Handle an incoming registration request.
     *
     * @throws \Illuminate\Validation\ValidationException
     */


    //public function store(Request $request): RedirectResponse
    //{
    //    $request->validate([
    //        'name' => 'required|string|max:255',
    //        'email' => 'required|string|lowercase|email|max:255|unique:'.User::class,
    //        'password' => ['required', 'confirmed', Rules\Password::defaults()],
    //    ]);

    //    $user = User::create([
    //        'name' => $request->name,
    //        'email' => $request->email,
    //        'password' => Hash::make($request->password),
    //    ]);

    //    event(new Registered($user));

    //    Auth::login($user);

    //    return redirect(route('dashboard', absolute: false));
    //}

    public function store(Request $request): RedirectResponse
    {
        // Step 1: Validate input
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|string|lowercase|email|max:255|unique:users,email',
            'password' => ['required', 'confirmed', Rules\Password::defaults()],
            'domain' => 'required|string|alpha_dash|max:50|unique:subscription_requests,domain',
        ]);

        // Step 2: Optional pre-check
        $existingUser = User::where('email', $validated['email'])->first();
        if ($existingUser) {
            return back()->withErrors(['email' => 'This email is already in use.'])->withInput();
        }

        // Step 3: Create Subscription Request
        $subscription = SubscriptionRequest::create([
            'subscriber_name' => $validated['name'],
            'email' => $validated['email'],
            'password' => Hash::make($validated['password']),
            'domain' => $validated['domain'],
            'status' => 'Pending',
        ]);

        // Step 4: Create global user
        $user = User::create([
            'name'     => $subscription->subscriber_name,
            'email'    => $subscription->email,
            'password' => $subscription->password,
        ]);

        event(new Registered($user));

        // Step 5: Generate domain & DB name
        $domainSlug = Str::slug($subscription->domain);
        $databaseName = 'tenant_' . $domainSlug . '_' . Str::random(6);

        // Step 6: Save tenant info
        $tenant = new TenantInfo();
        $tenant->user_id = $user->id;
        $tenant->name = $user->name;
        $tenant->domain = $domainSlug;
        $tenant->database = strtolower($databaseName);
        $tenant->save();

        // Step 7: Mark subscription as accepted
        $subscription->status = 1;
        $subscription->save();

        // Step 8: Switch DB & run migrations
        try {
            config(['database.connections.tenant.database' => $tenant->database]);
            DB::purge('tenant');
            DB::reconnect('tenant');

            // Create DB if not exists
            DB::statement("CREATE DATABASE IF NOT EXISTS `{$tenant->database}`");

            // Run migrations and seed
            Artisan::call('migrate', [
                '--database' => 'tenant',
                '--force' => true,
            ]);
            Artisan::call('db:seed', [
                '--database' => 'tenant',
                '--force' => true,
            ]);

            // Create tenant user
            $TenantUser = (new User())->setConnection('tenant');
            $TenantUser->id = $user->id;
            $TenantUser->name = $user->name;
            $TenantUser->email = $user->email;
            $TenantUser->password = $user->password;
            $TenantUser->save();

            // Create tenant company
            $TenantCompany = (new CompanySetup())->setConnection('tenant');
            $TenantCompany->company_name = $request->domain;
            $TenantCompany->owner_name = $request->name;
            $TenantCompany->email = $request->email;
            $TenantCompany->domain = $request->domain;
            $TenantCompany->save();

            // Create tenant main branch
            $TenantBranch = (new Branch())->setConnection('tenant');
            $TenantBranch->company_id = $TenantCompany->id;
            $TenantBranch->branch_name = 'Main-branch';
            $TenantBranch->save();


            //// Step 4: Create Role in tenant DB
            $role = (new Role())->setConnection('tenant');
            $role->name = 'Admin';
            $role->save();



            $role2 = (new Role())->setConnection('tenant');
            $role2->name = 'User';
            $role2->save();


            // Step 5: Assign all existing permissions to this role
            $allPermissions = Permission::on('tenant')->pluck('id');

            $pivotTable = config('permission.table_names.role_has_permissions'); // usually 'role_has_permissions'
            $insertData = [];

            foreach ($allPermissions as $permissionId) {
                $insertData[] = [
                    'role_id' => $role->id,
                    'permission_id' => $permissionId,
                ];
            }
            // Step 4: Insert manually, ignore duplicates
            DB::connection('tenant')->table($pivotTable)->insertOrIgnore($insertData);



            $pivotTable2 = config('permission.table_names.model_has_roles');
            DB::connection('tenant')->table($pivotTable2)->insertOrIgnore([
                'role_id' => $role->id,
                'model_type' => get_class($user), // e.g., App\Models\User
                'model_id' => $user->id,
            ]);
        } catch (\Throwable $e) {
            // Cleanup on failure
            $tenant->delete();
            $user->delete();
            $subscription->status = 9;
            $subscription->save();

            //dd($allPermissions);

            return back()->withErrors([
                'tenant' => 'Tenant setup failed. Please try again.',
                'error' => $e->getMessage(), // ✅ FIXED HERE
            ])->withInput();
        }

        return redirect()->route('dashboard');
    }
}
