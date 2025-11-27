<?php

use App\Http\Controllers\ProfileController;
use Illuminate\Foundation\Application;
use Illuminate\Support\Facades\Route;
use Inertia\Inertia;

use App\Http\Controllers\RoleController;
use App\Http\Controllers\PermissionController;
use App\Http\Controllers\RolePermissionController;
use App\Http\Controllers\ModuleSetupController;
use App\Http\Controllers\SubModuleSetupController;
use App\Http\Controllers\TimezoneController;
use App\Http\Controllers\LanguageController;
use App\Http\Controllers\DateFormatController;
use App\Http\Controllers\CurrencyController;
use App\Http\Controllers\PrintSetupController;
use App\Http\Controllers\CompanySetupController;
use App\Http\Controllers\BranchController;
use App\Http\Controllers\PartyTypeController;
use App\Http\Controllers\PartyController;
use App\Http\Controllers\ShadeController;
use App\Http\Controllers\BasicSetupController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\BatchController;

use App\Http\Controllers\AcHeadController;
use App\Http\Controllers\AcCashAccountController;
use App\Http\Controllers\AcCashBookController;
use App\Http\Controllers\AcBankController;
use App\Http\Controllers\AcBankBranchController;
use App\Http\Controllers\AcBankAccountController;
use App\Http\Controllers\AcBankBookController;
use App\Http\Controllers\AcTransactionController;
use App\Http\Controllers\DamageRecordController;
use App\Http\Controllers\ManufacturerController;
use App\Http\Controllers\ProductCategoryController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\UnitController;
use App\Http\Controllers\PurchaseInvoiceController;
use App\Http\Controllers\EmployeeController;
use App\Http\Controllers\EmpEducationInfoController;
use App\Http\Controllers\EmpExperienceInfoController;
use App\Http\Controllers\EmpCurrentInfoController;

use App\Http\Controllers\Print\PrintLayoutController;
use App\Http\Controllers\SaleInvoiceController;
use App\Http\Controllers\StoreController;
use App\Http\Controllers\StoreLogController;
use App\Http\Controllers\PurchaseReturnController;
use App\Http\Controllers\SaleReturnController;
use App\Http\Controllers\DuePaymentController;
use App\Http\Controllers\DueCollectionController;
use App\Http\Controllers\ExpenseVoucherController;
use App\Http\Controllers\ExpenseVoucherPaymentController;
use App\Http\Controllers\IncomeVoucherController;
use App\Http\Controllers\IncomeVoucherPaymentController;
use App\Http\Controllers\ShadeStoreController;
use App\Http\Controllers\ShadeStoreLogController;
use App\Http\Controllers\MedicineReportController;
use App\Http\Controllers\EggCollectionController;
use App\Http\Controllers\EggSaleController;
use App\Http\Controllers\ShadeEquipmentController;


use App\Http\Controllers\AcInvestmentController;
use App\Http\Controllers\AcFixedAssetTypeController;
use App\Http\Controllers\AcFixedAssetController;
use App\Http\Controllers\AcLoanController;
use App\Http\Controllers\AcLoanPaymentController;
use App\Http\Controllers\FeedReportParameterController;
use App\Http\Controllers\DesignationController;
use App\Http\Controllers\AttendanceTypeController;
use App\Http\Controllers\EmployeDailyAttendanceController;
use App\Http\Controllers\SalarySetupDesignationWiseController;
use App\Http\Controllers\SalarySetupEmployeeExtraBenefitController;
use App\Http\Controllers\SalaryPayAdvancesController;
use App\Http\Controllers\SalaryPayMonthlyController;
use App\Http\Controllers\SalarySetupMonthlyController;
use App\Http\Controllers\FieldOfficerController;
use App\Http\Controllers\FeedReportController;
use App\Http\Controllers\MyDashboardController;

use App\Http\Controllers\StockReportController;
use App\Http\Controllers\JournalInvoiceController;

use Spatie\Permission\Models\Role;
use Spatie\Permission\Models\Permission;

use App\Http\Controllers\DayBookController;
use App\Http\Controllers\TransportationCostSetupController;

use App\Http\Controllers\NotificationController;
use App\Http\Controllers\UpcommingPaymentController;
use App\Http\Controllers\BrandController;
use App\Http\Controllers\DevToolController;
use App\Http\Controllers\InternalTransferController;
use App\Http\Controllers\SalaryInvoiceController;
use App\Http\Controllers\CommonJsonController;

Route::get('/salary-invoice/{id}', [SalarySetupMonthlyController::class, 'show'])
    ->name('salary.invoice.show');

// ========== start terminal command ==========
use Illuminate\Support\Facades\Artisan;

Route::get('/storage-link', function () {
    Artisan::call('storage:link');
    return "Storage linked successfully!";
});


Route::get('/clear-config', function () {
    Artisan::call('config:clear');
    return 'Config cache cleared';
});

