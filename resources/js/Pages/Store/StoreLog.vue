<template>
  <Head title="Store Logs" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('storeLog') }} 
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
            href="/stores">
            {{ $t('store') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/store-logs">
            {{ $t('storeLog') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/shade-store">
            {{ $t('shadeStore') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/shade-store-log">
            {{ $t('shadeStoreLog') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/sale_invoices">
            {{ $t('sale') }}
          </a>
        </li>        
      </ol>
    </div>


    <div class="box">
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('storeLogRecords') }}</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Branch</label>
                <Multiselect v-model="selectedBranch" :options="branches" label="name" track-by="id"
                  placeholder="Select Branch" />
              </div>
              <div>
                <label class="form-label">Product</label>
                <Multiselect v-model="selectedProduct" :options="products" label="name" track-by="id"
                  placeholder="Select Product" />
              </div>
              <div>
                <label class="form-label">Status</label>
                <Multiselect v-model="selectedStatus" :options="statusOptions" label="label" track-by="value"
                  placeholder="Select Status" />
              </div>
              <div>
                <label class="form-label">Reference</label>
                <Multiselect v-model="selectedReference" :options="referenceOptions" label="label" track-by="value"
                  placeholder="Select Reference" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">

              <button @click="resetFilters" class="ti-btn ti-btn-warning-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button> <button @click="applyFilters" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th class="text-start">SN</th>
                <!--<th class="text-start">ID</th>-->
                <th class="text-start">Branch</th>
                <th class="text-start">Product</th>
                <th class="text-start">Reference</th>
                <th class="text-start" style="text-align: right !important;">In Qty</th>
                <th class="text-start" style="text-align: right !important;">Out Qty</th>
                <th class="text-start" style="text-align: right !important;">Buy Price</th>
                <th class="text-start" style="text-align: right !important;">Avg Buy Price</th>
                <th class="text-start" style="text-align: right !important;">Sale Price</th>
                <th class="text-start" style="text-align: right !important;">Created At</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(log, index) in props.data" :key="log.id" class="border-b border-defaultborder">
                <th class="text-start">{{ index + 1 }}</th>
                <!--<td>{{ padToSixDigits(log.id) }}</td>-->
                <td>{{ log.branch?.branch_name || 'N/A' }}</td>
                <td>{{ log.product?.product_name || 'N/A' }}</td>
                <td>{{ log.store_log_reference || 'N/A' }}</td>
                <td class="text-success text-bolder" style="text-align: right !important;">{{ log.store_log_in_quantity
                  || '' }}</td>
                <td class="text-warning text-bolder" style="text-align: right !important;">{{ log.store_log_out_quantity
                  || '' }}</td>
                <td style="text-align: right !important;">{{ (log.product_mrp != null ?
                  log.product_mrp.toFixed(2) : '0.00') }} {{ currencySymbol }}</td>
                <td style="text-align: right !important;">{{ (log.average_buy_price != null ?
                  log.average_buy_price.toFixed(2) : '0.00') }} {{ currencySymbol }}</td>
                <td style="text-align: right !important;">{{ (log.sale_inv_item_price != null ?
                  log.sale_inv_item_price.toFixed(2) : '0.00') }} {{ currencySymbol }}</td>
                <td style="text-align: right !important;">{{ format(new Date(log.created_at), 'dd MMM yyyy') }} <small
                    class="text-orange-400">{{ format(new Date(log.created_at), 'hh:ii a') }}</small> </td>
              </tr>
              <tr v-if="props.data.length === 0">
                <td colspan="11" class="text-center py-4">No store logs found.</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, watch } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';

import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
const page = usePage()
const appSettings = page.props.appSettings

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

const props = defineProps({
  data: Array,
  branches: Array,
  products: Array,
  users: Array,
  filters: Object,
});

const showFilter = ref(false);
const selectedBranch = ref(props.filters.branch_id ? props.branches.find(b => b.id === +props.filters.branch_id) : null);
const selectedProduct = ref(props.filters.product_id ? props.products.find(p => p.id === +props.filters.product_id) : null);
const selectedStatus = ref(props.filters.status ? statusOptions.find(s => s.value === +props.filters.status) : null);
const selectedReference = ref(props.filters.store_log_reference ? referenceOptions.find(r => r.value === props.filters.store_log_reference) : null);

const statusOptions = [
  { value: 1, label: 'Delivered' },
  { value: 2, label: 'Received by Shade' },
  { value: 9, label: 'Deleted' },
];

const referenceOptions = [
  { value: 'purchase_invoice', label: 'Purchase Invoice' },
  { value: 'sale_invoice', label: 'Sale Invoice' },
  // Add other reference types if applicable
];

const applyFilters = () => {
  router.get(route('store-logs.index'), {
    branch_id: selectedBranch.value?.id || null,
    product_id: selectedProduct.value?.id || null,
    status: selectedStatus.value?.value || null,
    store_log_reference: selectedReference.value?.value || null,
  }, {
    preserveState: true,
    replace: true
  });
};

const resetFilters = () => {
  selectedBranch.value = null;
  selectedProduct.value = null;
  selectedStatus.value = null;
  selectedReference.value = null;
  applyFilters();
};

const padToSixDigits = (num) => {
  return num.toString().padStart(6, '0');
};

// Watchers to update filters
watch(selectedBranch, (val) => {
  props.filters.branch_id = val?.id || null;
});

watch(selectedProduct, (val) => {
  props.filters.product_id = val?.id || null;
});

watch(selectedStatus, (val) => {
  props.filters.status = val?.value || null;
});

watch(selectedReference, (val) => {
  props.filters.store_log_reference = val?.value || null;
});
</script>

<style scoped>
.slide-fade-enter-active,
.slide-fade-leave-active {
  transition: all 0.3s ease;
}

.slide-fade-enter-from {
  opacity: 0;
  transform: translateY(-10px);
}

.slide-fade-enter-to {
  opacity: 1;
  transform: translateY(0);
}

.slide-fade-leave-from {
  opacity: 1;
  transform: translateY(0);
}

.slide-fade-leave-to {
  opacity: 0;
  transform: translateY(-10px);
}
</style>