<template>

  <Head title="PartyLedger" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('partyLedger') }}</h3>

      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/parties">{{
            $t('party') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/party-ledger">{{ $t('partyLedger') }}
          </a>
        </li>
      </ol>
    </div>

    <div class="box ">
      <div class="box-header justify-between items-center  no-print">
        <div class="box-title text-lg font-semibold">{{ $t('partyLedger') }}</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>
      <!--<li v-for="(i,index) in data" :key="index" ><span class="mb-5">{{ i }}</span>       </li>-->

      <div class="box-body">
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Party Type</label>
                <Multiselect v-model="selectedPartyType" :options="partyType" label="party_type_title" track-by="id"
                  placeholder="Select Party Type" />
              </div>
              <div>
                <label class="form-label">Party</label>
                <Multiselect v-model="selectedParty" :options="filteredParties" label="party_name" track-by="id"
                  placeholder="Select Party" />
              </div>
              <div>
                <label class="form-label">Start Date</label>
                <input type="date" v-model="startDate" class="form-control" />
              </div>
              <div>
                <label class="form-label">End Date</label>
                <input type="date" v-model="endDate" class="form-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">

              <button @click="resetFilters" class="ti-btn ti-btn-warning-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button> <button @click="applyFilters" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>

        <!-- Table -->
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="text-start">SN</th>
                  <th class="text-start">id</th>
                  <th class="text-start">Date</th>
                  <th class="text-start">Party</th>
                  <th class="text-start">Reference Invoice</th>
                  <th class="text-start">Head</th>
                  <th class="text-end">Dr</th>
                  <th class="text-end">Cr</th>
                  <th class="text-end">BALANCE</th>
                </tr>
              </thead>
              <tbody>
                <tr class="border-b border-defaultborder">
                  <th colspan="6" class="text-end">Opening Balance</th>
                  <th></th>
                  <th></th>
                  <th class="text-end">{{ openingBalance.toFixed(decimalPoint) }}</th>
                </tr>
                <tr v-for="(item, index) in data" :key="item.transaction_id" class="border-b border-defaultborder">
                  <th class="text-start">{{ index + 1 }}</th>
                  <th class="text-start">{{ item.id }}</th>
                  <td>{{ formatDate(new Date(item.transaction_date)) }}</td>
                  <td>{{ item.party?.party_name || 'N/A' }}</td>
                  <td>
                    <p><strong>Type:</strong> {{ formatReferenceName(item.transaction_reference) }}</p>
                    <p><strong>ID:</strong> {{ item.transaction_reference_id ?
                      padToSixDigits(item.transaction_reference_id) : '' }}</p>

                  </td>
                  <td>{{ item.head?.name }}</td>
                  <td class="text-end" v-if="item.party.party_type_id == '1' || item.party.party_type_id == '3'" >{{ item.transaction_amount_cr.toFixed(decimalPoint) || '' }}</td>
                  <td class="text-end" v-else>{{ item.transaction_amount_dr.toFixed(decimalPoint) || '' }}</td>
                  <td class="text-end" v-if="item.party.party_type_id == '1' || item.party.party_type_id == '3'" >{{ item.transaction_amount_dr.toFixed(decimalPoint) || '' }}</td>
                  <td class="text-end" v-else>{{ item.transaction_amount_cr.toFixed(decimalPoint) || '' }}</td>

                  <!-- <td class="text-end">{{ item.transaction_amount_cr.toFixed(decimalPoint) || '' }}</td>
                  <td class="text-end">{{ item.transaction_amount_dr.toFixed(decimalPoint) || '' }}</td> -->
                  <td class="text-end" :class="{ 'underline underline-offset-4 decoration-red-500': item.balance == 0 }">{{
                    item.balance?.toFixed(decimalPoint) || '' }}</td>
                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, watch, computed } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import Multiselect from 'vue-multiselect';
import { format } from 'date-fns';
import 'vue-multiselect/dist/vue-multiselect.css';
import PrintLayout from '../Print/PrintLayout.vue';

import { usePage } from '@inertiajs/vue3'
const page = usePage()
const appSettings = page.props.appSettings

console.log('App Settings:', appSettings)
const currencySymbol = appSettings.currency_symbol
const decimalPoint = appSettings.point_length
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}

const props = defineProps({
  data: Array,
  openingBalance: Number,
  parties: Array,
  partyType: Array,
  filters: Object,
});

const startDate = ref(props.filters.start_date || null);
const endDate = ref(props.filters.end_date || null);

const printPage = () => {
  window.print();
};

const showFilter = ref(false);
const selectedPartyType = ref(props.filters.party_type_id ? props.partyType.find(b => b.id === +props.filters.party_type_id) : null);
const selectedParty = ref(props.filters.transaction_for_id ? props.parties.find(p => p.id === +props.filters.transaction_for_id) : null);
const selectedHead = ref(props.filters.head_id ? props.heads.find(h => h.id === +props.filters.head_id) : null);

watch(selectedPartyType, (val) => {
  selectedParty.value = null;
  props.filters.party_id = null || '';
});

const applyFilters = () => {
  router.get(route('party-ledger.partyLedger'), {
    party_type_id: selectedPartyType.value?.id || null,
    transaction_for_id: selectedParty.value?.id || null,
    head_id: selectedHead.value?.id || null,
    start_date: startDate.value || null,
    end_date: endDate.value || null,
  }, {
    preserveState: true,
    replace: true
  });
};

const resetFilters = () => {
  selectedPartyType.value = null;
  selectedParty.value = null;
  selectedHead.value = null;
  applyFilters();
};

// Function to pad ID to six digits
const padToSixDigits = (num) => {
  return num.toString().padStart(6, '0');
};
// Computed: filter parties by selected party type
const filteredParties = computed(() => {
  if (!selectedPartyType.value) return props.parties
  return props.parties.filter(p => p.party_type_id === selectedPartyType.value.id)
})

const formatReferenceName = (reference) => {
  if (!reference) return '-'
  return reference
    .split('_')                 // turn "sale_invoice" into ["sale", "invoice"]
    .map(word => word.charAt(0).toUpperCase() + word.slice(1)) // capitalize each
    .join(' ')                   // join with spaces → "Sale Invoice"
}

</script>

<style scoped>
.slide-fade-enter-active,
.slide-fade-leave-active {
  transition: all 0.3s ease;
}

.slide-fade-enter-from {
  opacity: 0;
  transform: translateY(-10px);
}

.slide-fade-enter-to {
  opacity: 1;
  transform: translateY(0);
}

.slide-fade-leave-from {
  opacity: 1;
  transform: translateY(0);
}

.slide-fade-leave-to {
  opacity: 0;
  transform: translateY(-10px);
}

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