Route::get('/clear-cache', function () {
    Artisan::call('cache:clear');
    return 'Cache cleared';
});

Route::get('/per', function () {
    $per =  Permission::all()->map(function ($p) {
        return $p->id;
    });
    return $per;
});

Route::get('/clear-route', function () {
    Artisan::call('route:clear');
    return 'Route cache cleared';
});

Route::get('/clear-all', function () {
    // Run Artisan commands
    Artisan::call('cache:clear');
    Artisan::call('config:clear');
    Artisan::call('route:clear');

    // Optionally capture output to display
    $output = [];
    $output[] = 'Cache cleared: ' . Artisan::output();

    $output[] = 'Config cleared: ' . Artisan::output();

    $output[] = 'Route cleared: ' . Artisan::output();

    return response()->json([
        'message' => 'clear-all commands executed successfully.',
        'details' => $output,
    ]);
});

Route::get('/update-file-permissions', function () {
    // --------Disable execution time limit (optional but can help)
    set_time_limit(0);

    // ------Run shell commands (need PHP's `exec()` enabled)
    $output = [];
    $return_var = null;

    exec('sudo chown -R www-data:www-data ' . base_path('storage') . ' ' . base_path('bootstrap/cache'), $output, $return_var);
    exec('sudo chmod -R 775 ' . base_path('storage') . ' ' . base_path('bootstrap/cache'), $output, $return_var);

    return response()->json([
        'output' => $output,
        'success' => $return_var === 0,
    ]);

    // Run Composer dump-autoload (NOTE: Requires permissions and may not work on all servers)
    // Running Composer like this may not be possible in all hosting environments,
    // so this step can be optional or skipped.
});
// ========== end terminal command ==========




//Route::get('/', function () {
//    return Inertia::render('Welcome', [
//        'canLogin' => Route::has('login'),
//        'canRegister' => Route::has('register'),
//        'laravelVersion' => Application::VERSION,
//        'phpVersion' => PHP_VERSION,
//    ]);
//});
Route::get('/send-notification', [NotificationController::class, 'send']);


Route::get('/', [MyDashboardController::class, 'index'])->middleware(['auth', 'verified'])->name('dashboard');
Route::get('/dashboard', [MyDashboardController::class, 'index'])->middleware(['auth', 'verified'])->name('dashboard');

Route::get('/dashboard/summary-data', [MyDashboardController::class, 'summaryData'])->name('dashboard.summary');
Route::get('/dashboard/monthly-income-expense', [MyDashboardController::class, 'monthWiseIncomeExpense'])->name('dashboard.monthlyIncomeExpense');
Route::get('/dashboard/sale-purchase-chart', [MyDashboardController::class, 'getSalePurchaseChartData'])->name('dashboard.salePurchaseChart');
Route::get('/batch-closing-profit-loss', [MyDashboardController::class, 'getBatchClosingProfitLoss']);



Route::post('/upcomming-payments/{id}/mark-notified', [MyDashboardController::class, 'markNotified'])->name('upcomming-payments.markNotified');





//Route::get('/dashboard', function () {
//    return Inertia::render('MyDashboard');
//})->middleware(['auth', 'verified'])->name('dashboard');

// Profile photo serving route - ADDED HERE (outside auth middleware so images can be accessed)
Route::get('/profile-photo/{filename}', [ProfileController::class, 'servePhoto'])->name('profile.photo');

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
    
    // Profile photo routes - ADDED HERE
    Route::post('/profile/photo', [ProfileController::class, 'updatePhoto'])->name('profile.photo.update');
    Route::delete('/profile/photo', [ProfileController::class, 'deletePhoto'])->name('profile.photo.delete');
});

