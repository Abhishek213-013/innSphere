<template>
  <CustomLayout>
    <!-- Page Header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white 
                 text-[1.125rem] font-semibold">
          CBF Sale Report
        </h3>
      </div>
    </div>

    <div class="box">
      <!-- Header Buttons -->
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">CBF Sale</div>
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
                <label class="form-label">Party</label>
                <Multiselect v-model="selectedParty" :options="parties" label="party_name" track-by="id"
                  placeholder="Select Party" />
              </div>

              <!-- Shade -->
              <div>
                <label class="form-label">Shade</label>
                <Multiselect v-model="selectedShade" :options="shades" label="shade_name" track-by="id"
                  placeholder="Select Shade" />
              </div>

              <!-- Batch -->
              <div>
                <label class="form-label">Batch</label>
                <Multiselect v-model="selectedBatch" :options="batches" label="batch_title" track-by="id"
                  placeholder="Select Batch" />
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

        <!-- Report Table -->
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr>
                  <th>#</th>
                  <th>Party</th>
                  <th>Shade</th>
                  <th>Batch</th>
                  <th>Date</th>
                  <th>Product</th>
                  <th>Qty</th>
                  <th>Rate</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(row, index) in report" :key="index">
                  <td>{{ index + 1 }}</td>
                  <td>{{ row.party_name }}</td>
                  <td>{{ row.shade_name }}</td>
                  <td>{{ row.batch_title ?? '-' }}</td>
                  <td>{{ row.sale_inv_date }}</td>
                  <td>{{ row.product_name }}</td>
                  <td>{{ row.product_quantity }}</td>
                  <td>{{ row.rate }}</td>
                </tr>
                <tr v-if="report.length === 0">
                  <td colspan="8" class="text-center text-gray-500">No records found</td>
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

const filterForm = ref({
  party_id: null,
  shade_id: null,
  batch_id: null,
  start_date: null,
  end_date: null,
});

// Watchers
watch(selectedParty, async (val) => {
  shades.value = [];
  filterForm.value.party_id = val?.id || null;

  if (val?.id) {
    try {
      let res = await axios.get(`/get-all-shade?khamari_id=${val.id}`);
      shades.value = res.data.shades;
    } catch (e) {
      console.error("Error fetching shades:", e);
    }
  }
});

watch(selectedShade, async (val) => {
  batches.value = [];
  filterForm.value.shade_id = val?.id || null;

  if (val?.id) {
    try {
      let res = await axios.get(`/get-all-batch?shade_id=${val.id}`);
      batches.value = res.data.batches;
    } catch (e) {
      console.error("Error fetching batches:", e);
    }
  }
});

watch(selectedBatch, (val) => {
  filterForm.value.batch_id = val?.id || null;
});

// Methods
const applyFilter = () => {
  router.get(route('cbf-report.cbfReport'), filterForm.value, {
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
  router.get(route('cbf-report.cbfReport'));
};

const printPage = () => {
  window.print();
};
</script>
