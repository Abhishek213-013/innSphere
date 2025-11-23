<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\AcHead;

class AcHeadSeeder extends Seeder
{
    public function run(): void
    {
        $heads = [
            'Owner-Equity' => [
                'children' => [
                    'Investment' => [
                        'children' => [
                            'Owner-Equity_Investment-Land',
                        ],
                    ],
                    'Profit-Re-Investment',
                    'Party-Opening-Balance',
                ],
            ],
            'Asset' => [
                'children' => [
                    'Cash' => [
                        'children' => [
                            'Main-Cash' => [
                                'children' => [
                                    'Cash-Return'
                                ]
                            ],
                            'Petty-Cash',
                        ],
                    ],
                    'Bank' => [
                        'children' => [
                            'General-Account',
                            'CD-Account',
                            'OD-Account',
                            'Loan-Account',
                        ],
                    ],
                    'Receivable' => [
                        'children' => [
                            'Customer-Receivable',
                            'Rent-Receivable',
                            'Loan--Receivable',
                            'Interest-Receivable',
                            'Party-Opening-Receivable',
                        ],
                    ],
                    'MFS',
                    'Fixed-Asset',
                    'Stock' => [
                        'children' => [
                            'Stock-Purchase',
                            'Stock-Purchase-Return',
                            'Stock-Sale',
                            'Stock-Sale-Return',
                            'Stock-Damage',
                        ],
                    ],
                    'Advance-Payment',
                ],
            ],
            'Liability' => [
                'children' => [
                    'Payable' => [
                        'children' => [
                            'Supplier-Payable',
                            'Rent-Payable',
                            'Loan-Payable' => [
                                'children' => [
                                    'Bank-Loan',
                                    'Personal-Loan',
                                ],
                            ],
                            'Interest-Payable',
                            'A/C-Payable',
                            'Khamari-Payable',
                            'Payable-Party-Openining'
                        ],
                    ],
                ],
            ],
            'Income' => [
                'children' => [
                    'Sale' => [
                        'children' => [
                            'Sale-Invoice',
                            'Other-Sale',
                        ],
                    ],
                    'Investment-Profit'  => [
                        'children' => [
                            'Batch-Closing-Profit',
                        ],
                    ],
                ],
            ],
            'Expense' => [
                'children' => [
                    'Purchase' => [
                        'children' => [
                            'Purchase-Invoice',
                        ],
                    ],
                    'Purchase-Return-Expense',
                    'Utility' => [
                        'children' => [
                            'Electricity-Bill',
                            'Gas-Bill',
                            'Water-Bill',
                            'Internet-Bill',
                        ],
                    ],
                    'Stock-Damage-Expense',
                    'Discount-Expense',
                    'Salary' => [
                        'children' => [
                            'Salary-Advance',
                        ],
                    ],
                    'Khamari-Profit-Disvas',
                    'Investment-Loss' => [
                        'children' => [
                            'Batch-Closing-Loss',
                        ],
                    ],
                ],
            ],
        ];

        $this->createHeads($heads);
    }

    private function createHeads(array $data, $parentId = null): void
    {
        foreach ($data as $key => $value) {
            $isAssoc = is_array($value);
            $name = $isAssoc ? $key : $value;

            $head = AcHead::create([
                'name' => $name,
                'parent_head_id' => $parentId,
                'accept_child' => $isAssoc ? 1 : 0,
                'created_by' => 1,
                'updated_by' => 1,
                'status' => 1,
            ]);

            if ($isAssoc && isset($value['children'])) {
                $this->createHeads($value['children'], $head->id);
            }
        }
    }
}
