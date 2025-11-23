<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

use App\Models\Product;
use App\Models\ProductCategory;

class ProductSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Sample product data with reference to product categories
        $products = [
            [
                'product_name' => 'Chicken Feed',
                'product_type_id' => $this->getProductTypeId('Feed'),
                'status' => 1,
            ],
            [
                'product_name' => 'Feed 2',
                'product_type_id' => $this->getProductTypeId('Feed'),
                'status' => 1,
            ],
            [
                'product_name' => 'Egg',
                'product_type_id' => $this->getProductTypeId('Harvest'),
                'status' => 1,
            ],
            [
                'product_name' => 'Chicks',
                'product_type_id' => $this->getProductTypeId('Harvest'),
                'status' => 1,
            ],
            [
                'product_name' => 'Antibiotic Medicine',
                'product_type_id' => $this->getProductTypeId('Medicine'),
                'product_detail' => 'Medicine for poultry health',
                'status' => 1,
            ],
            [
                'product_name' => 'Medicine 2',
                'product_type_id' => $this->getProductTypeId('Medicine'),
                'status' => 1,
            ],
            [
                'product_name' => 'Poultry Vaccine',
                'product_type_id' => $this->getProductTypeId('Vaccine'),
                'status' => 1,
            ],
            [
                'product_name' => 'Vaccine 2',
                'product_type_id' => $this->getProductTypeId('Vaccine'),
                'status' => 1,
            ],
        ];

        foreach ($products as $product) {
            Product::create($product);
        }
    }

    /**
     * Get the product_type_id based on the product category note.
     *
     * @param string $categoryNote
     * @return int
     */
    private function getProductTypeId(string $categoryNote): int
    {
        $category = ProductCategory::where('product_category_note', $categoryNote)->first();

        if (!$category) {
            throw new \Exception("Product category with note '{$categoryNote}' not found.");
        }

        return $category->id;
    }
}
