<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Branch;

class BranchSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $units = [
            [
                //'company_id' => 1,
                'branch_name' => '2nd branch',
                'branch_address' => 'N/A',
            ],
        ];

        foreach ($units as $unit) {
            Branch::create($unit);
        }
    }
}
