<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\DB;
use Illuminate\Auth\Events\Registered;

use App\Models\AcHead;
use App\Models\AcTransaction;
use App\Models\ImageUrl;
use App\Models\Image;
use App\Models\Party;
use App\Models\PartyType;
use Inertia\Inertia;
use App\Models\Branch;
use App\Models\CompanySetup;
use App\Models\Designation;
use App\Models\Division;
use App\Models\District;
use App\Models\TenantInfo;
use App\Models\Upazila;
use App\Models\Union;
use App\Models\User;
use App\Models\PurchaseInvoice;
use App\Models\SaleInvoice;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\DamageRecord;
use App\Models\SalaryPayMonthly;
use Illuminate\Support\Carbon;

class PartyController extends Controller

{


    public function index(Request $request)
    {
        $query = Party::with([
            'image',
            'partyType',
            'designation',
            'presentDivision:id,name',
            'presentDistrict:id,name',
            'presentUpazila:id,name',
            'presentUnion:id,name',
        ]);


        if ($request->filled('search')) {
            $search = strtolower($request->search);
            $query->whereRaw('LOWER(party_name) LIKE ?', ["%{$search}%"]);
        }

        if ($request->filled('mobile')) {
            $mobile = strtolower($request->mobile);
            $query->whereRaw('LOWER(party_mobile) LIKE ?', ["%{$mobile}%"]);
        }

        if ($request->has('party_type_id') && $request->party_type_id) {
            $query->where('party_type_id', $request->party_type_id);
        }

        $grandTotal = $query->sum('initial_balance');
        // Default per page
        $perPage = $request->per_page ?? 50;

        $parties = $query->orderBy('id', 'desc')->paginate($perPage)->withQueryString();
        $branches = Branch::orderBy('id', 'desc')->select('id', 'branch_name')->get();
        $partyTypes = PartyType::orderBy('id', 'desc')->select('id', 'party_type_title')->get();
        $divisions = Division::orderBy('name')->select('id', 'name')->get();
        $districts = District::orderBy('name')->select('id', 'division_id', 'name')->get();
        $upazilas = Upazila::orderBy('name')->select('id', 'name', 'district_id')->get();
        $unions = Union::orderBy('name')->select('id', 'upazila_id', 'name')->get();
        $designations = Designation::orderBy('id')->select('id', 'designation_title')->get();

        // dd($parties);
        return Inertia::render('Party/PartySetup', [
            'branches' => $branches,
            'party' => $parties,
            'partyTypes' => $partyTypes,
            'divisions' => $divisions,
            'districts' => $districts,
            'upazilas' => $upazilas,
            'unions' => $unions,
            'grandTotal' => $grandTotal,
            'designations' => $designations,
            'filters' => $request->only(['search', 'party_type_id', 'status']),
        ]);
    }

