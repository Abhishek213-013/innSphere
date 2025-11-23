<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Language;

class LanguageSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $languages = [
            ['name' => 'Bangla', 'status' => 1],
            ['name' => 'English', 'status' => 1],
            ['name' => 'Hindi', 'status' => 1],
            ['name' => 'Arabic', 'status' => 1],
        ];

        foreach ($languages as $language) {
            Language::create($language);
        }
    }
}
