<template>
  <CustomLayout>
    <!-- Page Header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3 class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white 
                 text-[1.125rem] font-semibold">
          Custom Report
        </h3>
      </div>
    </div>

    <div class="box">
      <!-- Header Buttons -->
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Custom Sale</div>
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

      <div class="box-body">
        <!-- Filters -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <!-- Party -->
              <div>
                <label class="form-label">Report type</label>
                <Multiselect v-model="filterForm.report_type" :options="reportType"
                  placeholder="Select Type" />
              </div>
              <div>
                <label class="form-label">Module</label>
                <!--<Multiselect v-model="filterForm.module" :options="module" track-by="id"
                  placeholder="Select Module" />-->
                <Multiselect v-model="filterForm.module" :options="currentModules"
                  placeholder="Select Module" />
              </div>
              <div>
                <label class="form-label">Party</label>
                <Multiselect v-model="selectedParty" :options="parties" label="party_name" track-by="id"
                  placeholder="Select Party" />
              </div>

              <!-- Date range -->
              <div>
                <label class="form-label">Start Date</label>
                <input type="date" v-model="filterForm.start_date" class="form-control" />
              </div>
              <div>
                <label class="form-label">End Date</label>
                <input type="date" v-model="filterForm.end_date" class="form-control" />
              </div>
            </div>

            <!-- Buttons -->
            <div class="flex justify-end mt-4 gap-2">
              <button @click="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button @click="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
            </div>
          </div>
        </transition>
<!--{{ filterForm }}-->
        <!-- Report Table -->
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr>
                  <th>SN</th>
                  <th>Date</th>
                  <th>Party</th>
                  <th>Particulars</th>
                  <th>Module Name</th>
                  <th>Amount</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(row, index) in report" :key="index">
                  <td>{{ index + 1 }}</td>
                  <td>{{ row }}</td>
                  <td>{{ row.party_name }}</td>
                  <td>{{ row.note }}</td>
                  <td>{{ row.module_name }}</td>
                  <td>{{ row.amount}}</td>
                </tr>
                <tr v-if="report.length == 0">
                  <td colspan="5" class="text-center text-gray-500">No records found</td>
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
import { ref, watch } from 'vue'
import { router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import PrintLayout from '../Print/PrintLayout.vue';

// Props from Laravel
const props = defineProps({
  report: Array,
  parties: Array,
});

// States
const showFilter = ref(false);
const selectedParty = ref(null);
const selectedShade = ref(null);
const selectedBatch = ref(null);
const shades = ref([]);
const batches = ref([]);

const reportType = ref([
  'Income', 'Expense'
])

const moduleOptions = {
  Income: [
    'Sale-payment', 'Loan-collection', 'Other-income'
  ],
  Expense: ['Purchase-payment', 'Loan-payment', 'Other-expense'
  ]
}
const currentModules = ref([])



const filterForm = ref({
  party_id: null,
  report_type: null,
  module: null,
  start_date: null,
  end_date: null,
});

// Watchers
watch(selectedParty, async (val) => {
  filterForm.value.party_id = val?.id || null;
});

// Methods
const applyFilter = () => {
  router.get(route('custom-report.customReport'), filterForm.value, {
    preserveState: true,
    preserveScroll: true,
  });
};

const resetFilter = () => {
  selectedParty.value = null;
  selectedShade.value = null;
  selectedBatch.value = null;
  shades.value = [];
  batches.value = [];
  filterForm.value = {
    party_id: null,
    shade_id: null,
    batch_id: null,
    start_date: null,
    end_date: null,
  };
  router.get(route('custom-report.customReport'));
};

const printPage = () => {
  window.print();
};
watch(() => filterForm.value.report_type, (val) => {
  if (val) {
    currentModules.value = moduleOptions[val] || []
    filterForm.value.module = null
  }
})
</script>
