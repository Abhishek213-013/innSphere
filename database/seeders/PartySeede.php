<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Party;

class PartySeede extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
     $units = [
            ['party_type_id' => 1, 'party_name' => 'Walking Customer 1',],
            ['party_type_id' => 1, 'party_name' => 'Walking Customer 2',],
            ['party_type_id' => 1, 'party_name' => 'Walking Customer 3',],
            
            ['party_type_id' => 2, 'party_name' => 'Walking Supplier 1',],
            ['party_type_id' => 2, 'party_name' => 'Walking Supplier 2',],
            ['party_type_id' => 2, 'party_name' => 'Walking Supplier 3',],

            ['party_type_id' => 3, 'party_name' => 'Walking Khamari 1',],
            ['party_type_id' => 3, 'party_name' => 'Walking Khamari 2',],
            ['party_type_id' => 3, 'party_name' => 'Walking Khamari 3',],

            ['party_type_id' => 4, 'party_name' => 'Walking Investor 1',],
            ['party_type_id' => 4, 'party_name' => 'Walking Investor 2',],
            ['party_type_id' => 4, 'party_name' => 'Walking Investor 3',],

            ['party_type_id' => 5, 'party_name' => 'Walking Lender 1',],
            ['party_type_id' => 5, 'party_name' => 'Walking Lender 2',],
            ['party_type_id' => 5, 'party_name' => 'Walking Lender 3',],

            ['party_type_id' => 6, 'party_name' => 'Walking Employee 1',],
            ['party_type_id' => 6, 'party_name' => 'Walking Employee 2',],
            ['party_type_id' => 6, 'party_name' => 'Walking Employee 3',],

        ];

        foreach ($units as $unit) {
            Party::create($unit);
        }
    }
}
