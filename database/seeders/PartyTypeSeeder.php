<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\PartyType;

class PartyTypeSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $partyTypes = [
            ['party_type_title' => 'Customer', 'status' => 1],
            ['party_type_title' => 'Supplier', 'status' => 1],
            ['party_type_title' => 'Khamari', 'status' => 1],
            ['party_type_title' => 'Investor', 'status' => 1],
            ['party_type_title' => 'Lender', 'status' => 1],
            ['party_type_title' => 'Employe', 'status' => 1],
        ];

        foreach ($partyTypes as $partyType) {
            PartyType::create($partyType);
        }
    }
}