    public function store(Request $request)
    {
        $imgId = null;
        //return response()->json($request->all());

        if ($request->hasFile('profile_img')) {
            $file = $request->file('profile_img');

            // Define folder path
            $folder = 'uploads/party_images';
            $filename = time() . '_' . uniqid() . '.' . $file->getClientOriginalExtension();

            // Store the file
            $path = $file->storeAs($folder, $filename, 'public');
            $baseUrl = config('app.url');

            // Save to ImageUrl
            $imageUrl = ImageUrl::create([
                'img_base_url' => $baseUrl,
                'img_folder_url' => 'storage/' . $folder,
            ]);

            // Save to Image
            $image = Image::create([
                'img_url_id' => $imageUrl->id,
                'img_name' => $filename,
            ]);

            $imgId = $image->id;
        }

        $data = $request->validate([
            'party_type_id' => 'required',
            'initial_balance' => 'nullable',
            'party_name' => 'required|string|max:255',
            'party_mobile' => 'nullable|string|max:20',
            'party_email' => 'nullable|email|max:255',

            'present_division' => 'nullable',
            'party_present_district' => 'nullable',
            'party_present_ps' => 'nullable',
            'present_union' => 'nullable',
            'party_present_address' => 'nullable',

            'parmanent_division' => 'nullable',
            'party_parmanent_district' => 'nullable',
            'party_parmanent_ps' => 'nullable',
            'parmanent_union' => 'nullable',
            'party_parmanent_address' => 'nullable',
        ]);

        $data['party_img_id'] = $imgId;

        $data['created_by_id'] = Auth::id();
        $data['updated_by_id'] = Auth::id();

        $party =  Party::create($data);



        if ($request->initial_balance && is_numeric($request->initial_balance) && $request->initial_balance > 0) {




            if ($request->initial_balance > 0) {
                if ($request->party_type_id == 1 || $request->party_type_id == 3 || $request->party_type_id == 6) {
                    AcTransaction::create([
                        'branch_id'                 => $request->branch_id,
                        'transaction_reference'     => 'initial_balance',
                        'transaction_reference_id'  => null,
                        'transaction_for'           => 'customer',
                        'transaction_for_id'        => $party->id,
                        'transaction_date'          => now(),
                        'head_id'                   => AcHead::where('name', 'Party-Opening-Receivable')->value('id'),
                        'transaction_amount_dr'     => $request->initial_balance,
                        'transaction_amount_cr'     => 0,
                        'note_id'                   => null,
                        'created_by'                => Auth::id(),
                        'updated_by'                => Auth::id(),
                    ]);

                    AcTransaction::create([
                        'branch_id'                 => $request->branch_id,
                        'transaction_reference'     => 'initial_balance',
                        'transaction_reference_id'  => null,
                        'transaction_for'           => 'customer',
                        'transaction_for_id'        => $party->id,
                        'transaction_date'          => now(),
                        'head_id'                   => AcHead::where('name', 'Party-Opening-Balance')->value('id'),
                        'transaction_amount_dr'     => 0,
                        'transaction_amount_cr'     => $request->initial_balance,
                        'note_id'                   => null,
                        'created_by'                => Auth::id(),
                        'updated_by'                => Auth::id(),
                    ]);
                } else {
                    AcTransaction::create([
                        'branch_id'                 => $request->branch_id,
                        'transaction_reference'     => 'initial_balance',
                        'transaction_reference_id'  => null,
                        'transaction_for'           => 'Supplier & Others',
                        'transaction_for_id'        => $party->id,
                        'transaction_date'          => now(),
                        'head_id'                   => AcHead::where('name', 'Party-Opening-Balance')->value('id'),
                        'transaction_amount_dr'     => $request->initial_balance,
                        'transaction_amount_cr'     => 0,
                        'note_id'                   => null,
                        'created_by'                => Auth::id(),
                        'updated_by'                => Auth::id(),
                    ]);

                    AcTransaction::create([
                        'branch_id'                 => $request->branch_id,
                        'transaction_reference'     => 'initial_balance',
                        'transaction_reference_id'  => null,
                        'transaction_for'           => 'Supplier & Others',
                        'transaction_for_id'        => $party->id,
                        'transaction_date'          => now(),
                        'head_id'                   => AcHead::where('name', 'Payable-Party-Openining')->value('id'),
                        'transaction_amount_dr'     => 0,
                        'transaction_amount_cr'     => $request->initial_balance,
                        'note_id'                   => null,
                        'created_by'                => Auth::id(),
                        'updated_by'                => Auth::id(),
                    ]);
                }
            }
        }

        if ($request->party_type && Str::lower($request->party_type) == 'employe' && $request->user_name && $request->user_email  && $request->user_password) {
            $tenantInfo = TenantInfo::where('user_id', Auth::id())->first();
            if (!$tenantInfo) {
                return;
            }

            $validated = $request->validate([
                'user_name' => 'required|string|max:255',
                'user_email' => 'required|string|lowercase|email|max:255|unique:users,email',
                'user_password' => ['required'],
            ]);

            $user = (new User)->setConnection('mysql')->create([
                'name'     => $request->user_name,
                'email'    => $request->user_email,
                'password' => Hash::make($request->password),
            ]);

            event(new Registered($user));

            $tenant = new TenantInfo();
            $tenant->user_id = $user->id;
            $tenant->name = $request->user_name;
            $tenant->domain = $tenantInfo->domain;
            $tenant->database = $tenantInfo->database;
            $tenant->save();

            config(['database.connections.tenant.database' => $tenantInfo->database]);
            DB::purge('tenant');
            DB::reconnect('tenant');


            $TenantUser = (new User())->setConnection('tenant');
            $TenantUser->id = $user->id;
            $TenantUser->name = $user->name;
            $TenantUser->email = $user->email;
            $TenantUser->password = $user->password;
            //$TenantUser->role = $user->role;
            $TenantUser->branch_id = $request->branch_id;
            $TenantUser->save();
        }
        if ($request->isJson == 'json') {
            return response()->json([
                'party' => $party
            ]);
        } else {
            return back()->with('success', 'Party created successfully.');
        }
    }

