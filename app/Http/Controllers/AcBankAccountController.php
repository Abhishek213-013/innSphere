<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\Auth;

use App\Models\AcBankAccount;
use App\Models\AcBank;
use App\Models\AcBankBranch;
use App\Models\Branch;
use Illuminate\Http\Request;
use Inertia\Inertia;

class AcBankAccountController extends Controller
{
    public function index(Request $request)
    {
        $query = AcBankAccount::with(['bank', 'branch']);

        if ($request->bank_id) {
            $query->where('bank_id', $request->bank_id);
        }

        if ($request->branch_id) {
            $query->where('branch_id', $request->branch_id);
        }

        if ($request->bank_account_title) {
            $query->where('bank_account_title', 'like', '%' . $request->bank_account_title . '%');
        }

        if ($request->bank_account_type !== null) {
            $query->where('bank_account_type', $request->bank_account_type);
        }

        return Inertia::render('Account/AcBankAccount', [
            'data' => $query->orderBy('bank_account_title', 'asc')->get(),
            'filters' => $request->only('bank_id', 'branch_id', 'bank_account_title', 'bank_account_type'),
            'banks' => AcBank::select('id', 'bank_name')->get(),
            'branches' => AcBankBranch::select('id', 'bank_branch_name','bank_id')->get(),
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'bank_id' => 'nullable',
            'branch_id' => 'nullable',
            'bank_account_number' => 'nullable',
            'bank_account_title' => 'required|string|max:127',
            'bank_account_type' => 'required|integer',
            'bank_account_opening_date' => 'required|date',
            'bank_account_opening_amount' => 'required|numeric',
        ]);

        $data['created_by'] = Auth::id();
        $data['status'] = 1;

        AcBankAccount::create($data);

        return back()->with('success', 'Bank account created.');
    }

    public function destroy(AcBankAccount $bankAccount)
    {
        $bankAccount->delete();
        return back()->with('success', 'Bank account deleted.');
    }
}
