<template>
  <Head title="StockReport" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('stockReport') }} 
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
        <div class="box-title text-lg font-semibold">{{ $t('stockList') }}</div>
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
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-2 gap-4">
              <div>
                <label class="form-label">Start Date</label>
                <input type="date" v-model="filter.start_date" class="form-control" />
              </div>
              <div>
                <label class="form-label">End Date</label>
                <input type="date" v-model="filter.end_date" class="form-control" />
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

        <PrintLayout>
          <!-- Summary Cards -->
          <div v-if="props.summary?.total_products !== undefined" class="grid grid-cols-12 gap-6 mb-6 no-print">
            <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-6 md:col-span-6 col-span-12">
              <div class="box custom-box">
                <div class="box-body bg-primary/10 rounded-md">
                  <div class="flex items-start">
                    <div class="me-4">
                      <span class="avatar avatar-sm shadow-sm !rounded-full">
                        <svg xmlns="http://www.w3.org/2000/svg" class="fill-info" viewBox="0 0 128 128">
                          <path d="M64 128C28.7 128 0 99.3 0 64S28.7 0 64 0s64 28.7 64 64-28.7 64-64 64z" />
                          <path fill="#fff"
                            d="M94.3 71.4c-.5-3.6-2.3-6.4-5.4-8.2-1.4-.8-3.1-1.4-4.7-2.1.2-.1.3-.3.4-.3 7.9-4.1 7.2-16.3 1.5-20.5-2.3-1.7-4.9-2.8-7.7-3.4-2-.4-3.9-.7-6-1.1 0-3.5.1-8.5.1-12.4H65c0 3.8-.1 8.7-.1 12.1H59c0-3.5 0-8.3.1-12.1h-7.4c0 4-.1 8.8-.1 12.3-5.1 0-10-.1-15-.1 0 2.7 0 5.3-.1 7.9h3c.9 0 1.9 0 2.8.1 2.6.2 3.9 1.6 3.9 4.2l-.3 31.9c0 2.3-1 3.3-3.3 3.3h-5c-.5 3-1 5.9-1.6 8.9 5 .1 10 .1 15 .2 0 3.8 0 8.7-.1 12.7h7.4c0-4 .1-8.7.1-12.5 2.1.1 4 .1 5.9.2 0 3.8-.1 8.4-.1 12.3h7.4c0-4 .1-8.7.1-12.4.3 0 .5-.1.6-.1 3.5-.6 7.2-.9 10.6-1.7 4.5-1.1 8.1-3.7 9.9-8.2 1.7-3.6 2-7.2 1.5-11zM59 44.3c4.6 0 9.1-.4 13.4 1.5 2.8 1.2 4.2 3.5 4 6.3-.2 2.9-1.9 5-4.8 6-4.1 1.3-8.3 1.3-12.7 1.1 0-5 .1-9.8.1-14.9zm16.2 37.1c-4.1 1.8-8.5 1.8-12.8 1.9-1.2 0-2.4-.1-3.8-.1.1-5.5.1-10.9.2-16.4 5.6 0 11.2-.4 16.5 1.9 2.7 1.2 4.3 3.3 4.3 6.4 0 3.1-1.6 5.1-4.4 6.3z" />
                        </svg>
                      </span>
                    </div>
                    <div class="flex-grow">
                      <div class="flex flex-wrap items-center justify-between text-[.875rem] mb-1">
                        <span class="flex-grow">CURRENT STOCK</span>
                      </div>
                      <div class="flex flex-wrap items-center justify-between">
                        <div>
                          <h5 class="font-semibold mb-0">{{ formatNumber(props.summary.total_in_quantity) -
                            formatNumber(props.summary.total_out_quantity) }}</h5>
                          <p class="text-[.65rem] text-[#8c9097] dark:text-white/50">COUNT</p>
                        </div>

                        <div>
                          <h5 class="font-semibold mb-0">{{ formatNumber(props.summary.total_in_value) -
                            formatNumber(props.summary.total_out_value) }}</h5>
                          <p class="text-[.65rem] text-[#8c9097] dark:text-white/50">PRICE</p>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
            <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-6 md:col-span-6 col-span-12">
              <div class="box custom-box">
                <div class="box-body bg-info/10 rounded-md">
                  <div class="flex items-start">
                    <div class="me-4">
                      <span class="avatar avatar-sm shadow-sm !rounded-full">
                        <svg xmlns="http://www.w3.org/2000/svg" class="fill-success" viewBox="0 0 128 128">
                          <path d="M64 128C28.7 128 0 99.3 0 64S28.7 0 64 0s64 28.7 64 64-28.7 64-64 64z" />
                          <path fill="#fff"
                            d="M65.2 87.2v22.7l28.1-39.5zM92.3 63.1l-27.1-45v32.7zM65.2 53.3v28l26.9-15.7zM35.8 63.1l27-45v32.7zM62.8 53.3v28L35.9 65.6zM62.8 87.2v22.7L34.7 70.4z" />
                        </svg>
                      </span>
                    </div>
                    <div class="flex-grow">
                      <div class="flex flex-wrap items-center justify-between text-[.875rem] mb-1">
                        <span class="flex-grow">IN STOCK</span>
                      </div>
                      <div class="flex flex-wrap items-center justify-between">
                        <div>
                          <h5 class="font-semibold mb-0">{{ formatNumber(props.summary.total_products) -
                            formatNumber(props.summary.stock_out_count) - formatNumber(props.summary.shortage_count) }}
                          </h5>
                          <p class="text-[.65rem] text-[#8c9097] dark:text-white/50">QUANTITY</p>
                        </div>
                        <!--<div>
                          <h5 class="font-semibold mb-0">{{ formatCurrency(props.summary.total_in_value) }}</h5>
                          <p class="text-[.65rem] text-[#8c9097] dark:text-white/50">VALUE</p>
                        </div>-->
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
            <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-6 md:col-span-6 col-span-12">
              <div class="box custom-box">
                <div class="box-body bg-danger/10 rounded-md">
                  <div class="flex items-start">
                    <div class="me-4">
                      <span class="avatar avatar-sm shadow-sm !rounded-full">
                        <svg xmlns="http://www.w3.org/2000/svg" class="fill-danger" viewBox="0 0 128 128">
                          <path d="M64 128C28.7 128 0 99.3 0 64S28.7 0 64 0s64 28.7 64 64-28.7 64-64 64z" />
                          <path fill="#fff"
                            d="M64 20c-24.3 0-44 19.7-44 44s19.7 44 44 44c9.4 0 18-3 24.9-8.1 1.1-.8 1.3-2.3.5-3.4-.8-1.1-2.3-1.3-3.4-.5C80.2 99.7 72.3 102 64 102c-20.9 0-38-17.1-38-38s17.1-38 38-38 38 17.1 38 38c0 8.3-2.7 16.2-7.6 22.7-.9 1.2-.6 2.7.6 3.6 1.2.9 2.7.6 3.6-.6C104.6 81.8 108 73.1 108 64c0-24.3-19.7-44-44-44z" />
                        </svg>
                      </span>
                    </div>
                    <div class="flex-grow">
                      <div class="flex flex-wrap items-center justify-between text-[.875rem] mb-1">
                        <span class="flex-grow">STOCK OUT</span>
                      </div>
                      <div class="flex flex-wrap items-center justify-between">
                        <div>
                          <h5 class="font-semibold mb-0">{{ formatNumber(props.summary.stock_out_count) }}</h5>
                          <p class="text-[.65rem] text-[#8c9097] dark:text-white/50">PRODUCTS</p>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
            <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-6 md:col-span-6 col-span-12">
              <div class="box custom-box">
                <div class="box-body bg-warning/10 rounded-md">
                  <div class="flex items-start">
                    <div class="me-4">
                      <span class="avatar avatar-sm shadow-sm !rounded-full">
                        <svg xmlns="http://www.w3.org/2000/svg" class="fill-warning" viewBox="0 0 128 128">
                          <path d="M64 128C28.7 128 0 99.3 0 64S28.7 0 64 0s64 28.7 64 64-28.7 64-64 64z" />
                          <path fill="#fff"
                            d="M64 20c-24.3 0-44 19.7-44 44s19.7 44 44 44 44-19.7 44-44-19.7-44-44-44zm0 82c-20.9 0-38-17.1-38-38s17.1-38 38-38 38 17.1 38 38-17.1 38-38 38zm0-12c14.4 0 26-11.6 26-26S78.4 38 64 38 38 49.6 38 64s11.6 26 26 26z" />
                        </svg>
                      </span>
                    </div>
                    <div class="flex-grow">
                      <div class="flex flex-wrap items-center justify-between text-[.875rem] mb-1">
                        <span class="flex-grow">SHORTAGE</span>
                      </div>
                      <div class="flex flex-wrap items-center justify-between">
                        <div>
                          <h5 class="font-semibold mb-0">{{ formatNumber(props.summary.shortage_count) }}</h5>
                          <p class="text-[.65rem] text-[#8c9097] dark:text-white/50">PRODUCTS</p>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Detailed StoreLog Table -->
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start border border-gray-300">SN</th>
                  <th scope="col" class="text-start border border-gray-300">Branch</th>
                  <th scope="col" class="text-start border border-gray-300">Product</th>
                  <!--<th scope="col" class="text-start border border-gray-300">Reference</th>-->
                  <!--<th scope="col" class="text-start border border-gray-300">In Qty</th>-->
                  <!--<th scope="col" class="text-start border border-gray-300">Out Qty</th>-->
                  <!--<th scope="col" class="text-start border border-gray-300">Buy Price</th>-->
                  <th scope="col" class="text-start border border-gray-300">Avg Buy Price</th>
                  <th scope="col" class="text-start border border-gray-300">Sale Price</th>
                  <th scope="col" class="text-start border border-gray-300">Created At</th>
                  <th scope="col" class="text-start border border-gray-300">Total Stock</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(log, index) in props.data" :key="index" class="border-b border-defaultborder">
                  <td class="text-start border border-gray-300">{{ index + 1 }}</td>
                  <td class="text-start border border-gray-300">{{ log.branch?.branch_name || 'N/A' }}</td>
                  <td class="text-start border border-gray-300">{{ log.product || 'N/A' }}</td>
                  <!--<td class="text-start border border-gray-300">
                    <div class="leading-none pb-1">
                      <span class="font-extrabold">{{ log.last_reference || 'N/A' }}</span>
                    </div>
                    <div class="leading-none">
                      <a v-if="log.last_reference == 'purchase_invoice'"
                        @click="viewInvoice(log.last_reference, log.last_reference_id)" target="_blank"
                        class="text-success hover:text-success dark:text-success truncate">
                        <span class="text-[0.6875rem] font-bold">P-INV-{{ padToSixDigits(log.last_reference_id)
                          }}</span>
                      </a>
                      <a v-if="log.last_reference == 'sale_invoice'"
                        @click="viewInvoice(log.last_reference, log.last_reference_id)" target="_blank"
                        class="text-warning hover:text-warning dark:text-warning truncate">
                        <span class="text-[0.6875rem] font-bold">S-INV-{{ padToSixDigits(log.last_reference_id)
                          }}</span>
                      </a>
                    </div>
                  </td>
                  <td class="text-start border border-gray-300 text-success font-bold">
                    {{ formatNumber(log.last_in_qty) }}
                  </td>
                  <td class="text-start border border-gray-300 text-warning font-bold">
                    {{ formatNumber(log.last_out_qty) }}
                  </td>-->
                  <!--<td class="text-start border border-gray-300">{{ formatCurrency(log.last_buy_price) }}</td>-->
                  <td class="text-start border border-gray-300">{{ formatCurrency(log.last_avg_buy_price) }}</td>
                  <td class="text-start border border-gray-300">{{ formatCurrency(log.last_sale_price) }}</td>
                  <td class="text-start border border-gray-300">{{ formatDate(log.last_created_at) }}</td>
                  <td class="text-start border border-gray-300 font-bold">{{ formatNumber(log.total_stock) }}</td>
                </tr>
                <tr v-if="props.data?.length === 0">
                  <td :colspan="11" class="text-center py-4">No store logs found. Select dates to load data.</td>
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
import { ref, reactive } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import { usePage } from '@inertiajs/vue3';
import { format } from 'date-fns';

