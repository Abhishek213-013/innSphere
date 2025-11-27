<?php

namespace App\Jobs;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Queue\SerializesModels;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;
use App\Models\TenantInfo;
use App\Models\SubscriptionRequest;
use App\Models\User;
use App\Models\CompanySetup;
use App\Models\Branch;
use Spatie\Permission\Models\Role;
use Spatie\Permission\Models\Permission;

class SetupTenantDatabase implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable, SerializesModels;

    public $tries = 3;
    public $timeout = 600; // Increased to 10 minutes for seeding
    public $backoff = [60, 120, 300];

    protected $tenant;
    protected $subscription;
    protected $data;

    public function __construct(TenantInfo $tenant, SubscriptionRequest $subscription, array $data)
    {
        $this->tenant = $tenant;
        $this->subscription = $subscription;
        $this->data = $data;
    }

    public function handle()
    {
        try {
            set_time_limit(600); // Increased to 10 minutes

            Log::info("Starting tenant setup for: " . $this->tenant->domain);

            // Step 1: Create database
            DB::statement("CREATE DATABASE IF NOT EXISTS `{$this->tenant->database}`");
            Log::info("Database created: " . $this->tenant->database);

            // Step 2: Configure tenant connection
            config(['database.connections.tenant.database' => $this->tenant->database]);
            DB::purge('tenant');
            DB::reconnect('tenant');

            // Step 3: Run migrations with optimized settings
            $this->runMigrations();

            // Step 4: Run seeds with fallback mechanism
            $this->runSeeds();

            // Step 5: Create tenant-specific data
            $this->createTenantData();

            // Step 6: Update subscription status
            $this->subscription->update(['status' => 1]);

            Log::info("Tenant setup completed successfully for: " . $this->tenant->domain);

        } catch (\Exception $e) {
            Log::error('Tenant setup failed for ' . $this->tenant->domain . ': ' . $e->getMessage());
            
            $this->subscription->update(['status' => 9]);
            $this->cleanupFailedTenant();
            
            throw $e;
        }
    }

    protected function runMigrations()
    {
        Log::info("Running migrations for tenant: " . $this->tenant->domain);
        
        DB::connection('tenant')->statement('SET FOREIGN_KEY_CHECKS=0');
        DB::connection('tenant')->statement('SET UNIQUE_CHECKS=0');
        
        try {
            Artisan::call('migrate', [
                '--database' => 'tenant',
                '--force' => true,
            ]);
            
            Log::info("Migrations completed for tenant: " . $this->tenant->domain);
            
        } catch (\Exception $e) {
            Log::error("Migration failed: " . $e->getMessage());
            throw $e; // Re-throw to trigger job failure
        } finally {
            DB::connection('tenant')->statement('SET FOREIGN_KEY_CHECKS=1');
            DB::connection('tenant')->statement('SET UNIQUE_CHECKS=1');
        }
    }

    protected function runSeeds()
    {
        Log::info("Running seeds for tenant: " . $this->tenant->domain);
        
        try {
            // First try: Use DatabaseSeeder (calls all seeders)
            Artisan::call('db:seed', [
                '--database' => 'tenant',
                '--force' => true,
            ]);
            
            Log::info("All seeders completed via DatabaseSeeder for tenant: " . $this->tenant->domain);
            
        } catch (\Exception $e) {
            Log::warning("DatabaseSeeder failed, trying individual seeders: " . $e->getMessage());
            
            // Fallback: Run seeders individually
            $this->runIndividualSeeders();
        }
    }

    protected function runIndividualSeeders()
    {
        Log::info("Running seeders individually for tenant: " . $this->tenant->domain);
        
        $seeders = [
            // Phase 1: Basic Configuration
            'Database\\Seeders\\TimezoneSeeder',
            'Database\\Seeders\\DateFormatSeeder',
            'Database\\Seeders\\CurrencySeeder',
            'Database\\Seeders\\LanguageSeeder',
            
            // Phase 2: Accounting Structure
            'Database\\Seeders\\AcHeadSeeder',
            
            // Phase 3: Business Data (commented out problematic ones initially)
            // 'Database\\Seeders\\PartyTypeSeeder',
            // 'Database\\Seeders\\UnitSeeder',
            // 'Database\\Seeders\\PartySeeder',
            // 'Database\\Seeders\\ProductCategorySeeder',
            // 'Database\\Seeders\\ProductSeeder',
            // 'Database\\Seeders\\ManufacturerSeeder',
            
            // Phase 4: System Data (should be after basic data)
            'Database\\Seeders\\ModuleSeeder',
            'Database\\Seeders\\PermissionSeeder',
            
            // Phase 5: Additional Data (uncomment as needed)
            // 'Database\\Seeders\\BranchSeeder',
            // 'Database\\Seeders\\ShadeSeeder',
            // 'Database\\Seeders\\BatchSeeder',
            // 'Database\\Seeders\\DesignationSeeder',
            // 'Database\\Seeders\\AttendanceTypeSeeder',
            
            // Phase 6: Location Data (uncomment when ready)
            // 'Database\\Seeders\\DivisionSeeder',
            // 'Database\\Seeders\\DistrictSeeder',
            // 'Database\\Seeders\\UpazilaSeeder',
            // 'Database\\Seeders\\UnionSeeder',
            
            // Phase 7: Banking Data (uncomment when ready)
            // 'Database\\Seeders\\AcBankSeeder',
            // 'Database\\Seeders\\AcBankAccountSeeder',
        ];

        $successfulSeeders = [];
        $failedSeeders = [];

        foreach ($seeders as $seederClass) {
            try {
                Log::info("Running seeder: " . $seederClass);
                
                Artisan::call('db:seed', [
                    '--database' => 'tenant',
                    '--force' => true,
                    '--class' => $seederClass,
                ]);
                
                $successfulSeeders[] = $seederClass;
                Log::info("✅ Completed seeder: " . $seederClass);
                
            } catch (\Exception $e) {
                $failedSeeders[$seederClass] = $e->getMessage();
                Log::error("❌ Failed seeder {$seederClass}: " . $e->getMessage());
                // Continue with other seeders even if one fails
            }
        }

        // Log summary
        Log::info("Seeder execution summary for tenant {$this->tenant->domain}:");
        Log::info("✅ Successful: " . count($successfulSeeders) . " seeders");
        Log::info("❌ Failed: " . count($failedSeeders) . " seeders");
        
        if (!empty($failedSeeders)) {
            foreach ($failedSeeders as $seeder => $error) {
                Log::warning("Failed seeder details - {$seeder}: {$error}");
            }
        }

        // If no seeders succeeded at all, throw exception
        if (empty($successfulSeeders)) {
            throw new \Exception("All seeders failed for tenant: " . $this->tenant->domain);
        }

        // If essential seeders failed, we might want to handle it differently
        $essentialSeeders = [
            'Database\\Seeders\\ModuleSeeder',
            'Database\\Seeders\\PermissionSeeder',
        ];

        foreach ($essentialSeeders as $essentialSeeder) {
            if (in_array($essentialSeeder, array_keys($failedSeeders))) {
                Log::error("Essential seeder failed: " . $essentialSeeder);
                // You might want to throw an exception here if essential seeders fail
            }
        }
    }

    protected function createTenantData()
    {
        Log::info("Creating tenant data for: " . $this->tenant->domain);

        try {
            // Create tenant user
            $tenantUser = (new User())->setConnection('tenant');
            $tenantUser->id = $this->tenant->user_id;
            $tenantUser->name = $this->data['name'];
            $tenantUser->email = $this->data['email'];
            $tenantUser->password = Hash::make($this->data['password']);
            $tenantUser->save();

            Log::info("Tenant user created: " . $tenantUser->email);

            // Create tenant company
            $tenantCompany = (new CompanySetup())->setConnection('tenant');
            $tenantCompany->company_name = $this->data['domain'];
            $tenantCompany->owner_name = $this->data['name'];
            $tenantCompany->email = $this->data['email'];
            $tenantCompany->domain = $this->data['domain'];
            $tenantCompany->save();

            Log::info("Tenant company created: " . $tenantCompany->company_name);

            // Create tenant main branch
            $tenantBranch = (new Branch())->setConnection('tenant');
            $tenantBranch->company_id = $tenantCompany->id;
            $tenantBranch->branch_name = 'Main Branch';
            $tenantBranch->save();

            Log::info("Tenant branch created: " . $tenantBranch->branch_name);

            // Setup roles and permissions
            $this->setupRolesAndPermissions($tenantUser);

            Log::info("Tenant data creation completed for: " . $this->tenant->domain);

        } catch (\Exception $e) {
            Log::error("Failed to create tenant data: " . $e->getMessage());
            throw $e;
        }
    }

    protected function setupRolesAndPermissions($user)
    {
        Log::info("Setting up roles and permissions for tenant: " . $this->tenant->domain);

        try {
            // Create roles in tenant DB
            $adminRole = (new Role())->setConnection('tenant');
            $adminRole->name = 'Admin';
            $adminRole->guard_name = 'web';
            $adminRole->save();

            $userRole = (new Role())->setConnection('tenant');
            $userRole->name = 'User';
            $userRole->guard_name = 'web';
            $userRole->save();

            Log::info("Roles created for tenant");

            // Assign all existing permissions to Admin role
            $allPermissions = Permission::on('tenant')->pluck('id');

            if ($allPermissions->count() > 0) {
                $pivotTable = config('permission.table_names.role_has_permissions');
                $insertData = [];

                foreach ($allPermissions as $permissionId) {
                    $insertData[] = [
                        'role_id' => $adminRole->id,
                        'permission_id' => $permissionId,
                    ];
                }

                DB::connection('tenant')->table($pivotTable)->insertOrIgnore($insertData);
                Log::info("Permissions assigned to Admin role: " . $allPermissions->count() . " permissions");
            } else {
                Log::warning("No permissions found to assign to Admin role");
            }

            // Assign admin role to user
            $modelHasRolesTable = config('permission.table_names.model_has_roles');
            DB::connection('tenant')->table($modelHasRolesTable)->insertOrIgnore([
                'role_id' => $adminRole->id,
                'model_type' => get_class($user),
                'model_id' => $user->id,
            ]);

            Log::info("Admin role assigned to user: " . $user->email);

        } catch (\Exception $e) {
            Log::error("Failed to setup roles and permissions: " . $e->getMessage());
            throw $e;
        }
    }

    protected function cleanupFailedTenant()
    {
        try {
            // Drop the database if it was created
            DB::statement("DROP DATABASE IF EXISTS `{$this->tenant->database}`");
            Log::info("Cleaned up failed tenant database: " . $this->tenant->database);
            
            // Delete tenant info record
            $this->tenant->delete();
            
        } catch (\Exception $e) {
            Log::error('Failed to cleanup tenant: ' . $e->getMessage());
        }
    }

    public function failed(\Exception $exception)
    {
        Log::error('SetupTenantDatabase job failed completely for: ' . $this->tenant->domain, [
            'error' => $exception->getMessage(),
            'trace' => $exception->getTraceAsString()
        ]);

        $this->subscription->update(['status' => 9]);
        $this->cleanupFailedTenant();
    }
}