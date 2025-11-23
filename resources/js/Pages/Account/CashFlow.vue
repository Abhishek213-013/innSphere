<script setup>
import { Head, router, usePage } from '@inertiajs/vue3'
import { ref, computed } from 'vue'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import { format } from 'date-fns'

const page = usePage()
const appSettings = page.props.appSettings

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'
const decimalPoint = appSettings.point_length || 2

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}

const props = defineProps({
  cash_in: Array,
  cash_out: Array,
  bank_in: Array,
  bank_out: Array,
  filters: Object,
  openingCash: Number,
  openingBank: Number,
})

// ✅ filters
const startDate = ref(props.filters?.start_date || '')
const endDate = ref(props.filters?.end_date || '')
const showFilter = ref(false);

const printPage = () => {
  window.print();
}

// ✅ totals
const totalCashIn = computed(() =>
  props.cash_in.reduce((sum, item) => sum + Number(item.total_in || 0), 0)
)

const totalCashOut = computed(() =>
  props.cash_out.reduce((sum, item) => sum + Number(item.total_out || 0), 0)
)

const totalBankIn = computed(() =>
  props.bank_in.reduce((sum, item) => sum + Number(item.total_in || 0), 0)
)

const totalBankOut = computed(() =>
  props.bank_out.reduce((sum, item) => sum + Number(item.total_out || 0), 0)
)

const submitFilters = () => {
  router.get(route('cash-flow.cashFlow'), {
    start_date: startDate.value,
    end_date: endDate.value,
  }, {
    preserveState: true,
    preserveScroll: true,
  })
}
</script>

