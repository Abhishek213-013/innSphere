<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use App\Models\AcBank;
use App\Models\AcBankBranch;
use Illuminate\Database\Seeder;

class AcBankSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $banks = [
            [
                'bank_name' => 'Bkash',
                'bank_head_office_address' => 'Dhaka, Bangladesh',
                'bank_web_address' => 'https://www.bkash.com',
                'bank_swift_code' => 'BKASHBDDH',
                'status' => 1,
            ],
            [
                'bank_name' => 'Rocket',
                'bank_head_office_address' => 'Dhaka, Bangladesh',
                'bank_web_address' => 'https://www.dutchbanglabank.com/rocket',
                'bank_swift_code' => 'DBBLBDDH',
                'status' => 1,
            ],
            [
                'bank_name' => 'Nagad',
                'bank_head_office_address' => 'Dhaka, Bangladesh',
                'bank_web_address' => 'https://www.nagad.com.bd',
                'bank_swift_code' => 'NAGADBDDH',
                'status' => 1,
            ],
        ];




        foreach ($banks as $bank) {
            // Create bank
            $createdBank = AcBank::create($bank);

            // Create its default branch
            AcBankBranch::create([
                'bank_id' => $createdBank->id,
                'bank_branch_name' => 'Main-branch',
                'status' => 1,
            ]);
        }
    }
}
