<?php

namespace App\Http\Controllers;

use App\Models\AcBankAccount;
use App\Models\Branch;
use App\Models\DamageRecord;
use App\Models\Party;
use App\Models\Store;
use App\Models\SaleInvoice;
use App\Models\PartyType;
use App\Models\Note;
use App\Models\SaleInvoiceItem;
use App\Models\AcBankBook;
use App\Models\AcCashBook;
use App\Models\AcHead;
use App\Models\User;
use App\Models\AcTransaction;
use App\Models\CompanySetup;
use App\Models\Product;
use App\Models\SaleInvoicePayment;
use App\Models\DamageRecordItem;
use App\Models\StoreLog;
use Illuminate\Support\Facades\Auth;



use Illuminate\Http\Request;
use Inertia\Inertia;

class DamageRecordController extends Controller
{
    public function index(Request $request)
    {
        $records = DamageRecord::with(['items', 'branch', 'shade', 'party'])
            ->where('status', '!=', 9)
            ->latest()
            ->get();

        // Fetch products with name, price, and quantity from stores
        $products = Store::query()
            ->join('products', 'stores.product_id', '=', 'products.id')
            ->select(
                'products.id',
                'products.product_name',
                'stores.last_sale_price',
                'stores.stock_quantity',
                'stores.last_buy_price',
                'stores.average_buy_price',
            )
            ->when($filters['branch_id'] ?? null, fn($q, $branch_id) => $q->where('stores.branch_id', $branch_id))
            ->get();

        return Inertia::render('Damage/DamageRecord', [
            'data' => $records,
            'branches' => Branch::select('id', 'branch_name as name')->get(),
            'bankAccount' => AcBankAccount::with('bank')->get(),
            'party' => Party::select('id', 'party_name as name')->get(),
            'products' => $products,
        ]);

        return response()->json($records);
    }

    public function store(Request $request)
    {
        //return response()->json($request->all());

        $damage = new DamageRecord();
        $damage->branch_id = $request->branch_id;
        $damage->party_id = $request->party_id;
        $damage->damage_record_date = $request->sale_inv_date;
        $damage->damage_record_amount = $request->sale_inv_neet_amount ?? 0;
        $damage->damage_record_discount_amount = $request->sale_inv_discount_amount ?? 0;
        $damage->status = $request->status ?? 1;
        $damage->created_by = Auth::id();
        $damage->updated_by = Auth::id();
        $damage->save();



        // 2. Create Sale Invoice Items
        foreach ($request->items as $item) {
            $damageitem = new DamageRecordItem();
            $damageitem->damage_record_id = $damage->id;
            $damageitem->product_id = $item['product_id'];
            $damageitem->damage_return_product_quantity = $item['purchase_prduct_quantity'];
            $damageitem->damage_return_product_price = $item['purchase_price'];
            $damageitem->created_by = Auth::id();
            $damageitem->updated_by = Auth::id();
            $damageitem->status = 1;
            $damageitem->save();

            // 3. Update Store
            $stock = Store::where('product_id', $item['product_id'])
                ->where('branch_id', $request->branch_id)
                ->first();

            if ($stock) {
                $stock->stock_quantity -= $item['purchase_prduct_quantity'];
                $stock->last_sale_price = $item['purchase_price'];
                $stock->save();

                $storeLog = new StoreLog();
                $storeLog->branch_id = $stock->branch_id;
                $storeLog->product_id = $stock->product_id;
                $storeLog->store_log_reference = 'damage';
                $storeLog->store_log_reference_id = $damage->id; // Assuming $damage is available

                $storeLog->store_log_out_quantity = $item['purchase_prduct_quantity'];
                $storeLog->store_log_in_quantity = 0; 
                $storeLog->product_mrp =  $item['purchase_price']; 
                $storeLog->status = 1;
                $storeLog->save();
            }
        }

        // Main sale credit entry
        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'sale_invoice',
            'transaction_reference_id' => $damage->id,
            'transaction_for' => 'party',
            'transaction_for_id' => $request->party_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->sale_inv_date,
            'head_id' => AcHead::where('name', 'Stock-Damage')->value('id'),
            'transaction_amount_dr' => 0,
            'transaction_amount_cr' => $request->sale_inv_neet_amount,
            'note_id' => null,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);
        AcTransaction::create([
            'branch_id' => $request->branch_id,
            'transaction_reference' => 'damage',
            'transaction_reference_id' => $damage->id,
            'transaction_for' => 'party',
            'transaction_for_id' => $request->party_id,
            'transaction_event' => null,
            'transaction_event_id' => null,
            'transaction_date' => $request->sale_inv_date,
            'head_id' =>  AcHead::where('name', 'Stock-Damage-Expense')->value('id'),
            'transaction_amount_dr' => $request->sale_inv_neet_amount,
            'transaction_amount_cr' => 0,
            'note_id' => null,
            'created_by' => Auth::id(),
            'updated_by' => Auth::id(),
        ]);

        return redirect()->route('damage.index')->with('success', 'damage invoice created successfully.');
    }

    public function view($id)
    {
        $damageRecord = DamageRecord::with([
            'party:id,party_name,party_mobile,party_present_address',
            'branch:id,branch_name',
            'shade:id,shade_name',
            'items.product:id,product_name',
            'creator:id,name,role',
            'updater:id,name,role',
        ])
            ->where('status', '!=', 9)
            ->findOrFail($id);

        return Inertia::render('Damage/DamageRecordView', [
            'damageRecord' => $damageRecord,
            'loggedInUser' => Auth::user(),
            'companyName' => CompanySetup::select('id', 'company_name')->get(),
        ]);
    }

}
