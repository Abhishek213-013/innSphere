<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Unit;

class UnitSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
     $units = [
            ['unit_name' => 'Pcs', 'unit_note' => 'Pieces', 'status' => 1],
            ['unit_name' => 'Pac', 'unit_note' => 'Pack', 'status' => 1],
            ['unit_name' => 'Kgs', 'unit_note' => 'Kilograms', 'status' => 1],
            ['unit_name' => 'Grams', 'unit_note' => 'Grams', 'status' => 1],
            ['unit_name' => 'Box', 'unit_note' => 'Box', 'status' => 1],
            ['unit_name' => 'Ctn', 'unit_note' => 'Carton', 'status' => 1],
            ['unit_name' => 'Bag', 'unit_note' => 'Bag', 'status' => 1],
            ['unit_name' => 'L', 'unit_note' => 'L', 'status' => 1],
            ['unit_name' => 'ml', 'unit_note' => 'ml', 'status' => 1],
        ];

        foreach ($units as $unit) {
            Unit::create($unit);
        }
    }
}
