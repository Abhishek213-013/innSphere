<template>
  <Head title="ExpenseVoucher Payment" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('expenseVoucherPayment') }}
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
            href="/expense-voucher">{{ $t('expenseVoucher') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/expense-payment">{{ $t('expenseVoucherPayment') }}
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
              <h6 class="font-semibold">INCOME VOUCHER PAYMENT</h6>
              <p><strong>Payment ID:</strong> {{ padToSixDigits(props.incomeVoucherPayment.id) }}</p>
              <!--<p><strong>Voucher:</strong> {{ (props.incomeVoucherPayment) || 'N/A' }}</p>-->
              <p><strong>Voucher ID:</strong> {{ padToSixDigits(props.incomeVoucherPayment?.exp_vou_id) || 'N/A' }}</p>
              <p><strong>Party Name:</strong> {{ props.incomeVoucherPayment.party?.party_name || 'N/A' }}</p>
              <p><strong>Payment Date:</strong> {{ formatDate(props.incomeVoucherPayment.exp_vou_pay_date) }}</p>
            </div>
            <div class="text-end">
              <h6 class="font-semibold">CREATED BY</h6>
              <p><strong>Name:</strong> {{ props.incomeVoucherPayment.created_by?.name || 'N/A' }}</p>
              <p><strong>Created Date:</strong> {{ formatDate(props.incomeVoucherPayment.created_at) }}</p>
              <h6 class="font-semibold">PRINT BY</h6>
              <p><strong>Name:</strong> {{ props.loggedInUser?.name || 'N/A' }}</p>
              <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
            </div>
          </div>

          <div class="mb-4 text-center">
            <h6 class="font-semibold mb-2">PAYMENT DETAILS</h6>
            <table class="w-full border-collapse border border-gray-300">
              <thead>
                <tr>
                  <th class="border border-gray-300 px-2">SN</th>
                  <th class="border border-gray-300 px-2">Payment Date</th>
                  <th class="border border-gray-300 px-2 text-end">Amount</th>
                </tr>
              </thead>
              <tbody>
                <tr>
                  <td class="border border-gray-300 px-2">1</td>
                  <td class="border border-gray-300 px-2">{{ formatDate(props.incomeVoucherPayment.exp_vou_pay_date) }}</td>
               
                  <td class="border border-gray-300 px-2 text-end">{{ props.incomeVoucherPayment.exp_vou_pay_amount }} {{ currencySymbol }}</td>
                </tr>
              </tbody>
            </table>
          </div>

          <div class="flex justify-between pt-4">
            <div>
              <h6 class="mb-7">Party Signature</h6>
              <p>............................</p>
              <p class="font-semibold">{{ props.incomeVoucherPayment.party?.party_name || 'N/A' }}</p>
            </div>
            <div class="text-end">
              <h6 class="mb-7">Authorize Signature</h6>
              <p>............................</p>
              <p class="font-semibold">{{ props.companyName?.[0]?.company_name || 'N/A' }}</p>
            </div>
          </div>
        </div>
      </div>
    </PrintLayout>
  </CustomLayout>
</template>

<script setup>
import { defineProps } from 'vue';
import { Link } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
import { Head } from '@inertiajs/vue3';

const page = usePage()
const appSettings = page.props.appSettings

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}



const props = defineProps({
  incomeVoucherPayment: {
    type: Object,
    required: true,
  },
  loggedInUser: {
    type: Object,
    default: () => ({}),
  },
  companyName: {
    type: Array,
    default: () => [],
  },
});

const printPage = () => {
  window.print();
};

const padToSixDigits = (num) => {
  return num ? num.toString().padStart(6, '0') : 'N/A';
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