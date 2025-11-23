<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\DateFormat;

class DateFormatSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run()
    {
        $dateFormats = [
            ['name' => 'Y-m-d', 'value' => 'Y-m-d', 'status' => 1],
            ['name' => 'd/m/Y', 'value' => 'd/m/Y', 'status' => 1],
            ['name' => 'm-d-Y', 'value' => 'm-d-Y', 'status' => 1],
            ['name' => 'd-M-Y', 'value' => 'd-M-Y', 'status' => 1],
        ];

        foreach ($dateFormats as $format) {
            DateFormat::create($format);
        }
    }
}
