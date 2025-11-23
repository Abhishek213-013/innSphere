<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Shade;
use App\Models\Party;

class ShadeSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
         // fetch all Khamari parties
        $khamaris = Party::whereHas('partyType', function ($q) {
            $q->whereRaw('LOWER(party_type_title) = ?', ['khamari']);
        })->get();

        foreach ($khamaris as $khamari) {
            for ($i = 1; $i <= 2; $i++) {
                Shade::create([
                    'khamari_id'        => $khamari->id,
                    'shade_name'        => "Shade {$i}". $khamari->party_name  ,
                    'shade_address'     => "Address for {$khamari->party_name} Shade {$i}",
                    'active_batch_id'   => null,
                    'shade_width'       => rand(30, 60),
                    'shade_length'      => rand(80, 120),
                    'shade_height'      => rand(10, 20),
                    'shade_capacity'    => rand(300, 600),
                    'status'            => 1,
                ]);
            }
        }
    }
}
