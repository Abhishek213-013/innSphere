<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Union;

class UnionSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        set_time_limit(10000); // ---Remove time limit for long-running seeders-----
        $json = file_get_contents(database_path('data/unions.json'));
        $data = json_decode($json, true);

        foreach ($data as $item) {
            if ($item['type'] === 'table' && $item['name'] === 'unions') {
                foreach ($item['data'] as $row) {
                    Union::create([
                        'id' => $row['id'],
                        'upazila_id' => $row['upazilla_id'], // ⚠️ key typo in JSON
                        'name' => $row['name'],
                        'bn_name' => $row['bn_name'],
                        'url' => $row['url'],
                    ]);
                }
            }
        }
    }
}