    // public function update(Request $request, Party $party)
    // {
    //     $imgId = $party->party_img_id;

    //     if ($request->hasFile('profile_img')) {
    //         $file = $request->file('profile_img');

    //         // Define folder path
    //         $folder = 'Uploads/party_images';
    //         $filename = time() . '_' . uniqid() . '.' . $file->getClientOriginalExtension();

    //         // Store the file
    //         $path = $file->storeAs($folder, $filename, 'public');
    //         $baseUrl = config('app.url');

    //         // Save to ImageUrl
    //         $imageUrl = ImageUrl::create([
    //             'img_base_url' => $baseUrl,
    //             'img_folder_url' => 'storage/' . $folder,
    //         ]);

    //         // Save to Image
    //         $image = Image::create([
    //             'img_url_id' => $imageUrl->id,
    //             'img_name' => $filename,
    //         ]);

    //         $imgId = $image->id;
    //     }

    //     // dd($request->all());
    //     $data = $request->validate([
    //         'party_type_id' => 'required',
    //         'initial_balance' => 'nullable',
    //         'party_name' => 'required|string|max:255',
    //         'party_mobile' => 'nullable|string|max:20',
    //         'party_email' => 'nullable|email|max:255',

    //         'present_division' => 'nullable',
    //         'party_present_district' => 'nullable',
    //         'party_present_ps' => 'nullable',
    //         'present_union' => 'nullable',
    //         'party_present_address' => 'nullable',

    //         'parmanent_division' => 'nullable',
    //         'party_parmanent_district' => 'nullable',
    //         'party_parmanent_ps' => 'nullable',
    //         'parmanent_union' => 'nullable',
    //         'party_parmanent_address' => 'nullable',
    //     ]);

    //     $data['party_img_id'] = $imgId;
    //     $data['updated_by_id'] = Auth::id();
    //     $party->update($data);

    //     return back()->with('success', 'Party updated successfully.');
    // }

