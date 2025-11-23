<template>
  <Head title="Loans" />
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
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/loans">
            {{ $t('loan') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/loan-payments">
            {{ $t('loanPayment') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
                
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/transaction">
            {{ $t('transaction') }}
          </a>
        </li>        
      </ol>
    </div>
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Loans List</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('loan-add')" @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i> 
          </button>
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
        <!-- Filter block with transition -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Party</label>
                <Multiselect v-model="filterForm.party_id" :options="props.parties" :searchable="true"
                  :close-on-select="true" label="party_name" track-by="party_id" placeholder="Select Party" />
              </div>
             
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button @click.prevent="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
            </div>
          </div>
        </transition>
        <PrintLayout>
          <!-- Table always visible -->
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start">SN</th>
                  <th scope="col" class="text-start">ID</th>
                  <th scope="col" class="text-start">Party</th>
                  <th scope="col" class="text-start">Loan Date</th>
                  <th scope="col" class="text-start">Amount</th>
                  <th scope="col" class="text-start">Interest Rate</th>
                  <th scope="col" class="text-start">Interest Amount</th>
                  <th scope="col" class="text-start">Duration</th>
                  <th scope="col" class="text-start">Status</th>
                  <th scope="col" class="flex justify-end no-print">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(loan, index) in filteredLoans" :key="loan.loan_id" class="border-b border-defaultborder">
                  <th>{{ index + 1 }}</th>
                  <th>{{ padToSixDigits(loan.id) }}</th>
                  <th scope="row" class="text-start">{{ loan.party?.party_name || 'N/A' }}</th>
                  <td>{{ loan?.loan_date && formatDate(loan?.loan_date)}}</td>
                  <td>{{ loan.loan_amount }} {{ currencySymbol }}</td>
                  <td>{{ loan.loan_interest_rate }}%</td>
                  <td>{{ loan.loan_interest_amount }} {{ currencySymbol }}</td>
                  <td>{{ loan.loan_duration }} Year</td>
                  <td>
                    <span
                      :class="['badge', loan.status === 1 ? 'bg-outline-primary' : loan.status === 0 ? 'bg-outline-warning' : 'bg-outline-danger']">
                      {{ statusLabel(loan.status) }}
                    </span>
                  </td>
                  <td class="flex justify-end no-print">
                    <button  v-if="can('loan-view')" @click="viewInvoice(loan.id)" class="ti-btn ti-btn-sm ti-btn-info">
                      <i class="ri-eye-line"></i>
                    </button>
                    <!--<Alert  @confirm="deleteData(loan.id)"  v-if="can('loan-delete')" title="Delete Loan"
                      text="Are you sure you want to delete this loan?" confirm-button-text="Delete">
                      <button class="ti-btn ti-btn-sm ti-btn-danger">
                        <i class="ri-delete-bin-line"></i>
                      </button>
                    </Alert>-->
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>

      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>

    <MyModal size="lg" class="no-print" v-model="showCreateModal" title="Add Loan" :submit="submitCreateForm"
      :submitBtn="true" :closeBtn="true">
      <!--{{ createForm }}-->
      <div class="grid grid-cols-12 gap-3">
        <div class="md:col-span-4 col-span-12">
          <label class="form-label required ">Party</label>
          <Multiselect required  v-model="selectedParty" :options="props.parties" :searchable="true" :close-on-select="true"
            label="party_name" track-by="party_id" placeholder="Select Party" />
          <span v-if="$page.props.errors.party_id" class="error">{{ $page.props.errors.party_id }}</span>
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label required ">Loan Date</label>
          <input required  v-model="createForm.loan_date" type="datetime-local" class="form-control" />
          <span v-if="$page.props.errors.loan_date" class="error">{{ $page.props.errors.loan_date }}</span>
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Loan Duration (Years)</label>
          <input v-model="createForm.loan_duration" type="number" step="0.1" class="form-control" />
          <span v-if="$page.props.errors.loan_duration" class="error">{{ $page.props.errors.loan_duration }}</span>
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label required ">Loan Amount</label>
          <input required  v-model="createForm.loan_amount" type="number" step="0.01" class="form-control" />
          <span v-if="$page.props.errors.loan_amount" class="error">{{ $page.props.errors.loan_amount }}</span>
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Interest Rate (%)</label>
          <input v-model="createForm.loan_interest_rate" type="number" step="0.01" class="form-control" />
          <span v-if="$page.props.errors.loan_interest_rate" class="error">{{ $page.props.errors.loan_interest_rate
            }}</span>
        </div>
        <div v-if="createForm.loan_interest_rate" class="md:col-span-4 col-span-12">
          <label class="form-label required ">Interest Amount</label>
          <input required  v-model="createForm.loan_interest_amount" type="number" step="0.01" class="form-control" />
          <span v-if="$page.props.errors.loan_interest_amount" class="error">{{
            $page.props.errors.loan_interest_amount }}</span>
        </div>
        <div class="md:col-span-12 col-span-12">
          <label class="form-label">Note</label>
          <textarea v-model="createForm.loan_note" class="form-control"></textarea>
          <span v-if="$page.props.errors.loan_note" class="error">{{ $page.props.errors.loan_note }}</span>
        </div>

        <div class="md:col-span-12 border p-4 rounded-md shadow bg-gray-100">
          <h3 class="font-bold text-lg mb-2">Select Payment Methods</h3>
          <div class="flex gap-4">
            <label class="flex items-center">
              <input type="checkbox" v-model="createForm.isCash" class="mr-2" />
              Cash Payment
            </label>
            <label class="flex items-center">
              <input type="checkbox" v-model="createForm.isBank" class="mr-2" />
              Bank Payment
            </label>
          </div>
        </div>
        <!-- Cash Box -->
        <div v-if="createForm.isCash" class="md:col-span-12 border p-4 rounded-md shadow bg-primary/10">
          <h3 class="font-bold text-lg mb-2">Cash Payment</h3>
          <div class="grid grid-cols-12 gap-4">
            <div class="md:col-span-6">
              <label class="form-label block required ">Date</label>
              <input type="datetime-local" required  v-model="createForm.cash.date" class="form-control w-full" />
            </div>
            <div class="md:col-span-6">
              <label class="form-label block required ">Amount</label>
              <input type="number" required  @input="updatePaidAmount()" v-model="createForm.cash.amount"
                class="form-control w-full" />
            </div>
          </div>
        </div>


        <!-- Bank Box -->
        <div v-if="createForm.isBank" class="md:col-span-12 border p-4 rounded-md shadow bg-info/10">
          <h3 class="font-bold text-lg mb-2">Bank Payment</h3>
          <div class="grid grid-cols-12 gap-4">
            <div class="md:col-span-6">
              <label class="form-label block  required ">Method</label>
              <select required  v-model="createForm.bank.method" class="form-control">
                <option disabled value="">Select Type</option>
                <option v-for="type in bankMethods" :key="type" :value="type">{{ type }}</option>
              </select>
            </div>
            <div class="md:col-span-6">
              <label class=" required form-label block">Receiver Account</label>
              <Multiselect  required v-model="selectedAccForBank" :options="props.bankAccount.filter(i => i.bank_account_type != 6)" label="bank_account_title"
                track-by="id" placeholder="Select Account" />
            </div>
            <div class="md:col-span-6">
              <label class=" required form-label block">Date</label>
              <input  required type="datetime-local" v-model="createForm.bank.date" class="form-control" />
            </div>
            <div class="md:col-span-6">
              <label class=" required form-label block">Amount</label>
              <input  required type="number" @input="updatePaidAmount()" v-model="createForm.bank.amount" class="form-control" />
            </div>
            <div class="md:col-span-6">
              <label class=" required form-label block">Client Bank Name</label>
              <input  required type="text" v-model="createForm.bank.client_bank_name" class="form-control" />
            </div>
            <div class="md:col-span-6">
              <label class=" required form-label block">Client Bank Account</label>
              <input  required type="text" v-model="createForm.bank.client_bank_account" class="form-control" />
            </div>
            <div class="md:col-span-6" v-if="createForm.bank.method != 'cheque'">
              <label class=" required form-label block">Transaction Number</label>
              <input required  type="text" v-model="createForm.bank.transaction_number" class="form-control" />
            </div>
            <div class="md:col-span-6" v-if="createForm.bank.method === 'cheque'">
              <label class=" required form-label block">Cheque Number</label>
              <input required  type="text" v-model="createForm.bank.cheque_number" class="form-control" />
            </div>
          </div>
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, computed, watch } from 'vue';
import {  Link, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import Swal from 'sweetalert2'
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import PrintLayout from '../Print/PrintLayout.vue';

import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)
const appSettings = page.props.appSettings

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}

function padToSixDigits(num) {
  return num.toString().padStart(6, '0');
}

const props = defineProps({
  loans: Array,
  parties: Array,
  bankAccount: Array,
});

const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);
const selectedParty = ref();
function getCurrentDateTimeLocal() {
  const now = new Date()
  const offset = now.getTimezoneOffset()
  const localTime = new Date(now.getTime() - offset * 60 * 1000)
  return localTime.toISOString().slice(0, 16) // YYYY-MM-DDTHH:MM
}
const filterForm = ref({
  party_id: null,
  status: '',
});
const bankMethods = ['transfer', 'cheque'];

const createForm = ref({
  isBank: false,
  isMfs: false,
  isCash: true,
  party_id: null,
  loan_date: getCurrentDateTimeLocal(),
  loan_duration: '',
  loan_interest_rate: '',
  loan_interest_amount: '',
  loan_amount: '',
  loan_note: '',
  status: '1',
  cash: {
    date:  getCurrentDateTimeLocal(),
    amount: 0,
  },
  bank: {
    method: '',
    receiver_account_id: null,
    amount: 0,
    date:  getCurrentDateTimeLocal(),
    client_bank_name: '',
    client_bank_account: '',
    transaction_number: '',
    cheque_number: '',
  },
});

const statusLabel = (status) => {
  const statuses = {
    0: 'Created',
    1: 'Active',
    9: 'Deleted',
  };
  return statuses[status] || 'Unknown';
};

const filteredLoans = computed(() => {
  return props.loans.filter((loan) => {
    const matchesParty = filterForm.value.party_id
      ? loan.party_id === filterForm.value.party_id
      : true;
    const matchesStatus = filterForm.value.status !== ''
      ? loan.status === parseInt(filterForm.value.status)
      : true;
    return matchesParty && matchesStatus;
  });
});

const selectedAccForBank = ref();
watch(selectedAccForBank, (val) => {
  createForm.bank.receiver_account_id = val?.id || null;
});


const openCreateModal = () => {
  Object.assign(createForm, {
    isBank: false,
    isMfs: false,
    isCash: true,
    party_id: null,
    loan_date:  getCurrentDateTimeLocal(),
    loan_duration: '',
    loan_interest_rate: '',
    loan_interest_amount: '',
    loan_amount: '',
    loan_note: '',
    status: '1',
    cash: {
      date:  getCurrentDateTimeLocal(),
      amount: 0,
    },

    bank: {
      method: '',
      receiver_account_id: null,
      amount: 0,
      date:  getCurrentDateTimeLocal(),
      client_bank_name: '',
      client_bank_account: '',
      transaction_number: '',
      cheque_number: '',
    },
  });

  selectedAccForBank.value = null;
  showCreateModal.value = true;
};
const viewInvoice = (id) => {
  router.visit(route('loans.show', id));
};

const submitCreateForm = () => {
  const totalAmount = (parseFloat(createForm.value.cash.amount) || 0) + (parseFloat(createForm.value.bank.amount) || 0);
  const loanAmount = parseFloat(createForm.value.loan_amount) || 0;

  if (totalAmount !== loanAmount) {
    isSubmit.value = false;
    Swal.fire({
      icon: 'error',
      title: 'Amount Mismatch',
      text: totalAmount < loanAmount
        ? 'Total amount is less than the loan amount.'
        : 'Total amount is more than the loan amount.',
      confirmButtonText: 'OK',
    });
    return;
  }

  isSubmit.value = true;
  router.post(route('loans.store'), createForm.value, {
    onSuccess: () => {
      showCreateModal.value = false;
      isSubmit.value = false;
      createForm.value = {
        isBank: false,
        isMfs: false,
        isCash: true,
        party_id: null,
        loan_date: '',
        loan_duration: '',
        loan_interest_rate: '',
        loan_interest_amount: '',
        loan_amount: '',
        loan_note: '',
        status: '1',
        cash: {
          date: '',
          amount: 0,
        },
        bank: {
          method: '',
          receiver_account_id: null,
          amount: 0,
          date: '',
          client_bank_name: '',
          client_bank_account: '',
          transaction_number: '',
          cheque_number: '',
        },
      };
      selectedParty.value = null;
    },
    onError: (errs) => {
      isSubmit.value = false;
      console.error(errs);
      Swal.fire({
        icon: 'error',
        title: 'Submission Failed',
        text: 'Please check the form for errors.',
        confirmButtonText: 'OK',
      });
    },
  });
};


//const submitCreateForm = () => {
//  isSubmit.value = true;
//  router.post(route('loans.store'), createForm.value, {
//    onSuccess: () => {
//      showCreateModal.value = false;
//      isSubmit.value = false;
//      createForm.value = {
//        party_id: null,
//        loan_date: '',
//        loan_duration: '',
//        loan_interest_rate: '',
//        loan_interest_amount: '',
//        loan_amount: '',
//        loan_note: '',
//        status: '1',
//      };
//    },
//    onError: (errs) => {
//      isSubmit.value = false;
//      console.error(errs);
//    },
//  });
//};

const deleteData = (id) => {
  router.delete(route('loans.destroy', id));
};

const applyFilter = () => {
  // Filtering is handled client-side via computed property
};

const resetFilter = () => {
  filterForm.value = {
    party_id: null,
    status: '',
  };
};

const printPage = () => {
  window.print();
};


watch(
  [
    () => createForm.value.loan_amount,
    () => createForm.value.loan_interest_rate,
    () => createForm.value.loan_duration,
  ],
  ([newAmount, newRate, newDuration]) => {
    const amount = parseFloat(newAmount) || 0;
    const rate = parseFloat(newRate) || 0;
    const duration = (parseFloat(newDuration)) || 0;
    createForm.value.loan_interest_amount = (amount * rate / 100 * duration).toFixed(2);
  }
);

watch(selectedParty, (val) => {
  createForm.value.party_id = val?.id || null;
});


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

  #printArea {
    display: block !important;
    width: 100%;
    margin: 0;
    padding: 0.5in;
  }
}

.error {
  color: red;
  font-size: 0.8em;
}
</style>