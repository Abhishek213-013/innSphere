<?php

namespace Database\Seeders;

use App\Models\Timezone;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class TimezoneSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $timezones = [
            ['name' => 'UTC', 'value' => 'UTC', 'status' => 1],
            ['name' => 'Asia/Dhaka', 'value' => 'Asia/Dhaka', 'status' => 1],
            ['name' => 'America/New_York', 'value' => 'America/New_York', 'status' => 1],
            ['name' => 'Europe/London', 'value' => 'Europe/London', 'status' => 1],
            ['name' => 'Asia/Tokyo', 'value' => 'Asia/Tokyo', 'status' => 1],
            ['name' => 'Australia/Sydney', 'value' => 'Australia/Sydney', 'status' => 1],
            ['name' => 'America/Los_Angeles', 'value' => 'America/Los_Angeles', 'status' => 1],
            ['name' => 'Asia/Dubai', 'value' => 'Asia/Dubai', 'status' => 1],
            ['name' => 'Europe/Paris', 'value' => 'Europe/Paris', 'status' => 1],
            ['name' => 'Asia/Kolkata', 'value' => 'Asia/Kolkata', 'status' => 1],
            ['name' => 'Africa/Nairobi', 'value' => 'Africa/Nairobi', 'status' => 1],
            ['name' => 'America/Sao_Paulo', 'value' => 'America/Sao_Paulo', 'status' => 1],
        ];

        foreach ($timezones as $timezone) {
            Timezone::create($timezone);
        }
    }
}
