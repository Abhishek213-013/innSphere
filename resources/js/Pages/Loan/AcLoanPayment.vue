<template>

  <Head title="LoanPayments" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('loanPayment') }}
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
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('loanPaymentList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button v-if="can('loan-payment-add')" @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i> Add Loan Payment
          </button>
          <!--<button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i> Filter
          </button>-->
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i> Print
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
                <Multiselect v-model="filterForm.party_id" :options="props.loanPayments.map(lp => lp.party)"
                  :searchable="true" :close-on-select="true" label="party_name" track-by="party_id"
                  placeholder="Select Party" />
              </div>
              <div>
                <label class="form-label">Status</label>
                <select v-model="filterForm.status" class="form-control">
                  <option value="">All Statuses</option>
                  <option value="0">Created</option>
                  <option value="1">Approved</option>
                </select>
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
                  <th scope="col" class="text-start">Payment Date</th>
                  <th scope="col" class="text-start">Paid Amount</th>
                  <th scope="col" class="text-start">Status</th>
                  <!--<th scope="col" class="flex justify-end no-print">Action</th>-->
                </tr>
              </thead>
              <tbody>
                <tr v-for="(loanPayment, index) in filteredLoanPayments" :key="loanPayment.id"
                  class="border-b border-defaultborder">
                  <th>{{ index + 1 }}</th>
                  <td>Loan-{{ padToSixDigits(loanPayment.id) }}</td>
                  <th scope="row" class="text-start">{{ loanPayment.party?.party_name || 'N/A' }}</th>
                  <td>{{ format(new Date(loanPayment.loan_payment_date), 'dd MMM yyyy') }}</td>
                  <td>{{ loanPayment.loan_payment_amount + loanPayment.loan_interest_amount }}</td>
                  <td>
                    <span
                      :class="['badge', loanPayment.status === 1 ? 'bg-outline-primary' : loanPayment.status === 0 ? 'bg-outline-warning' : 'bg-outline-danger']">
                      {{ statusLabel(loanPayment.status) }}
                    </span>
                  </td>
                  <!--<td class="flex justify-end no-print">
                    <Link :href="`/loan-payments/${loanPayment.id}`" class="ti-btn ti-btn-sm ti-btn-primary me-2">
                    <i class="ri-eye-line"></i>
                    </Link>
                    <Alert @confirm="deleteData(loanPayment.id)" title="Delete Loan Payment"
                      text="Are you sure you want to delete this loan payment?" confirm-button-text="Delete">
                      <button class="ti-btn ti-btn-sm ti-btn-danger">
                        <i class="ri-delete-bin-line"></i>
                      </button>
                    </Alert>
                  </td>-->
                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>

      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>

    <MyModal size="lg" class="no-print" v-model="showCreateModal" title="Add Loan Payment" :submit="submitCreateForm"
      :submitBtn="true" :closeBtn="true">

      <div class="grid grid-cols-12 gap-3">
        <div class="md:col-span-6 col-span-12">
          <label class="form-label required ">Loan</label>
          <Multiselect required v-model="selectedLoan" :options="props.loans" :searchable="true" :close-on-select="true"
            :custom-label="loan => `Loan ID:${loan.id} `" track-by="loan_id" placeholder="Select Loan" />
          <span v-if="$page.props.errors.loan_id" class="error">{{ $page.props.errors.loan_id }}</span>
        </div>
        <div class="md:col-span-6 col-span-12">
          <label class="form-label required ">Payment Date</label>
          <input required v-model="createForm.loan_payment_date" type="datetime-local" class="form-control" />
          <span v-if="$page.props.errors.loan_payment_date" class="error">{{ $page.props.errors.loan_payment_date
          }}</span>
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Due Loan Amount</label>
          <input disabled :value='totalDueLoan' type="number" step="0.01" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Due Interest Amount</label>
          <input disabled :value="totalDueInterest" type="number" step="0.01" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Total Due</label>
          <input disabled :value="totalDue" type="number" step="0.01" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Payment Amount</label>
          <input v-model="createForm.loan_payment_amount" type="number" step="0.01" class="form-control" />
          <span v-if="$page.props.errors.loan_payment_amount" class="error">{{ $page.props.errors.loan_payment_amount
          }}</span>
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Interest Amount</label>
          <input v-model="createForm.loan_interest_amount" type="number" step="0.01" class="form-control" />
          <span v-if="$page.props.errors.loan_interest_amount" class="error">{{ $page.props.errors.loan_interest_amount
          }}</span>
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label  ">Total Amount</label>
          <input disabled :value="(createForm.loan_payment_amount || 0) + (createForm.loan_interest_amount || 0)"
            type="number" step="0.01" class="form-control" />
          <!--<span v-if="$page.props.errors.total_amount" class="error">{{ $page.props.errors.total_amount
          }}</span>-->
        </div>
        <div class="md:col-span-12 col-span-12">
          <label class="form-label">Note</label>
          <textarea v-model="createForm.loan_payment_note" class="form-control"></textarea>
          <span v-if="$page.props.errors.loan_payment_note" class="error">{{ $page.props.errors.loan_payment_note
          }}</span>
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
              <label class="form-label block  required">Date</label>
              <input required type="datetime-local" v-model="createForm.cash.date" class="form-control w-full" />
            </div>
            <div class="md:col-span-6">
              <label class="form-label block required ">Amount</label>
              <input type="number" required v-model="createForm.cash.amount" class="form-control w-full" />
            </div>
          </div>
        </div>
        <!-- Bank Box -->
        <div v-if="createForm.isBank" class="md:col-span-12 border p-4 rounded-md shadow bg-info/10">
          <h3 class="font-bold text-lg mb-2">Bank Payment</h3>
          <div class="grid grid-cols-12 gap-4">
            <div class="md:col-span-6">
              <label class="form-label block required ">Method</label>
              <select required v-model="createForm.bank.method" class="form-control">
                <option disabled value="">Select Type</option>
                <option v-for="type in bankMethods" :key="type" :value="type">{{ type }}</option>
              </select>
            </div>
            <div class="md:col-span-6">
              <label class="form-label block required ">Receiver Account</label>
              <Multiselect required v-model="selectedAccForBank"
                :options="props.bankAccount.filter(i => i.bank_account_type != 6)" label="bank_account_title"
                track-by="id" placeholder="Select Account" />
            </div>
            <div class="md:col-span-6">
              <label class="form-label block required ">Date</label>
              <input type="datetime-local" required v-model="createForm.bank.date" class="form-control" />
            </div>
            <div class="md:col-span-6">
              <label class="form-label block required ">Amount</label>
              <input type="number" required v-model="createForm.bank.amount" class="form-control" />
            </div>
            <div class="md:col-span-6">
              <label class="form-label block required ">Client Bank Name</label>
              <input type="text" required v-model="createForm.bank.client_bank_name" class="form-control" />
            </div>
            <div class="md:col-span-6">
              <label class="form-label block required ">Client Bank Account</label>
              <input type="text" required v-model="createForm.bank.client_bank_account" class="form-control" />
            </div>
            <div class="md:col-span-6" v-if="createForm.bank.method != 'cheque'">
              <label class="form-label block required ">Transaction Number</label>
              <input type="text" required v-model="createForm.bank.transaction_number" class="form-control" />
            </div>
            <div class="md:col-span-6" v-if="createForm.bank.method === 'cheque'">
              <label class="form-label block required ">Cheque Number</label>
              <input type="text" required v-model="createForm.bank.cheque_number" class="form-control" />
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
import { usePage, Link, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
//import PrintLayout from '@/Components/PrintLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import { format } from 'date-fns';
import Swal from 'sweetalert2'

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  loanPayments: Array,
  loans: Array,
  parties: Array,
  bankAccount: Array,
});
function getCurrentDateTimeLocal() {
  const now = new Date()
  const offset = now.getTimezoneOffset()
  const localTime = new Date(now.getTime() - offset * 60 * 1000)
  return localTime.toISOString().slice(0, 16) // YYYY-MM-DDTHH:MM
}

