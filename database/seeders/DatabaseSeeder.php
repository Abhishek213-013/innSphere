<?php

namespace Database\Seeders;

use App\Models\User;
// use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {

        $this->call([
            // DivisionSeeder::class,
            // DistrictSeeder::class,
            // UpazilaSeeder::class,
            // UnionSeeder::class,
            TimezoneSeeder::class,
            DateFormatSeeder::class,
            CurrencySeeder::class,
            LanguageSeeder::class,
            AcHeadSeeder::class,

            //BranchSeeder::class,
            //AcBankSeeder::class,
            //AcBankAccountSeeder::class,
            //PartyTypeSeeder::class,
            //UnitSeeder::class,
            //PartySeede::class,
            //ProductCategorySeeder::class,
            //ProductSeeder::class,

            //ShadeSeeder::class,
            //BatchSeeder::class,
            //ManufacturerSeeder::class,

            ModuleSeeder::class,
            PermissionSeeder::class,


        ]);
    }
}
