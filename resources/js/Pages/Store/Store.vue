
<template>
  <Head title="Store" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('storeInventory') }} 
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
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('storeInventoryList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
          <button @click.prevent="printOp" type="button" class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- Filter block with transition -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-4">
              <div>
                <label class="form-label">Branch</label>
                <Multiselect v-model="selectedBranchFilter" :options="props.branches" label="name" track-by="id"
                  placeholder="Select Branch" />
              </div>
              <div>
                <label class="form-label">Product</label>
                <Multiselect v-model="selectedProductFilter" :options="props.products" label="name" track-by="id"
                  placeholder="Select Product" />
              </div>
              <div>
                <label class="form-label">Shade</label>
                <Multiselect v-model="selectedShadeFilter" :options="props.shades" label="name" track-by="id"
                  placeholder="Select Shade" />
              </div>
             
            </div>
            <div class="flex justify-end mt-4 gap-2">
 
              <button @click="resetFilters" class="ti-btn ti-btn-warning-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>             <button @click="applyFilters" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>

        <!-- Table wrapped in PrintLayout -->
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start">SN</th>
                  <th scope="col" class="text-center">Branch</th>
                  <th scope="col" class="text-center">Product</th>
                  <th scope="col" class="text-center" style="text-align: right !important;">Average Buy Price</th>
                  <th scope="col" class="text-center" style="text-align: right !important;">Last Buy Price</th>
                  <th scope="col" class="text-center" style="text-align: right !important;">Average Sale Price</th>
                  <th scope="col" class="text-center" style="text-align: right !important;">Last Sale Price</th>
                  <th scope="col" class="text-center" style="text-align: right !important;">Average MRP</th>
                  <th scope="col" class="text-center" style="text-align: right !important;">Minimum Stock</th>
                  <th scope="col" class="text-center" style="text-align: right !important;">Stock Quantity</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(store, index) in props.data" :key="store.id" class="border-b border-defaultborder">
                  <th>{{ index + 1 }}</th>
                  <td>{{ store.branch?.branch_name || 'N/A' }}</td>
                  <td>{{ store.product?.product_name || 'N/A' }}</td>
                  <td style="text-align: right !important;">{{ store.average_buy_price?.toFixed(2) || '0.00' }} {{ currencySymbol }}</td>
                  <td style="text-align: right !important;">{{ store.last_buy_price?.toFixed(2) || '0.00' }} {{ currencySymbol }}</td>
                  <td style="text-align: right !important;">{{ store.average_sale_price?.toFixed(2) || '0.00' }} {{ currencySymbol }}</td>
                  <td style="text-align: right !important;">{{ store.last_sale_price?.toFixed(2) || '0.00' }} {{ currencySymbol }}</td>
                  <td style="text-align: right !important;">{{ store.average_mrp?.toFixed(2) || '0.00' }} {{ currencySymbol }}</td>

                  <td style="text-align: right !important;">{{ store.minimum_stock_quantity }}</td>
                  <td class="text-success" style="text-align: right !important; font-weight: bold !important; font-size: 16px;">{{ store.stock_quantity }}</td>
                </tr>
                <tr v-if="props.data.length === 0">
                  <td colspan="10" class="text-center py-4">No store records found.</td>
                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>
      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, watch } from 'vue';
import { Link, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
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
  shades: Array,
  filters: Object,
});

const showFilter = ref(false);
const selectedBranchFilter = ref(null);
const selectedProductFilter = ref(null);
const selectedShadeFilter = ref(null);
const selectedStatusFilter = ref(null);

const statusOptions = [
  { value: 1, label: 'Active' },
  { value: 0, label: 'Inactive' },
  { value: 9, label: 'Deleted' },
];

const filters = reactive({
  branch_id: props.filters?.branch_id || null,
  product_id: props.filters?.product_id || null,
  shade_id: props.filters?.shade_id || null,
  status: props.filters?.status || null,
});

// Watchers for Multiselect
watch(selectedBranchFilter, (val) => {
  filters.branch_id = val?.id || null;
});
watch(selectedProductFilter, (val) => {
  filters.product_id = val?.id || null;
});
watch(selectedShadeFilter, (val) => {
  filters.shade_id = val?.id || null;
});
watch(selectedStatusFilter, (val) => {
  filters.status = val?.value || null;
});

const printOp = () => {
  window.print();
};

const applyFilters = () => {
  router.get(route('stores.index'), filters, { preserveState: true });
};

const resetFilters = () => {
  Object.assign(filters, {
    branch_id: null,
    product_id: null,
    shade_id: null,
    status: null,
  });
  selectedBranchFilter.value = null;
  selectedProductFilter.value = null;
  selectedShadeFilter.value = null;
  selectedStatusFilter.value = null;
  applyFilters();
};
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

@media print {
  .no-print,
  .no-print * {
    display: none !important;
  }

  .table {
    width: 100%;
    border-collapse: collapse;
  }

  .table th,
  .table td {
    border: 1px solid #000;
    padding: 8px;
    text-align: left;
  }

  .table thead {
    display: table-header-group;
  }

  .table tbody {
    display: table-row-group;
  }
}
</style>
