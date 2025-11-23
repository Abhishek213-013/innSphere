<template>

  <Head title="Loan Ledger" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('loan') }}
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/loans">
            {{ $t('loan') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/loan-payments">
            {{ $t('loanPayment') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>

        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/transaction">
            {{ $t('transaction') }}
          </a>
        </li>
      </ol>
    </div>
<!--{{totals}}-->
    <div class="box">

      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Loans Ledger</div>
        <div class="prism-toggle flex gap-2">

          <button @click.prevent="showFilter = !showFilter" class="ti-btn ti-btn-info-full px-3 py-2">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
          <button @click.prevent="printPage" class="ti-btn ti-btn-teal-full px-3 py-2">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>


      <!-- Filter Section -->
      <transition name="slide-fade">
        <div v-if="showFilter" class="bg-secondary/10 rounded-md p-4 mb-4 no-print">
          <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
            <div>
              <label class="form-label">Party</label>
              <Multiselect v-model="filter.party_id" :options="parties" label="party_name" track-by="id"
                placeholder="Select Party" />
            </div>

            <div>
              <label class="form-label">From Date</label>
              <input type="date" v-model="filter.from_date" class="form-controll w-full" />
            </div>

            <div>
              <label class="form-label">To Date</label>
              <input type="date" v-model="filter.to_date" class="form-controll w-full" />
            </div>

            <!--<div>
              <label class="form-label">Filter</label>
              <select v-model="filter.filter" class="form-select w-full">
                <option value="">All</option>
                <option value="today">Today</option>
                <option value="this_week">This Week</option>
                <option value="this_month">This Month</option>
              </select>
            </div>-->
          </div>

          <div class="flex justify-end gap-2 mt-4">
         
            <button @click.prevent="resetFilter" class="ti-btn ti-btn-success px-5 py-2 text-sm">
              <i class="ti ti-refresh me-1"></i> Reset
            </button>

               <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
              <i class="ti ti-search me-1"></i> Search
            </button>
          </div>
        </div>
      </transition>

      <!-- Ledger Table -->
      <div class="box-body">
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20">
                <tr>
                  <th>SN</th>
                  <th>Date</th>
                  <th>Type</th>
                  <th>PArty</th>
                  <th class="text-end">In</th>
                  <th class="text-end">Out</th>
                  <th class="text-end">Balance</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(row, index) in ledger.data" :key="index">
                  <td>{{ ledger.from + index }}</td>
                  <td>{{ formatDate(row.date) }}</td>
                  <td>{{ row.type }}</td>
                  <td>{{ row.party_name }}</td>
                  <td class="text-end">{{ formatCurrency(row.in_amount) }}</td>
                  <td class="text-end">{{ formatCurrency(row.out_amount) }}</td>
                  <td class="text-end">{{ formatCurrency(row.balance) }}</td>
                </tr>
                <tr v-if="!ledger.data.length">
                  <td colspan="7" class="text-center text-gray-500 py-3">
                    No records found
                  </td>
                </tr>
              </tbody>
              <tfoot  v-if="ledger.current_page === ledger.last_page" class="bg-gray-100 font-semibold">
                <tr>
                  <td colspan="4" class="text-right">Total</td>
                  <td class="text-end">{{ formatCurrency(totals.total_in) }}</td>
                  <td class="text-end">{{ formatCurrency(totals.total_out) }}</td>
                  <td class="text-end">{{ formatCurrency(totals.closing_balance) }}</td>
                  <!--<td></td>-->
                </tr>
              </tfoot>
            </table>
          </div>
        </PrintLayout>
      </div>

      <!-- Pagination -->
      <div class="box-footer no-print">
        <Pagination :links="ledger.links" :from="ledger.from" :to="ledger.to" :total="ledger.total"
          :prev_page_url="ledger.prev_page_url" :next_page_url="ledger.next_page_url" :per-page="filter.per_page"
          @change-page="goToPage" @change-per-page="changePerPage" />
      </div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head, router } from "@inertiajs/vue3";
import { ref } from "vue";
import CustomLayout from "@/Layouts/CustomLayout.vue";
import PrintLayout from "../Print/PrintLayout.vue";
import Pagination from "@/Components/Pagination.vue";
import Multiselect from "vue-multiselect";
import 'vue-multiselect/dist/vue-multiselect.css';
import { format } from "date-fns";

const props = defineProps({
  parties: Array,
  ledger: Object,
  totals: Object,
  filters: Object,
});

const showFilter = ref(false);
const filter = ref({
  party_id: props.filters.party_id || null,
  filter: props.filters.filter || "",
  from_date: props.filters.from_date || "",
  to_date: props.filters.to_date || "",
  per_page: props.filters.per_page || 20,
});

const formatDate = (val) => {
  if (!val) return "";
  return format(new Date(val), "dd MMM yyyy");
};

const formatCurrency = (num) => {
  return Number(num || 0).toLocaleString(undefined, {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2,
  });
};

const applyFilter = () => {
  router.get(route("loan.loanLedger"), filter.value, {
    preserveState: true,
    preserveScroll: true,
  });
};

const resetFilter = () => {
  filter.value = {
    party_id: null,
    filter: "",
    from_date: "",
    to_date: "",
    per_page: 20,
  };
  applyFilter();
};

const goToPage = (url) => {
  if (!url) return;
  router.get(url, filter.value, { preserveState: true, preserveScroll: true });
};

const changePerPage = (newPerPage) => {
  filter.value.per_page = newPerPage;
  router.get(route("loan.loanLedger"), filter.value, {
    preserveState: true,
    preserveScroll: true,
  });
};

const printPage = () => window.print();
</script>

<style scoped>
.slide-fade-enter-active,
.slide-fade-leave-active {
  transition: all 0.3s ease;
}

.slide-fade-enter-from,
.slide-fade-leave-to {
  opacity: 0;
  transform: translateY(-10px);
}

@media print {

  .no-print,
  .no-print * {
    display: none !important;
  }
}
</style>
