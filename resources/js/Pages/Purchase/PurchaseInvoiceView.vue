<template>

  <Head title="PurchaseInvoice" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('purchaseInvoiceDetails') }}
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
              <h6 class="font-semibold">PURCHASE INVOICE</h6>
              <p><strong>Invoice ID:</strong> {{ padToSixDigits(invoice.id) }}</p>
              <p><strong>Memo No:</strong> {{ invoice.purchase_inv_memo_no }}</p>
              <p><strong>Supplier Name:</strong> {{ invoice.supplier ? invoice.supplier?.party_name : 'N/A' }}</p>
              <p><strong>Purchase Date:</strong> {{ formatDate(invoice.purchase_inv_date) }}</p>
            </div>
            <div class="text-end">
              <h6 class="font-semibold">CREATED BY</h6>
              <p><strong>Name:</strong> {{ props.invoice?.created_by?.name }} || {{ props.invoice?.created_by?.role }}
              </p>
              <p><strong>Created Date:</strong> {{ formatDate(invoice?.created_at) }}</p>
              <h6 class="font-semibold">PRINT BY</h6>
              <p><strong>Name:</strong> {{ loggedInUser?.name }} || {{ loggedInUser?.role }}</p>
              <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
            </div>
          </div>

          <div class="mb-4 text-center">
            <h6 class="font-semibold mb-2">PRODUCT DETAILS</h6>
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="border border-gray-300 px-2 text-start">SN</th>
                  <th class="border border-gray-300 px-2">Product</th>
                  <th class="border border-gray-300 px-2">Quantity</th>
                  <th class="border border-gray-300 px-2">Weight</th>
                  <th class="border border-gray-300 px-2">
                    <div class="flex justify-end text-end">
                      Price
                    </div>
                  </th>
                  <th class="border border-gray-300 px-2 ">
                    <div class="flex justify-end">
                      Total
                    </div>
                  </th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(item, index) in invoice.items" :key="item.id">
                  <td class="border border-gray-300 px-2 text-start">{{ index + 1 }}</td>
                  <td class="border border-gray-300 px-2">
                    <div>
                      <div class="leading-none pb-1">
                        <span class="font-extrabold">{{ item.product.product_name }}</span>
                      </div>
                      <div class="leading-none">
                        <span class="text-[0.6875rem] font-bold"></span> <span class="text-[0.6875rem] ">ID: {{
                          padToSixDigits(item.product.id) }}</span>
                      </div>
                    </div>
                  </td>
                  <!--{{item}}-->
                  <td class="border border-gray-300 px-2">{{ item.purchase_prduct_quantity }}</td>
                  <td class="border border-gray-300 px-2">{{ item.meat_weight }}</td>
                  <td class="border border-gray-300 px-2">
                    <div class="flex justify-end">
                      {{ item.purchase_price.toFixed(decimalPoint) }}
                    </div>
                  </td>
                  <td class="border border-gray-300 px-2 ">
                    <div class="flex justify-end">
                      {{ (item.purchase_prduct_quantity * item.purchase_price).toFixed(decimalPoint) }}
                    </div>
                  </td>
                </tr>
                <tr v-if="invoice.items.length" class="font-bold bg-gray-100">
                  <td colspan="4" class="border border-gray-300 px-2 text-right"></td>
                  <td class="border border-gray-300 px-2 text-right">Total:</td>
                  <td class="border border-gray-300 px-2 text-right">
                    {{
                      invoice.items.reduce(
                        (sum, i) => sum + (parseFloat(i.purchase_prduct_quantity) || 0) * (parseFloat(i.purchase_price) ||
                          0),
                    0
                    ).toFixed(decimalPoint)
                    }}
                  </td>
                </tr>
              </tbody>
            </table>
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
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Paid By MFS</th>
                      <td class="border border-gray-300 px-2 text-end">{{ mfsPayments }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Paid By Bank</th>
                      <td class="border border-gray-300 px-2 text-end">{{ bankPayments }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Paid By Cash</th>
                      <td class="border border-gray-300 px-2 text-end">{{ cashPayments }} {{ currencySymbol }}</td>
                    </tr>
                    <tr v-if="totalPaid < invoice.purchase_inv_neet_amount">
                      <th class="border border-gray-300 px-2 text-start">Due</th>
                      <td class="border border-gray-300 px-2 text-end">{{ dueAmount }} {{ currencySymbol }}</td>
                    </tr>
                    <tr v-if="totalPaid > invoice.purchase_inv_neet_amount">
                      <th class="border border-gray-300 px-2 text-start">Return</th>
                      <td class="border border-gray-300 px-2 text-end">{{ totalPaid - invoice.purchase_inv_neet_amount
                        }} {{ currencySymbol }}</td>
                    </tr>
                  </tbody>
                </table>
              </div>
              <div class="w-full">
                <table class="w-full border-collapse border border-gray-300">
                  <tbody>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Purchase Price</th>
                      <td class="border border-gray-300 px-2 text-end">{{ invoice.purchase_inv_gross_amount }} {{
                        currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Discount</th>
                      <td class="border border-gray-300 px-2 text-end">{{ invoice.purchase_inv_discount_amount }} {{
                        currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">VAT</th>
                      <td class="border border-gray-300 px-2 text-end">{{ invoice.purchase_inv_vat_amount }} {{
                        currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">GST</th>
                      <td class="border border-gray-300 px-2 text-end">{{ invoice.purchase_inv_gst_amount }} {{
                        currencySymbol }}</td>
                    </tr>
                  </tbody>
                </table>
              </div>

            </div>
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



import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
const page = usePage()
const appSettings = page.props.appSettings
const decimalPoint = appSettings.point_length




const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}

const padToSixDigits = (num) => {
  return num.toString().padStart(6, '0');
};




// Define props
const props = defineProps({
  invoice: Object,
  totalPaid: Number,
  bankPayments: Number,
  cashPayments: Number,
  mfsPayments: Number,
  dueAmount: Number,
  loggedInUser: Object, // Include logged-in user prop
  companyName: Array
});

const printPage = () => {
  window.print();
};




</script>

<style scoped>
/* Ensure non-printable elements are hidden during printing */
@media print {

  .no-print,
  .no-print * {
    display: none !important;
  }

  /* Ensure PrintLayout content is visible */
  #printArea {
    display: block !important;
    width: 100%;
    margin: 0;
    padding: 0.5in;
  }
}
</style>