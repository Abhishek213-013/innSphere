<?php

namespace App\Http\Controllers;

use App\Models\AcTransaction;
use App\Models\Branch;
use App\Models\Party;
use App\Models\PurchaseInvoice;
use App\Models\SaleInvoice;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\DamageRecord;
use App\Models\Note;
use App\Models\PartyType;
use App\Models\JournalInvoice;
use App\Models\JournalInvoiceItem;
use Illuminate\Support\Facades\DB;
use App\Models\PurchaseInvoicePayment;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class JournalInvoiceController extends Controller
{
    //public function index(Request $request)
    //{
    //    $query = JournalInvoice::with(['partyType', 'party', 'head'])
    //        ->when($request->head_id, fn($q) => $q->where('head_id', $request->head_id))
    //        ->when($request->party_type_id, fn($q) => $q->where('party_type_id', $request->party_type_id))
    //        ->when($request->party_id, fn($q) => $q->where('party_id', $request->party_id))
    //        ->orderBy('id');

    //    $journalInv = $query
    //        ->orderBy('id')
    //        ->get();





    //    return Inertia::render('Account/JournalInvoice', [
    //        'data' => $journalInv,
    //        'partyType' => PartyType::select('id', 'party_type_title')->get(),
    //        'parties' => Party::select('id', 'party_name', 'party_type_id')->get(),
    //        'heads' => AcHead::select('id', 'name')->get(),
    //        'filters' => $request->only(['party_type_id', 'party_id', 'head_id']),
    //    ]);
    //}

    public function index(Request $request)
    {
        $query = JournalInvoice::with([
            'items.head',
            'items.party',
            'items.partyType',
        ])
            ->when($request->head_id, function ($q) use ($request) {
                $q->whereHas('items', fn($sub) => $sub->where('head_id', $request->head_id));
            })
            ->when($request->party_type_id, function ($q) use ($request) {
                $q->whereHas('items', fn($sub) => $sub->where('party_type_id', $request->party_type_id));
            })
            ->when($request->party_id, function ($q) use ($request) {
                $q->whereHas('items', fn($sub) => $sub->where('party_id', $request->party_id));
            })
            ->orderBy('id', 'desc');

        $journalInv = $query->get();

        return Inertia::render('Account/JournalInvoice', [
            'data' => $journalInv,
            'partyType' => PartyType::select('id', 'party_type_title')->get(),
            'parties'   => Party::select('id', 'party_name', 'party_type_id')->get(),
            'heads'     => AcHead::select('id', 'name')->get(),
            'filters'   => $request->only(['party_type_id', 'party_id', 'head_id']),
        ]);
    }

    public function store(Request $request)

    {
        //return response()->json($request->all());
        $request->validate([
            'entry_type'        => 'nullable|string',
            'series'            => 'required|string',
            'company_settings'  => 'required|string',
            'posting_date'      => 'required|date',
            'reference_number'  => 'nullable|string',
            'reference_date'    => 'nullable|date',
            'total_dr'          => 'required|numeric|min:0',
            'total_cr'          => 'required|numeric|min:0',
            'items'             => 'required|array',
        ]);

        DB::beginTransaction();
        try {
            // 1. Create Journal Invoice (parent)
            $journal = JournalInvoice::create([
                'entry_type'       => $request->entry_type  ?? 'journal-entry',
                'series'           => $request->series,
                'company_settings' => $request->company_settings,
                'posting_date'     => $request->posting_date,
                'reference_number' => $request->reference_number,
                'reference_date'   => $request->reference_date,
                'total_dr'         => $request->total_dr,
                'total_cr'         => $request->total_cr,
                'created_by'       => Auth::id(),
                'status'           => 1,
            ]);

            // 2. Create Journal Items (children)
            foreach ($request->items as $item) {
                JournalInvoiceItem::create([
                    'journal_inv_id' => $journal->id,
                    'party_type_id'  => $item['party_type_id'] ?? null,
                    'party_id'       => $item['party_id'] ?? null,
                    'head_id'        => $item['head_id'],
                    'dr'             => $item['dr'] ?? 0,
                    'cr'             => $item['cr'] ?? 0,
                    'created_by'     => Auth::id(),
                    'status'         => 1,
                ]);

                AcTransaction::create([
                    'transaction_reference' => $request->entry_type,
                    'transaction_reference_id' => $journal->id,
                    'transaction_for'       => 'party',
                    'transaction_for_id'    => $item['party_id'],
                    'transaction_event'     => 'journal',
                    'transaction_date'      => $request->posting_date,
                    'head_id'               => $item['head_id'],
                    'transaction_amount_dr' => $item['dr'] ?? 0,
                    'transaction_amount_cr' => $item['cr'] ?? 0,
                    'created_by'            => Auth::id(),
                    'updated_by'            => Auth::id(),
                    'status'                => 1,
                ]);
            }

            DB::commit();

            return redirect()
                ->route('journal.index')
                ->with('success', 'Journal Voucher created successfully.');
        } catch (\Exception $e) {
            DB::rollBack();
            return redirect()
                ->back()
                ->with('error', 'Failed to create Journal Voucher: ' . $e->getMessage());
        }
    }
}
