<template>
  <Head title="DuePaymentView" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('purchaseInvoiceDudePaymentReceipt') }}
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/purchase-returns">{{ $t('purchaseReturn') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/purchase_invoices">{{ $t('purchaseInvoice') }}
          </a>
        </li>
      </ol>
    </div>

    <PrintLayout>
      <div class="box">
        <div class="box-header no-print flex justify-end">
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
        <div class="box-body">
          <div class="flex justify-between mb-4">
            <div>
              <h6 class="font-semibold">PAYMENT DETAILS</h6>
              <p><strong>Payment ID:</strong> {{ padToSixDigits(payment?.id) }}</p>
              <p><strong>Invoice ID:</strong> {{ payment?.purchase_inv_id ? padToSixDigits(payment?.purchase_inv_id) :
                'N/A' }}</p>
              <p><strong>Supplier Name:</strong> {{ party?.[0]?.party_name }}</p>
              <p><strong>Payment Date:</strong> {{ formatDate(payment?.purchase_inv_payment_date) }}</p>
            </div>
            <div class="text-end">
              <h6 class="font-semibold">CREATED BY</h6>
              <p><strong>Name:</strong> {{ payment?.created_by?.name }} || {{ payment?.created_by?.role }}</p>
              <p><strong>Created Date:</strong> {{ formatDate(payment?.created_at) }}</p>
              <h6 class="font-semibold">PRINT BY</h6>
              <p><strong>Name:</strong> {{ loggedInUser?.name }} || {{ loggedInUser?.role }}</p>
              <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
            </div>
          </div>

          <div class="mb-4">
            <div class="text-center">
              <h6 class="font-semibold mb-2">PAYMENT SUMMARY</h6>
            </div>
            <table class="w-full border-collapse border border-gray-300">
              <tbody>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">SN</th>
                  <th class="border border-gray-300 px-2 text-start">Particulars</th>
                  <th class="border border-gray-300 px-2 text-start">Due</th>
                  <th class="border border-gray-300 px-2 text-end">Paid</th>
                </tr>
                <tr>
                  <td class="border border-gray-300 px-2 text-start">1</td>
                  <td class="border border-gray-300 px-2 text-start">Supplier Due Amount</td>
                  <td class="border border-gray-300 px-2 text-start">{{currencySymbol }} {{ formatNumber(payment?.purchase_inv_payment_amount +
                    party?.[0]?.due_amount) }} </td>
                  <th class="border border-gray-300 px-2 text-end"></th>


                </tr>
                <tr>
                  <td class="border border-gray-300 px-2 text-start">2</td>
                  <td class="border border-gray-300 px-2 text-start">Due Paid</td>
                  <th class="border border-gray-300 px-2 text-start"></th>
                  <td class="border border-gray-300 px-2 text-end">{{currencySymbol }} {{ formatNumber(payment?.purchase_inv_payment_amount) }} </td>
                </tr>
                <tr>
                  <td  colspan="4" class="border border-gray-300 px-2 text-end">Current Due: {{ currencySymbol }} {{ formatNumber(party?.[0]?.due_amount) }} 
                  </td>
                </tr>

                <!--<tr>
                  <th class="border border-gray-300 px-2 text-start">Paid Invoice Amount</th>
                  <td class="border border-gray-300 px-2 text-end">{{ payment?.purchase_inv_payment_amount }} {{
                    currencySymbol }}</td>
                </tr>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Total Paid Amount</th>
                  <td class="border border-gray-300 px-2 text-end">{{ party?.[0]?.total_paid_amount }} {{
                    currencySymbol }}</td>
                </tr>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Total Amount</th>
                  <td class="border border-gray-300 px-2 text-end">{{ party?.[0]?.total_invoice_amount }} {{
                    currencySymbol }}</td>
                </tr>
                <tr v-if="party?.[0]?.due_amount > 0">
                  <th class="border border-gray-300 px-2 text-start">Due</th>
                  <td class="border border-gray-300 px-2 text-end">{{ party?.[0]?.due_amount }} {{ currencySymbol }}
                  </td>
                </tr>-->
              </tbody>
            </table>
          </div>

          <div class="flex justify-between pt-4">
            <div>
              <h6 class="mb-7">Supplier Signature</h6>
              <p>............................</p>
              <p class="font-semibold">Name</p>
            </div>
            <div class="text-end">
              <h6 class="mb-7">Authorize Signature</h6>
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
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import { usePage } from '@inertiajs/vue3';
import { format } from 'date-fns';

const page = usePage();
const appSettings = page.props.appSettings;

const currencySymbol = appSettings.currency_symbol;
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy';
const pointLengthFormat = Number(appSettings.point_length) || 2;

function formatNumber(value) {
  if (value === null || value === undefined || isNaN(value)) {
    return (0).toFixed(pointLengthFormat);
  }
  return Number(value).toFixed(pointLengthFormat);
}
function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A';
  return format(new Date(val), `${dateFormat} HH:mm`);
}

const padToSixDigits = (num) => {
  return num.toString().padStart(6, '0');
};

const props = defineProps({
  payment: Object,
  party: Array,
  loggedInUser: Object,
  companyName: Array
});

const printPage = () => {
  window.print();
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