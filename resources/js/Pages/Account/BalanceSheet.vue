<template>

  <Head title="AccountTransactions" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex  no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          Balance Sheet</h3>

      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="javascript:void(0);">
            Dashboard
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible ">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="javascript:void(0);">
            Balance
          </a>
        </li>
      </ol>
    </div>

    <!--
    closingStock: {{ closingStock }} , <br />
    accountReceivable: {{ accountReceivable }}, <br />
    bank: {{ bank }}, <br />
    cash: {{ cash }}, <br />
    investment: {{ investment }}, <br />
    totalLoan: {{ totalLoan }}, <br />
    payable: {{ payable }}, <br />
    netProfit: {{ netProfit }},-->




    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Balance Sheet</div>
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
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4  no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="form-label">Date</label>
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
          <!-- Table always visible -->
          <table class="table-auto w-full border-collapse">

            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr>
                <th class="border px-2 text-center w-1/2">Particulars</th>
                <th class="border px-2 text-right w-1/6">Amount</th>
                <th class="border px-2 text-right w-1/6">Amount</th>
                <th class="border px-2 text-right w-1/6">Amount</th>
              </tr>
            </thead>
            <tbody>
              <tr class="">
                <td colspan="4" class="border px-2 text-center bg-warning/10" style="font-weight: 900;">Asset</td>
              </tr>
              <tr class="">
                <td class="border px-2">Current Asset</td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right"></td>
                <th class="border px-2 text-right"></th>
              </tr>
              <tr class="">
                <td class="border px-2">Stock Closing</td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right">{{ closingStock.toFixed(decimalPoint) }}</td>
                <th class="border px-2 text-right"></th>
              </tr>
              <tr class="">
                <td class="border px-2">Account Receivable</td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right">{{ accountReceivable.toFixed(decimalPoint) }}</td>
                <th class="border px-2 text-right"></th>
              </tr>
              <tr class="">
                <td class="border px-2">Cash</td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right">{{ cash.toFixed(decimalPoint) }}</td>
                <th class="border px-2 text-right"></th>
              </tr>
              <tr class="">
                <td class="border px-2">Bank</td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right">{{ bank.toFixed(decimalPoint) }}</td>
                <th class="border px-2 text-right"></th>
              </tr>

              <tr class="">
                <td class="border px-2"></td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right" style="font-weight: 900;">Total Assets</td>
                <th class="border px-2 text-right" style="font-weight: 900;">

                  <span style="display:inline-block; border-bottom:2px solid ; padding-bottom:1px;">
                    <span style="border-bottom:2px solid ;">
                      {{ (closingStock + accountReceivable + cash + bank).toFixed(decimalPoint) }}

                    </span>
                  </span>
                </th>
              </tr>
              <tr class="">
                <td colspan="4" class="border px-2 text-center bg-warning/10">Owner's Equity & Liabilities</td>
              </tr>
              <tr class="">
                <td class="border px-2">Owner's Investment</td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right">{{ investment.toFixed(decimalPoint) }}</td>
                <th class="border px-2 text-right"></th>
              </tr>
              <tr class="">
                <td class="border px-2">Net Profit</td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right">{{ netProfit.toFixed(decimalPoint) }}</td>
                <th class="border px-2 text-right"></th>
              </tr>
              <tr class="">
                <td class="border px-2">Drawing By Owner</td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right">(-) 0</td>
                <th class="border px-2 text-right"></th>
              </tr>

              <tr class="">
                <td class="border px-2">Loan</td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right">{{ totalLoan.toFixed(decimalPoint) }}</td>
                <th class="border px-2 text-right"></th>
              </tr>
              <tr class="">
                <td class="border px-2">Account Payable</td>
                <td class="border px-2 text-right"></td>
                <th class="border px-2 text-right">{{ (typeof payable === 'object' ? Object.values(payable).reduce((sum, val) => sum + val, 0) :
                          payable) }}</th>
                <th class="border px-2 text-right"></th>
              </tr>
              <template v-if="typeof payable == 'object'">
                <tr v-for="(amount, name) in payable" :key="name" class="">
                  <td class="border px-2" style="padding-left: 30px;">{{ name }}</td>
                  <td class="border px-2 text-right">{{ amount.toFixed(decimalPoint) }}</td>
                  <td class="border px-2 text-right"></td>
                  <td class="border px-2 text-right"></td>
                </tr>
              </template>
              <template v-else>
                <tr class="">
                  <td class="border px-2" style="padding-left: 30px;">Liabilities</td>
                  <td class="border px-2 text-right"></td>
                  <td class="border px-2 text-right">{{ payable.toFixed(decimalPoint) }}</td>
                  <td class="border px-2 text-right"></td>
                </tr>
              </template>
              <tr class="">
                <td class="border px-2"></td>
                <th class="border px-2 text-right"></th>
                <td class="border px-2 text-right" style="font-weight: 800;">Total Owner's Equity & Liabilities</td>
                <th class="border px-2 text-right" style="font-weight: 1000;">
                  <span style="display:inline-block; border-bottom:2px solid ; padding-bottom:0px;">
                    <span style="border-bottom:2px solid ;">
                      {{(investment + totalLoan +
                        (typeof payable === 'object' ? Object.values(payable).reduce((sum, val) => sum + val, 0) :
                          payable) +
                        netProfit).toFixed(decimalPoint)}}
                    </span>
                  </span>

                </th>
              </tr>

            </tbody>
            <tfoot class="bg-gray-100 font-bold">
              <tr>
              </tr>
            </tfoot>
          </table>
        </PrintLayout>
      </div>

      <div class="box-footer hidden border-t-0  no-print"></div>
    </div>

  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, computed, watch } from 'vue'
import { useForm, usePage, Link, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import axios from 'axios'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import { format } from "date-fns";
import PrintLayout from '../Print/PrintLayout.vue';

const page = usePage()
const appSettings = page.props.appSettings
const currencySymbol = appSettings.currency_symbol
const decimalPoint = appSettings.point_length || 2


const props = defineProps({
  closingStock: Number,
  accountReceivable: Number,
  cash: Number,
  bank: Number,
  investment: Number,
  totalLoan: Number,
  //payable: Number,
  payable: Array,
  netProfit: Number,


});

const showFilter = ref(false);
const isSubmit = ref(false);

const filter = reactive({
  start_date: props.filters?.start_date || '',
  end_date: props.filters?.end_date || '',
});

const printPage = () => {
  window.print();
}

function applyFilter() {
  if (filter.end_date) {
    router.get(route('balance-sheet.balanceSheet'), { start_date: filter.start_date, end_date: filter.end_date }, {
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
  router.get(route('balance-sheet.balanceSheet'), {}, {
    preserveState: true,
    replace: true,
  });
}

</script>

<style scoped>
/* Slide-fade transition */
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

  /* Ensure PrintLayout content is visible */
  #printArea {
    display: block !important;
    width: 100%;
    margin: 0;
    padding: 0.5in;
  }
}
</style>