const page = usePage();
const appSettings = page.props.appSettings;
const currencySymbol = appSettings.currency_symbol || 'BDT';
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy, hh:mm a';

const props = defineProps({
  filters: Object,
  summary: Object,
  data: Array,
});

const showFilter = ref(true);

const filter = reactive({
  start_date: props.filters?.start_date || '',
  end_date: props.filters?.end_date || '',
});

function applyFilter() {
  if (filter.start_date && filter.end_date) {
    router.get(route('stock-reports.index'), { start_date: filter.start_date, end_date: filter.end_date }, {
      preserveState: true,
      replace: true,
    });
  } else {
    alert('Please select start and end dates');
  }
}

function resetFilter() {
  filter.start_date = '';
  filter.end_date = '';
  router.get(route('stock-reports.index'), {}, {
    preserveState: true,
    replace: true,
  });
}

function printPage() {
  window.print();
}

function formatNumber(value) {
  return value ? Number(value).toFixed(0) : '0';
}

function formatCurrency(value) {
  return value ? `${Number(value).toFixed(2)} ${currencySymbol}` : `0.00 ${currencySymbol}`;
}

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A';
  return format(new Date(val), dateFormat);
}

function viewInvoice(type, id) {
  let url = null;
  if (type === 'purchase_invoice') {
    url = route('purchase_invoices.show', id);
  } else if (type === 'sale_invoice') {
    url = route('sale_invoices.show', id);
  }
  if (url) {
    window.open(url, '_blank');
  }
}

function padToSixDigits(num) {
  return num ? num.toString().padStart(6, '0') : '000000';
}
</script>

<style>
@media print {

  .table,
  .table th,
  .table td {
    border: 1px solid #ccc !important;
  }

  .card,
  .box {
    border: 1px solid #ccc !important;
  }
}
</style>
