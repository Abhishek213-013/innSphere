<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

use App\Models\Shade;
use App\Models\Batch;
use Carbon\Carbon;


class BatchSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $shades = Shade::all();
        //$productionTypes = ['broiler', 'layer', 'egg'];
        $productionTypes = ['broiler', 'egg'];

        foreach ($shades as $shade) {
            for ($i = 1; $i <= 3; $i++) {
                $startDate = Carbon::now()->subDays(rand(30, 180));
                $duration  = rand(30, 90);
                $endDate   = (clone $startDate)->addDays($duration);

                Batch::create([
                    'shade_id'                            => $shade->id,
                    'batch_number'                        => strtoupper("B{$shade->id}-{$i}-" . rand(100, 999)),
                    'batch_title'                         => "Batch {$i} of {$shade->shade_name}",
                    'batch_note'                          => "Auto-seeded batch {$i} for shade {$shade->shade_name}",
                    'production_item_type'                => $productionTypes[array_rand($productionTypes)],
                    'batch_standard_quantity'             => 50,
                    'batch_fixed_production_cost'         => 10,
                    'batch_fixed_cost_for_meat'           => 150,
                    'batch_processing_fee'                => 3,
                    'batch_khamari_incentive'             => 10,
                    'batch_khamari_profit_share'          => 25,
                    'batch_khamari_processing_fee_share'  => 5,    // percentage
                    'batch_khamari_loss_share'            => 2,    // percentage
                    'batch_start_date'                    => $startDate->toDateString(),
                    'batch_end_date'                      => $endDate->toDateString(),
                    'batch_duration'                      => $duration,
                    'status'                              => 1,
                ]);
            }
        }
    }
}
