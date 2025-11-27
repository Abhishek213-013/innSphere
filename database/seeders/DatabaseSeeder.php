<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        $this->call([
            // Phase 1: Location Data (Uncomment when needed)
            DivisionSeeder::class,
            DistrictSeeder::class,
            UpazilaSeeder::class,
            UnionSeeder::class,
            
            // Phase 2: Basic Configuration
            TimezoneSeeder::class,
            DateFormatSeeder::class,
            CurrencySeeder::class,
            LanguageSeeder::class,
            
            // Phase 3: Accounting Structure
            AcHeadSeeder::class,
            AcBankSeeder::class,
            AcBankAccountSeeder::class,
            
            // Phase 4: Business Master Data
            PartyTypeSeeder::class,
            UnitSeeder::class,
            PartySeeder::class, // Fixed from PartySeede
            ProductCategorySeeder::class,
            ProductSeeder::class,
            ManufacturerSeeder::class,
            
            // Phase 5: Operational Data
            BranchSeeder::class,
            ShadeSeeder::class,
            BatchSeeder::class,
            
            // Phase 6: HR Data
            DesignationSeeder::class,
            AttendanceTypeSeeder::class,
            
            // Phase 7: System Data (Should be last)
            ModuleSeeder::class,
            PermissionSeeder::class,
        ]);
    }
}