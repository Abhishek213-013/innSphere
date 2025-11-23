<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Division;
use App\Models\District;
use Illuminate\Support\Str;


class DistrictSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */

    public function run(): void
    {
        $json = file_get_contents(database_path('data/districts.json'));
        $data = json_decode($json, true);

        foreach ($data as $item) {
            if ($item['type'] === 'table' && $item['name'] === 'districts') {
                foreach ($item['data'] as $row) {
                    District::create([
                        'id' => $row['id'],
                        'division_id' => $row['division_id'],
                        'name' => $row['name'],
                        'bn_name' => $row['bn_name'],
                        'url' => $row['url'],
                    ]);
                }
            }
        }
    }
}
