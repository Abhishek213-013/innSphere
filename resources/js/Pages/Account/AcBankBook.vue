<template>

  <Head title="BankBook" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('bankBook') }}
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
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/bank-accounts">
            {{ $t('bankAccount') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/bank-books">{{
            $t('bankBook') }}
          </a>
        </li>
      </ol>
    </div>

    <div class="box">
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('bankBookRecords') }}</div>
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
                <Multiselect v-model="selectedBranch" :options="branches" label="branch_name" track-by="id"
                  placeholder="Select Branch" />
              </div>
              <div>
                <label class="form-label">Bank Account</label>
                <Multiselect v-model="selectedBankAccount" :options="bankAccounts" label="bank_account_title"
                  track-by="id" placeholder="Select Account" />
              </div>
              <div>
                <label class="form-label">Transaction For</label>
                <Multiselect v-model="selectedParty" :options="parties" label="name" track-by="id"
                  placeholder="Select Party" />
              </div>
              <div>
                <label class="form-label">Transaction Type</label>
                <select v-model="filters.bank_transaction_type" class="form-control">
                  <option value="">All</option>
                  <option value="1">Bank Transfer</option>
                  <option value="2">Cheque</option>
                  <option value="3">Deposit</option>
                  <option value="4">MFS</option>
                </select>
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">

              <button @click="clearFilters" class="ti-btn ti-btn-warning-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click="applyFilters" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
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
                <th class="text-start">Reference</th>
                <th class="text-start">Party</th>
                <th class="text-start">Event</th>
                <th class="text-start">Date</th>
                <th class="text-start">Type</th>
                <th class=" text-end">In</th>
                <th class=" text-end">Out</th>
                <th class=" text-end">Balance</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(item, index) in props.data" :key="item.id" class="border-b border-defaultborder">
                <th class="text-start">{{ index + 1 }}</th>
                <td>{{ item.bank_reference }}</td>
                <td>{{ item.bank_transaction_for }}</td>
                <td>{{ item.bank_transaction_event }}</td>
                <td>{{ format(new Date(item.bank_transaction_date), 'dd MMM yyyy') }}</td>
                <td>{{ item.bank_transaction_type }}</td>
                <td class=" text-end">{{ item.bank_transaction_amount_in }}</td>
                <td class=" text-end">{{ item.bank_transaction_amount_out }}</td>
                <td class=" text-end">
                  {{
                    (
                      (item.opening_balance ?? 0) +
                      (item.bank_transaction_amount_in ?? 0) -
                      (item.bank_transaction_amount_out ?? 0)
                    ).toFixed(decimalPoint)
                  }}
                </td>
              </tr>
            </tbody>
            <tfoot v-if="props.data.length > 0">
              <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                <td colspan="6" class="text-end px-2 !font-bold">Total</td>
                <td class="px-2 text-end">
                  {{
                    props.data.reduce((sum, item) => sum + (item.bank_transaction_amount_in ?? 0), 0).toFixed(decimalPoint)
                  }}
                </td>
                <td class="px-2 text-end">
                  {{
                    props.data.reduce((sum, item) => sum + (item.bank_transaction_amount_out ?? 0), 0).toFixed(decimalPoint)
                  }}
                </td>
                <td class="px-2 text-end">
                  {{
                    (
                      props.data.reduce((sum, item) => sum + (item.bank_transaction_amount_in ?? 0), 0) -
                      props.data.reduce((sum, item) => sum + (item.bank_transaction_amount_out ?? 0), 0) +
                      (props.data[0]?.opening_balance ?? 0)
                  ).toFixed(decimalPoint)
                  }}
                </td>
              </tr>
            </tfoot>
          </table>
        </div>
      </div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, watch } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import { format } from 'date-fns';
import { usePage } from '@inertiajs/vue3';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const appSettings = page.props.appSettings
const currencySymbol = appSettings.currency_symbol
const decimalPoint = appSettings.point_length || 2

const props = defineProps({
  data: Array,
  filters: Object,
  branches: Array,
  bankAccounts: Array,
  parties: Array,
});

const showFilter = ref(false);
const filters = reactive({
  branch_id: props.filters.branch_id || null,
  bank_ac_id: props.filters.bank_ac_id || null,
  bank_transaction_for_id: props.filters.bank_transaction_for_id || null,
  bank_transaction_type: props.filters.bank_transaction_type || '',
});

const selectedBranch = ref(null);
const selectedBankAccount = ref(null);
const selectedParty = ref(null);


watch(selectedBranch, val => filters.branch_id = val?.id || null);
watch(selectedBankAccount, val => filters.bank_ac_id = val?.id || null);
watch(selectedParty, val => filters.bank_transaction_for_id = val?.id || null);

const applyFilters = () => {
  router.get(route('bank-books.index'), filters, { preserveState: true, replace: true });
};

const clearFilters = () => {
  selectedBranch.value = null;
  selectedBankAccount.value = null;
  selectedParty.value = null;
  filters.branch_id = null;
  filters.bank_ac_id = null;
  filters.bank_transaction_for_id = null;
  filters.bank_transaction_type = '';
  router.get(route('bank-books.index'), {}, { preserveState: true, replace: true });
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
</style>