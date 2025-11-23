<template>

  <Head title="HarvestSale" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">

          {{ $t('harvestSaleInvoice') }}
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
            href="/egg-collections">
            {{ $t('harvestCollection') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>

        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/egg-sales">
            {{ $t('harvestSale') }}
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
              <h6 class="font-semibold">HARVEST SALE INVOICE</h6>
              <p><strong>Sale ID:</strong> {{ padToSixDigits(sale.id) }}</p>
              <p><strong>Customer Name:</strong> {{ sale.party ? sale.party.party_name : 'N/A' }}</p>
              <p><strong>Sale Date:</strong> {{ formatDate(sale.egg_sale_date) }}</p>
              <!--<p><strong>Category:</strong> {{ sale?.shade || 'N/A' }}</p>-->
              <p><strong>Shade:</strong> {{ sale?.shade?.shade_name || 'N/A' }}</p>
              <p><strong>Batch:</strong> {{ sale?.batch?.batch_title || 'N/A' }}</p>
            </div>
            <div class="text-end">
              <h6 class="font-semibold">CREATED BY</h6>
              <p><strong>Name:</strong> {{ sale.creator?.name }} || {{ sale.creator?.role }}</p>
              <p><strong>Created Date:</strong> {{ formatDate(sale.created_at) }}</p>
              <h6 class="font-semibold">PRINT BY</h6>
              <p><strong>Name:</strong> {{ loggedInUser?.name }} || {{ loggedInUser?.role }}</p>
              <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
            </div>
          </div>

          <div class="mb-4 text-center">
            <h6 class="font-semibold mb-2">PRODUCT DETAILS</h6>
            <table class="w-full border-collapse border border-gray-300">
              <thead>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">SN</th>
                  <th class="border border-gray-300 px-2">Product</th>
                  <th class="border border-gray-300 px-2">Quantity</th>
                  <th class="border border-gray-300 px-2">Weight [Kg]</th>
                  <th class="border border-gray-300 px-2">
                    <div class="flex justify-end">Rate</div>
                  </th>
                  <th class="border border-gray-300 px-2">
                    <div class="flex justify-end">Total</div>
                  </th>
                </tr>
              </thead>
              <tbody>
                <tr>
                  <td class="border border-gray-300 px-2 text-start">1</td>
                  <td class="border border-gray-300 px-2">
                    <div>
                      <div class="leading-none pb-1">
                        <span class="font-extrabold">{{ sale.product ? sale.product.product_name : 'N/A' }}</span>
                      </div>
                      <div class="leading-none">
                        <span class="text-[0.6875rem] text-[0.6875rem] ">ID: {{ padToSixDigits(sale.product?.id)
                          }}</span>
                      </div>
                    </div>
                  </td>
                  <td class="border border-gray-300 px-2">{{ sale.egg_sale_quantity }} Pcs</td>
                  <td class="border border-gray-300 px-2">{{ sale.meat_weight }} Kg</td>
                  <td class="border border-gray-300 px-2">
                    <div class="flex justify-end">{{ currencySymbol }} {{ sale.egg_sale_rate.toFixed(2) }} </div>
                  </td>
                  <td class="border border-gray-300 px-2">
                    <div class="flex justify-end">{{ currencySymbol }} {{ sale?.batch?.production_item_type == 'broiler'
                      ? sale.meat_weight * sale.egg_sale_rate : sale.egg_sale_quantity * sale.egg_sale_rate }} {{ }}
                    </div>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>

          <!--<div class="mb-4">
            <div class="text-center">
              <h6 class="font-semibold mb-2">PAYMENT SUMMARY</h6>
            </div>
            <table class="w-full border-collapse border border-gray-300">
              <tbody>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Total Sale Amount</th>
                  <td class="border border-gray-300 px-2 text-end">{{ totalSaleAmount }} {{ currencySymbol }}</td>
                </tr>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Total Paid Amount</th>
                  <td class="border border-gray-300 px-2 text-end">{{ totalPaid }} {{ currencySymbol }}</td>
                </tr>
                <tr v-if="dueAmount > 0">
                  <th class="border border-gray-300 px-2 text-start">Due</th>
                  <td class="border border-gray-300 px-2 text-end">{{ dueAmount }} {{ currencySymbol }}</td>
                </tr>
                <tr v-if="totalPaid > totalSaleAmount">
                  <th class="border border-gray-300 px-2 text-start">Return</th>
                  <td class="border border-gray-300 px-2 text-end">{{ totalPaid - totalSaleAmount }} {{ currencySymbol }}</td>
                </tr>
              </tbody>
            </table>
          </div>

          <div class="mb-4">
            <div class="text-center">
              <h6 class="font-semibold mb-2">PARTY SUMMARY</h6>
            </div>
            <table class="w-full border-collapse border border-gray-300">
              <thead>
                <tr>
                  <th class="border border-gray-300 px-2 text-start">Party Name</th>
                  <th class="border border-gray-300 px-2 text-end">Total Invoice Amount</th>
                  <th class="border border-gray-300 px-2 text-end">Total Paid Amount</th>
                  <th class="border border-gray-300 px-2 text-end">Due Amount</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="party in parties" :key="party.id">
                  <td class="border border-gray-300 px-2">{{ party.party_name }}</td>
                  <td class="border border-gray-300 px-2 text-end">{{ party.total_invoice_amount }} {{ currencySymbol }}</td>
                  <td class="border border-gray-300 px-2 text-end">{{ party.total_paid_amount }} {{ currencySymbol }}</td>
                  <td class="border border-gray-300 px-2 text-end">{{ party.due_amount }} {{ currencySymbol }}</td>
                </tr>
              </tbody>
            </table>
          </div>-->

          <div class="flex justify-between pt-4">
            <div>
              <h6 class="mb-7">Customer Signature</h6>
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
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)
const appSettings = page.props.appSettings;

const currencySymbol = appSettings.currency_symbol;
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy';

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A';
  return format(new Date(val), `${dateFormat} HH:mm`);
}

const padToSixDigits = (num) => {
  return num ? num.toString().padStart(6, '0') : 'N/A';
};

const props = defineProps({
  sale: Object,
  parties: Array,
  totalSaleAmount: Number,
  totalPaid: Number,
  dueAmount: Number,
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