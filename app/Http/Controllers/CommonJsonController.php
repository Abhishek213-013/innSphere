<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;



use App\Models\Party;
use App\Models\Shade;
use App\Models\Batch;
use App\Models\AcBankAccount;
use App\Models\SaleInvoice;
use App\Models\SaleInvoicePayment;
use Illuminate\Support\Facades\DB;

class CommonJsonController extends Controller
{
    // -----------------------------
    //  GET ALL PaARTIES
    // -----------------------------
    public function getAllParty(Request $request)
    {
        // Accept comma-separated list OR array
        $includeTypes = $request->query('include'); // e.g. customer,student
        $excludeTypes = $request->query('exclude'); // e.g. investor

        $query = Party::with('partyType');

        // ---------- INCLUDE (customer, student, supplier...) ----------
        if ($includeTypes) {
            $types = is_array($includeTypes) ? $includeTypes : explode(',', $includeTypes);

            $query->whereHas('partyType', function ($q) use ($types) {
                $q->whereIn('party_type_name', $types);
            });
        }

        // ---------- EXCLUDE (investor, teacher...) ----------
        if ($excludeTypes) {
            $types = is_array($excludeTypes) ? $excludeTypes : explode(',', $excludeTypes);

            $query->whereHas('partyType', function ($q) use ($types) {
                $q->whereNotIn('party_type_name', $types);
            });
        }

        return response()->json([
            'parties' => $query->get()
        ]);
    }


    public function getAllPartiesForSale()
    {
        $parties = Party::whereHas(
            'partyType',
            fn($q) =>
            $q->where('party_type_title', 'Customer')
                ->orWhere('party_type_title', 'customer')
        )->get()->map(function ($party) {
            $totalInvoiceAmount = SaleInvoice::where('party_id', $party->id)
                ->where('status', '!=', 9)
                ->sum('sale_inv_neet_amount');

            $totalPaidAmount = SaleInvoicePayment::where('party_id', $party->id)
                ->where('status', '!=', 9)
                ->sum(DB::raw('sale_payment_amount + sale_discount_amount'));

            $initialBalance = $party->initial_balance ?? 0;

            return [
                'id' => $party->id,
                'party_name' => $party->party_name,
                'total_invoice_amount' => $totalInvoiceAmount,
                'total_paid_amount' => $totalPaidAmount,
                'due_amount' => ($totalInvoiceAmount + $initialBalance) - $totalPaidAmount,
            ];
        });

        return response()->json(['parties' => $parties]);
    }


    // -----------------------------
    //  GET ALL SHADES
    // -----------------------------
    public function getAllShades()
    {
        return response()->json(
            Shade::orderBy('shade_name', 'asc')->select('id', 'shade_name', 'khamari_id')->get()
        );
    }

    // -----------------------------
    //  GET ALL BATCHES (OPTIONAL shade_id)
    // -----------------------------
    public function getAllBatches(Request $request)
    {
        $shadeId = $request->query('shade_id'); // optional

        $query = Batch::query();

        if ($shadeId) {
            $query->where('shade_id', $shadeId);
        }

        return response()->json($query->orderBy('batch_title', 'asc')->get());
    }

    // -----------------------------
    //  GET ALL BANK ACC
    // -----------------------------
    public function getAllBankAccount()
    {
        return response()->json(
            AcBankAccount::orderBy('bank_account_title', 'asc')->get()
        );
    }
}
