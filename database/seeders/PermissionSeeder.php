<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Permission;
use App\Models\SubModuleSetup;

class PermissionSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Get all submodules
        $subModules = SubModuleSetup::all();

        foreach ($subModules as $subModule) {
            // Prepare permission names
            $permissions = [
                $this->slugify($subModule->title) . '-add',
                $this->slugify($subModule->title) . '-edit',
                $this->slugify($subModule->title) . '-delete',
                $this->slugify($subModule->title) . '-view',
            ];

            foreach ($permissions as $permName) {
                // Check if permission already exists to avoid duplicates
                if (!Permission::where('name', $permName)->exists()) {
                    Permission::create([
                        'name' => $permName,
                        'guard_name' => 'web',
                        'submodule_id' => $subModule->id,
                    ]);
                }
            }
        }
    }

    /**
     * Slugify a string to lowercase and replace spaces with underscores
     */
    private function slugify($string)
    {
        return $string;
    }
}
