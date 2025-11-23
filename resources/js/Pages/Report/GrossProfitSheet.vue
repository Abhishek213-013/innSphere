<template>
  <Head title="GrossProfit Sheet" />
  <CustomLayout>
    <!-- Page Header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('grossProfitSheet') }} 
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

    <div class="box p-4">
      <!-- Filter Section -->
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('grossProfitSheet') }}</div>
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

      <transition name="slide-fade">
        <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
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
      <div class="grid grid-cols-12 gap-6  no-print">
        
        <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-6 md:col-span-6 col-span-12">
          <div class="box custom-box">
            <div class="box-body bg-warning/10 rounded-md">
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
                    <span class="flex-grow">SALE REVENUE</span>
                  </div>
                  <div class="flex flex-wrap items-center justify-between">
                    <div class="">
                      <h5 class="font-semibold mb-0">{{ (props.cardData.sale_quantity) ?? 0 }}</h5>
                      <p class="text-[.65rem]  text-[#8c9097] dark:text-white/50">QUANTITY</p>
                    </div>
                    <div class="">
                      <h5 class="font-semibold mb-0">{{ props.cardData.sale_value ?? 0 }} </h5>
                      <p class="text-[.65rem]  text-[#8c9097] dark:text-white/50">PRICE</p>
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
                    <svg xmlns="http://www.w3.org/2000/svg" class="fill-danger" viewBox="0 0 128 128">
                      <path d="M64 128C28.7 128 0 99.3 0 64S28.7 0 64 0s64 28.7 64 64-28.7 64-64 64z" />
                      <path fill="#fff"
                        d="M20.8 89.3c1.4-4.1 2.7-7.9 4.1-11.8.1-.4.9-.7 1.3-.7 2.3-.1 4.7 0 7 0H79c1.2 0 1.8-.4 2.1-1.5 2.5-7.5 5.2-15 7.8-22.5.1-.4.2-.8.4-1.4H33.8c1.4-4.2 2.8-8.1 4.1-12 .1-.3.7-.6 1.1-.6 1.4-.1 2.8 0 4.2 0 18.8 0 37.6.1 56.3-.1 5.6-.1 11.6 4.3 9.2 12.5-1.8 6.1-4.1 12.1-6.2 18.2-.7 2.1-1.4 4.1-2.1 6.2-2.6 7.2-7.9 11.6-15.2 13.6-.7.2-1.4.2-2.1.2H22.3c-.4-.1-.8-.1-1.5-.1z" />
                      <path fill="#fff"
                        d="M55.9 58.1c-1.4 4-2.8 7.7-4.2 11.4-.1.3-.7.5-1 .5H19.2c-.1 0-.3-.1-.6-.2 1.3-3.7 2.6-7.3 4-10.9.1-.3.7-.7 1-.7 10.7-.1 21.4-.1 32.3-.1z" />
                    </svg>
                  </span>
                </div>
                <div class="flex-grow">
                  <div class="flex flex-wrap items-center justify-between text-[.875rem] mb-1">
                    <span class="flex-grow">COST OF GOODS</span>
                  </div>
                  <div class="flex flex-wrap items-center justify-between">
                    <div class="">
                      <h5 class="font-semibold mb-0">{{ props.cardData.sale_quantity ?? 0 }}</h5>
                      <p class="text-[.65rem]  text-[#8c9097] dark:text-white/50">QUANTITY</p>

                    </div>
                    <div class="">
                      <h5 class="font-semibold mb-0">{{ props.cardData.sale_purchase_value ?? 0 }}</h5>
                      <p class="text-[.65rem]  text-[#8c9097] dark:text-white/50">PRICE</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        
        <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-6 md:col-span-6 col-span-12">
          <div class="box custom-box">
            <div class="box-body bg-success/10 rounded-md">
              <div class="flex items-start">
                <div class="me-4">
                  <span class="avatar avatar-sm shadow-sm !rounded-full">
                    <svg xmlns="http://www.w3.org/2000/svg" class="fill-warning" viewBox="0 0 128 128">
                      <path d="M64 128C28.7 128 0 99.3 0 64S28.7 0 64 0s64 28.7 64 64-28.7 64-64 64z" />
                      <path fill="#fff"
                        d="M63.8 22.6c3.7-.1 7.2.6 10.2 2.7 1.4.9 2.4.8 3.6-.5 2.4-2.6 5-5 7.5-7.6.9-.9 1.8-1.5 2.9-.2 1.1 1.1.8 2-.2 2.9-2.6 2.6-5 5.2-7.6 7.8-1.1 1.1-1.3 1.9-.5 3.3 5.8 10.4 2.9 22.5-8.6 28.1-1.1.5-2.3.8-3.5 1-1.4.3-1.9 1-1.9 2.5.1 3 .1 6 0 8.9 0 1.6.5 2.3 2.1 2.7 6.2 1.5 10.6 5.2 13.3 10.9 2.6 5.5 1.9 15.4-3.8 21.3-4.8 4.9-13.2 6.9-19.5 4.4-7.5-3-12.1-9.6-12.2-17.5-.1-9.6 5.1-16.4 14.3-19 1.4-.4 2.2-1 2.1-2.5-.1-3.4 0-6.8-.2-10.2 0-.6-1.1-1.4-1.8-1.6-6-1.6-10.4-5.2-12.9-10.8-5.6-13 4.3-27.4 16.7-26.6zM79 92.8c0-7.9-6.9-15.1-14.5-15.1-8-.1-15.3 7-15.4 15-.1 7.9 7.3 15.6 14.9 15.5 8.1-.1 15-7.2 15-15.4zM49.3 41.1c0 8.6 6.6 15.6 14.9 15.6 7.7 0 14.8-7.1 14.8-15.1 0-7.4-5.5-15.2-14.7-15-8.4.1-14.9 6.3-15 14.5z" />
                    </svg>
                  </span>
                </div>
                <div class="flex-grow">
                  <div class="flex flex-wrap items-center justify-between text-[.875rem] mb-1">
                    <span class="flex-grow"> {{ (props.cardData.sale_value - props.cardData.sale_purchase_value) < 0
                      ? 'LOSS' : 'PROFIT' }}</span>
                  </div>
                  <div class="flex flex-wrap items-center justify-between">
                    <div>
                      <h5 class="font-semibold mb-0">
                        {{ Math.abs(props.cardData.sale_value - props.cardData.sale_purchase_value) ?
                          Math.abs(props.cardData.sale_purchase_value - props.cardData.sale_value) : 0 }}
                      </h5>
                      <p class="text-[.65rem] text-[#8c9097] dark:text-white/50">
                        {{ (props.cardData.sale_value - props.cardData.sale_purchase_value) < 0 ? 'Loss' : 'Profit' }}
                          </p>
                    </div>
                  </div>
                </div>
              </div>

            </div>
          </div>
        </div>

        <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-6 md:col-span-6 col-span-12 ">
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
                    <div class="">
                      <h5 class="font-semibold mb-0">{{ (props.cardData.net_quantity) ?? 0 }}</h5>
                      <p class="text-[.65rem]  text-[#8c9097] dark:text-white/50">QUANTITY</p>

                    </div>
                    <div class="">
                      <h5 class="font-semibold mb-0">{{ props.cardData.stock_value ?? 0 }}</h5>
                      <p class="text-[.65rem]  text-[#8c9097] dark:text-white/50">PRICE</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        
      </div>

      <!-- Gross Profit Table -->
      <PrintLayout>
        <div class="table-responsive">
          <!--<table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th scope="col" class="text-start border border-gray-300">SN</th>
                <th scope="col" class="text-start border border-gray-300">Date</th>
                <th scope="col" class="text-start border border-gray-300">Invoice</th>
                <th scope="col" class="text-start border border-gray-300">Qty</th>
                <th scope="col" class="text-start border border-gray-300">Purchase Value</th>
                <th scope="col" class="text-start border border-gray-300">Sale Value</th>
                <th scope="col" class="text-start border border-gray-300">Gross Profit</th>
              </tr>
            </thead>
            <tbody>
              <tr>
                <td class="text-start border border-gray-300"></td>
                <td :colspan="6" class="text-start border border-gray-300" style="text-">{{ props.data?.[0]?.invoice }}
                </td>
                <td class="text-start border border-gray-300">{{ formatNumber(props.data?.[0]?.balance) }} {{ currencySymbol }}</td>
              </tr>
              <tr v-for="(row, index) in (Array.isArray(props.data) ? props.data : Object.values(props.data)).slice(1)"
                :key="index" class="border-b border-defaultborder">
                <td class="text-start border border-gray-300">{{ index + 1 }}</td>
                <td class="text-start border border-gray-300">{{ row.date }}</td>
                <td class="text-start border border-gray-300">

                  <a @click="viewInvoice(row.invoice)"
                    class="text-primary hover:text-primary dark:text-primary truncate">
                    <div>
                      <div class="leading-none pb-1">
                        <span class="font-extrabold">S-INV-{{ padToSixDigits(row.invoice) }}</span>
                      </div>
                    </div>
                  </a>

                </td>
                <td class="text-start border border-gray-300">{{ formatNumber(row.quantity) }}</td>
                <td class="text-start border border-gray-300">{{ formatNumber(row.purchase_value) }} {{ currencySymbol
                  }}</td>
                <td class="text-start border border-gray-300">{{ formatNumber(row.sale_value) }} {{ currencySymbol }}
                </td>
                <td class="text-start border border-gray-300">{{ formatNumber(row.gross_profit) }} {{ currencySymbol }}
                </td>
              </tr>
              <tr v-if="props.data.length === 0">
                <td :colspan="8" class="text-center py-4">No data found. Select dates to load data.</td>
              </tr>
            </tbody>
          </table>-->
          
          
          
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th scope="col" class="text-start border border-gray-300 px-2 py-1">SN</th>
                <th scope="col" class="text-start border border-gray-300 px-2 py-1">Date</th>
                <th scope="col" class="text-start border border-gray-300 px-2 py-1">Invoice</th>
                <th scope="col" class="text-end border border-gray-300 px-2 py-1">Qty</th>
                <th scope="col" class="text-end border border-gray-300 px-2 py-1">Purchase Value</th>
                <th scope="col" class="text-end border border-gray-300 px-2 py-1">Sale Value</th>
                <th scope="col" class="text-end border border-gray-300 px-2 py-1">Gross Profit</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(invoice, index) in saleInvoices" :key="invoice.id" class="border-b border-gray-200">
                <td class="border border-gray-300 px-2 py-1">{{ index + 1 }}</td>
                <td class="border border-gray-300 px-2 py-1">{{ invoice.sale_inv_date }}</td>
                <td>
                      <a @click="viewInvoice(invoice.id)"
                    class="text-primary hover:text-primary dark:text-primary truncate">
                    <div>
                      <div class="leading-none pb-1">
                        <span class="font-extrabold">S-INV-{{ padToSixDigits(invoice.id) }}</span>
                      </div>
                    </div>
                  </a>
                </td>
                <td class="border border-gray-300 px-2 py-1 text-end">
                  {{invoice.items.reduce((sum, i) => sum + i.product_quantity, 0)}}
                </td>
                <td class="border border-gray-300 px-2 py-1 text-end">
                  {{ invoice.total_purchase_value?.toFixed(2) ?? 0 }}
                </td>
                <td class="border border-gray-300 px-2 py-1 text-end">
                  {{ invoice.sale_inv_gross_amount?.toFixed(2) ?? 0 }}
                </td>
                <td class="border border-gray-300 px-2 py-1 text-end">
                  {{ ((invoice.sale_inv_gross_amount ?? 0) - (invoice.total_purchase_value ?? 0)).toFixed(2) }}
                </td>
              </tr>
            </tbody>
            <tfoot class="font-semibold bg-gray-50 dark:bg-gray-800">
              <tr>
                <td colspan="3" class="border border-gray-300 px-2 py-1 text-end">Total</td>
                <td class="border border-gray-300 px-2 py-1 text-end">
                  {{saleInvoices.reduce((s, inv) => s + inv.items.reduce((x, i) => x + i.product_quantity, 0), 0)}}
                </td>
                <td class="border border-gray-300 px-2 py-1 text-end">
                  {{saleInvoices.reduce((s, inv) => s + (inv.total_purchase_value ?? 0), 0).toFixed(2)}}
                </td>
                <td class="border border-gray-300 px-2 py-1 text-end">
                  {{saleInvoices.reduce((s, inv) => s + (inv.sale_inv_gross_amount ?? 0), 0).toFixed(2)}}
                </td>
                <td class="border border-gray-300 px-2 py-1 text-end">
                  {{
                    saleInvoices.reduce(
                      (s, inv) => s + ((inv.sale_inv_gross_amount ?? 0) - (inv.total_purchase_value ?? 0)),
                      0
                  ).toFixed(2)
                  }}
                </td>
              </tr>
            </tfoot>
          </table>
        </div>
      </PrintLayout>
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
import { format } from 'date-fns'

const page = usePage()
const appSettings = page.props.appSettings

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'
const bkash = appSettings.bkash_acc || null
const rocket = appSettings.nagad_acc || null
const Nagad = appSettings.rocket_acc || null

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}

function padToSixDigits(num) {
  return num.toString().padStart(6, '0');
}
const viewInvoice = (id) => {
  //router.visit(route('sale_invoices.show', id));
  window.open(`/sale_invoices/${id}`, '_blank')

};

const props = defineProps({
  data: Array, // rows from backend
  cardData: Array, // rows from backend
  start_date: String,
  end_date: String,
  saleInvoices: Array,

});

const showFilter = ref(true);

const filter = reactive({
  start_date: props.start_date || '',
  end_date: props.end_date || '',
});

function applyFilter() {
  if (filter.start_date && filter.end_date) {
    router.get('/gross-profit', { start_date: filter.start_date, end_date: filter.end_date }, {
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
  router.get('/gross-profit', {}, {
    preserveState: true,
    replace: true,
  });
}

function printPage() {
  window.print();
}

function formatNumber(value) {
  return value ? Number(value).toFixed(2) : '0.00';
}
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
