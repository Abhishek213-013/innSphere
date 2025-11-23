<?php

namespace Database\Seeders;

use App\Models\AcBank;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Carbon\Carbon;
use App\Models\AcBankAccount;
use App\Models\AcBankBranch;

class AcBankAccountSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
   
        $accounts = [
            ['bank_account_title' => 'Bkash',  'bank_account_type' => 6],
            ['bank_account_title' => 'Rocket', 'bank_account_type' => 6],
            ['bank_account_title' => 'Nagad',  'bank_account_type' => 6],
        ];

        foreach ($accounts as $account) {
            $bankId = AcBank::whereRaw('LOWER(bank_name) = ?', [strtolower($account['bank_account_title'])])
                ->value('id'); // only fetch id

            if ($bankId) {
                $branchId = AcBankBranch::where('bank_id', $bankId)
                    ->where('bank_branch_name', 'Main-branch')
                    ->value('id'); // only fetch id

                if ($branchId) {
                    AcBankAccount::create([
                        'branch_id' => $branchId,
                        'bank_account_title' => $account['bank_account_title'],
                        'bank_account_type' => $account['bank_account_type'],
                        'bank_account_number' => '01700000000',
                        'bank_account_opening_date' => Carbon::today()->toDateString(),
                        'bank_account_opening_amount' => 0,
                    ]);
                }
            }
        }
    }
}