    public function update(Request $request, Party $party)
    {
        $imgId = $party->party_img_id;

        // Handle profile image upload
        if ($request->hasFile('profile_img')) {
            $file = $request->file('profile_img');
            $folder = 'Uploads/party_images';
            $filename = time() . '_' . uniqid() . '.' . $file->getClientOriginalExtension();
            $path = $file->storeAs($folder, $filename, 'public');
            $baseUrl = config('app.url');

            $imageUrl = ImageUrl::create([
                'img_base_url' => $baseUrl,
                'img_folder_url' => 'storage/' . $folder,
            ]);

            $image = Image::create([
                'img_url_id' => $imageUrl->id,
                'img_name' => $filename,
            ]);

            $imgId = $image->id;
        }

        // Validate input
        $data = $request->validate([
            'party_type_id' => 'required',
            'initial_balance' => 'nullable|numeric|min:0',
            'party_name' => 'required|string|max:255',
            'party_mobile' => 'nullable|string|max:20',
            'party_email' => 'nullable|email|max:255',

            'present_division' => 'nullable',
            'party_present_district' => 'nullable',
            'party_present_ps' => 'nullable',
            'present_union' => 'nullable',
            'party_present_address' => 'nullable',

            'parmanent_division' => 'nullable',
            'party_parmanent_district' => 'nullable',
            'party_parmanent_ps' => 'nullable',
            'parmanent_union' => 'nullable',
            'party_parmanent_address' => 'nullable',
        ]);

        $data['party_img_id'] = $imgId;
        $data['updated_by_id'] = Auth::id();

        DB::beginTransaction();
        try {
            // Update Party info
            $party->update($data);

            // Update initial balance transactions if initial_balance is provided
            if ($request->filled('initial_balance')) {
                $balance = $request->initial_balance;
                $partyType = $request->party_type_id;

                // Define transactions based on party type
                if (in_array($partyType, [1, 3, 6])) {
                    $transactions = [
                        [
                            'transaction_for' => 'customer',
                            'head_name' => 'Party-Opening-Receivable',
                            'dr' => $balance,
                            'cr' => 0,
                        ],
                        [
                            'transaction_for' => 'customer',
                            'head_name' => 'Party-Opening-Balance',
                            'dr' => 0,
                            'cr' => $balance,
                        ],
                    ];
                } else {
                    $transactions = [
                        [
                            'transaction_for' => 'Supplier & Others',
                            'head_name' => 'Party-Opening-Balance',
                            'dr' => $balance,
                            'cr' => 0,
                        ],
                        [
                            'transaction_for' => 'Supplier & Others',
                            'head_name' => 'Payable-Party-Openining',
                            'dr' => 0,
                            'cr' => $balance,
                        ],
                    ];
                }

                foreach ($transactions as $t) {
                    $headId = AcHead::where('name', $t['head_name'])->value('id');
                    if (!$headId) continue;

                    $existing = AcTransaction::where([
                        'transaction_reference' => 'initial_balance',
                        'transaction_for_id' => $party->id,
                        'head_id' => $headId,
                    ])->first();

                    $transactionData = [
                        'branch_id' => $party->branch_id,
                        'transaction_reference' => 'initial_balance',
                        'transaction_reference_id' => null,
                        'transaction_for' => $t['transaction_for'],
                        'transaction_for_id' => $party->id,
                        'transaction_date' => now(),
                        'head_id' => $headId,
                        'transaction_amount_dr' => $t['dr'],
                        'transaction_amount_cr' => $t['cr'],
                        'note_id' => null,
                        'created_by' => Auth::id(),
                        'updated_by' => Auth::id(),
                    ];

                    if ($existing) {
                        $existing->update($transactionData);
                    } else {
                        AcTransaction::create($transactionData);
                    }
                }
            }

            DB::commit();
            return back()->with('success', 'Party updated successfully.');
        } catch (\Exception $e) {
            DB::rollBack();
            return back()->with('error', 'Failed to update party: ' . $e->getMessage());
        }
    }


    public function getAllParty()
    {
        $parties = Party::select(['id', 'party_name'])
            ->latest()
            ->get();

        return response()->json([
            'success' => true,
            'parties' => $parties,
        ]);
    }

