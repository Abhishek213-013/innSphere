<template>

  <Head title="CashBook" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('cashBook') }}</h3>

      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/ac-heads">
            {{ $t('accountHead') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/transaction">
            {{ $t('transaction') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/ac-cash-account">
            {{ $t('cashAccount') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/ac-cash-book">{{ $t('cashBook') }}
          </a>
        </li>
      </ol>
    </div>

    <div class="box  flex flex-col h-[80vh]">
      <div class="box-header  flex-shrink-0 justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Cash Book Records</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
          <button type="button" class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body overflow-y-auto">
        <!-- Filter Section -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">

              <div>
                <label class="form-label">Date From</label>
                <input v-model="filters.date_from" type="date" class="form-control" />
              </div>
              <div>
                <label class="form-label">Date To</label>
                <input v-model="filters.date_to" type="date" class="form-control" />
              </div>
            </div>

            <div class="flex justify-end mt-4 gap-2">

              <button @click="clearFilters" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button> <button @click="applyFilters" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>
        <div class="table-container table-responsive max-h-[80vh] overflow-y-auto">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class=" bg-[#f2eefc] dark:bg-[#2f2845]  dark:text-white sticky top-0 z-10">
              <tr class="border-b border-defaultborder">
                <th class="text-start">SN</th>
                <th class="text-start">Reference</th>
                <th class="text-start">For</th>
                <th class="text-start">Event</th>
                <th class="text-start">Date</th>
                <th class="text-end">In</th>
                <th class="text-end">Out</th>
                <th class="text-end">Balance</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-defaultborder">
              <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                <th colspan="7" class="text-end px-2 font-bold">Opening balance</th>
                <td class="px-2 text-end">
                  {{openingBalance}}
                </td>
              </tr>
              <tr v-for="(item, index) in acCashBook" :key="item.id" class="border-b border-defaultborder">
                <th class="text-start">{{ index + 1 }}</th>
                <td>{{ item.cash_reference }}</td>
                <td>{{ item.cash_transaction_for }}</td>
                <td>{{ item.cash_transaction_event }}</td>
                <td>{{ format(new Date(item.cash_transaction_date), 'dd, MMM yyyy') }}</td>
                <td class="text-end">{{ item.cash_transaction_amount_in }}</td>
                <td class="text-end">{{ item.cash_transaction_amount_out }}</td>
                <td class="text-end">
                  {{
                    (
                      (item.opening_balance ?? 0) +
                      (item.cash_transaction_amount_in ?? 0) -
                      (item.cash_transaction_amount_out ?? 0) 
                    ).toFixed(decimalPoints)
                  }}
                </td>
              </tr>
            </tbody>
            <tfoot v-if="acCashBook.length > 0">
              <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                <th colspan="5" class="text-end px-2 font-bold">Total</th>
                <td class="px-2 text-end">
                  {{
                    acCashBook.reduce((sum, item) => sum + (item.cash_transaction_amount_in ?? 0), 0).toFixed(decimalPoints)
                  }}
                </td>
                <td class="px-2 text-end">
                  {{
                    acCashBook.reduce((sum, item) => sum + (item.cash_transaction_amount_out ?? 0), 0).toFixed(decimalPoints)
                  }}
                </td>
                <td class="px-2 text-end">
                  {{
                    (
                      acCashBook.reduce((sum, item) => sum + (item.cash_transaction_amount_in ?? 0), 0) -
                      acCashBook.reduce((sum, item) => sum + (item.cash_transaction_amount_out ?? 0), 0) + openingBalance
                    ).toFixed(decimalPoints)
                  }}
                </td>
              </tr>
            </tfoot>
          </table>
        </div>
      </div>
      <div class="box-footer"></div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive } from 'vue';
import { router, usePage } from '@inertiajs/vue3';
import { format } from 'date-fns';
import CustomLayout from '@/Layouts/CustomLayout.vue';
const page = usePage()
const appSettings = page.props.appSettings
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'
const decimalPoints = appSettings.point_length || 2

const props = defineProps({
  acCashBook: Array,
  filters: Object,
  openingBalance: Number,
});

const showFilter = ref(false);

const filters = reactive({
  branch_id: props.filters?.branch_id || '',
  cash_ac_id: props.filters?.cash_ac_id || '',
  cash_reference: props.filters?.cash_reference || '',
  cash_reference_id: props.filters?.cash_reference_id || '',
  cash_transaction_for: props.filters?.cash_transaction_for || '',
  cash_transaction_for_id: props.filters?.cash_transaction_for_id || '',
  cash_transaction_event: props.filters?.cash_transaction_event || '',
  cash_transaction_event_id: props.filters?.cash_transaction_event_id || '',
  date_from: props.filters?.date_from || '',
  date_to: props.filters?.date_to || '',
});

const applyFilters = () => {
  router.get(route('ac-cash-book.index'), filters, {
    preserveState: true,
    replace: true,
  });
};

const clearFilters = () => {
  Object.keys(filters).forEach(k => filters[k] = '');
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

.table-container::-webkit-scrollbar {
  width: 6px;
}
.table-container::-webkit-scrollbar-thumb {
  background: #a0aec0;
  border-radius: 3px;
}
</style>