Route::middleware(['auth'])->group(function () {

    ////------    ROLE ROUTE    -----////
    Route::get('/roles', [RoleController::class, 'index'])->name('roles.index');
    Route::post('/roles', [RoleController::class, 'store']);
    Route::put('/roles/{role}', [RoleController::class, 'update']);
    Route::delete('/roles/{role}', [RoleController::class, 'destroy']);
    Route::get('/all-roles', [RoleController::class, 'getAllRole']);

    ////------    PERMISSIONS ROUTE    -----////
    Route::resource('permissions', PermissionController::class)->except(['create', 'show']);
    Route::get('/role-permissions', [RolePermissionController::class, 'index'])->name('role-permissions.index');
    Route::post('/role-permissions/update', [RolePermissionController::class, 'update'])->name('role-permissions.update');
    Route::post('role-permissions/bulk-update', [RolePermissionController::class, 'bulkUpdate'])->name('role-permissions.bulk-update');


    ////------    MODULE ROUTE    -----////
    Route::get('/modules', [ModuleSetupController::class, 'index'])->name('modules.index');
    Route::post('/modules', [ModuleSetupController::class, 'store'])->name('modules.store');
    Route::put('/modules/{id}', [ModuleSetupController::class, 'update'])->name('modules.update');
    Route::delete('/modules/{id}', [ModuleSetupController::class, 'destroy'])->name('modules.destroy');

    ////------    SUBMODULE ROUTE    -----////
    Route::post('/submodules', [SubModuleSetupController::class, 'store'])->name('submodules.store');
    Route::put('/update_submodules/{id}', [SubModuleSetupController::class, 'update'])->name('submodules.update');
    Route::delete('/delete_submodules/{id}', [SubModuleSetupController::class, 'destroy'])->name('submodules.destroy');
    Route::post('/permissions/{submoduleId}', [PermissionController::class, 'store'])->name('permissions.store');


    ////------    BASIC SETUP ROUTE    -----////
    Route::resource('timezones', TimezoneController::class)->except(['show', 'create']);
    Route::resource('languages', LanguageController::class)->except(['show', 'create']);
    Route::resource('dateformats', DateFormatController::class)->except(['show', 'create']);
    Route::resource('currency', CurrencyController::class)->except(['show', 'create']);
    Route::post('/basic-setup/store-or-update', [BasicSetupController::class, 'storeOrUpdate'])->name('basic-setup.store-or-update');


    ////------  PRINT SETUP ROUTE    -----////
    Route::get('/print-setup', [PrintSetupController::class, 'show'])->name('print.setup');
    Route::post('/print-setup', [PrintSetupController::class, 'storeOrUpdate'])->name('print.setup.save');


    ////------    COMPANY SETUP ROUTE    -----////
    Route::get('/company-setup', [CompanySetupController::class, 'show'])->name('company.setup');
    Route::post('/company-setup', [CompanySetupController::class, 'storeOrUpdate'])->name('company.setup.save');
    Route::post('/set-mfs-acc', [CompanySetupController::class, 'setMfsAcc'])->name('set-mfs-acc.setMfsAcc');



    ////------    BRANCH ROUTE    -----////


    Route::get('/company-branches', [BranchController::class, 'index'])->name('company-branches.index');
    Route::post('/company-branches', [BranchController::class, 'store'])->name('company-branches.store');
    Route::put('/company-branches/{id}', [BranchController::class, 'update'])->name('company-branches.update');
    Route::delete('/company-branches/{id}', [BranchController::class, 'destroy'])->name('company-branches.destroy');



    ////------    PARTY TYPE ROUTE    -----////
    Route::resource('party-types', PartyTypeController::class)->except(['show', 'create']);


    //////------    PARTY ROUTE    -----////



    Route::resource('parties', PartyController::class)->only(['store', 'index', 'update']);
    Route::get('/locations', [PartyController::class, 'locations']);

    Route::get('/all-parties', [PartyController::class, 'getAllParty']);
    Route::get('/party-ledger', [PartyController::class, 'partyLedger'])->name('party-ledger.partyLedger');


    ////------    SHADE ROUTE    -----////
    Route::resource('shades', ShadeController::class)->except(['edit']);
    Route::resource('shade-equipments', ShadeEquipmentController::class)->except(['show', 'edit']);
    Route::get('get-all-shade', [ShadeController::class, 'getAllShade'])->name('get-all-shade.getAllShade');



    ////------    USER ROUTE    -----////
    Route::resource('users', UserController::class)->except(['show', 'edit']);
    //Route::get('/all-users', [UserController::class, 'getAllUser']);
    Route::put('/users/{id}/role', [UserController::class, 'updateRole'])->name('users.updateRole');
    Route::get('all-role', [UserController::class, 'getAllRole'])->name('users.getAllRole');



    Route::get('/tp', function () {
        return Inertia::render('Print/Tp');
    })->name('print.show');



    ////------    AC HEAD ROUTE    -----////
    Route::get('/ac-heads', [AcHeadController::class, 'index'])->name('ac-heads.index');
    Route::post('/ac-heads', [AcHeadController::class, 'store'])->name('ac-heads.store');
    Route::patch('/ac-heads/{id}', [AcHeadController::class, 'update'])->name('ac-heads.update');
    Route::delete('/ac-heads/{id}', [AcHeadController::class, 'destroy'])->name('ac-heads.destroy');

    Route::get('/chart', [AcHeadController::class, 'chart'])->name('chart.chart');
    Route::get('/trial', [AcHeadController::class, 'trialBalanceSheet'])->name('trial.trialBalanceSheet');
    Route::get('/cash-flow', [AcHeadController::class, 'cashFlow'])->name('cash-flow.cashFlow');


    ////------    AC CASH ACCOUNT ROUTE    -----////
    Route::get('/ac-cash-account', [AcCashAccountController::class, 'index'])->name('ac-cash-account.index');
    Route::post('/ac-cash-account', [AcCashAccountController::class, 'store'])->name('ac-cash-account.store');
    Route::patch('/ac-heacash-accountds/{id}', [AcCashAccountController::class, 'update'])->name('ac-cash-account.update');
    Route::delete('/ac-cash-account/{id}', [AcCashAccountController::class, 'destroy'])->name('ac-cash-account.destroy');


    ////------    AC CASH BOOK ROUTE    -----////
    Route::get('/ac-cash-book', [AcCashBookController::class, 'index'])->name('ac-cash-book.index');


    ////------    AC BANK ROUTE    -----////
    Route::get('/banks', [AcBankController::class, 'index'])->name('banks.index');
    Route::post('/banks', [AcBankController::class, 'store'])->name('banks.store');
    Route::post('/banks/{id}', [AcBankController::class, 'update'])->name('banks.update');
    Route::delete('/banks/{id}', [AcBankController::class, 'destroy'])->name('banks.destroy');


    ////------    AC BRANCH ROUTE    -----////
    Route::post('/branches', [AcBankBranchController::class, 'store'])->name('branches.store');
    Route::post('/branches/{branch}', [AcBankBranchController::class, 'update'])->name('branches.update');
    Route::delete('/branches/{branch}', [AcBankBranchController::class, 'destroy'])->name('branches.destroy');


    ////------    AC BANK ACCOUNT ROUTE    -----////
    Route::get('/bank-accounts', [AcBankAccountController::class, 'index'])->name('bank-accounts.index');
    Route::post('/bank-accounts', [AcBankAccountController::class, 'store'])->name('bank-accounts.store');
    Route::delete('/bank-accounts/{bankAccount}', [AcBankAccountController::class, 'destroy'])->name('bank-accounts.destroy');


    ////------    AC BANK BOOK ROUTE    -----////
    Route::get('/bank-books', [AcBankBookController::class, 'index'])->name('bank-books.index');


    ////------    AC TRANSACTION ROUTE    -----////
    Route::get('/transaction', [AcTransactionController::class, 'index'])->name('transactions.index');
    Route::post('/transaction', [AcTransactionController::class, 'store'])->name('transactions.store');


    ////------    AC MANUFACTURER ROUTE    -----////
    Route::resource('manufacturers', ManufacturerController::class)->except(['show', 'create', 'edit']);


    ////------    UNIT ROUTE    -----////
    Route::resource('units', UnitController::class)->except(['show', 'create']);


    ////------    PRODUCT CATEGORY ROUTE    -----////
    Route::resource('product-category', ProductCategoryController::class)->except(['show', 'create', 'edit']);


    ////------    PRODUCT ROUTE    -----////
    Route::resource('products', ProductController::class)->except(['show', 'create']);


    ////------    PUCHASE INVOICE ROUTE    -----////
    Route::resource('purchase_invoices', PurchaseInvoiceController::class)->except(['create']);


    ////------    SALE INVOICE ROUTE    -----////
    Route::resource('sale_invoices', SaleInvoiceController::class)->except(['create']);


    ////------    PRINT LAYOUT ROUTE    -----////
    Route::get('/print/print-layout', [PrintLayoutController::class, 'show']);


    ////------    STORE ROUTE    -----////
    Route::get('/stores', [StoreController::class, 'index'])->name('stores.index');


    ////------    STORE LOGS ROUTE    -----////
    Route::get('/store-logs', [StoreLogController::class, 'index'])->name('store-logs.index');


    ////------    PURCHASE RETURN ROUTE    -----////
    Route::get('/purchase-returns', [PurchaseReturnController::class, 'index'])->name('purchase-returns.index');
    Route::delete('/purchase-returns/{id}', [PurchaseReturnController::class, 'destroy'])->name('purchase-returns.destroy');
    Route::get('/purchase-returns/invoice/{id}', [PurchaseReturnController::class, 'show'])->name('purchase-returns.show');
    Route::get('/purchase-returns/by-party/{partyId}', [PurchaseReturnController::class, 'byParty'])->name('purchase-returns.by-party');
    Route::post('/purchase-returns', [PurchaseReturnController::class, 'store'])->name('purchase-returns.store');
    Route::get('purchase-returns/{id}', [PurchaseReturnController::class, 'view'])->name('purchase-returns.view');


    ////------    DUE PAYMENT ROUTE    -----////
    Route::get('due-payment', [DuePaymentController::class, 'index'])->name('due-payment.index');
    Route::post('due-payment', [DuePaymentController::class, 'store'])->name('due-payment.store');
    Route::get('due-payment/{id}', [DuePaymentController::class, 'show'])->name('due-payment.show');


    ////------    SALE RETURN ROUTE    -----////
    Route::resource('sale-returns', SaleReturnController::class)->only(['index', 'store', 'destroy']);
    Route::get('sale-returns/show/{id}', [SaleReturnController::class, 'show'])->name('sale-returns.show');
    Route::get('sale-returns/by-party/{partyId}', [SaleReturnController::class, 'byParty'])->name('sale-returns.by-party');
    Route::get('sale-returns/{id}', [SaleReturnController::class, 'view'])->name('sale-returns.view');


    ////------    DUE COLLECTION ROUTE    -----////
    Route::get('due-collection', [DueCollectionController::class, 'index'])->name('due-collection.index');
    Route::post('due-collection', [DueCollectionController::class, 'store'])->name('due-collection.store');
    Route::get('due-collection/{id}', [DueCollectionController::class, 'show'])->name('due-collection.show');


    ////------    DAMAGE RECORD ROUTE    -----////
    Route::get('/damage', [DamageRecordController::class, 'index'])->name('damage.index');
    Route::post('/damage-create', [DamageRecordController::class, 'store'])->name('damage-create.store');
    Route::get('damage/{id}', [DamageRecordController::class, 'view'])->name('damage-records.view');

    ////------    INCOME INVOICE ROUTE    -----////
    //Route::get('/income-invoice', [IncomeVoucherController::class, 'index'])->name('income-invoice.index');
    Route::get('/income-vouchers', [IncomeVoucherController::class, 'index'])->name('income-vouchers.index');
    Route::post('/income-vouchers', [IncomeVoucherController::class, 'store'])->name('income-vouchers.store');
    Route::get('/income-vouchers/{id}', [IncomeVoucherController::class, 'show'])->name('income-vouchers.show');

    Route::get('/income-collection', [IncomeVoucherPaymentController::class, 'index'])->name('income-collection.index');
    Route::post('/income-collection', [IncomeVoucherPaymentController::class, 'store'])->name('income-collection.store');
    Route::get('/income-collection/{id}', [IncomeVoucherPaymentController::class, 'show'])->name('income-collection.show');

    Route::get('/expense-voucher', [ExpenseVoucherController::class, 'index'])->name('expense-voucher.index');
    Route::post('/expense-voucher', [ExpenseVoucherController::class, 'store'])->name('expense-voucher.store');
    Route::delete('expense-voucher/{id}', [ExpenseVoucherController::class, 'destroy'])->name('expense-voucher.destroy');
    Route::get('/expense-voucher/{id}', [ExpenseVoucherController::class, 'show'])->name('expense-voucher.show');
    Route::get('/expense-report', [ExpenseVoucherController::class, 'expenseReport'])->name('expense-report.expenseReport');

    Route::get('/expense-payment', [ExpenseVoucherPaymentController::class, 'index'])->name('expense-payment.index');
    Route::post('/expense-payment', [ExpenseVoucherPaymentController::class, 'store'])->name('expense-payment.store');
    Route::get('/expense-payment/{id}', [ExpenseVoucherPaymentController::class, 'show'])->name('expense-payment.show');

    Route::get('/shade-store', [ShadeStoreController::class, 'index'])->name('shade-store.index');
    Route::get('/shade-store-log', [ShadeStoreLogController::class, 'index'])->name('shade-store-log.index');

    Route::resource('medicine-reports', MedicineReportController::class)->only(['index', 'store', 'destroy']);

    Route::resource('egg-collections', EggCollectionController::class)->only(['index', 'store', 'destroy']);

    Route::resource('egg-sales', EggSaleController::class)->only(['index', 'store', 'destroy', 'show']);
    Route::post('/egg-sale-deliver', [EggSaleController::class, 'deliver'])->name('egg-sale-deliver.deliver');
    Route::post('/egg-sale-store', [EggSaleController::class, 'eggStore'])->name('egg-sale-store');


    //Route::resource('medicine-reports', MedicineReportController::class)->only(['index', 'store', 'destroy']);
    Route::resource('designations', DesignationController::class);
    Route::resource('attendence-types', AttendanceTypeController::class);
    Route::resource('employee-daily-attendences', EmployeDailyAttendanceController::class);


    ///
    Route::get('investments', [AcInvestmentController::class, 'index'])->name('investments.index');
    Route::post('investments', [AcInvestmentController::class, 'store'])->name('investments.store');
    Route::get('investments/{id}', [AcInvestmentController::class, 'show'])->name('investments.show');
    Route::put('investments/{id}', [AcInvestmentController::class, 'update']);
    Route::delete('investments/{id}', [AcInvestmentController::class, 'destroy']);


    ////
    Route::get('fixed-asset-types', [AcFixedAssetTypeController::class, 'index'])->name('fixed-asset-types.index');
    Route::post('fixed-asset-types', [AcFixedAssetTypeController::class, 'store'])->name('fixed-asset-types.store');
    Route::get('fixed-asset-types/{id}', [AcFixedAssetTypeController::class, 'show'])->name('fixed-asset-types.show');
    Route::put('fixed-asset-types/{id}', [AcFixedAssetTypeController::class, 'update'])->name('fixed-asset-types.update');
    Route::delete('fixed-asset-types/{id}', [AcFixedAssetTypeController::class, 'destroy'])->name('fixed-asset-types.destroy');


    ////
    Route::get('fixed-assets', [AcFixedAssetController::class, 'index'])->name('fixed-assets.index');
    Route::post('fixed-assets', [AcFixedAssetController::class, 'store'])->name('fixed-assets.store');
    Route::get('fixed-assets/{id}', [AcFixedAssetController::class, 'show'])->name('fixed-assets.show');
    Route::put('fixed-assets/{id}', [AcFixedAssetController::class, 'update'])->name('fixed-assets.update');
    Route::delete('fixed-assets/{id}', [AcFixedAssetController::class, 'destroy'])->name('fixed-assets.destroy');
    Route::get('fixed-asset-list', [AcFixedAssetController::class, 'fixedAssetList'])->name('fixed-asset-list.fixedAssetList');

    Route::get('loans', [AcLoanController::class, 'index'])->name('loans.index');
    Route::post('loans', [AcLoanController::class, 'store'])->name('loans.store');
    Route::get('loans/{id}', [AcLoanController::class, 'show'])->name('loans.show');
    Route::put('loans/{id}', [AcLoanController::class, 'update'])->name('loans.update');
    Route::delete('loans/{id}', [AcLoanController::class, 'destroy'])->name('loans.destroy');
    Route::get('loan-ledger', [AcLoanController::class, 'loanLedger'])->name('loan.loanLedger');

    Route::get('loan-payments', [AcLoanPaymentController::class, 'index'])->name('loan-payments.index');
    Route::post('loan-payments', [AcLoanPaymentController::class, 'store'])->name('loan-payments.store');
    Route::get('loan-payments/{id}', [AcLoanPaymentController::class, 'show'])->name('loan-payments.show');
    Route::put('loan-payments/{id}', [AcLoanPaymentController::class, 'update'])->name('loan-payments.update');
    Route::delete('loan-payments/{id}', [AcLoanPaymentController::class, 'destroy'])->name('loan-payments.destroy');



    Route::get('batches', [BatchController::class, 'index'])->name('batches.index');
    Route::post('batches', [BatchController::class, 'store'])->name('batches.store');
    Route::get('batches/{id}', [BatchController::class, 'show'])->name('batches.show');
    Route::put('batches/{id}', [BatchController::class, 'update'])->name('batches.update');
    Route::delete('batches/{id}', [BatchController::class, 'destroy'])->name('batches.destroy');

    Route::get('get-all-batch', [BatchController::class, 'getAllBatch'])->name('get-all-batch.getAllBatch');
    Route::get('batch-costing-sheet', [BatchController::class, 'batchCostingSheet'])->name('batch-costing-sheet.batchCostingSheet');
    Route::post('batch-stock-return', [BatchController::class, 'BatchStockReturn'])->name('batch-stock-return.BatchStockReturn');
    Route::post('batch-close/{id}', [BatchController::class, 'BatchClosing'])->name('batch-close.BatchClosing');
    Route::post('batch-close-approve/{id}', [BatchController::class, 'BatchCloseApprove'])->name('batch-close.BatchCloseApprove');

    // -----START CODE BY EMRUL ------
    //Route::get('feed-report-parameters', [FeedReportParameterController::class, 'index'])->name('feed-report-parameters.index');
    // -----END CODE BY EMRUL --------

    Route::prefix('salary_setup')->group(function () {
        Route::get('designation_wise', [SalarySetupDesignationWiseController::class, 'index'])->name('salary_setup.designation_wise.index');
        Route::post('designation_wise', [SalarySetupDesignationWiseController::class, 'store'])->name('salary_setup.designation_wise.store');
        Route::get('designation_wise/{id}', [SalarySetupDesignationWiseController::class, 'show'])->name('salary_setup.designation_wise.show');
        Route::put('designation_wise/{id}', [SalarySetupDesignationWiseController::class, 'update'])->name('salary_setup.designation_wise.update');
        Route::delete('designation_wise/{id}', [SalarySetupDesignationWiseController::class, 'destroy'])->name('salary_setup.designation_wise.destroy');

        Route::get('employee_extra_benefit', [SalarySetupEmployeeExtraBenefitController::class, 'index'])->name('salary_setup.employee_extra_benefit.index');
        Route::post('employee_extra_benefit', [SalarySetupEmployeeExtraBenefitController::class, 'store'])->name('salary_setup.employee_extra_benefit.store');
        Route::get('employee_extra_benefit/{id}', [SalarySetupEmployeeExtraBenefitController::class, 'show'])->name('salary_setup.employee_extra_benefit.show');
        Route::put('employee_extra_benefit/{id}', [SalarySetupEmployeeExtraBenefitController::class, 'update'])->name('salary_setup.employee_extra_benefit.update');
        Route::delete('employee_extra_benefit/{id}', [SalarySetupEmployeeExtraBenefitController::class, 'destroy'])->name('salary_setup.employee_extra_benefit.destroy');

        //Route::get('/pay_advance', [SalaryPayAdvancesController::class, 'index'])->name('pay_advance.index');
        //Route::post('/pay_advance', [SalaryPayAdvancesController::class, 'store'])->name('pay_advance.store');
        //Route::put('/pay_advance/{id}', [SalaryPayAdvancesController::class, 'update'])->name('pay_advance.update');
        //Route::delete('/pay_advance/{id}', [SalaryPayAdvancesController::class, 'destroy'])->name('pay_advance.destroy');
        //Route::post('/pay_advance_status_update/{id}', [SalaryPayAdvancesController::class, 'paidStatusAdvanceSalary'])->name('pay_advance_status_update.paidStatusAdvanceSalary');

        Route::get('/monthly', [SalarySetupMonthlyController::class, 'index'])->name('monthly.index');
        Route::post('/monthly', [SalarySetupMonthlyController::class, 'store'])->name('monthly.store');
        Route::put('/monthly/{id}', [SalarySetupMonthlyController::class, 'update'])->name('monthly.update');
        Route::post('/monthly/bulk', [SalarySetupMonthlyController::class, 'bulkStore'])->name('monthly.bulk');
        Route::post('/monthly_status_update/{id}', [SalarySetupMonthlyController::class, 'paidStatusMonthlySalary'])->name('monthly_status_update.paidStatusMonthlySalary');

        Route::get('/pay_monthly', [SalaryPayMonthlyController::class, 'index'])->name('pay_monthly.index');
        Route::post('/pay_monthly', [SalaryPayMonthlyController::class, 'store'])->name('pay_monthly.store');
        Route::put('/pay_monthly/{id}', [SalaryPayMonthlyController::class, 'update'])->name('pay_monthly.update');
        Route::delete('/pay_monthly/{id}', [SalaryPayMonthlyController::class, 'destroy'])->name('pay_monthly.destroy');
    });


    Route::get('field_officers', [FieldOfficerController::class, 'index'])->name('field_officers.index');
    Route::post('field_officers', [FieldOfficerController::class, 'store'])->name('field_officers.store');
    Route::put('field_officers/{id}', [FieldOfficerController::class, 'update'])->name('field_officers.update');
    Route::delete('field_officers/{id}', [FieldOfficerController::class, 'destroy'])->name('field_officers.destroy');
    Route::post('field_officers/status/{id}', [FieldOfficerController::class, 'updateStatus'])->name('field_officers.updateStatus');

    Route::get('/feed-report-parameters', [FeedReportParameterController::class, 'index'])->name('feed-report-parameters.index');
    Route::post('/feed-report-parameters', [FeedReportParameterController::class, 'store'])->name('feed-report-parameters.store');
    Route::post('/feed-report-parameters/bulk', [FeedReportParameterController::class, 'bulkStore'])->name('feed-report-parameters.bulkStore');


    Route::get('/feed-reports', [FeedReportController::class, 'index'])->name('feed-reports.index');
    Route::post('/feed-reports', [FeedReportController::class, 'store'])->name('feed-reports.store');
    Route::get('/feed-reports/batches', [FeedReportController::class, 'batches'])->name('feed-reports.batches');
    Route::post('/feed-reports/bulk', [FeedReportController::class, 'bulk'])->name('feed-reports.bulk');
    Route::get('/feed-combine-reports', [FeedReportController::class, 'combineReport'])->name('feed-combine-reports.combineReport');

    Route::get('/stock-reports', [StockReportController::class, 'index'])->name('stock-reports.index');
    Route::get('/gross-profit', [StockReportController::class, 'grossProfitSheet'])->name('gross-profit.grossProfitSheet');
    Route::get('/day-books', [StockReportController::class, 'dayBook'])->name('day-book.dayBook');

    Route::get('/profit-loss-statement', [StockReportController::class, 'profitLossStatement'])->name('profit-loss-statement.profitLossStatement');
    Route::get('/balance-sheet', [StockReportController::class, 'balanceSheet'])->name('balance-sheet.balanceSheet');

    Route::get('/cbf-report', [StockReportController::class, 'cbfReport'])->name('cbf-report.cbfReport');
    Route::get('/custom-report', [StockReportController::class, 'customReport'])->name('custom-report.customReport');



    Route::get('/hr/employees', [EmployeeController::class, 'index'])->name('hr.employees.index');
    Route::get('/hr/employees/{employee_id}', [EmployeeController::class, 'show'])->name('hr.employees.show');
    Route::put('/hr/employees/{employee_id}/party', [EmployeeController::class, 'updateParty'])->name('hr.employees.party.update');
    Route::put('/hr/employees/{employee_id}/education/{education_id}', [EmployeeController::class, 'updateEducation'])->name('hr.employees.education.update');
    Route::put('/hr/employees/{employee_id}/experience/{experience_id}', [EmployeeController::class, 'updateExperience'])->name('hr.employees.experience.update');
    Route::put('/hr/employees/{employee_id}/current-info', [EmployeeController::class, 'updateCurrentInfo'])->name('hr.employees.current-info.update');
    Route::post('/employee/update-image', [EmployeeController::class, 'updateEmpImage'])
        ->name('employee.updateImage');


    // store education for employee
    Route::post('/hr/employee/{employee}/education', [EmpEducationInfoController::class, 'store'])->name('employee.education.store');
    Route::put('/hr/employee/education/{id}', [EmpEducationInfoController::class, 'update'])->name('employee.education.update');
    Route::delete('/hr/employee/education/{id}', [EmpEducationInfoController::class, 'destroy'])->name('employee.education.destroy');

    Route::post('/hr/employee/{employee}/experience', [EmpExperienceInfoController::class, 'store'])
        ->name('employee.experience.store');

    Route::put('/hr/employee/experience/{id}', [EmpExperienceInfoController::class, 'update'])
        ->name('employee.experience.update');

    Route::delete('/hr/employee/experience/{id}', [EmpExperienceInfoController::class, 'destroy'])
        ->name('employee.experience.destroy');

    Route::post('/hr/employee/{id}/current-info', [EmpCurrentInfoController::class, 'updateOrCreate'])
        ->name('employee.current.updateOrCreate');



    Route::get('/salary_setup/pay_advance', [SalaryPayAdvancesController::class, 'index']);
    Route::post('/salary_setup/pay_advance', [SalaryPayAdvancesController::class, 'store']);
    Route::get('/salary_setup/pay_advance/{id}', [SalaryPayAdvancesController::class, 'show'])->name('salary.pay.advance.show');
    Route::put('/salary_setup/pay_advance/{id}', [SalaryPayAdvancesController::class, 'update']);
    Route::delete('/salary_setup/pay_advance/{id}', [SalaryPayAdvancesController::class, 'destroy']);

    Route::get('/salary_setup/monthly/{id}/pay', [SalarySetupMonthlyController::class, 'showPaid'])->name('salary.monthly.pay');
    Route::post('/salary_setup/monthly/{id}/pay', [SalarySetupMonthlyController::class, 'markPaid'])->name('salary.monthly.markPaid');


    Route::get('/day-book', [DayBookController::class, 'index'])->name('day-book.index');

    Route::resource('transportation-cost-setup', TransportationCostSetupController::class);


    ////------    JOURNAL ROUTE    -----////
    Route::get('/journal', [JournalInvoiceController::class, 'index'])->name('journal.index');
    Route::post('/journal', [JournalInvoiceController::class, 'store'])->name('journal.store');

    Route::resource('upcomming-payments', UpcommingPaymentController::class)->except(['create', 'edit']);


    Route::get('/brands', [BrandController::class, 'index'])->name('brands.index');
    Route::get('/brands/{id}', [BrandController::class, 'show'])->name('journal.show');
    Route::post('/brands', [BrandController::class, 'store'])->name('brands.store');
    Route::put('/brands/{id}', [BrandController::class, 'update'])->name('brands.update');
    Route::delete('/brands/{id}', [BrandController::class, 'destroy'])->name('brands.destroy');


    Route::get('/internal-transfers', [InternalTransferController::class, 'index'])->name('internal-transfers.index');
    Route::post('/internal-transfers', [InternalTransferController::class, 'store'])->name('internal-transfers.store');
    Route::get('/internal-transfers/{id}', [InternalTransferController::class, 'show'])->name('internal-transfers.show');
    Route::delete('/internal-transfers/{id}', [InternalTransferController::class, 'destroy'])->name('internal-transfers.destroy');


    Route::get('/dev-tools', [DevToolController::class, 'index'])->name('devtools.index');
    Route::post('/dev-tools/create', [DevToolController::class, 'createSomething'])->name('devtools.create');


    Route::get('/all-parties', [CommonJsonController::class, 'getAllParty'])->name('all-parties');
    Route::get('/all-sale-parties', [CommonJsonController::class, 'getAllPartiesForSale'])->name('all-sale-parties');
    Route::get('/all-shades', [CommonJsonController::class, 'getAllShades'])->name('all-shades');
    Route::get('/all-batches', [CommonJsonController::class, 'getAllBatches'])->name('all-batches');
    Route::get('/all-bank-accounts', [CommonJsonController::class, 'getAllBankAccount'])->name('all-bank-accounts');
});


require __DIR__ . '/auth.php';