<template>
  <Head title="ExpenseVoucher Details" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('expenseVoucher') }}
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
              <h6 class="font-semibold">EXPENSE VOUCHER</h6>
              <p><strong>Voucher ID:</strong> {{ padToSixDigits(props.expenseVoucher.id) }}</p>
              <p><strong>Party Name:</strong> {{ props.expenseVoucher.party?.party_name || 'N/A' }}</p>
              <p><strong>Head:</strong> {{ props.expenseVoucher.head?.name || 'N/A' }}</p>
              <p><strong>Voucher Date:</strong> {{ formatDate(props.expenseVoucher.exp_voucher_date) }}</p>
              <p><strong>Note:</strong> {{ props.expenseVoucher.exp_voucehr_note || 'N/A' }}</p>
              <p><strong>Amount:</strong> {{ props.expenseVoucher.exp_voucher_amount }}</p>
            </div>
            <div class="text-end">
              <h6 class="font-semibold">CREATED BY</h6>
              <p><strong>Name:</strong> {{ props.expenseVoucher.created_by?.name || 'N/A' }}</p>
              <p><strong>Created Date:</strong> {{ formatDate(props.expenseVoucher.created_at) }}</p>
              <h6 class="font-semibold">PRINT BY</h6>
              <p><strong>Name:</strong> {{ props.loggedInUser?.name || 'N/A' }}</p>
              <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
            </div>
          </div>
          <div class="mb-4 text-center">
            <h6 class="font-semibold mb-2">PAYMENT DETAILS</h6>
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="border border-gray-300 px-2">SN</th>
                  <th class="border border-gray-300 px-2">Payment Date</th>
                  <th class="border border-gray-300 px-2">Due</th>
                  <th class="border border-gray-300 px-2 text-end">Amount</th>
                </tr>
              </thead>
              <tbody>
                <tr>
                  
                  <td class="border border-gray-300 px-2">1</td>
                  <td class="border border-gray-300 px-2">{{ formatDate(props.expenseVoucher.exp_voucher_date) }}</td>
                  <td class="border border-gray-300 px-2">{{ props.expenseVoucher.exp_voucher_amount - props.expenseVoucher.total_paid_amount }}</td>
                  <td class="border border-gray-300 px-2 text-end">{{props.expenseVoucher.exp_voucher_amount }}</td>
                </tr>
              </tbody>
            </table>
          </div>
          <!--{{ expenseVoucher }}-->
          <div class="flex justify-between pt-4">
            <div>
              <h6 class="mb-7">Party Signature</h6>
              <p>............................</p>
              <p class="font-semibold">{{ props.expenseVoucher.party?.party_name || 'N/A' }}</p>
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
import { Head } from '@inertiajs/vue3';

const props = defineProps({
  expenseVoucher: {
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

const formatDate = (date) => {
  if (!date) return 'N/A';
  const d = new Date(date);
  return `${d.getDate()}-${d.getMonth() + 1}-${d.getFullYear()} ${d.getHours()}:${d.getMinutes()}`;
};

const formatCurrency = (amount) => {
  return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(amount || 0);
};

const statusLabel = (status) => {
  switch (status) {
    case 0: return 'Created';
    case 1: return 'Approved';
    case 9: return 'Deleted';
    default: return 'Unknown';
  }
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