const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);
const selectedLoan = ref();
const selectedAccForBank = ref();
const selectedStatus = ref();


const bankMethods = ['transfer', 'cheque'];


const filterForm = ref({
  party_id: null,
  status: '',
});
const padToSixDigits = (num) => {
  return num.toString().padStart(6, '0');
};
const createForm = ref({
  loan_id: null,
  party_id: null,
  loan_payment_date: getCurrentDateTimeLocal(),
  loan_payment_amount: '',
  total_amount: '',
  interest_payment_amount: '',
  loan_payment_note: '',
  status: '1',
  isBank: false,
  isCash: true,
  cash: {
    date: getCurrentDateTimeLocal(),
    amount: 0,
  },
  bank: {
    method: '',
    receiver_account_id: null,
    amount: 0,
    date: getCurrentDateTimeLocal(),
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

const filteredLoanPayments = computed(() => {
  return props.loanPayments.filter((loanPayment) => {
    const matchesParty = filterForm.value.party_id
      ? loanPayment.party_id === filterForm.value.party_id
      : true;
    const matchesStatus = filterForm.value.status !== ''
      ? loanPayment.status === parseInt(filterForm.value.status)
      : true;
    return matchesParty && matchesStatus;
  });
});

const openCreateModal = () => {
  Object.assign(createForm, {
    loan_id: null,
    party_id: null,
    loan_payment_date: getCurrentDateTimeLocal(),
    total_amount: '',
    interest_payment_amount: '',
    loan_payment_amount: '',
    loan_payment_note: '',
    status: '1',
    isBank: false,
    isMfs: false,
    isCash: true,
    cash: {
      date: getCurrentDateTimeLocal(),
      amount: 0,
    },

    bank: {
      method: '',
      receiver_account_id: null,
      amount: 0,
      date: getCurrentDateTimeLocal(),
      client_bank_name: '',
      client_bank_account: '',
      transaction_number: '',
      cheque_number: '',
    },
  });
  showCreateModal.value = true;
  selectedLoan.value = null;
  selectedAccForBank.value = null;
  errors.value = {};

};

const submitCreateForm = () => {
  const totalAmount = (parseFloat(createForm.value.loan_payment_amount) || 0) + (parseFloat(createForm.value.loan_interest_amount) || 0);

  const totalPaidAmount = (parseFloat(createForm.value.cash.amount) || 0) + (parseFloat(createForm.value.bank.amount) || 0);
  if (totalPaidAmount !== totalAmount) {
    isSubmit.value = false;
    Swal.fire({
      icon: 'error',
      title: 'Amount Mismatch',
      text: totalPaidAmount < totalAmount
        ? 'Paid amount is less than the total amount.'
        : 'Paid amount is more than the total amount.',
      confirmButtonText: 'OK',
    });
    return;
  }
  //createForm.loan_payment_amount || 0) + (createForm.loan_interest_amount 
  isSubmit.value = true;
  router.post(route('loan-payments.store'), createForm.value, {
    onSuccess: () => {
      showCreateModal.value = false;
      isSubmit.value = false;
      createForm.value = {
        loan_id: null,
        party_id: null,
        loan_payment_date: getCurrentDateTimeLocal(),
        loan_payment_amount: '',
        loan_payment_note: '',
        status: '1',
        isBank: false,
        isMfs: false,
        isCash: true,
        cash: {
          date: getCurrentDateTimeLocal(),
          amount: 0,
        },

        bank: {
          method: '',
          receiver_account_id: null,
          amount: 0,
          date: getCurrentDateTimeLocal(),
          client_bank_name: '',
          client_bank_account: '',
          transaction_number: '',
          cheque_number: '',
        },
      };
    },
    onError: (errs) => {
      isSubmit.value = false;
      console.error(errs);
    },
  });
};

const deleteData = (id) => {
  router.delete(route('loan-payments.destroy', id));
};

const selectedParty = ref();
const totalDueLoan = ref();
const totalDueInterest = ref();
const totalDue = ref();
watch(selectedLoan, (val) => {
  console.log(val)
  selectedParty.value = val?.party
  createForm.value.loan_id = val?.id || null;
  createForm.value.party_id = val?.party?.id || null;
  totalDueLoan.value = (val?.loan_amount || 0) - (val?.total_paid_loan || 0)
  totalDueInterest.value = (val?.loan_interest_amount || 0) - (val?.total_paid_interest || 0)
  totalDue.value = ((totalDueInterest.value || 0) + (totalDueLoan.value || 0))
});

watch(selectedAccForBank, val => createForm.value.bank_ac_id = val?.id || null);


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