<template>

  <Head title="Cash Flow" />
  <CustomLayout>
    <!-- Header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3 class="text-[1.125rem] font-semibold">Cash Flow</h3>
      </div>
    </div>

    <!-- Filters -->


    <!-- Tables -->
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Cash Flow</div>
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
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Start Date</label>
                <input type="date" v-model="startDate" class="form-control" />
              </div>
              <div>
                <label class="form-label">End Date</label>
                <input type="date" v-model="endDate" class="form-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="submitFilters" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>
        <div class="grid grid-cols-12 gap-3">
          <!-- Cash -->
          <div class="md:col-span-6 col-span-12">
            <div class="table-responsive">
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead>
                  <tr class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                    <th colspan="3" class="text-center">Cash</th>
                  </tr>
                  <tr>
                    <th class="text-start py-2">Particulars</th>
                    <th class="text-end py-2">Amount ({{ currencySymbol }})</th>
                    <th class="text-end py-2">Amount ({{ currencySymbol }})</th>
                  </tr>
                </thead>
                <tbody>
                  <!-- Cash In -->
                  <tr class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                    <td colspan="3" class="text-start py-2">Cash In Flows</td>
                  </tr>
                  <tr v-for="item in props.cash_in" :key="item.cash_reference" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">{{ item.cash_reference }}</td>
                    <td class="text-end py-2">{{ item.total_in.toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bold bg-warning/10 border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800" >
                    <td class="text-start py-2">Total Cash In</td>
                    <th class="text-end py-2"></th>
                    <td class="text-end py-2">{{ totalCashIn.toFixed(decimalPoint) }}</td>
                  </tr>

                  <!-- Cash Out -->
                  <tr class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                    <td colspan="3" class="text-start py-2">Cash Out Flows</td>
                  </tr>
                  <tr v-for="item in props.cash_out" :key="item.cash_reference" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">{{ item.cash_reference }}</td>
                    <td class="text-end py-2">{{ item.total_out.toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bold bg-warning/10 border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">Total Cash Out</td>
                    <th class="text-end py-2"></th>
                    <td class="text-end py-2">{{ totalCashOut.toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bold border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">Cash Surplus</td>
                    <th class="text-end py-2"></th>
                    <td class="text-end py-2">{{ (totalCashIn - totalCashOut).toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bol border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800d">
                    <td class="text-start py-2">Opening Cash Balance</td>
                    <th class="text-end py-2"></th>
                    <td class="text-end py-2">{{ openingCash.toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bold border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <th class="text-start py-2">Closing Cash Balance</th>
                    <th class="text-end py-2"></th>
                    <td class="text-end py-2">{{ (openingCash + (totalCashIn - totalCashOut)).toFixed(decimalPoint) }}</td>
                  </tr>

                </tbody>
              </table>
            </div>
          </div>

          <!-- Bank -->
          <div class="md:col-span-6 col-span-12">
            <div class="table-responsive">
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead>
                  <tr class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                    <th colspan="3" class="text-center">Bank</th>
                  </tr>
                  <tr>
                    <th class="text-start py-2">Particulars</th>
                    <th class="text-end py-2">Amount ({{ currencySymbol }})</th>
                    <th class="text-end py-2">Amount ({{ currencySymbol }})</th>
                  </tr>
                </thead>
                <tbody>
                  <!-- Bank In -->
                  <tr class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                    <td colspan="3" class="text-start py-2">Bank In Flows</td>
                  </tr>
                  <tr v-for="item in props.bank_in" :key="item.bank_reference" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">{{ item.bank_reference }}</td>
                    <td class="text-end py-2">{{ item.total_in.toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bold bg-warning/10 border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">Total Bank In</td>
                    <th class="text-end py-2"></th>
                    <td class="text-end py-2">{{ totalBankIn.toFixed(decimalPoint) }}</td>
                  </tr>

                  <!-- Bank Out -->
                  <tr class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                    <td colspan="3" class="text-start py-2">Bank Out Flows</td>
                  </tr>
                  <tr v-for="item in props.bank_out" :key="item.bank_reference" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">{{ item.bank_reference }}</td>
                    <td class="text-end py-2">{{ item.total_out.toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="bg-warning/10 border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800" style="">
                    <td class="text-start py-2">Total Bank Out</td>
                    <th class="text-end py-2"></th>
                    <td class="text-end py-2">{{ totalBankOut.toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bold border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">Bank Surplus</td>
                    <th class="text-end py-2"></th>
                    <td class="text-end py-2">{{ (totalBankIn - totalBankOut).toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bold border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">Opening Bank Balance</td>
                    <th class="text-end py-2"></th>
                    <td class="text-end py-2">{{ openingBank.toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bold border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">Closing Bank Balance</td>
                    <th class="text-end py-2"></th>
                    <td class="text-end py-2">{{ (openingBank + (totalBankIn - totalBankOut)).toFixed(decimalPoint) }}</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>

          <!-- Summary -->
          <div class=" col-span-12">
            <div class="table-responsive">
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead>
                  <tr class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                    <th colspan="4" class="text-center">Summary</th>
                  </tr>
                  <tr class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <th class="text-start py-2">Particulars</th>
                    <th class="text-center py-2">Amount (Cash)</th>
                    <th class="text-center py-2">Amount (Bank)</th>
                    <th class="text-right py-2">Amount (Cash & Bank)</th>
                  </tr>
                </thead>
                <tbody>
                  <tr class="font-bold border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">Surplus</td>
                    <th class="text-center py-2">{{ (totalCashIn - totalCashOut).toFixed(decimalPoint) }}</th>
                    <th class="text-center py-2">{{ (totalBankIn - totalBankOut).toFixed(decimalPoint) }}</th>
                    <td class="text-right py-2">{{ (((totalCashIn + totalBankIn) - (totalCashOut + totalBankOut))).toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bold border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">Opening Balance</td>
                    <th class="text-center py-2">{{ openingCash.toFixed(decimalPoint) }}</th>
                    <th class="text-center py-2">{{ openingBank.toFixed(decimalPoint) }}</th>
                    <td class="text-right py-2">{{ (openingCash + openingBank).toFixed(decimalPoint) }}</td>
                  </tr>
                  <tr class="font-bold border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="text-start py-2">Closing Balance</td>
                    <th class="text-center py-2">{{ (openingCash + (totalCashIn - totalCashOut)).toFixed(decimalPoint) }}</th>
                    <th class="text-center py-2">{{ (openingBank + (totalBankIn - totalBankOut)).toFixed(decimalPoint) }}</th>
                    <td class="text-right py-2">{{ ((openingCash + openingBank) + ((totalCashIn + totalBankIn) -
                      (totalCashOut + totalBankOut))).toFixed(decimalPoint) }}</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>
    </div>
  </CustomLayout>
</template>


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
