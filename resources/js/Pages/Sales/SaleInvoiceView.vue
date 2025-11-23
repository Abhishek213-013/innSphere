<template>

  <Head title="SaleInvoices" />
  <CustomLayout>

    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('saleInvoiceDetails') }}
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
            href="/sale-returns">{{ $t('saleReturn') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/due-collection">{{ $t('saleDueCollection') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/sale_invoices">{{ $t('saleInvoice') }}
          </a>
        </li>
      </ol>
    </div>
    <!--{{ invoice }}-->
    <div class="box">
      <PrintLayout>
        <div class="box-header no-print flex justify-end">
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>


        <div class="box-body">
          <div class="flex justify-between mb-4">
            <div>
              <h6 class="font-semibold">SALE INVOICE</h6>
              <p><strong>Invoice ID:</strong> {{ padToSixDigits(invoice.id) }}</p>
              <p><strong>Memo No:</strong> {{ invoice.sale_inv_memo_no }}</p>
              <p><strong>Customer Name:</strong> {{ invoice.party ? invoice.party?.party_name : 'N/A' }}</p>
              <p><strong>Sale Date:</strong> {{ formatDate(invoice.sale_inv_date) }}</p>
            </div>
            <div class="text-end">
              <h6 class="font-semibold">CREATED BY</h6>
              <p><strong>Name:</strong> {{ props.invoice?.created_by?.name }} || {{ props.invoice?.created_by?.role }}
              </p>
              <p><strong>Created Date:</strong> {{ formatDate(props.invoice?.created_at) }}</p>
              <h7 class="font-semibold">PRINT BY</h7>
              <p><strong>Name:</strong> {{ loggedInUser?.name }} ||{{ loggedInUser?.role }} </p>
              <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
            </div>
          </div>

          <div class="mb-4">
            <h6 class="font-semibold mb-2 text-center">PRODUCT DETAILS</h6>
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="border border-gray-300 p-2 text-start">SN</th>
                  <th class="border border-gray-300 p-2 text-start">Product</th>
                  <th class="border border-gray-300 p-2 text-start">Quantity</th>
                  <th class="border border-gray-300 p-2  text-end">Price</th>
                  <th class="border border-gray-300 p-2  text-end">Total</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(item, index) in invoice.items" :key="item.id">
                  <td class="border border-gray-300 p-2">{{ index + 1 }}</td>
                  <td class="border border-gray-300 p-2">
                    <div>
                      <div class="leading-none pb-1">
                        <span class="font-extrabold">{{ item.product.product_name }}</span>
                      </div>
                      <div class="leading-none">
                        <span class="text-[0.6875rem] font-bold"></span> <span class="text-[0.6875rem] ">ID:
                          {{ padToSixDigits(item.product.id) }}
                        </span>
                      </div>
                    </div>
                  </td>
                  <td class="border border-gray-300 p-2">{{ item.product_quantity }}</td>
                  <td class="border border-gray-300 p-2 text-end">{{ Number(item.sale_inv_item_price ?? 0).toFixed(2) }}
                    {{ currencySymbol }}
                  </td>
                  <td class="border border-gray-300 p-2 text-end">{{ Number((item.product_quantity *
                    item.sale_inv_item_price) ?? 0).toFixed(2) }} {{ currencySymbol }}</td>
                </tr>
              </tbody>
              <tfoot v-if="invoice.items?.length">
                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                  <td colspan="2" class="border border-gray-300 p-2 text-right">Total:</td>
                  <td class="border border-gray-300 p-2">
                    {{
                      invoice.items.reduce((sum, i) => sum + (parseFloat(i.product_quantity) || 0), 0)
                    }}
                  </td>
                  <td class="border border-gray-300 p-2"></td>
                  <td class="border border-gray-300 p-2 text-end">
                    {{
                      invoice.items.reduce((sum, i) => sum + ((parseFloat(i.product_quantity) || 0) *
                        (parseFloat(i.sale_inv_item_price) || 0)), 0).toFixed(decimalPoint)
                    }} {{ currencySymbol }}
                  </td>
                </tr>
              </tfoot>
            </table>
          </div>

          <div class="mb-4 ">
            <div class="text-center">
              <h6 class="font-semibold mb-2 ">PAYMENT DETAILS</h6>
            </div>
            <div class="flex justify-between">
              <div class="w-full me-2">
                <table class="w-full border-collapse border border-gray-300">
                  <tbody>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Total Paid Amount</th>
                      <td class="border border-gray-300 px-2 text-end">{{ totalPaid || '00.00' }} {{ currencySymbol }}
                      </td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Paid By MFS</th>
                      <td class="border border-gray-300 px-2 text-end">{{ mfsPayments || '00.00' }} {{ currencySymbol }}
                      </td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Paid By Bank</th>
                      <td class="border border-gray-300 px-2 text-end">{{ bankPayments || '00.00' }} {{ currencySymbol
                        }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Paid By Cash</th>
                      <td class="border border-gray-300 px-2 text-end">{{ cashPayments || '00.00' }} {{ currencySymbol
                        }}</td>
                    </tr>
                    <tr v-if="totalPaid > invoice.sale_inv_neet_amount">
                      <th class="border border-gray-300 px-2 text-start">Returned Amount</th>
                      <td class="border border-gray-300 px-2 text-end">{{ totalPaid - invoice.sale_inv_neet_amount }} {{
                        currencySymbol }}</td>
                    </tr>

                  </tbody>
                </table>
                <div class="mt-5">
                  <!--<strong class="me-3">Paid In Word:</strong><span class="text-primary">Five Hundred Only</span>-->
                </div>
                <div
                  v-if="invoice.sale_inv_neet_amount - (invoice.sale_inv_paid_amount - invoice.sale_inv_return_amount)"
                  class="mt-5">
                  <strong class="me-3">Due Amount:</strong><span
                    class="border border-gray-600 border-solid p-1 rounded-sm">{{ invoice.sale_inv_neet_amount -
                      (invoice.sale_inv_paid_amount - invoice.sale_inv_return_amount)
                    }} {{ currencySymbol }}</span>
                </div>
              </div>
              <div class="w-full">
                <table class="w-full border-collapse border border-gray-300">
                  <tbody>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Sale Price</th>
                      <td class="border border-gray-300 px-2 text-end">{{ Number(props.invoice.sale_inv_gross_amount ??
                        0).toFixed(2) }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Discount</th>
                      <td class="border border-gray-300 px-2 text-end">{{ Number(props.invoice.sale_inv_discount_amount
                        ?? 0).toFixed(2) }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">VAT</th>
                      <td class="border border-gray-300 px-2 text-end">{{ Number(props.invoice.slae_inv_vat_amount ??
                        0).toFixed(2) }} {{ currencySymbol }}</td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">GST</th>
                      <td class="border border-gray-300 px-2 text-end">{{ Number(props.invoice.sale_inv_gst_amount ??
                        0).toFixed(2) }} {{ currencySymbol }}</td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </div>
          </div>

          <div class="flex justify-between pt-4">
            <div>
              <h6 class="mb-7">Customer Signature</h6>

              <p>............................</p>
              <p class="font-semibold">{{ invoice.party ? invoice.party?.party_name : 'N/A' }}</p>
            </div>
            <div class="">
              <div v-if="invoice.sale_inv_due_amount == 0" class="">
                <div class="text-center">
                  <img src="../../../../public/assets/images/paid.png" alt="" style="width: 150px; height: 100px;">
                </div>
              </div>
            </div>
            <div class="text-end">
              <h6 class="mb-7">Authorize Signature</h6>

              <p>............................</p>
              <p class="font-semibold">Company Name</p>
            </div>
          </div>
        </div>
      </PrintLayout>

    </div>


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

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}



// Define props
const props = defineProps({
  invoice: Object,
  totalPaid: Number,
  bankPayments: Array,
  cashPayments: Array,
  dueAmount: Number,
  loggedInUser: Object,
});
const printPage = () => {
  window.print();
}

function padToSixDigits(num) {
  return num.toString().padStart(6, '0');
}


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