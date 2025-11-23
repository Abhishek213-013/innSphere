<?php

namespace App\Http\Controllers;

use App\Models\AcBankAccount;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;

use App\Models\Branch;
use App\Models\CompanySetup;
use App\Models\Party;
use App\Models\PartyType;
use App\Models\Division;
use App\Models\District;
use App\Models\Upazila;
use App\Models\Union;
use App\Models\Shade;


use App\Models\Language;
use App\Models\Timezone;
use App\Models\DateFormat;
use App\Models\Currency;
use App\Models\ThemeColor;
use App\Models\PrintSetup;
use App\Models\InvoiceSetup;
use App\Models\BasicSetup;
use App\Models\User;

class CompanySetupController extends Controller
{
    public function show()
    {
        $company = CompanySetup::with(['bkash', 'nagad', 'rocket','tap'])->first();

        $branches = Branch::where('company_id', $company->id)
            ->latest()
            ->take(3)
            ->get();

        $divisions = Division::orderBy('name')->get();
        $districts = District::orderBy('name')->get();
        $upazilas = Upazila::orderBy('name')->get();
        $unions = Union::orderBy('name')->get();

        $recentParties = Party::with(['image.imageUrl'])
            ->latest()
            ->take(3)
            ->get();

        $partyTypes = PartyType::orderBy('party_type_title')->get();

        $khamari = Party::with(['image.imageUrl'])
            ->whereHas('partyType', function ($query) {
                $query->whereRaw('LOWER(party_type_title) = ?', ['khamari']); // case-insensitive match
            })
            ->latest()
            ->take(3)
            ->get();

        $latestShades = Shade::with(['khamari', 'district', 'upazila'])
            ->latest()
            ->take(3)
            ->get();

        $basicSetup = BasicSetup::with([
            'language',
            'timezone',
            'dateformat',
            'currency',
            'themeColor',
            'printSetup',
            'invoiceSetup'
        ])->get();
        $languages = Language::orderBy('name')->get();
        $timezones = Timezone::orderBy('name')->get();
        $dateFormats = DateFormat::orderBy('id')->get();
        $currencies = Currency::orderBy('name')->get();
        $themeColors = ThemeColor::orderBy('name')->get();
        $printSetups = PrintSetup::orderBy('id')->get();
        $invoiceSetups = InvoiceSetup::orderBy('id')->get();
        $users = User::orderBy('id', 'desc')->get();

        $bankAccount = AcBankAccount::where('bank_account_type', 6)
            ->join('ac_banks', 'ac_bank_accounts.bank_id', '=', 'ac_banks.id')
            ->select('ac_bank_accounts.id', 'ac_bank_accounts.bank_account_title','ac_bank_accounts.bank_account_number', 'ac_banks.bank_name')
            ->get();

        return Inertia::render('BasicSetup/CompanySetup', [
            'company' => $company,
            'branches' => $branches,
            'divisions' => $divisions,
            'districts' => $districts,
            'upazilas' => $upazilas,
            'unions' => $unions,
            'recentParties' => $recentParties,
            'partyTypes' => $partyTypes,
            'khamari' => $khamari,
            'shades' => $latestShades,
            'basicSetup' => $basicSetup,
            'languages' => $languages,
            'timezones' => $timezones,
            'dateFormats' => $dateFormats,
            'currencies' => $currencies,
            'themeColors' => $themeColors,
            'printSetups' => $printSetups,
            'invoiceSetups' => $invoiceSetups,
            'users' => $users,
            'bankAccount' => $bankAccount,
        ]);
    }

    public function storeOrUpdate(Request $request)
    {
        $data = $request->validate([
            'company_name'    => 'required|string|max:255',
            'moto'            => 'nullable|string|max:255',
            'address'         => 'nullable|string',
            'owner_name'      => 'nullable|string',
            'opening_date'      => 'nullable',
            'mobile'  => 'nullable|string|max:20',
            'email'           => 'nullable|email',
            'domain'          => 'nullable|string|max:255',
            'company_reg_no'      => 'nullable|string',
            'company_reg_date'      => 'nullable',
            'company_last_reg_date'      => 'nullable',
            'company_next_renewal_date'      => 'nullable',
        ]);

        // Handle logo upload
        if ($request->hasFile('logo')) {
            $data['logo'] = $request->file('logo')->store('company-logos', 'public');
        }

        $company = CompanySetup::first();

        if ($company) {
            $data['updated_by_id'] = Auth::id();
            $company->update($data);
        } else {
            $data['created_by_id'] = Auth::id();
            CompanySetup::create($data);
        }

        return redirect()->back()->with('success', 'Company info saved.');
    }

    public function setMfsAcc(Request $request)
    {
        $company = CompanySetup::first();
        $company->bkash_acc = $request->bkash_acc;
        $company->nagad_acc = $request->nagad_acc;
        $company->rocket_acc = $request->rocket_acc;
        $company->tap_acc = $request->tap_acc;
        $company->save();

        return back()->with('success', ' updated successfully.');
    }
}
