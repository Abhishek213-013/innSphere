<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Division;

class DivisionSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
 public function run()
    {
        $json = file_get_contents(database_path('data/divisions.json'));
        $data = json_decode($json, true);

        foreach ($data as $item) {
            if ($item['type'] === 'table' && $item['name'] === 'divisions') {
                foreach ($item['data'] as $row) {
                    Division::create([
                        'id' => $row['id'],
                        'name' => $row['name'],
                        'bn_name' => $row['bn_name'],
                        'url' => $row['url'],
                    ]);
                }
            }
        }
    }
}
