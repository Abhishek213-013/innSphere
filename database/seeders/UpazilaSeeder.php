<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Upazila;

class UpazilaSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        set_time_limit(10000); // ---Remove time limit for long-running seeders-----
        $json = file_get_contents(database_path('data/upazilas.json'));
        $data = json_decode($json, true);

        foreach ($data as $item) {
            if ($item['type'] === 'table' && $item['name'] === 'upazilas') {
                foreach ($item['data'] as $row) {
                    Upazila::create([
                        'id' => $row['id'],
                        'district_id' => $row['district_id'],
                        'name' => $row['name'],
                        'bn_name' => $row['bn_name'],
                        'url' => $row['url'],
                    ]);
                }
            }
        }
    }
}
