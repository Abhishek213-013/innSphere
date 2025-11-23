<template>
  <Head title="FeedParameter" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('feedParameter') }} 
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/dashboard">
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
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/feed-reports">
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
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('feedParameterListSetup') }}</div>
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
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Shade</label>
                <Multiselect v-model="selectedShade" :options="props.shades" label="shade_name" track-by="id"
                  />
              </div>
              <div>
                <label class="form-label">Batch</label>
                <Multiselect v-model="selectedBatch" :options="batches" label="batch_title" track-by="id" />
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
          <!-- Table always visible -->
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start border border-gray-300 ">SN</th>
                  <th scope="col" class="text-start border border-gray-300 ">Age</th>
                  <th scope="col" class="text-start border border-gray-300 ">Standard Feed</th>
                  <th scope="col" class="text-start border border-gray-300 ">Standard Weight</th>
                  <th scope="col" class="text-start border border-gray-300 ">Schedule</th>
                  <th scope="col" class="flex justify-end no-print">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(row, index) in rows" :key="index" class="border-b border-defaultborder">
                  <td class="text-start border border-gray-300 ">{{ index + 1 }}</td>
                  <td class="border border-gray-300 ">
                   
                      {{ row.feed_param_age }}
                  </td>
                  <td class="border border-gray-300 ">
                    <template v-if="row.isEditing || !row.id">
                      <input type="number" step="0.01" v-model.number="row.feed_param_standard_feed" class="form-control"
                        :class="{ 'border-red-500': errors[index]?.feed_param_standard_feed }"
                        @input="clearError(index, 'feed_param_standard_feed')" />
                    </template>
                    <template v-else>
                      {{ row.feed_param_standard_feed }}
                    </template>
                  </td>
                  <td class="border border-gray-300 ">
                    <template v-if="row.isEditing || !row.id">
                      <input type="number" step="0.01" v-model.number="row.feed_param_standard_weight"
                        class="form-control" :class="{ 'border-red-500': errors[index]?.feed_param_standard_weight }"
                        @input="clearError(index, 'feed_param_standard_weight')" />
                    </template>
                    <template v-else>
                      {{ row.feed_param_standard_weight }}
                    </template>
                  </td>
                  <td class="border border-gray-300 " style="padding: 0 !important; margin: 0 !important;">
                    <template v-if="row.isEditing || !row.id" >
                      <textarea v-model="row.feed_param_work_schedule" class="form-control" maxlength="512"
                        :class="{ 'border-red-500': errors[index]?.feed_param_work_schedule }"
                        @input="clearError(index, 'feed_param_work_schedule')"></textarea>
                    </template>
                    <template v-else>
                      {{ row.feed_param_work_schedule }}
                    </template>
                  </td>
                  <td class="flex justify-end no-print">
                    <button v-if="row.isEditing || !row.id" @click="can('feed-report-parameter-add')  && saveRow(index)"
                      class="ti-btn ti-btn-primary ti-btn-sm">
                      <i class="ti ti-device-floppy"></i>
                    </button>
                    <button v-else @click="can('feed-report-parameter-edit') && editRow(index)" class="ti-btn ti-btn-warning ti-btn-sm">
                      <i class="ti ti-edit"></i>
                    </button>
                  </td>
                </tr>
                <tr v-if="rows.length === 0">
                  <td :colspan="9" class="text-center py-4">No data found. Select a shade and batch to load parameters.
                  </td>
                </tr>
              </tbody>
            </table>
<div class="w-full text-end mt-4">
  <button :disabled="!selectedBatch" @click.prevent="addRow" type="button"
    class="ti-btn py-2 px-3 ti-btn-success-full font-medium text-sm">
    <i class="ti ti-plus me-1"></i> Add Row
  </button>
</div>
          </div>
        </PrintLayout>
      </div>

      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import { format } from 'date-fns';
import PrintLayout from '../Print/PrintLayout.vue';
import { Head } from '@inertiajs/vue3';
import { usePage } from '@inertiajs/vue3';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  shades: Array,
  batches: Array,
  parameters: Array,
});

const showFilter = ref(true);
const errors = reactive({});
const selectedShade = ref(null);
const selectedBatch = ref(null);
const batches = ref(props.batches);

const filter = reactive({
  shade_id: null,
  batch_id: null,
});

const rows = ref([]);

watch(() => props.parameters, (newParameters) => {
  rows.value = generate30DaysRows(newParameters);
});

watch(selectedShade, (val) => {
  filter.shade_id = val?.id || null;
});

watch(selectedBatch, (val) => {
  filter.batch_id = val?.id || null;
});