    public function partyLedger(Request $request)
    {
        $startDate = $request->query('start_date');
        $endDate   = $request->query('end_date');

        $start = Carbon::parse($startDate)->startOfDay();
        $end   = Carbon::parse($endDate)->endOfDay();

        //dd($start,$end);

        $excludeHeadIds = [];
        $partyType = PartyType::find($request->party_type_id);

        if ($request->party_type_id) {
            $receivableId = AcHead::where('name', 'Receivable')->value('id');
            $payableId    = AcHead::where('name', 'Payable')->value('id');
            $expenseId    = AcHead::where('name', 'Expense')->value('id');
            $ownerEquityId = AcHead::where('name', 'Owner-Equity')->value('id');

            // if ($partyType && strtolower($partyType->party_type_title) == 'customer') {
            //     $excludeHeadIds = array_merge(
            //         [$payableId],
            //         $this->getAllChildHeadIds($payableId)
            //     );
            // } elseif ($partyType && strtolower($partyType->party_type_title) == 'lender') {
            //     $excludeHeadIds = array_merge(
            //         [$receivableId, $payableId],
            //         $this->getAllChildHeadIds($receivableId),
            //         $this->getAllChildHeadIds($payableId),
            //     );
            // } else {
            //     $excludeHeadIds = array_merge(
            //         [$receivableId, $payableId, $expenseId],
            //         $this->getAllChildHeadIds($receivableId),
            //         $this->getAllChildHeadIds($payableId),
            //         $this->getAllChildHeadIds($expenseId)
            //     );
            // }


            if (($partyType && strtolower($partyType->party_type_title) == 'customer') || ($partyType && strtolower($partyType->party_type_title) == 'khamari')) {
                $excludeHeadIds = array_merge(
                    [$receivableId],
                    $this->getAllChildHeadIds($receivableId)
                );
            } else if ($partyType && strtolower($partyType->party_type_title) == 'investor') {
                $excludeHeadIds = array_merge(
                    [$ownerEquityId],
                    $this->getAllChildHeadIds($ownerEquityId)
                );
            } else {
                $excludeHeadIds = array_merge(
                    [$payableId],
                    $this->getAllChildHeadIds($payableId),
                );
            }
        }

        // dd($excludeHeadIds);


        // 🔹 Opening balance calculation
        $openingBalance = 0;
        if (($partyType && strtolower($partyType->party_type_title) == 'customer') || ($partyType && strtolower($partyType->party_type_title) == 'khamari')) {
            if ($request->start_date) {
                $openingBalance = AcTransaction::when($request->branch_id, fn($q) => $q->where('branch_id', $request->branch_id))
                    ->when($request->transaction_for_id, fn($q) => $q->where('transaction_for_id', $request->transaction_for_id))
                    ->when($request->party_type_id, function ($q) use ($request) {
                        $q->whereHas('party', function ($partyQuery) use ($request) {
                            $partyQuery->where('party_type_id', $request->party_type_id);
                        });
                    })
                    ->when(!empty($excludeHeadIds), fn($q) => $q->whereNotIn('head_id', $excludeHeadIds))
                    ->where('transaction_date', '<', $start)
                    ->selectRaw('COALESCE(SUM(transaction_amount_cr),0) - COALESCE(SUM(transaction_amount_dr),0) as balance')
                    ->value('balance');
            }
        } else {
            if ($request->start_date) {
                $openingBalance = AcTransaction::when($request->branch_id, fn($q) => $q->where('branch_id', $request->branch_id))
                    ->when($request->transaction_for_id, fn($q) => $q->where('transaction_for_id', $request->transaction_for_id))
                    ->when($request->party_type_id, function ($q) use ($request) {
                        $q->whereHas('party', function ($partyQuery) use ($request) {
                            $partyQuery->where('party_type_id', $request->party_type_id);
                        });
                    })
                    ->when(!empty($excludeHeadIds), fn($q) => $q->whereNotIn('head_id', $excludeHeadIds))
                    ->where('transaction_date', '<', $start)
                    ->selectRaw('COALESCE(SUM(transaction_amount_dr),0) - COALESCE(SUM(transaction_amount_cr),0) as balance')
                    ->value('balance');
            }
        }

        // 🔹 Main transactions
        $query = AcTransaction::with(['party', 'head'])
            ->when($request->branch_id, fn($q) => $q->where('branch_id', $request->branch_id))
            ->when($request->transaction_for_id, fn($q) => $q->where('transaction_for_id', $request->transaction_for_id))
            ->when($request->party_type_id, function ($q) use ($request) {
                $q->whereHas('party', function ($partyQuery) use ($request) {
                    $partyQuery->where('party_type_id', $request->party_type_id);
                });
            })
            ->when($request->start_date && $request->end_date, function ($q) use ($start, $end) {
                $q->whereBetween('transaction_date', [$start, $end]);
            })
            ->when(!empty($excludeHeadIds), fn($q) => $q->whereNotIn('head_id', $excludeHeadIds))
            ->orderBy('id', 'asc');

        $transactions = $query->get();

        // 🔹 Attach reference invoice data
        $transactions->each(function ($transaction) {
            if ($transaction->transaction_reference === 'purchase_invoice') {
                $transaction->referenceInvoice = PurchaseInvoice::with(['branch', 'supplier', 'items.product'])->find($transaction->transaction_reference_id);
            } elseif ($transaction->transaction_reference === 'sale_invoice') {
                $transaction->referenceInvoice = SaleInvoice::with(['branch', 'party', 'items.product'])->find($transaction->transaction_reference_id);
            } elseif ($transaction->transaction_reference === 'damage') {
                $transaction->referenceInvoice = DamageRecord::with(['branch', 'party', 'items.product'])->find($transaction->transaction_reference_id);
            } elseif ($transaction->transaction_reference === 'salary_payment') {
                $transaction->referenceInvoice = SalaryPayMonthly::find($transaction->transaction_reference_id);
            }
        });

        // 🔹 Add running balance (starting from opening balance)
        if (!$openingBalance) {
            $openingBalance = 0;
        }

        if (($partyType && strtolower($partyType->party_type_title) == 'customer') || ($partyType && strtolower($partyType->party_type_title) == 'khamari')) {
            $runningBalance = $openingBalance;
            foreach ($transactions as $transaction) {
                $in = $transaction->transaction_amount_dr ?? 0;
                $out = $transaction->transaction_amount_cr ?? 0;
                // $runningBalance += ($in - $out);
                $runningBalance += ($out - $in);
                $transaction->balance = $runningBalance;
            }
        } else {
            $runningBalance = $openingBalance;
            foreach ($transactions as $transaction) {
                $in = $transaction->transaction_amount_dr ?? 0;
                $out = $transaction->transaction_amount_cr ?? 0;
                $runningBalance += ($in - $out);
                // $runningBalance += ($out - $in);
                $transaction->balance = $runningBalance;
            }
        }

        return Inertia::render('Party/PartyLedger', [
            'data'           => $transactions,
            'openingBalance' => $openingBalance,
            'parties'        => Party::select('id', 'party_name', 'party_type_id')->get(),
            'partyType'      => PartyType::select('id', 'party_type_title')->get(),
            'filters'        => $request->only(['branch_id', 'transaction_for_id', 'head_id', 'party_type_id', 'party_id', 'start_date', 'end_date']),
        ]);
    }

    private function getAllChildHeadIds($parentId)
    {
        $childIds = AcHead::where('parent_head_id', $parentId)->pluck('id')->toArray();

        foreach ($childIds as $childId) {
            $childIds = array_merge($childIds, $this->getAllChildHeadIds($childId));
        }

        return $childIds;
    }

    public function locations(Request $request)
    {
        $divisions = Division::all();
        $districts = $request->division_id ? District::where('division_id', $request->division_id)->get() : [];
        $upazilas = $request->district_id ? Upazila::where('district_id', $request->district_id)->get() : [];
        $unions = $request->upazila_id ? Union::where('upazila_id', $request->upazila_id)->get() : [];

        return response()->json([
            'divisions' => $divisions,
            'districts' => $districts,
            'upazilas' => $upazilas,
            'unions' => $unions,
        ]);
    }
}
