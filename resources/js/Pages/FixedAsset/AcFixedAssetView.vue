<template>

    <Head title="FixedAsset" />
    <CustomLayout>
        <!-- Page Header -->
        <div class="justify-between block page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('fixedAssetView') }}
                </h3>
            </div>
            <ol class="flex items-center min-w-0 whitespace-nowrap">
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/dashboard">
                        {{ $t('dashboard') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/ac-cash-book">
                        {{ $t('cashBook') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/bank-books">
                        {{ $t('bankBook') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>

                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/transaction">
                        {{ $t('sale') }}
                    </a>
                </li>
            </ol>
        </div>

        {{}}

        <!-- Print Layout -->
        <PrintLayout>
            <div class="box">
                <!-- Print Button -->
                <div class="flex justify-end box-header no-print">
                    <button @click.prevent="printPage" type="button"
                        class="px-3 py-2 text-sm font-medium ti-btn ti-btn-teal-full">
                        <i class="ti ti-printer text-[0.8rem]"></i>
                    </button>
                </div>

                <div class="box-body">
                    <!-- Asset Header -->
                    <div class="flex justify-between mb-4">
                        <div>
                            <h6 class="font-semibold">FIXED ASSET DETAILS</h6>
                            <p><strong>Asset ID:</strong> {{ padToSixDigits(fixedAsset?.id) }}</p>
                            <p><strong>Source Type:</strong>
                                {{ fixedAsset?.fixed_asset_source_type == 1 ? 'Investment' : 'Purchase' }}
                            </p>
                            <p><strong>Asset Date:</strong> {{ formatDate(fixedAsset?.fixed_asset_date) }}</p>
                            <p><strong>Note:</strong> {{ fixedAsset?.fixed_asset_note || 'N/A' }}</p>
                        </div>

                        <!-- User Info -->
                        <div class="text-end">
                            <h6 class="font-semibold">CREATED BY</h6>
                            <p><strong>Name:</strong> {{ fixedAsset?.create_by?.name }} || {{
                                fixedAsset?.create_by?.role }}</p>
                            <p><strong>Created Date:</strong> {{ formatDate(fixedAsset?.created_at) }}</p>

                            <h6 class="font-semibold">UPDATED BY</h6>
                            <p><strong>Name:</strong> {{ fixedAsset?.update_by?.name }} || {{
                                fixedAsset?.update_by?.role }}</p>
                            <p><strong>Updated Date:</strong> {{ formatDate(fixedAsset?.updated_at) }}</p>

                            <h6 class="font-semibold">PRINT BY</h6>
                            <p><strong>Name:</strong> {{ loggedInUser?.name }} || {{ loggedInUser?.role }}</p>
                            <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
                        </div>
                    </div>

                    <!-- Asset List -->
                    <div class="mb-4">
                        <div class="text-center">
                            <h6 class="mb-2 font-semibold">ASSET SUMMARY</h6>
                        </div>
                        <table class="w-full border border-collapse border-gray-300">
                            <thead>
                                <tr>
                                    <th class="w-12 px-2 border border-gray-300 text-start">SN</th>
                                    <th class="px-2 border border-gray-300 text-start">Asset Type</th>
                                    <th class="px-2 border border-gray-300 text-start">Name</th>
                                    <th class="w-24 px-2 text-center border border-gray-300">Lifespan</th>
                                    <th class="w-24 px-2 text-center border border-gray-300">Dep. %</th>
                                    <th class="w-32 px-2 border border-gray-300 text-end">Quantity</th>
                                    <th class="w-32 px-2 border border-gray-300 text-end">Price</th>
                                    <th class="w-32 px-2 border border-gray-300 text-end">Value</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(row, index) in fixedAsset?.fixed_asset_lists" :key="row.id">
                                    <td class="px-2 border border-gray-300 text-start">{{ index + 1 }}</td>
                                    <td class="px-2 border border-gray-300 text-start">
                                        {{ row.fixed_asset_type?.fixed_asset_type_title }}
                                    </td>
                                    <td class="px-2 border border-gray-300 text-start">{{ row.fixed_asset_name }}</td>
                                    <td class="px-2 text-center border border-gray-300">{{ row.fixed_asset_life_year ||
                                        '-' }}</td>
                                    <td class="px-2 text-center border border-gray-300">{{
                                        row.fixed_asset_yearly_depriciation_percent || '-' }}</td>
                                    <td class="px-2 text-center border border-gray-300">{{ row.fixed_asset_list_quantity
                                        || '1' }}</td>
                                    <td class="px-2 border border-gray-300 text-end">
                                        {{ currencySymbol }} {{ (row.fixed_asset_list_price).toFixed(decimalPoints) }}
                                    </td>
                                    <td class="px-2 border border-gray-300 text-end">
                                        {{ currencySymbol }} {{ (row.fixed_asset_list_price *
                                            (row.fixed_asset_list_quantity || 1)).toFixed(decimalPoints) }}
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="7" class="px-2 font-bold border border-gray-300 text-end">Total:</td>
                                    <td class="px-2 font-bold border border-gray-300 text-end">
                                        {{ currencySymbol }} {{ (fixedAsset?.fixed_asset_price).toFixed(decimalPoints)
                                        }}
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <!-- Signatures -->
                    <div class="flex justify-between pt-4">
                        <div>
                            <h6 class="mb-7">Authorized Signature</h6>
                            <p>............................</p>
                            <p class="font-semibold">{{ companyName[0].company_name }}</p>
                        </div>
                        <div class="text-end">
                            <h6 class="mb-7">Accountant Signature</h6>
                            <p>............................</p>
                            <p class="font-semibold">{{ loggedInUser?.name }}</p>
                        </div>
                    </div>
                </div>
            </div>
        </PrintLayout>
    </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { defineProps } from 'vue';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import { usePage } from '@inertiajs/vue3';
import { format } from 'date-fns';

const page = usePage();
const appSettings = page.props.appSettings;

const currencySymbol = appSettings.currency_symbol;
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy';
const decimalPoints = appSettings.point_length || 2


//function formatNumber(value) {
//  if (value === null || value === undefined || isNaN(value)) {
//    return (0).toFixed(pointLengthFormat);
//  }
//  return Number(value).toFixed(pointLengthFormat);
//}

function formatDate(val) {
    if (!val || isNaN(new Date(val))) return 'N/A';
    return format(new Date(val), `${dateFormat} HH:mm`);
}

const padToSixDigits = (num) => {
    return num ? num.toString().padStart(6, '0') : '000000';
};

const props = defineProps({
    fixedAsset: Object,    // with ->lists relation
    loggedInUser: Object,
    companyName: Array
});

const printPage = () => {
    window.print();
};
</script>

<style scoped>
@media print {

    .no-print,
    .no-print * {
        display: none !important;
    }

    #printArea {
        display: block !important;
        width: 100%;
        margin: 0;
        padding: 0.5in;
    }
}
</style>
