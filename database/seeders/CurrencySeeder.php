<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Currency;

class CurrencySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $currencies = [
            ['name' => 'BDT', 'value' => 'BDT', 'status' => 1],
            ['name' => 'USD', 'value' => 'USD', 'status' => 1],
            ['name' => 'EUR', 'value' => 'EUR', 'status' => 1],
            ['name' => 'GBP', 'value' => 'GBP', 'status' => 1],
            ['name' => 'INR', 'value' => 'INR', 'status' => 1],
        ];

        foreach ($currencies as $currency) {
            Currency::create($currency);
        }
    }
}
