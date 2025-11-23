<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\ModuleSetup;
use App\Models\SubModuleSetup;

class ModuleSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $modules = [
            'basic setup' => [
                'basic-setup',
                'currency',
                'date',
                'language',
                'manufacture',
                'unit',
                'product',
                'product-type',
            ],
            'party' => [
                'party-type'
            ],
            'branch' => [
                'branch',
            ],
            'purchase' => [
                'purchase-invoice',
                'purchase-return',
                'due-payment',
            ],
            'sale' => [
                'sale-invoice',
                'sale-return',
                'due-collection',
            ],
            'income' => [
                'income',
                'income-payment',
            ],
            'expense' => [
                'expense',
                'expense-payment',
            ],
            'damage' => [
                'damage',
            ],
            'user' => [
                'user',
            ],
            'account' => [
                'head',
                'cash-account',
                'cash-book',
                'bank',
                'bank-account',
                'bank-book',
                'journal',
                'trial-balance',
                'cash-flow',
                'profit-loss-statement',
                'balance-sheet',
            ],
            'hr' => [
                'employee',
                'designation',
                'salary-advance',
                'salary-monthly',
            ],
            'attendance' => [
                'attendance-type',
                'daily-attendance',
            ],
            'store' => [
                'store',
                'store-log',
                'shade-store',
                'shade-store-log',
            ],
            'investment' => [
                'investment',
            ],
            'fixed-asset' => [
                'fixed-asset-type',
                'fixed-asset-invoice',
                'fixed-asset-list',
            ],
            'loan' => [
                'loan',
                'loan-payment',
            ]
        ];

        foreach ($modules as $moduleTitle => $subModules) {
            $module = ModuleSetup::create([
                'title' => $moduleTitle,
                'description' => $moduleTitle . ' module',
            ]);

            foreach ($subModules as $subTitle) {
                SubModuleSetup::create([
                    'title' => $subTitle,
                    'module_id' => $module->id,
                    'description' => $subTitle . ' submodule',
                ]);
            }
        }
    }
}
