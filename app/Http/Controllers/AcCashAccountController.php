<?php

namespace App\Http\Controllers;

use App\Models\AcCashAccount;
use App\Models\Branch;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

class AcCashAccountController extends Controller
{
    //public function index()
    //{
    //    $acCashAccount = AcCashAccount::all();

    //    return Inertia::render('Account/AcCashAccount', [
    //        'acCashAccount' => $acCashAccount,
    //    ]);
    //}

    public function index(Request $request)
    {
        $query = AcCashAccount::with('branch')->where('status', '!=', 9);

        if ($request->filled('search')) {
            $query->where('cash_account_title', 'like', '%' . $request->search . '%');
        }

        if ($request->filled('branch_id')) {
            $query->where('branch_id', $request->branch_id);
        }

        $acCashAccount = $query->latest()->paginate(10)->withQueryString();
        $branches = Branch::select('id', 'branch_name')->get();

        return Inertia::render('Account/AcCashAccount', [
            'acCashAccount' => $acCashAccount,
            'branches' => $branches,
        ]);
    }

    public function store(Request $request)
    {
        $request->validate([
            'cash_account_title' => 'required|string|max:127',
            'branch_id' => 'nullable',
        ]);

        AcCashAccount::create([
            'branch_id' => $request->branch_id,
            'cash_account_title' => $request->cash_account_title,
            'created_by' => Auth::id(),
        ]);

        return redirect()->route('ac-cash-account.index')->with('success', 'Cash Account created successfully.');
    }

    public function update(Request $req, $id)
    {
        $req->validate([
            'cash_account_title' => 'required|string|max:127',
            'branch_id' => 'nullable',
        ]);
        AcCashAccount::findOrFail($id)->update([
            'cash_account_title' => $req->cash_account_title,
            'branch_id' => $req->branch_id,
            'updated_by' => Auth::id(),
        ]);
        return back()->with('success', 'Updated');
    }

    public function destroy($id)
    {
        $cashAccount = AcCashAccount::findOrFail($id);
        $cashAccount->delete();

        return redirect()->route('ac-cash-account.index')->with('success', 'Cash Account deleted successfully.');
    }
}
