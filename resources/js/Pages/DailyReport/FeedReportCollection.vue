<template>

  <Head title="FeedReport Collection" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('feedReportCollection') }}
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
            href="/medicine-reports">
            {{ $t('medicineReport') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/feed-report-parameters">
            {{ $t('feedReportParameter') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/feed-reports">
            {{ $t('feedReportCollection') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/feed-combine-reports">
            {{ $t('feedReport') }}
          </a>
        </li>
      </ol>
    </div>
    <!--{{ feedStock }}-->
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('feedReportCollection') }}</div>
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
        <!-- Filter block with transition -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-4">
              <div>
                <label class="form-label">Shade</label>
                <Multiselect v-model="selectedShade" :options="props.shades" label="shade_name" track-by="id"
                  placeholder="Select Shade" />
              </div>
              <div>
                <label class="form-label">Batch</label>
                <Multiselect required v-model="selectedBatch" :options="batches" label="batch_title" track-by="id"
                  placeholder="Select Batch" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="resetFilter" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start text-wrap">Age</th>
                  <th scope="col" class="text-start text-wrap" style="padding:3px 3px">Date</th>
                  <th scope="col" class="text-start text-wrap" style="padding:3px 3px">Officer</th>
                  <th scope="col" class="text-start text-wrap" style="padding:3px 3px">Product</th>
                  <th scope="col" class="text-start text-wrap" style="cursor:pointer;"><span data-bs-toggle="tooltip"
                      title="Daily Food Consume">DFC</span></th>
                  <th scope="col" class="text-start w-32">STD </th>
                  <th scope="col" class="text-start text-wrap">Actual Consume</th>
                  <th scope="col" class="text-start text-wrap">Standard Weight</th>
                  <th scope="col" class="text-start text-wrap">Actual Weight</th>
                  <th scope="col" class="text-start text-wrap">Death Count</th>
                  <th scope="col" class="text-start text-wrap">Total Deaths</th>
                  <th scope="col" class="text-start text-wrap">Actual Chicks</th>
                  <th scope="col" class="text-start text-wrap">Consume weight (Kg)</th>
                  <th scope="col" class="text-start text-wrap">Schedule</th>
                  <th scope="col" class="flex justify-end no-print">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(row, index) in rows" :key="index" class="border-b border-defaultborder">
                  <td class="text-start">{{ row.feed_param_age ?? '-' }}</td>

                  <td class="text-start" style="padding:3px 3px">
                    <input v-if="editModes[index] || isNewRecord(row)" type="datetime-local"
                      v-model="row.feed_report_time" class="form-control"
                      :class="{ 'border-red-500': errors[index]?.feed_report_time }" />
                    <span v-else>{{ row.feed_report_time ? new Date(row.feed_report_time).toLocaleString() : '-'
                    }}</span>
                  </td>

                  <td class="text-start w-48" style="padding:3px; width:150px;">
                    <Multiselect style="padding:3px; width:200px;" v-if="editModes[index] || isNewRecord(row)"
                      v-model="row.field_officer" :options="props.fieldOfficers" label="party_name" track-by="id"
                      placeholder="Select Officer" :class="{ 'border-red-500': errors[index]?.field_officer_id }" />
                    <span v-else>{{ row.field_officer?.party_name ?? '-' }}</span>
                  </td>

                  <td class="text-start w-48" style="padding:3px; width:150px;">
                    <!--<Multiselect v-if="editModes[index] || isNewRecord(row)" v-model="row.product" :options="feedStock"
                      label="product.product_name" track-by="product.id" placeholder="Select Product"
                      :class="{ 'border-red-500': errors[index]?.product_id }" />-->

                    <Multiselect style="padding:3px; width:200px;" v-if="editModes[index] || isNewRecord(row)"
                      v-model="row.product" :options="feedStockOptions" label="name" track-by="id"
                      placeholder="Select Product" :class="{ 'border-red-500': errors[index]?.product_id }" />
                    <span v-else>{{ row.product?.name ?? '-' }}</span>

                    <span v-else>{{ row.product?.product?.product_name ?? '-' }}</span>
                  </td>

                  <td class="text-start">{{ row.feed_param_standard_feed ?? '-' }}</td>


                  <td class="text-start w-32">
                    <!--{{ isNewRecord(row) }} x-->
                    <input style="padding:3px; width:50px;" v-if="editModes[index] || isNewRecord(row)" type="number"
                      step="0.01" v-model.number="row.feed_report_consume" class="form-control"
                      :class="{ 'border-red-500': errors[index]?.feed_report_consume }" />
                    <span v-else>{{ row.feed_report_consume ?? '-' }}</span>
                  </td>

                  <td class="text-start">
                    <!--{{ row }}-->
                    <input style="padding:3px 3px" v-if="editModes[index] || isNewRecord(row)" type="number" step="0.01"
                      v-model.number="row.feed_report_consume_actual" class="form-control"
                      :class="{ 'border-red-500': errors[index]?.feed_report_consume_actual }" />
                    <span v-else>{{ row.feed_report_consume_actual ?? '-' }}</span>
                  </td>

                  <td class="text-start">{{ row.feed_param_standard_weight ?? '-' }}</td>
                  <td class="text-start">
                    <input style="padding:3px 3px" v-if="editModes[index] || isNewRecord(row)" type="number" step="0.01"
                      v-model.number="row.feed_report_weight_actual" class="form-control"
                      :class="{ 'border-red-500': errors[index]?.feed_report_weight_actual }" />
                    <span v-else>{{ row.feed_report_weight_actual ?? '-' }}</span>
                  </td>
                  <td class="text-start">
                    <input style="padding:3px 3px" v-if="editModes[index] || isNewRecord(row)" type="number"
                      v-model.number="row.feed_report_deth_count" class="form-control"
                      :class="{ 'border-red-500': errors[index]?.feed_report_deth_count }" />
                    <span v-else>{{ row.feed_report_deth_count ?? '-' }}</span>
                  </td>
                  <td class="text-start">
                    {{ getCumulativeDeaths(index) }}
                  </td>
                  <td class="text-start">
                    {{ getActualChicks(index) }}
                  </td>
                  <td class="text-start">

                    <input style="padding:3px 3px;border:none" type="number" step="0.01"
                      :value="(getActualChicks(index) * row.feed_report_consume_actual / 1000).toFixed(2)"
                      class="form-control border-0" readonly />
                  </td>
                  <td class="text-start">{{ row.feed_param_work_schedule ?? '-' }}</td>
                  <td class="flex justify-end no-print">
                    <button v-if="isNewRecord(row)" @click="saveRow(index)" class="ti-btn ti-btn-primary ti-btn-sm">
                      <i class="ti ti-device-floppy"></i>
                    </button>
                    <span v-else>
                      <button v-if="editModes[index] && can('feed-report-collection-add')" @click="saveRow(index)"
                        class="ti-btn ti-btn-primary ti-btn-sm">
                        <i class="ti ti-device-floppy"></i>
                      </button>
                      <button v-else @click="can('feed-report-collection-edit') && toggleEditMode(index)"
                        class="ti-btn ti-btn-warning ti-btn-sm">
                        <i class="ti ti-edit"></i>
                      </button>
                    </span>
                  </td>
                </tr>
                <tr v-if="rows.length === 0">
                  <td :colspan="11" class="text-center py-4">No data found. Select a shade and batch, then click Search.
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>
      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch, computed } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import PrintLayout from '../Print/PrintLayout.vue';
import axios from 'axios';
import { Head } from '@inertiajs/vue3';
import { usePage } from '@inertiajs/vue3';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  shades: Array,
  batches: Array,
  fieldOfficers: Array,
  parameters: Array,
  store: Number,
  duration: Number,
  feedStock: Array
});

const showFilter = ref(true);
const errors = reactive({});
const selectedShade = ref(null);
const selectedBatch = ref(null);
const batches = ref(props.batches);
const rows = ref([]);
const editModes = reactive({});

watch(() => props.parameters, (newParameters) => {
  rows.value = newParameters.map(param => ({
    ...param,
    feed_report_time: param.feed_report_time || '',
    field_officer: props.fieldOfficers.find(fo => fo.id === param.field_officer_id) || null,
  }));
  Object.keys(editModes).forEach(key => delete editModes[key]);
}, { immediate: true });


function applyFilter() {
  if (!selectedBatch.value) {
    alert('Please select a batch');
    return;
  }
  router.get('/feed-reports', { batch_id: selectedBatch.value.id }, {
    preserveState: true,
    replace: true,
  });
}

function resetFilter() {
  selectedShade.value = null;
  selectedBatch.value = null;
  batches.value = [];
  rows.value = [];
  Object.keys(editModes).forEach(key => delete editModes[key]);
}

watch(selectedShade, async (val) => {
  batches.value = [];
  selectedBatch.value = null;

  // fetch batches for this shade
  if (val?.id) {
    try {
      let res = await axios.get(`/get-all-batch?shade_id=${val.id}`);
      batches.value = res.data.batches;
    } catch (e) {
      console.error("Error fetching batches:", e);
      batches.value = [];
    }
  } else {
    batches.value = [];
  }
});

function isNewRecord(row) {
  return row.feed_report_id === null;
}

function toggleEditMode(index) {
  editModes[index] = !editModes[index];
  if (!editModes[index]) {
    delete errors[index];
  }
}

async function saveRow(index) {
  const row = rows.value[index];

  row.actual_consume_weight_kg = (getActualChicks(index) * row.feed_report_consume_actual / 1000).toFixed(2)


  const data = {
    batch_id: selectedBatch.value?.id,
    product_id: row.product?.product?.id || null,
    field_officer_id: row.field_officer?.id || null,
    feed_parameter_id: row.id,
    feed_report_id: row.feed_report_id || null,
    feed_report_consume: row.feed_report_consume,
    feed_report_consume_actual: row.feed_report_consume_actual,
    feed_report_weight_actual: row.feed_report_weight_actual,
    feed_report_deth_count: row.feed_report_deth_count,
    feed_report_time: row.feed_report_time,
    actual_consume_weight_kg: row.actual_consume_weight_kg
  };

  let hasError = false;
  errors[index] = {};

  if (!data.product_id) {
    errors[index].product_id = 'Please select a product';
    hasError = true;
  }
  if (!data.field_officer_id) {
    errors[index].field_officer_id = 'Please select a field officer';
    hasError = true;
  }
  if (!data.feed_report_time) {
    errors[index].feed_report_time = 'Please select a report date';
    hasError = true;
  }
  if (data.feed_report_consume === null || data.feed_report_consume < 0) {
    errors[index].feed_report_consume = 'Consume must be non-negative';
    hasError = true;
  }
  if (data.feed_report_consume_actual === null || data.feed_report_consume_actual < 0) {
    errors[index].feed_report_consume_actual = 'Actual Consume must be non-negative';
    hasError = true;
  }
  if (data.feed_report_weight_actual === null || data.feed_report_weight_actual < 0) {
    errors[index].feed_report_weight_actual = 'Actual Weight must be non-negative';
    hasError = true;
  }
  if (data.feed_report_deth_count === null || data.feed_report_deth_count < 0) {
    errors[index].feed_report_deth_count = 'Death Count must be non-negative';
    hasError = true;
  }

  if (hasError) return;

  try {
    await router.post('/feed-reports', data, {
      onSuccess: () => {
        applyFilter();
        editModes[index] = false;
      },
      onError: (err) => {
        errors[index] = { ...errors[index], ...err };
      },
      preserveState: true,
    });
  } catch (error) {
    console.error('Save row error:', error);
  }
}

async function saveAll() {
  if (!selectedBatch.value) {
    alert('Please select a batch');
    return;
  }

  let hasError = false;
  rows.value.forEach((row, index) => {
    errors[index] = {};

    if (!row.field_officer?.id) {
      errors[index].field_officer_id = 'Please select a field officer';
      hasError = true;
    }
    if (!row.feed_report_time) {
      errors[index].feed_report_time = 'Please select a report date';
      hasError = true;
    }
    if (row.feed_report_consume === null || row.feed_report_consume < 0) {
      errors[index].feed_report_consume = 'Consume must be non-negative';
      hasError = true;
    }
    if (row.feed_report_consume_actual === null || row.feed_report_consume_actual < 0) {
      errors[index].feed_report_consume_actual = 'Actual Consume must be non-negative';
      hasError = true;
    }
    if (row.feed_report_weight_actual === null || row.feed_report_weight_actual < 0) {
      errors[index].feed_report_weight_actual = 'Actual Weight must be non-negative';
      hasError = true;
    }
    if (row.feed_report_deth_count === null || row.feed_report_deth_count < 0) {
      errors[index].feed_report_deth_count = 'Death Count must be non-negative';
      hasError = true;
    }
  });

  if (hasError) return;

  try {
    for (const [index, row] of rows.value.entries()) {
      const data = {
        batch_id: selectedBatch.value.id,
        field_officer_id: row.field_officer?.id || null,
        feed_parameter_id: row.id,
        feed_report_id: row.feed_report_id || null,
        feed_report_consume: row.feed_report_consume,
        feed_report_consume_actual: row.feed_report_consume_actual,
        feed_report_weight_actual: row.feed_report_weight_actual,
        feed_report_deth_count: row.feed_report_deth_count,
        feed_report_time: row.feed_report_time,
      };

      await router.post('/feed-reports', data, {
        onError: (err) => {
          errors[index] = { ...errors[index], ...err };
          throw new Error('Validation error');
        },
        preserveState: true,
      });
    }
    applyFilter();
    Object.keys(editModes).forEach(key => delete editModes[key]);
  } catch (error) {
    console.error('Save all error:', error);
  }
}

const getActualChicks = (index) => {
  if (index == 0) {
    return props.store; // first row always starts with total chicks
  }

  let total = props.store;

  // loop up to previous row
  for (let i = 0; i < index; i++) {
    total -= Number(rows.value[i].feed_report_deth_count || 0);
  }

  return total;
};

const feedStockOptions = computed(() =>
  props.feedStock.map(item => ({
    ...item,
    name: item.product?.product_name || 'N/A'
  }))
);

function printPage() {
  window.print();
}

const getCumulativeDeaths = (index) => {
  const arr = Array.isArray(rows) ? rows : (rows.value || rows)
  return arr.slice(0, index + 1).reduce((sum, r) => {
    return sum + (parseInt(r.feed_report_deth_count) || 0)
  }, 0)
}
</script>

<style scoped>
.slide-fade-enter-active,
.slide-fade-leave-active {
  transition: all 0.3s ease;
}

.slide-fade-enter-from,
.slide-fade-leave-to {
  opacity: 0;
  transform: translateY(-10px);
}

.slide-fade-enter-to,
.slide-fade-leave-from {
  opacity: 1;
  transform: translateY(0);
}

.border-red-500 {
  border-color: #ef4444 !important;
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