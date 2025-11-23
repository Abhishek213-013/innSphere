<?php

namespace App\Http\Controllers;

use App\Models\CompanySetup;
use App\Models\Party;
use App\Models\AcHead;
use App\Models\AcTransaction;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Inertia\Inertia;

class DevToolController extends Controller
{
    public function index()
    {
        $company = CompanySetup::first(); // assuming single company setup
        return Inertia::render('DevloperTool/DevTool', [
            'company' => $company
        ]);
    }

    public function createSomething1(Request $request)
    {

        $company = CompanySetup::first();

        // ✅ Check if opening_date exists
        if (!$company || !$company->opening_date) {
            return response()->json([
                'status' => 'error',
                'message' => 'Company opening date is not set. Please update company setup first.'
            ], 422);
        }
        DB::beginTransaction();
        try {
            $parties = Party::where('initial_balance', '>', 0)->get();

            if ($parties->isEmpty()) {
                return response()->json([
                    'status' => 'error',
                    'message' => 'No parties with opening balance found!'
                ]);
            }

            foreach ($parties as $party) {
                $partyId   = $party->id;
                $branchId  = $party->branch_id;
                $balance   = $party->initial_balance;
                $partyType = $party->party_type_id;

                $commonData = [
                    'branch_id'                => $branchId,
                    'transaction_reference'    => 'initial_balance',
                    'transaction_reference_id' => null,
                    'transaction_for_id'       => $partyId,
                    'transaction_date'         => $company->opening_date,
                    'note_id'                  => null,
                    'created_by'               => Auth::id(),
                    'updated_by'               => Auth::id(),
                ];

                if (in_array($partyType, [1, 3, 6])) {
                    $transactions = [
                        [
                            'transaction_for'       => 'customer',
                            'head_name'             => 'Party-Opening-Receivable',
                            'transaction_amount_dr' => $balance,
                            'transaction_amount_cr' => 0,
                        ],
                        [
                            'transaction_for'       => 'customer',
                            'head_name'             => 'Party-Opening-Balance',
                            'transaction_amount_dr' => 0,
                            'transaction_amount_cr' => $balance,
                        ],
                    ];
                } else {
                    $transactions = [
                        [
                            'transaction_for'       => 'Supplier & Others',
                            'head_name'             => 'Party-Opening-Balance',
                            'transaction_amount_dr' => $balance,
                            'transaction_amount_cr' => 0,
                        ],
                        [
                            'transaction_for'       => 'Supplier & Others',
                            'head_name'             => 'Payable-Party-Openining',
                            'transaction_amount_dr' => 0,
                            'transaction_amount_cr' => $balance,
                        ],
                    ];
                }

                foreach ($transactions as $t) {
                    $headId = AcHead::where('name', $t['head_name'])->value('id');
                    if (!$headId) continue;

                    $existing = AcTransaction::where([
                        'transaction_reference' => 'initial_balance',
                        'transaction_for_id'    => $partyId,
                        'head_id'               => $headId,
                    ])->first();

                    $data = array_merge($commonData, [
                        'transaction_for'       => $t['transaction_for'],
                        'head_id'               => $headId,
                        'transaction_amount_dr' => $t['transaction_amount_dr'],
                        'transaction_amount_cr' => $t['transaction_amount_cr'],
                    ]);

                    if ($existing) {
                        $existing->update($data);
                    } else {
                        AcTransaction::create($data);
                    }
                }
            }

            DB::commit();

            return response()->json([
                'status' => 'success',
                'message' => 'Initial balance transactions processed successfully for all parties.'
            ]);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'status' => 'error',
                'message' => 'Failed to process: ' . $e->getMessage()
            ], 500);
        }
    }

    public function createSomething(Request $request)
    {
        $company = CompanySetup::first();

        // ✅ Check if opening_date exists
        if (!$company || !$company->opening_date) {
            return response()->json([
                'status' => 'error',
                'message' => 'Company opening date is not set. Please update company setup first.'
            ], 422);
        }

        DB::beginTransaction();
        try {
            $parties = Party::where('initial_balance', '>', 0)->get();

            if ($parties->isEmpty()) {
                return response()->json([
                    'status' => 'error',
                    'message' => 'No parties with opening balance found!'
                ]);
            }

            $stats = [
                'parties_with_balance' => $parties->count(),
                'transactions_created' => 0,
                'transactions_updated' => 0,
                'transactions_skipped' => 0, // e.g., missing AcHead
            ];

            foreach ($parties as $party) {
                $partyId   = $party->id;
                $branchId  = $party->branch_id;
                $balance   = $party->initial_balance;
                $partyType = $party->party_type_id;

                $commonData = [
                    'branch_id'                => $branchId,
                    'transaction_reference'    => 'initial_balance',
                    'transaction_reference_id' => null,
                    'transaction_for_id'       => $partyId,
                    'transaction_date'         => $company->opening_date,
                    'note_id'                  => null,
                    'created_by'               => Auth::id(),
                    'updated_by'               => Auth::id(),
                ];

                if (in_array($partyType, [1, 3, 6])) {
                    $transactions = [
                        [
                            'transaction_for'       => 'customer',
                            'head_name'             => 'Party-Opening-Receivable',
                            'transaction_amount_dr' => $balance,
                            'transaction_amount_cr' => 0,
                        ],
                        [
                            'transaction_for'       => 'customer',
                            'head_name'             => 'Party-Opening-Balance',
                            'transaction_amount_dr' => 0,
                            'transaction_amount_cr' => $balance,
                        ],
                    ];
                } else {
                    $transactions = [
                        [
                            'transaction_for'       => 'Supplier & Others',
                            'head_name'             => 'Party-Opening-Balance',
                            'transaction_amount_dr' => $balance,
                            'transaction_amount_cr' => 0,
                        ],
                        [
                            'transaction_for'       => 'Supplier & Others',
                            'head_name'             => 'Payable-Party-Openining',
                            'transaction_amount_dr' => 0,
                            'transaction_amount_cr' => $balance,
                        ],
                    ];
                }

                foreach ($transactions as $t) {
                    $headId = AcHead::where('name', $t['head_name'])->value('id');

                    if (!$headId) {
                        $stats['transactions_skipped']++;
                        continue; // Head not found, skip transaction
                    }

                    $existing = AcTransaction::where([
                        'transaction_reference' => 'initial_balance',
                        'transaction_for_id'    => $partyId,
                        'head_id'               => $headId,
                    ])->first();

                    $data = array_merge($commonData, [
                        'transaction_for'       => $t['transaction_for'],
                        'head_id'               => $headId,
                        'transaction_amount_dr' => $t['transaction_amount_dr'],
                        'transaction_amount_cr' => $t['transaction_amount_cr'],
                    ]);

                    if ($existing) {
                        $existing->update($data);
                        $stats['transactions_updated']++;
                    } else {
                        AcTransaction::create($data);
                        $stats['transactions_created']++;
                    }
                }
            }

            DB::commit();

            return response()->json([
                'status' => 'success',
                'message' => 'Initial balance transactions processed successfully for all parties.',
                'stats' => $stats
            ]);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'status' => 'error',
                'message' => 'Failed to process: ' . $e->getMessage()
            ], 500);
        }
    }
}
