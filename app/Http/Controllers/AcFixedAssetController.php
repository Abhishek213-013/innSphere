<?php

namespace App\Http\Controllers;

use App\Models\AcFixedAsset;
use App\Models\AcFixedAssetList;
use App\Models\AcFixedAssetType;
use App\Models\FixedAssetType;
use App\Models\Party;
use App\Models\AcBankAccount;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\ExpenseVoucher;
use App\Models\AcHead;
use App\Models\AcInvestment;
use App\Models\PurchaseInvoice;
use Illuminate\Http\Request;
use App\Models\AcTransaction;
use App\Models\CompanySetup;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class AcFixedAssetController extends Controller
{
    public function index()
    {
        $fixedAssets = AcFixedAsset::where('status', '!=', 9)->with('fixedAssetType')->get();

        $investor = Party::whereHas('partyType', function ($query) {
            $query->whereRaw('LOWER(party_type_title) = ?', ['investor']);
        })->select('id', 'party_name')->get();

        $invoice = ExpenseVoucher::where('status', '!=', 9)->select('id', 'exp_voucerh_amount', 'party_id')->get();
        $assetType = AcFixedAssetType::select('id', 'fixed_asset_type_title')->get();

        return Inertia::render('FixedAsset/AcFixedAsset', [
            'fixedAssets' => $fixedAssets,
            'assetType' => $assetType,
            'investor' => $investor,
            'invoice' => $invoice,
        ]);
    }

    public function store(Request $request)
    {
        // return response()->json($request->all());


        $request->validate([
            'fixed_asset_source_type' => 'required', // 1=Investment, 2=Purchase (example)
            'fixed_asset_source_id'   => 'required',
            'fixed_asset_date'        => 'required|date',
            'fixed_asset_note'        => 'nullable|string',
        ]);

        // 1️⃣ Create main fixed asset
        $fixedAsset = AcFixedAsset::create([
            'fixed_asset_source_type' => $request->fixed_asset_source_type,
            'fixed_asset_source_id'   => $request->fixed_asset_source_id,
            'fixed_asset_date'        => $request->fixed_asset_date,
            // 'fixed_asset_price'       => collect($request->items)->sum('price'),
            'fixed_asset_price'       => collect($request->items)->sum(function ($item) {
                return $item['price'] * ($item['quantity'] ?? 1); // multiply by quantity, default 1
            }),
            'fixed_asset_note'        => $request->fixed_asset_note,
            'created_by'              => Auth::id(),
            'status'                  => 1,
        ]);

        // 2️⃣ Create child asset list rows
        foreach ($request->items as $item) {
            AcFixedAssetList::create([
                'fixed_asset_id'                        => $fixedAsset->id,
                'fixed_asset_type'                      => $item['type_id'],
                'fixed_asset_name'                      => $item['name'],
                'fixed_asset_list_price'                => $item['price'],
                'fixed_asset_list_quantity'                => $item['quantity'],
                'fixed_asset_life_year'                 => $item['lifespan'] ?? null,
                'fixed_asset_yearly_depriciation_percent' => $item['depreciation'] ?? null,
                'created_by'                            => Auth::id(),
                'status'                                => 1,
            ]);
        }

        if ($request->fixed_asset_source_type == 'investment') {
            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'fixed_asset',
                'transaction_reference_id' => $fixedAsset->id,
                'transaction_for' => 'investor',
                'transaction_for_id' => $request->fixed_asset_source_id,
                'transaction_date' => $request->fixed_asset_date,
                'head_id' => AcHead::where('name', 'Fixed-Asset')->value('id'),
                'transaction_amount_dr' => $fixedAsset->fixed_asset_price,
                'transaction_amount_cr' => 0,
                'note_id' => null,
            ]);

            AcTransaction::create([
                'branch_id' => $request->branch_id,
                'transaction_reference' => 'fixed_asset',
                'transaction_reference_id' => $fixedAsset->id,
                'transaction_for' => 'investor',
                'transaction_for_id' => $request->fixed_asset_source_id,
                'transaction_date' => $request->fixed_asset_date,
                'head_id' => AcHead::where('name', 'Owner-Equity')->value('id'),
                'transaction_amount_dr' => 0,
                'transaction_amount_cr' => $fixedAsset->fixed_asset_price,
                'note_id' => null,
            ]);
        }

        return redirect()->route('fixed-assets.index')->with('success', 'Fixed Asset created successfully.');
    }

    public function show($id)
    {
        // Fetch asset with its list
        $fixedAsset = AcFixedAsset::with([
            'createBy',
            'updateBy',
            'fixedAssetLists.fixedAssetType:id,fixed_asset_type_title'
        ])->findOrFail($id);

        // Logged in user info
        $loggedInUser = Auth::user();

        //dd($fixedAsset);

        // Company name
        $companyName = CompanySetup::select('company_name')->get();

        return Inertia::render('FixedAsset/AcFixedAssetView', [
            'fixedAsset' => $fixedAsset,
            'loggedInUser' => $loggedInUser,
            'companyName' => $companyName
        ]);
    }

    public function update(Request $request, $id)
    {
        $fixedAsset = AcFixedAsset::where('status', '!=', 9)->findOrFail($id);

        $validated = $request->validate([
            'fixed_asset_source_type' => 'integer|in:1,2,3',
            'fixed_asset_source_id' => 'integer',
            'fixed_asset_type' => 'required',
            'fixed_asset_date' => 'date',
            'fixed_asset_price' => 'numeric',
            'fixed_asset_life_year' => 'numeric',
            'fixed_asset_yearly_depriciation_percent' => 'numeric',
            'fixed_asset_yearly_depriciation_amount' => 'numeric',
            'fixed_asset_note' => 'nullable|string|max:256',
            'status' => 'integer|in:0,1,9',
        ]);

        $fixedAsset->update([
            'fixed_asset_source_type' => $validated['fixed_asset_source_type'] ?? $fixedAsset->fixed_asset_source_type,
            'fixed_asset_source_id' => $validated['fixed_asset_source_id'] ?? $fixedAsset->fixed_asset_source_id,
            'fixed_asset_type' => $validated['fixed_asset_type'] ?? $fixedAsset->fixed_asset_type,
            'fixed_asset_date' => $validated['fixed_asset_date'] ?? $fixedAsset->fixed_asset_date,
            'fixed_asset_price' => $validated['fixed_asset_price'] ?? $fixedAsset->fixed_asset_price,
            'fixed_asset_life_year' => $validated['fixed_asset_life_year'] ?? $fixedAsset->fixed_asset_life_year,
            'fixed_asset_yearly_depriciation_percent' => $validated['fixed_asset_yearly_depriciation_percent'] ?? $fixedAsset->fixed_asset_yearly_depriciation_percent,
            'fixed_asset_yearly_depriciation_amount' => $validated['fixed_asset_yearly_depriciation_amount'] ?? $fixedAsset->fixed_asset_yearly_depriciation_amount,
            'fixed_asset_note' => $validated['fixed_asset_note'] ?? $fixedAsset->fixed_asset_note,
            'status' => $validated['status'] ?? $fixedAsset->status,
            'updated_by' => Auth::id(),
        ]);

        return redirect()->route('fixed-assets.index')->with('success', 'Fixed Asset updated successfully.');
    }

    public function destroy($id)
    {
        // DB::transaction(function () use ($id) {
        // Delete related items
        AcFixedAssetList::where('fixed_asset_id', $id)->delete();

        // Delete main asset
        AcFixedAsset::where('id', $id)->delete();
        // });

        return back()->with('success', 'Fixed Asset deleted successfully.');
    }
    public function fixedAssetList(Request $request)
    {
        $query = AcFixedAssetList::with(['fixedAssetType', 'fixedAsset']);


        if ($request->filled('asset_type')) {
            $query->where('fixed_asset_type', $request->asset_type);
        }

        if ($request->filled('min_price')) {
            $query->where('fixed_asset_list_price', '>=', $request->min_price);
        }
        if ($request->filled('max_price')) {
            $query->where('fixed_asset_list_price', '<=', $request->max_price);
        }

        if ($request->filled('lifespan')) {
            $query->where('fixed_asset_life_year', $request->lifespan);
        }

        $assetLists = $query->orderBy('id', 'desc')->get();

        return Inertia::render('FixedAsset/FixedAssetList', [
            'assetLists' => $assetLists,
            'filters'    => $request->only(['asset_type', 'min_price', 'max_price', 'lifespan']),
            'assetTypes' => AcFixedAssetType::all(['id', 'fixed_asset_type_title']),
        ]);
    }
}
