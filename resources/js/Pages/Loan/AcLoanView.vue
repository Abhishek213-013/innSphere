
<template>
  <Head title="Loan" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('loanView') }} 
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

    <PrintLayout>
      <div class="box">
        <div class="box-header no-print flex justify-end">
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i> Print
          </button>
        </div>
        <div class="box-body">
          <div class="flex justify-between mb-4">
            <div>
              <h6 class="font-semibold">LOAN DETAILS</h6>
              <p><strong>Loan ID:</strong> {{ padToSixDigits(loan?.id) }}</p>
              <p><strong>Party Name:</strong> {{ loan.party ? loan.party.party_name : 'N/A' }}</p>
              <p><strong>Loan Date:</strong> {{ formatDate(loan.loan_date) }}</p>
              <p><strong>Loan Amount:</strong> {{ loan.loan_amount }} {{ currencySymbol }}</p>
              <p><strong>Interest Rate:</strong> {{ loan.loan_interest_rate }}%</p>
              <p><strong>Interest Amount:</strong> {{ loan.loan_interest_amount }} {{ currencySymbol }}</p>
              <p><strong>Duration:</strong> {{ loan.loan_duration }} Years</p>
              <p><strong>Note:</strong> {{ loan.loan_note || 'N/A' }}</p>
            </div>
            <div class="text-end">
              <h6 class="font-semibold">CREATED BY</h6>
              <p><strong>Name:</strong> {{ loan.created_by ? loan.created_by.name : 'N/A' }} || {{ loan.created_by ? loan.created_by.role : 'N/A' }}</p>
              <p><strong>Created Date:</strong> {{ formatDate(loan.created_at) }}</p>
              <h6 class="font-semibold">PRINT BY</h6>
              <p><strong>Name:</strong> {{ loggedInUser.name }} || {{ loggedInUser.role }}</p>
              <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
            </div>
          </div>

          <div class="mb-4">
            <div class="text-center">
              <h6 class="font-semibold mb-2">PAYMENT DETAILS</h6>
            </div>
            <div class="flex justify-between">
              <div class="w-full me-2">
                <table class="w-full border-collapse border border-gray-300">
                  <tbody>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Total Paid Amount</th>
                      <td class="border border-gray-300 px-2 text-end">{{ totalPaid }} {{ currencySymbol }}</td>
                    </tr>
                    <!--<tr>
                      <th class="border border-gray-300 px-2 text-start">Paid By Cash</th>
                      <td class="border border-gray-300 px-2 text-end">{{ cashPayments.length ? cashPayments[0].amount : 0 }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Paid By Bank</th>
                      <td class="border border-gray-300 px-2 text-end">{{ bankPayments.length ? bankPayments[0].amount : 0 }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Paid By MFS</th>
                      <td class="border border-gray-300 px-2 text-end">{{ mfsPayments.length ? mfsPayments.reduce((sum, payment) => sum + (payment.amount || 0), 0) : 0 }} {{ currencySymbol }}</td>
                    </tr>-->
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Total Paid Loan</th>
                      <td class="border border-gray-300 px-2 text-end">{{ loan.total_paid_loan }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Total Paid Interest</th>
                      <td class="border border-gray-300 px-2 text-end">{{ loan.total_paid_interest }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Due</th>
                      <td class="border border-gray-300 px-2 text-end">{{ dueAmount }} {{ currencySymbol }}</td>
                    </tr>
                    <tr v-if="totalPaid > (loan.loan_amount + loan.loan_interest_amount)">
                      <th class="border border-gray-300 px-2 text-start">Overpaid</th>
                      <td class="border border-gray-300 px-2 text-end">{{ totalPaid - (loan.loan_amount + loan.loan_interest_amount) }} {{ currencySymbol }}</td>
                    </tr>
                  </tbody>
                </table>
              </div>
              <div class="w-full">
                <table class="w-full border-collapse border border-gray-300">
                  <tbody>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Loan Amount</th>
                      <td class="border border-gray-300 px-2 text-end">{{ loan.loan_amount }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Interest Amount</th>
                      <td class="border border-gray-300 px-2 text-end">{{ loan.loan_interest_amount }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Total Amount</th>
                      <td class="border border-gray-300 px-2 text-end">{{ loan.loan_amount + loan.loan_interest_amount }} {{ currencySymbol }}</td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </div>
          </div>

          <div v-if="bankPayments.length" class="mb-4">
            <div class="text-center">
              <h6 class="font-semibold mb-2">BANK PAYMENT DETAILS</h6>
            </div>
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="border border-gray-300 px-2 text-start">Method</th>
                  <th class="border border-gray-300 px-2 text-start">Bank Name</th>
                  <th class="border border-gray-300 px-2 text-start">Account Number</th>
                  <th class="border border-gray-300 px-2 text-start">Transaction Number</th>
                  <th class="border border-gray-300 px-2 text-start">Cheque Number</th>
                  <th class="border border-gray-300 px-2 text-end">Amount</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(payment, index) in bankPayments" :key="index">
                  <td class="border border-gray-300 px-2">{{ payment.method || 'N/A' }}</td>
                  <td class="border border-gray-300 px-2">{{ payment.client_bank_name || 'N/A' }}</td>
                  <td class="border border-gray-300 px-2">{{ payment.client_bank_account || 'N/A' }}</td>
                  <td class="border border-gray-300 px-2">{{ payment.transaction_number || 'N/A' }}</td>
                  <td class="border border-gray-300 px-2">{{ payment.cheque_number || 'N/A' }}</td>
                  <td class="border border-gray-300 px-2 text-end">{{ payment.amount || 0 }} {{ currencySymbol }}</td>
                </tr>
              </tbody>
            </table>
          </div>

          <div class="flex justify-between pt-4">
            <div>
              <h6 class="mb-7">Party Signature</h6>
              <p>............................</p>
              <p class="font-semibold">{{ loan.party ? loan.party.party_name : 'N/A' }}</p>
            </div>
            <div class="text-end">
              <h6 class="mb-7">Authorized Signature</h6>
              <p>............................</p>
              <p class="font-semibold">{{ companyName[0].company_name }}</p>
            </div>
          </div>
        </div>
      </div>
    </PrintLayout>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { defineProps } from 'vue';
import { usePage, Link } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
//import PrintLayout from '@/Components/PrintLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import { format } from 'date-fns';

const page = usePage();
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)
const appSettings = page.props.appSettings;

const currencySymbol = appSettings.currency_symbol;
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy';

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A';
  return format(new Date(val), `${dateFormat} HH:mm`);
}

const props = defineProps({
  loan: Object,
  totalPaid: Number,
  cashPayments: Array,
  bankPayments: Array,
  mfsPayments: Array,
  dueAmount: Number,
  loggedInUser: Object,
  companyName: Array,
});

const printPage = () => {
  window.print();
};

const padToSixDigits = (num) => {
  return num.toString().padStart(6, '0');
};
</script>

<style scoped>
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
</style>
