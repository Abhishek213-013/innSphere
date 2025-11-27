<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Log;
class TenantSeeder extends Seeder
{
    /**
     * Run the database seeds for tenant databases.
     */
    public function run(): void
    {
        Log::info("Starting tenant-specific seeding");
        
        // You can add tenant-specific seed logic here
        // Or call the main DatabaseSeeder
        $this->call(DatabaseSeeder::class);
        
        Log::info("Tenant seeding completed");
    }
}