<template>
  <Head title="PurchaseReturnView" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('batchClosingSheet') }} 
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
            href="/stock-reports">
            {{ $t('stockReport') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/batch-costing-sheet">
            {{ $t('batchCostingSheet') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/gross-profit">
            {{ $t('grossSaleProfit') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>                
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/day-book">
            {{ $t('dayBook') }}
          </a>
        </li>        
      </ol>
    </div>

    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('batchCostingSheet') }}</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-1 md:grid-cols-3 gap-4">
              <div class="col-span-1">
                <label class="form-label">Shade</label>
                <Multiselect v-model="selectedShade" :options="props.shades" label="shade_name" track-by="id"
                  @input="loadBatches" />
              </div>
              <div class="col-span-1">
                <label class="form-label">Batch</label>
                <Multiselect v-model="selectedBatch" :options="filteredBatches" label="batch_title" track-by="id" />
              </div>
            </div>

            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="resetFilter" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>

        <!-- Batch Information -->
        <div class="grid grid-cols-12 gap-3 mb-3">
          <div class="col-span-4">
            <table class="w-full border-collapse border border-gray-300">
              <tbody>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Name</th>
                  <td class="border border-gray-300 px-2 text-end">{{ batchInfo.batch_title }}</td>
                </tr>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Fixed Production Cost</th>
                  <td class="border border-gray-300 px-2 text-end">{{ batchInfo.batch_fixed_production_cost }} {{
                    currencySymbol }}</td>
                </tr>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Fixed Meat Cost</th>
                  <td class="border border-gray-300 px-2 text-end">{{ batchInfo.batch_fixed_cost_for_meat }} {{
                    currencySymbol }}</td>
                </tr>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Khamari Profit</th>
                  <td class="border border-gray-300 px-2 text-end">{{ batchInfo.batch_khamari_processing_fee_share }} {{
                    currencySymbol }} (%)</td>
                </tr>
              </tbody>
            </table>
          </div>
          <div class="col-span-4">
            <table class="w-full border-collapse border border-gray-300">
              <tbody>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Total Expense</th>
                  <td class="border border-gray-300 px-2 text-end">{{ profitInfo.total_expense }} {{
                    currencySymbol }}</td>
                </tr>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Total Income</th>
                  <td class="border border-gray-300 px-2 text-end">{{ profitInfo.total_income }} {{
                    currencySymbol }}</td>
                </tr>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Harvest Amount</th>
                  <td class="border border-gray-300 px-2 text-end">{{ totalHarvestAmount }} {{
                    currencySymbol }}</td>
                </tr>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Gross Profit</th>
                  <td class="border border-gray-300 px-2 text-end">{{ profitInfo.total_income + totalHarvestAmount -
                    profitInfo.total_expense }} {{
                      currencySymbol }}</td>
                </tr>
              </tbody>
            </table>
          </div>
          <div class="col-span-4 border">
            <table class="w-full border-collapse border border-gray-300">
              <tbody>
                <tr v-for="(row, index) in props.quantity" :key="index">
                  <th class="border border-gray-300 px-2 text-start">{{ row.product_name }}</th>
                  <td class="border border-gray-300 px-2 text-end"> {{ row.total_quantity }}</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
        <PrintLayout>
          <!-- Combined Data Table -->
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start border border-gray-300">SN</th>
                  <th scope="col" class="text-start border border-gray-300">Date</th>
                  <th scope="col" class="text-start border border-gray-300">Ref</th>
                  <th scope="col" class="text-start border border-gray-300">Income</th>
                  <th scope="col" class="text-start border border-gray-300">Expense</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(row, index) in props.data" :key="index" class="border-b border-defaultborder">
                  <td class="text-start border border-gray-300">{{ index + 1 }}</td>
                  <td class="text-start border border-gray-300">{{ row.date }}</td>
                  <td class="text-start border border-gray-300">{{ row.ref }}</td>
                  <td class="text-start border border-gray-300">{{ row.income }}</td>
                  <td class="text-start border border-gray-300">{{ row.expense }}</td>
                </tr>
                <tr v-if="props.data?.length == 0">
                  <td :colspan="6" class="text-center py-4">No data found. Select a shade and batch to load data.</td>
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
import { ref, reactive, watch, computed } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import { usePage } from '@inertiajs/vue3';
import { format } from 'date-fns';

const page = usePage();
const appSettings = page.props.appSettings;

const currencySymbol = appSettings.currency_symbol;
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy';

const props = defineProps({
  shades: Array,
  batches: Array,
  data: Array,
  batchInfo: Object,
  quantity: Array,
  profitInfo: Array,
  totalHarvestAmount: Number,
});

const viewInvoice = (id) => {
  router.visit(route('sale_invoices.show', id));
};

function padToSixDigits(num) {
  return num.toString().padStart(6, '0');
}

const showFilter = ref(true);
const errors = reactive({});
const selectedShade = ref(null);
const selectedBatch = ref(null);
const batches = ref(props.batches);

const filter = reactive({
  shade_id: null,
  batch_id: null,
});

function applyFilter() {
  filter.shade_id = selectedShade.value ? selectedShade.value.id : null;
  filter.batch_id = selectedBatch.value ? selectedBatch.value.id : null;
  if (filter.batch_id) {
    router.get('/batch-costing-sheet', { shade_id: filter.shade_id, batch_id: filter.batch_id }, {
      preserveState: true,
      replace: true,
    });
  } else {
    alert('Please select a batch');
  }
}

function resetFilter() {
  selectedShade.value = null;
  selectedBatch.value = null;
  filter.shade_id = null;
  filter.batch_id = null;
  router.get('/batch-costing-sheet', {}, {
    preserveState: true,
    replace: true,
  });
}

function printPage() {
  window.print();
}

function formatDate(date) {
  return format(new Date(date), dateFormat);
}

watch(selectedShade, (val) => {
  filter.shade_id = val?.id || null;
});

watch(selectedBatch, (val) => {
  filter.batch_id = val?.id || null;
});

function loadBatches() {
  if (selectedShade.value) {
    batches.value = props.batches.filter(batch => batch.shade_id === selectedShade.value.id);
  } else {
    batches.value = props.batches;
  }
}

const filteredBatches = computed(() => {
  if (!selectedShade.value) return []
  return props.batches.filter(batch => batch.shade_id == selectedShade.value.id)
})

const totalHarvestAmount = computed(() => {
  if (!props.quantity || !props.batchInfo) return 0;

  return props.quantity.reduce((sum, row) => {
    const isMeat = ["LiveStock", "Layer"].includes(row.product_name);
    const rate = isMeat
      ? props.batchInfo.batch_fixed_cost_for_meat
      : props.batchInfo.batch_fixed_production_cost;

    return sum + (row.total_quantity * rate);
  }, 0);
});
</script>

<style>
@media print {

  .table,
  .table th,
  .table td {
    border: 1px solid #ccc !important;
  }
}
</style>
```
