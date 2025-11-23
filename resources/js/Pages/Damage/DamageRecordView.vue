<template>

  <Head title="DamageRecord Vue" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('damageRecordDetails') }}
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary/70 dark:text-primary truncate" href="/dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary/70 dark:text-primary truncate" href="/damage">{{
            $t('damage') }}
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
              <h6 class="font-semibold">DAMAGE RECORD</h6>
              <p><strong>Record ID:</strong> {{ padToSixDigits(damageRecord.id) }}</p>
              <p v-if="damageRecord?.party.party_name"><strong>Party Name:</strong> {{ damageRecord.party ?
                damageRecord.party.party_name : 'N/A' }}</p>
              <!--<p><strong>Branch:</strong> {{ damageRecord.branch ? damageRecord.branch.branch_name : 'N/A' }}</p>
              <p><strong>Shade:</strong> {{ damageRecord.shade ? damageRecord.shade.shade_name : 'N/A' }}</p>-->
              <p><strong>Record Date:</strong> {{ formatDate(damageRecord.damage_record_date) }}</p>
              <!--<p><strong>Note ID:</strong> {{ damageRecord.note_id || 'N/A' }}</p>-->
            </div>
            <div class="text-end">
              <h6 class="font-semibold">CREATED BY</h6>
              <p>
                <strong>Name:</strong> {{ damageRecord.creator?.name }} ||
                {{ damageRecord.creator?.role || 'N/A' }}
              </p>
              <p><strong>Created Date:</strong> {{ formatDate(damageRecord.created_at) }}</p>
              <h6 class="font-semibold">PRINT BY</h6>
              <p><strong>Name:</strong> {{ loggedInUser?.name }} || {{ loggedInUser?.role || 'N/A' }}</p>
              <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
            </div>
          </div>

          <div class="mb-4 text-center">
            <h6 class="font-semibold mb-2">DAMAGED ITEMS</h6>
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder text-center">
                  <th class="border border-gray-300 px-2">SN</th>
                  <th class="border border-gray-300 px-2">Product</th>
                  <th class="border border-gray-300 px-2 text-right">Quantity</th>
                  <th class="border border-gray-300 px-2 text-right">Price</th>
                  <!--<th class="border border-gray-300 px-2">Discount</th>-->
                  <th class="border border-gray-300 px-2 text-right">Total</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(item, index) in damageRecord.items" :key="item.id" class="text-right">
                  <td class="border border-gray-300 px-2">{{ index + 1 }}</td>
                  <td class="border border-gray-300 px-2">
                    <div>
                      <div class="leading-none pb-1">
                        <span class="font-extrabold">{{ item.product?.product_name }}</span>
                      </div>
                      <div class="leading-none">
                        <span class="text-[0.6875rem] font-bold"></span>
                        <span class="text-[0.6875rem]">ID: {{ padToSixDigits(item.product?.id) }}</span>
                      </div>
                    </div>
                  </td>
                  <td class="border border-gray-300 px-2 text-right">{{ currencySymbol }} {{
                    item.damage_return_product_quantity.toFixed(decimalPoints) }}</td>
                  <td class="border border-gray-300 px-2 text-right">{{ currencySymbol }} {{
                    item.damage_return_product_price.toFixed(decimalPoints) }}</td>
                  <!--<td class="border border-gray-300 px-2">{{ item.damage_return_item_discount || 0 }}</td>-->
                  <td class="border border-gray-300 px-2 text-right">
                    {{ currencySymbol }}
                    {{
                      (
                        item.damage_return_product_quantity * item.damage_return_product_price -
                        (item.damage_return_item_discount || 0)
                      ).toFixed(decimalPoints)
                    }}
                  </td>
                </tr>
              
                <tr v-if="!damageRecord.items?.length">
                  <td class="border border-gray-300 px-2 text-center" colspan="6">No items recorded</td>
                </tr>
              </tbody>
              <tfoot v-if="damageRecord.items?.length">
                <tr class="text-right font-bold bg-gray-100 dark:bg-gray-800">
                  <td colspan="4" class="px-2 text-right">Grand Total</td>
                  <td class="border border-gray-300 px-2 font-bold text-right">
                    {{ currencySymbol }} {{ (Number(grandTotal) || 0).toFixed(decimalPoints)}}
                  </td>
                </tr>
              </tfoot>
            </table>
          </div>

          <div class="mb-4">
            <div class="text-left">
              <h6 class="font-semibold mb-2">Expence Details:</h6>
            </div>
            <div class="flex justify-between">

              <div class="w-full me-2">
                <table class="w-full border-collapse border border-gray-300">
                  <tbody>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Particulars</th>
                      <th class="border border-gray-300 px-2 text-end">Amount</th>
                    </tr>
                    <tr>
                      <td class="border border-gray-300 px-2 text-start">Damage discount amount</td>
                      <td class="border border-gray-300 px-2 text-end">
                        {{ currencySymbol }} {{ (damageRecord.damage_record_discount_amount || 0).toFixed(decimalPoints)
                        }}
                      </td>
                    </tr>
                    <tr>
                      <td class="border border-gray-300 px-2 text-start">Damage stock amount</td>
                      <td class="border border-gray-300 px-2 text-end">
                        {{ currencySymbol }} {{ damageRecord.damage_record_amount.toFixed(decimalPoints) }}
                      </td>
                    </tr>
                    <tr>
                      <th class="border border-gray-300 px-2 text-right">Total = </th>
                      <th class="border border-gray-300 px-2 text-end">
                        {{ currencySymbol }} {{ ((damageRecord.damage_record_discount_amount || 0) +
                          damageRecord.damage_record_amount).toFixed(decimalPoints) }}
                      </th>
                    </tr>

                  </tbody>
                </table>
              </div>
              <div class="w-full">
                <!--<table class="w-full border-collapse border border-gray-300">
                  <tbody>
                    <tr>
                      <th class="border border-gray-300 px-2 text-start">Note</th>
                      <td class="border border-gray-300 px-2 text-end">
                        {{ damageRecord.note_id || 'N/A' }}
                      </td>
                    </tr>
                  </tbody>
                </table>-->
              </div>

            </div>
          </div>

          <div class="flex justify-between pt-4">
            <div>
              <h6 class="mb-7">Party Signature</h6>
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
import { defineProps } from 'vue';
import { Link } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import { computed } from 'vue';
import { Head } from '@inertiajs/vue3';

import { usePage } from '@inertiajs/vue3'
const page = usePage()
const appSettings = page.props.appSettings
const currencySymbol = appSettings.currency_symbol
const decimalPoints = appSettings.point_length || 2

// Define props
const props = defineProps({
  damageRecord: Object,
  loggedInUser: Object,
  companyName: Array,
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

const grandTotal = computed(() => {
  return props.damageRecord.items.reduce((sum, item) => {
    return sum + (item.damage_return_product_quantity * item.damage_return_product_price - (item.damage_return_item_discount || 0));
  }, 0).toFixed(decimalPoints);
});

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

  .text-center {
    text-align: center;
  }
}
</style>
