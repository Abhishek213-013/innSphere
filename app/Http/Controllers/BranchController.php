<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

use Inertia\Inertia;
use App\Models\Branch;
use App\Models\CompanySetup;
use App\Models\User;

class BranchController extends Controller
{
    /**
     * Display a listing of the branches.
     */
    public function index()
    {
        $branches = Branch::orderBy('id', 'desc')->get();
        $users = User::orderBy('id', 'desc')->get();

        return Inertia::render('BasicSetup/Branch', [
            'branches' => $branches,
            'users' => $users,
        ]);
    }

    /**
     * Store a newly created branch.
     */
    public function store(Request $request)
    {
        $company = CompanySetup::firstOrFail(); // Get the only company

        $data = $request->validate([
            'branch_name' => 'required|string|max:255',
            'branch_address' => 'nullable|string',
            'company_mobile' => 'nullable|string|max:20',
            'company_email' => 'nullable|email|max:255',
            'branch_manager' => 'nullable|string|max:255',
            'branch_manager_id' => 'nullable',
            'branch_reg_no' => 'nullable|string|max:255',
            'branch_start_date' => 'nullable|date',
            'branch_last_reg_date' => 'nullable|date',
            'branch_next_reg_renewal_date' => 'nullable|date',
            'status' => 'boolean',
        ]);

        $data['company_id'] = $company->id;
        $data['created_by_id'] = Auth::id();

        Branch::create($data);

        return back()->with('success', 'Branch created successfully.');
    }

    /**
     * Update the specified branch.
     */
    public function update(Request $request, $id)
    {
        $branch = Branch::findOrFail($id);

        $data = $request->validate([
            'branch_name' => 'required|string|max:255',
            'branch_address' => 'nullable|string',
            'company_mobile' => 'nullable|string|max:20',
            'company_email' => 'nullable|email|max:255',
            'branch_manager' => 'nullable|string|max:255',
            'branch_manager_id' => 'nullable|exists:users,id',
            'branch_reg_no' => 'nullable|string|max:255',
            'branch_start_date' => 'nullable|date',
            'branch_last_reg_date' => 'nullable|date',
            'branch_next_reg_renewal_date' => 'nullable|date',
            'status' => 'boolean',
        ]);

        $data['updated_by_id'] = Auth::id();

        $branch->update($data);

        return back()->with('success', 'Branch updated successfully.');
    }

    /**
     * Remove the specified branch.
     */
    public function destroy($id)
    {
        $branch = Branch::findOrFail($id);
        $branch->delete();

        return back()->with('success', 'Branch deleted successfully.');
    }
}
