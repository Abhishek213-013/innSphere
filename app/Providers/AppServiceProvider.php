<?php

namespace App\Providers;

use App\Helpers\DateFormatConverter;
use App\Models\BasicSetup;
use App\Models\CompanySetup;
use Illuminate\Support\Facades\Vite;
use Illuminate\Support\ServiceProvider;
use Inertia\Inertia;

use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        Vite::prefetch(concurrency: 3);

        Inertia::share([
            'appSettings' => function () {
                $setup = BasicSetup::with('currency', 'dateFormat')->first();
                $company = CompanySetup::with(['bkash', 'rocket', 'nagad', 'tap'])->first();

                $user = Auth::user();

                if (!$user) {
                    $permissions = [];
                } elseif (session('connection') === 'tenant') {
                    // Switch to tenant db
                    config(['database.connections.tenant.database' => session('database')]);
                    DB::purge('tenant');
                    DB::reconnect('tenant');

                    $permissions = DB::connection('tenant')
                        ->table('permissions')
                        ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
                        ->join('model_has_roles', 'role_has_permissions.role_id', '=', 'model_has_roles.role_id')
                        ->where('model_has_roles.model_id', $user->getKey())
                        ->pluck('permissions.name')
                        ->toArray();
                } else {
                    $permissions = $user->getAllPermissions()->pluck('name')->toArray();
                }


                if (!$setup) {
                    return [
                        'currency_id' => null,
                        'currency_symbol' => null,
                        'dateformat_id' => null,
                        'date_format_string' => 'dd MMM yyyy',
                        'point_length' => 2,
                        'permissions' => $permissions ?? [],

                    ];
                }

                $convertedDateFormat = DateFormatConverter::toDateFnsFormat(optional($setup->dateFormat)->value ?? 'dd MMM yyyy');


                return [
                    'currency_id' => $setup->currency_id,
                    'currency_symbol' => optional($setup->currency)->value,
                    'dateformat_id' => $setup->dateformat_id,
                    'date_format_string' => $convertedDateFormat,
                    'point_length' => $setup->decimal_point_length,
                    'bkash_acc' => $company->bkash_acc ?? null,
                    'nagad_acc' => $company->nagad_acc ?? null,
                    'rocket_acc' => $company->rocket_acc ?? null,
                    'tap_acc' => $company->tap_acc ?? null,
                    'bkash_acc_info' => $company->bkash_acc ? [
                        'id' => $company->bkash_acc,
                        'bank_account_title' => optional($company->bkash)->bank_account_title,
                        'bank_account_number' => optional($company->bkash)->bank_account_number,
                    ] : null,
                    'nagad_acc_info' => $company->nagad_acc ? [
                        'id' => $company->nagad_acc,
                        'bank_account_title' => optional($company->nagad)->bank_account_title,
                        'bank_account_number' => optional($company->nagad)->bank_account_number,
                    ] : null,
                    'rocket_acc_info' => $company->rocket_acc ? [
                        'id' => $company->rocket_acc,
                        'bank_account_title' => optional($company->rocket)->bank_account_title,
                        'bank_account_number' => optional($company->rocket)->bank_account_number,
                    ] : null,
                    'tap_acc_info' => $company->tap_acc ? [
                        'id' => $company->tap_acc,
                        'bank_account_title' => optional($company->tap)->bank_account_title,
                        'bank_account_number' => optional($company->tap)->bank_account_number,
                    ] : null,
                    'permissions' => $permissions ?? [],
                ];
            },


        ]);
    }
}
