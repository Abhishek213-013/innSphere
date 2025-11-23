<?php

namespace Database\Seeders;

use App\Models\ProductCategory;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class ProductCategorySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
     $types = [
            ['product_category_name' => 'Feed', 'product_category_note' => 'Feed', 'status' => 1],
            ['product_category_name' => 'Medicine', 'product_category_note' => 'Medicine', 'status' => 1],
            ['product_category_name' => 'Vaccine', 'product_category_note' => 'Vaccine', 'status' => 1],
            ['product_category_name' => 'General', 'product_category_note' => 'General', 'status' => 1],
            ['product_category_name' => 'Harvest', 'product_category_note' => 'Harvest', 'status' => 1],
        ];

        foreach ($types as $type) {
            ProductCategory::create($type);
        }
    }
}