//function generate30DaysRows(parameters) {
//  let generatedRows = [];
//  for (let day = 1; day <= 60; day++) {
//    const existingParam = parameters.find(p => p.feed_param_age === day);
//    generatedRows.push({
//      id: existingParam ? existingParam.id : null,
//      day: day,
//      feed_param_age: day,
//      feed_param_standard_feed: existingParam ? existingParam.feed_param_standard_feed : null,
//      feed_param_standard_weight: existingParam ? existingParam.feed_param_standard_weight : null,
//      feed_param_work_schedule: existingParam ? existingParam.feed_param_work_schedule : '',
//      created_at: existingParam ? existingParam.created_at : null,
//      status: existingParam ? existingParam.status : null,
//      isEditing: !existingParam, // Set isEditing to true for unsaved rows
//    });
//  }
//  return generatedRows;
//}

function generate30DaysRows (parameters) {
  let generatedRows = [];
  
  // find the maximum day from existing params or default 60
  const maxDay = Math.max(
    parameters.length ? Math.max(...parameters.map(p => p.feed_param_age)) : 0,
   5
  );

  for (let day = 1; day <= maxDay; day++) {
    const existingParam = parameters.find(p => p.feed_param_age === day);
    generatedRows.push({
      id: existingParam ? existingParam.id : null,
      day,
      feed_param_age: day,
      feed_param_standard_feed: existingParam ? existingParam.feed_param_standard_feed : null,
      feed_param_standard_weight: existingParam ? existingParam.feed_param_standard_weight : null,
      feed_param_work_schedule: existingParam ? existingParam.feed_param_work_schedule : '',
      created_at: existingParam ? existingParam.created_at : null,
      status: existingParam ? existingParam.status : null,
      isEditing: !existingParam, // Set isEditing to true for unsaved rows
    });
  }

  return generatedRows;
}


function applyFilter() {
  filter.shade_id = selectedShade.value ? selectedShade.value.id : null;
  filter.batch_id = selectedBatch.value ? selectedBatch.value.id : null;
  if (filter.batch_id) {
    router.get('/feed-report-parameters', { shade_id: filter.shade_id, batch_id: filter.batch_id }, {
      preserveState: true,
      replace: true,
    });
  } else {
    alert('Please select a batch');
  }
}

function resetFilter() {
  selectedShade.value = null;
  selectedBatch.value = null;
  filter.shade_id = null;
  filter.batch_id = null;
  rows.value = [];
  router.get('/feed-report-parameters', {}, { preserveState: true, replace: true });
}

function clearError(index, field) {
  if (errors[index]?.[field]) {
    delete errors[index][field];
    if (Object.keys(errors[index]).length === 0) {
      delete errors[index];
    }
  }
}

function editRow(index) {
  rows.value[index].isEditing = true;
}

async function saveRow(index) {
  const row = rows.value[index];
  const data = {
    batch_id: filter.batch_id,
    id: row.id,
    feed_param_age: row.feed_param_age,
    feed_param_standard_feed: row.feed_param_standard_feed,
    feed_param_standard_weight: row.feed_param_standard_weight,
    feed_param_work_schedule: row.feed_param_work_schedule,
  };

  let hasError = false;
  if (!data.feed_param_age || data.feed_param_age < 1) {
    if (!errors[index]) errors[index] = {};
    errors[index].feed_param_age = 'Age must be a positive integer';
    hasError = true;
  }
  if (data.feed_param_standard_feed === null || data.feed_param_standard_feed < 0) {
    if (!errors[index]) errors[index] = {};
    errors[index].feed_param_standard_feed = 'Standard Feed must be non-negative';
    hasError = true;
  }
  if (data.feed_param_standard_weight === null || data.feed_param_standard_weight < 0) {
    if (!errors[index]) errors[index] = {};
    errors[index].feed_param_standard_weight = 'Standard Weight must be non-negative';
    hasError = true;
  }

  if (hasError) return;

  try {
    await router.post('/feed-report-parameters', data, {
      onSuccess: () => {
        row.isEditing = false; // Set isEditing to false after successful save
        applyFilter();
      },
      onError: (err) => {
        if (!errors[index]) errors[index] = {};
        Object.assign(errors[index], err);
      },
      preserveState: true,
    });
  } catch (error) {
    console.error('Save row error:', error);
  }
}

function addRow() {
  // Add a new empty row
  rows.value.push({
    id: null, // new row, not saved yet
    day: rows.value.length + 1,
    feed_param_age: rows.value.length + 1,
    feed_param_standard_feed: null,
    feed_param_standard_weight: null,
    feed_param_work_schedule: '',
    created_at: null,
    status: null,
    isEditing: true, // editable immediately
  });
}

function printPage() {
  window.print();
}
</script>

<style scoped>
/* Slide-fade transition */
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