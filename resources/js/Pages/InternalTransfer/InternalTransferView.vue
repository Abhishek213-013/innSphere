<template>

  <Head title="Internal Transfer View" />

  <CustomLayout>
    <!-- Page Header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('internalTransferView') }}
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center " href="/dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center "
            href="/internal-transfers">
            {{ $t('internalTransfer') }}
          </a>
        </li>
      </ol>
    </div>

    <!-- Print Layout -->
    <PrintLayout>
      <div class="box">
        <div class="box-header no-print flex justify-end">
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i> Print
          </button>
        </div>

        <div class="box-body">
          <!-- Top Section -->
          <div class="flex justify-between mb-4">
            <div>
              <h6 class="font-semibold uppercase">INTERNAL TRANSFER DETAILS</h6>
              <p><strong>Transfer ID:</strong> {{ padToSixDigits(internalTransfer.id) }}</p>
              <p><strong>Manual Voucher:</strong> {{ internalTransfer.manual_voucher || 'N/A' }}</p>
              <p><strong>Transfer Date:</strong> {{ formatDate(internalTransfer.internal_trf_date) }}</p>
              <p><strong>Note:</strong> {{ internalTransfer.note || 'N/A' }} </p>
            </div>

            <div class="text-end">
              <h6 class="font-semibold uppercase">CREATED BY</h6>
              <p><strong>Name:</strong> {{ internalTransfer.created_by?.name || 'N/A' }}</p>
              <p><strong>Created Date:</strong> {{ formatDate(internalTransfer.created_at) }}</p>

              <h6 class="font-semibold uppercase mt-4">PRINT BY</h6>
              <p><strong>Name:</strong> {{ loggedInUser?.name || 'N/A' }}</p>
              <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
            </div>
          </div>

          <div class="mb-4 text-center">
            <h6 class="font-semibold mb-2">PAYMENT DETAILS</h6>
            <table class="w-full border-collapse border border-gray-300">
              <thead class="bg-black/10 dark:bg-black/20 dark:text-white">
                <tr>
                  <th class="border border-gray-300 px-2  w-10">SN</th>
                  <th class="border border-gray-300 px-2">From Acc</th>
                  <th class="border border-gray-300 px-2">To Acc</th>
                  <th class="border border-gray-300 px-2 text-end w-20">Amount</th>
                </tr>
              </thead>
              <tbody>
                <tr>
                  <td class="border border-gray-300 px-2">1</td>
                  <td class="border border-gray-300 px-2">{{ internalTransfer.from_type == 'bank' ? internalTransfer.from_bank_account.bank_account_title : internalTransfer.from_cash_account.cash_account_title   }}</td>
                  <td class="border border-gray-300 px-2">{{ internalTransfer.to_type == 'bank' ? internalTransfer.to_bank_account.bank_account_title : internalTransfer.to_cash_account.cash_account_title   }}</td>
                  <td class="border border-gray-300 px-2 text-end w-32"> {{ currencySymbol }} {{ internalTransfer.amount?.toFixed(decimalPoint) }}
                  </td>
                </tr>
              </tbody>
            </table>
          </div>

          <!-- Signatures -->
          <div class="flex justify-between pt-6">
            <div>
              <h6 class="mb-6">From Account Signature</h6>
              <p>............................</p>
              <p class="font-semibold">{{ internalTransfer.from_account?.account_title || 'N/A' }}</p>
            </div>
            <div class="text-end">
              <h6 class="mb-6">To Account Signature</h6>
              <p>............................</p>
              <p class="font-semibold">{{ internalTransfer.to_account?.account_title || 'N/A' }}</p>
            </div>
          </div>
        </div>
      </div>
    </PrintLayout>
  </CustomLayout>
</template>

<script setup>
import { defineProps } from 'vue';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '@/Pages/Print/PrintLayout.vue';
import { Head, usePage } from '@inertiajs/vue3';
import { format } from 'date-fns';

const page = usePage();
const appSettings = page.props.appSettings;
const currencySymbol = appSettings.currency_symbol;
const dateFormat = appSettings.date_format_string || 'dd MMM yyyy';
const decimalPoint = appSettings.point_length ;

const props = defineProps({
  internalTransfer: {
    type: Object,
    required: true,
  },
  loggedInUser: {
    type: Object,
    default: () => ({}),
  },
});

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A';
  return format(new Date(val), `${dateFormat} `);
}

function padToSixDigits(num) {
  return num ? num.toString().padStart(6, '0') : 'N/A';
}

const printPage = () => window.print();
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
