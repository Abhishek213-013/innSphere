<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Manufacturer;

class ManufacturerSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $manufacturers = [
            [
                'manuf_name'       => 'AgroVet Pharmaceuticals Ltd.',
                'manuf_address'    => 'Dhaka, Bangladesh',
                'manuf_origin'     => 'Bangladesh',
     
                'manuf_phone'      => '01710000001',
                'manuf_email'      => 'info@agrovet.com',
                'manuf_web_address' => 'https://www.agrovet.com',
                'manuf_note'       => 'Leading poultry medicine manufacturer',
               
            ],
            [
                'manuf_name'       => 'Global Feed & Nutrition',
                'manuf_address'    => 'Chattogram, Bangladesh',
                'manuf_origin'     => 'Bangladesh',
            
                'manuf_phone'      => '01820000002',
                'manuf_email'      => 'support@globalfeed.com',
                'manuf_web_address' => 'https://www.globalfeed.com',
                'manuf_note'       => 'Specialized in poultry & livestock feed',
              
            ],
            [
                'manuf_name'       => 'VetCare International',
                'manuf_address'    => 'Khulna, Bangladesh',
                'manuf_origin'     => 'International',
             
                'manuf_phone'      => '01930000003',
                'manuf_email'      => 'contact@vetcare.com',
                'manuf_web_address' => 'https://www.vetcare.com',
                'manuf_note'       => 'Global brand for vaccines & veterinary products',
                
            ],
        ];

        foreach ($manufacturers as $manufacturer) {
            Manufacturer::create($manufacturer);
        }
    }
}
