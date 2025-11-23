<template>

  <Head title="PurchaseReturnView" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('purchaseReturnDetails') }}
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
            href="/purchase_invoices">{{ $t('purchaseInvoice') }}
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
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/due-payment">{{
            $t('duePayment') }}
          </a>
        </li>
      </ol>
    </div>
    <!--{{ purchaseReturn }}-->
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
              <h6 class="font-semibold">PURCHASE RETURN</h6>
              <p><strong>Return ID:</strong> {{ padToSixDigits(purchaseReturn.id) }}</p>
              <p><strong>Party Name:</strong> {{ purchaseReturn.party ? purchaseReturn.party.party_name : 'N/A' }}</p>
              <p><strong>Return Date:</strong> {{ formatDate(purchaseReturn.purchase_return_date) }}</p>
              <p><strong>Invoice No:</strong> {{ purchaseReturn.purchase_invoice?.purchase_inv_no || 'N/A' }}</p>
            </div>
            <div class="text-end">
              <h6 class="font-semibold">CREATED BY</h6>
              <p>
                <strong>Name:</strong> {{ purchaseReturn.created_by?.name }} ||
                {{ purchaseReturn.created_by?.role || 'N/A' }}
              </p>
              <p><strong>Created Date:</strong> {{ formatDate(purchaseReturn.created_at) }}</p>
              <h6 class="font-semibold">PRINT BY</h6>
              <p><strong>Name:</strong> {{ loggedInUser?.name }} || {{ loggedInUser?.role || 'N/A' }}</p>
              <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
            </div>
          </div>

          <div class="mb-4 text-center">
            <h6 class="font-semibold mb-2">RETURNED ITEMS</h6>
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="border border-gray-300 px-2 text-start">SN</th>
                  <th class="border border-gray-300 px-2">Product</th>
                  <th class="border border-gray-300 px-2">Quantity</th>
                  <th class="border border-gray-300 px-2 text-end">Price</th>
                  <th class="border border-gray-300 px-2 text-end">Discount</th>
                  <th class="border border-gray-300 px-2 text-end">Total</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(item, index) in purchaseReturn.purchase_return_items" :key="item.id">
                  <td class="border border-gray-300 px-2">{{ index + 1 }}</td>
                  <td class="border border-gray-300 px-2">
                    <div>
                      <div class="leading-none pb-1">
                        <span class="font-extrabold text-start">{{ item.product?.product_name }}</span>
                      </div>
                      <div class="leading-none">
                        <span class="text-[0.6875rem] font-bold"></span>
                        <span class="text-[0.6875rem]">ID: {{ padToSixDigits(item.product?.id) }}</span>
                      </div>
                    </div>
                  </td>
                  <td class="border border-gray-300 px-2">{{ item.purchase_return_product_quantity }}</td>
                  <td class="border border-gray-300 px-2 text-end"> {{
                    item.purchase_return_product_price.toFixed(decimalPoint) }} </td>
                  <td class="border border-gray-300 px-2 text-end"> {{
                    item.purchase_return_item_discount.toFixed(decimalPoint) || 0 }}</td>
                  <td class="border border-gray-300 px-2 text-end">
                    {{
                      (
                        item.purchase_return_product_quantity * item.purchase_return_product_price -
                        (item.purchase_return_item_discount || 0)
                      ).toFixed(decimalPoint)
                    }}
                  </td>
                </tr>
                <tr v-if="!purchaseReturn.purchase_return_items?.length">
                  <td class="border border-gray-300 px-2 text-center" colspan="6">No items returned</td>
                </tr>
              </tbody>
              <tfoot v-if="purchaseReturn.purchase_return_items?.length">
                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                  <td colspan="2" class="border border-gray-300 px-2 text-right">Total:</td>

                  <!-- Total Quantity -->
                  <td class="border border-gray-300 px-2">
                    {{
                      purchaseReturn.purchase_return_items.reduce(
                        (sum, i) => sum + (parseFloat(i.purchase_return_product_quantity) || 0),
                    0
                    )
                    }}
                  </td>

                  <!-- Price column left empty -->
                  <td class="border border-gray-300 px-2 text-end">—</td>

                  <!-- Total Discount -->
                  <td class="border border-gray-300 px-2 text-end">
                    {{
                      purchaseReturn.purchase_return_items.reduce(
                        (sum, i) => sum + (parseFloat(i.purchase_return_item_discount) || 0),
                        0
                    ).toFixed(decimalPoint)
                    }}
                  </td>

                  <!-- Grand Total -->
                  <td class="border border-gray-300 px-2 text-end">
                    {{
                      purchaseReturn.purchase_return_items.reduce(
                        (sum, i) =>
                          sum +
                          (parseFloat(i.purchase_return_product_quantity) || 0) *
                          (parseFloat(i.purchase_return_product_price) || 0) -
                          (parseFloat(i.purchase_return_item_discount) || 0),
                    0
                    ).toFixed(decimalPoint)
                    }}
                  </td>
                </tr>
              </tfoot>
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
                    <!--<tr>
                      <th class="border border-gray-300 px-2 text-start">Return Amount</th>
                      <td class="border border-gray-300 px-2 text-end">
                        {{ purchaseReturn.purchase_return_amount }} {{ currencySymbol }}
                      </td>
                    </tr>-->
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Discount</th>
                      <td class="border border-gray-300 px-2 text-end">
                        {{ currencySymbol }} {{ purchaseReturn.purchase_return_discount_amount.toFixed(decimalPoint) ||
                        0 }}
                      </td>
                    </tr>
                  </tbody>
                </table>
              </div>
              <div class="w-full">
                <table class="w-full border-collapse border border-gray-300">
                  <tbody>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Paid Amount</th>
                      <td class="border border-gray-300 px-2 text-end">
                        {{ currencySymbol }} {{ purchaseReturn.purchase_return_paid_amount.toFixed(decimalPoint) || 0 }}
                      </td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Due Adjustment</th>
                      <td class="border border-gray-300 px-2 text-end">
                        {{ currencySymbol }} {{ purchaseReturn.purchase_return_adj_amount.toFixed(decimalPoint) || 0 }}
                      </td>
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
              <p class="font-semibold">{{ companyName[0]?.company_name || 'N/A' }}</p>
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
import { Link } from '@inertiajs/vue3';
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

// Define props
const props = defineProps({
  purchaseReturn: Object,
  loggedInUser: Object,
  companyName: Array,
});



const hasPayments = () => {
  return (
    props.purchaseReturn.cash_book ||
    props.purchaseReturn.bank_books.length ||
    props.purchaseReturn.purchase_return_due_adj
  );
};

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