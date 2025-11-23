<script setup>
import { ref, reactive, watch } from "vue";
import { router, usePage, Link } from "@inertiajs/vue3";
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import CustomLayout from "@/Layouts/CustomLayout.vue";
import { format } from "date-fns";
import { Head } from '@inertiajs/vue3';

const page = usePage();
const props = defineProps({
    assetLists: Array,
    filters: Object,
    assetTypes: Array, // Pass from controller if needed
});

const showFilter = ref(false);
const isSubmit = ref(false);
const selectedType = ref();

const filters = reactive({
    asset_type: props.filters.asset_type || "",
    min_price: props.filters.min_price || "",
    max_price: props.filters.max_price || "",
    lifespan: props.filters.lifespan || "",
});

const applyFilter = () => {
    router.get(
        route("fixed-asset-list.fixedAssetList"),
        { ...filters },
        { preserveState: true, replace: true }
    );
}

const resetFilter = () => {
    filters.asset_type = '';
    filters.min_price = '';
    filters.max_price = '';
    filters.lifespan = '';

    selectedType.value = null;

    applyFilter()
}

// 🔎 Fetch on filter change
//watch(filters, () => {

//});

watch(selectedType, val => filters.value.asset_type = val?.id || null);

</script>

<template>

    <Head title="FixedAsset List" />
    <CustomLayout>
        <div class="block justify-between page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('fixedAsset') }}
                </h3>
            </div>
            <ol class="flex items-center whitespace-nowrap min-w-0">
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/dashboard">
                        {{ $t('dashboard') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/fixed-asset-types">
                        {{ $t('fixedAssetType') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/fixed-assets">
                        {{ $t('fixedAsset') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>

                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/transaction">
                        {{ $t('sale') }}
                    </a>
                </li>
            </ol>
        </div>
        <div class="box">
            <div class="box-header justify-between items-center no-print">
                <div class="box-title text-lg font-semibold">{{ $t('fixedAssetList') }}</div>
                <div class="prism-toggle flex gap-2">
                    <!--<button @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>-->
                </div>
            </div>

            <div class="box-body">
                <!-- Filter block with transition -->
                <transition name="slide-fade">
                    <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4  no-print">
                        <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
                            <div class="">
                                <label class="form-label required">Source Type</label>
                                <Multiselect required v-model="filters.asset_type" :options="props.assetTypes"
                                    label="fixed_asset_type_title" placeholder="Select Type" />
                            </div>
                            <div class="">
                                <label class="form-label">Min Price</label>
                                <input v-model="filters.min_price" type="number" class="form-control"
                                    placeholder="Min" />
                            </div>

                            <div class="">
                                <label class="form-label">Max Price</label>
                                <input v-model="filters.max_price" type="number" class="form-control"
                                    placeholder="Max" />
                            </div>

                            <div class="">
                                <label class="form-label">Lifespan (Years)</label>
                                <input v-model="filters.lifespan" type="number" class="form-control"
                                    placeholder="Years" />
                            </div>

                        </div>

                        <div class="flex justify-end mt-4 gap-2">
                            <button @click="resetFilter()" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                                <i class="ti ti-refresh me-1"></i> Reset
                            </button>
                            <button @click="applyFilter()" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
                                <i class="ti ti-search me-1"></i> Search
                            </button>
                        </div>
                    </div>
                </transition>
                <PrintLayout>
                    <div class="table-responsive">
                        <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th class="text-start px-2">SN</th>
                                    <th class="text-start px-2">Asset Type</th>
                                    <th class="text-start px-2">Name</th>
                                    <th class="text-start px-2">Lifespan</th>
                                    <th class="text-start px-2">Depreciation %</th>
                                    <th class="text-start px-2">Quantity</th>
                                    <th class="text-start px-2">Price</th>
                                    <th class="text-start px-2">Value</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(asset, index) in props.assetLists" :key="asset.id"
                                    class="border-b border-defaultborder">
                                    <td>{{ index + 1 }}</td>
                                    <td>{{ asset.fixed_asset_type?.fixed_asset_type_title || 'N/A' }}</td>
                                    <td>{{ asset.fixed_asset_name }}</td>
                                    <td>{{ asset.fixed_asset_life_year }}</td>
                                    <td>{{ asset.fixed_asset_yearly_depriciation_percent }}%</td>
                                    <td>{{ asset.fixed_asset_list_quantity }}</td>
                                    <td>{{ asset.fixed_asset_list_price }}</td>
                                    <td>{{ asset.fixed_asset_list_price * (asset.fixed_asset_list_quantity || 1) }}</td>
                                </tr>
                                <tr v-if="props.assetLists.length === 0">
                                    <td colspan="8" class="text-center text-gray-500 py-3">
                                        No records found.
                                    </td>
                                </tr>
                            </tbody>
                            <!-- Footer Totals -->
                            <tfoot v-if="props.assetLists.length > 0">
                                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                                    <td colspan="7" class="text-right px-2">Total</td>
                                    <td class="px-2">
                                        {{ currencySymbol }}
                                        {{props.assetLists.reduce((sum, asset) => sum + ((asset.fixed_asset_list_price *
                                            (asset.fixed_asset_list_quantity || 1)) || 0),
                                        0).toFixed(decimalPoints) }}
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </PrintLayout>
            </div>

            <div class="box-footer hidden border-t-0  no-print"></div>
        </div>
    </CustomLayout>
</template>
