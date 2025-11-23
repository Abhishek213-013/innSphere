<template>
  <Head title="MedicineReport" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('medicineReport') }} 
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
    <!--{{ officers }}-->


    <br>
    <!--{{ batches }}-->
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('medicineReportList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('medicine-report-add')" @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i> Add Report
          </button>
          <!--<button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i> Filter
          </button>-->
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i> Print
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- Filter block with transition -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="createForm-label">Batch</label>
                <Multiselect v-model="filter.batch" :options="props.batches" label="batch_title" track-by="id"
                  placeholder="Select Batch" />
              </div>
              <div>
                <label class="createForm-label">From Date</label>
                <input type="date" v-model="filter.from" class="createForm-control" />
              </div>
              <div>
                <label class="createForm-label">To Date</label>
                <input type="date" v-model="filter.to" class="createForm-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button @click.prevent="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
            </div>
          </div>
        </transition>
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th>SN</th>
                  <th>Date</th>
                  <th>Batch</th>
                  <th>Morning (6AM-11AM)</th>
                  <th>Afternoon (11AM-4PM)</th>
                  <th>Night (5PM-10PM)</th>
                  <th>Food With Med</th>
                  <th>Fided By</th>
                  <!--<th class="no-print">Actions</th>-->
                </tr>
              </thead>
              <tbody>
                <tr v-for="(report, index) in reports" :key="report.id">
                  <td>{{ index + 1 }}</td>
                  <td>{{ formatDate(report.medicine_report_time) }}</td>
                  <td>{{ report.batch?.batch_title }}</td>
                  <td>{{ report.at_six_eleven?.product_name }} ({{ report.medicine_report_at_six_eleven_quantity }})
                  </td>
                  <td>{{ report.at_twelve_four?.product_name }} ({{ report.medicine_report_at_twelve_four_quantity }})
                  </td>
                  <td>{{ report.at_five_ten?.product_name }} ({{ report.medicine_report_at_five_ten_quantity }})</td>
                  <td>{{ report.with_food?.product_name }} ({{ report.medicine_report_with_food_quantity }})</td>
                  <td>{{ report.fided_by?.party_name }}</td>

                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>

      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>

    <MyModal size="lg" class="no-print" v-model="showCreateModal" title="Add Medicine Report" :submit="submitCreateForm"
      :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="grid grid-cols-12 gap-3">
        <div class="md:col-span-6">
          <label class="form-label block required">Batch</label>
          <Multiselect required v-model="selectedBatch" :options="props.batches" label="batch_title" track-by="id"
            placeholder="Select Batch" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block required">Field Officer</label>
          <Multiselect required v-model="selectedOfficer" :options="props.officers.filter(officer => {
            // Direct shade match
            const directMatch = officer.shade && officer.shade[0]?.id == selectedBatch?.shade_id;

            // Match in any field_officer relation
            const fieldOfficerMatch = officer.field_officers.filter(i => i.status == 1)?.some(fo =>
              fo.shade_id == selectedBatch?.shade_id
            );

            return directMatch || fieldOfficerMatch;
          })" label="party_name" track-by="id" placeholder="Select Officer" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block">Medicine (6AM-11AM)</label>
          <Multiselect v-model="selectedMedSixEl" :options="props.medicine" label="product_name" track-by="id"
            placeholder="Select Medicine" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block">Quantity (6AM-11AM)</label>
          <input type="number" v-model="createForm.medicine_report_at_six_eleven_quantity" class="form-control" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block">Medicine (12PM-4PM)</label>
          <Multiselect v-model="selectedTewlFour" :options="props.medicine" label="product_name" track-by="id"
            placeholder="Select Medicine" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block">Quantity (12PM-4PM)</label>
          <input type="number" v-model="createForm.medicine_report_at_twelve_four_quantity" class="form-control" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block">Medicine (5PM-10PM)</label>
          <Multiselect v-model="selectedMedFiveTen" :options="props.medicine" label="product_name" track-by="id"
            placeholder="Select Medicine" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block">Quantity (5PM-10PM)</label>
          <input type="number" v-model="createForm.medicine_report_at_five_ten_quantity" class="form-control" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block">Medicine (With Food)</label>
          <Multiselect v-model="selectedFood" :options="props.medicine" label="product_name" track-by="id"
            placeholder="Select Medicine" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block">Quantity (With Food)</label>
          <input type="number" v-model="createForm.medicine_report_with_food_quantity" class="form-control" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block required">Date</label>
          <input required type="datetime-local" v-model="createForm.medicine_report_time" class="form-control" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block required">Fided By</label>
          <Multiselect required v-model="selectedFidedBy" :options="props.officers" label="party_name" track-by="id"
            placeholder="Select Officer" />
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { useForm, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import { format } from "date-fns";
import PrintLayout from '../Print/PrintLayout.vue';
import { Head } from '@inertiajs/vue3';
import { usePage } from '@inertiajs/vue3';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  reports: Array,
  batches: Array,
  officers: Array,
  medicine: Array,
})

const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);

const filter = reactive({
  batch: null,
  from: '',
  to: '',
});

const selectedBatch = ref(null);
const selectedOfficer = ref(null);
const selectedMedSixEl = ref(null);
const selectedTewlFour = ref(null);
const selectedMedFiveTen = ref(null);
const selectedFood = ref(null);
const selectedFidedBy = ref(null);

const createForm = reactive({
  batch_id: '',
  field_officer_id: '',
  medicine_report_at_six_eleven_id: '',
  medicine_report_at_six_eleven_quantity: 0,
  medicine_report_at_twelve_four_id: '',
  medicine_report_at_twelve_four_quantity: 0,
  medicine_report_at_five_ten_id: '',
  medicine_report_at_five_ten_quantity: 0,
  medicine_report_with_food_id: '',
  medicine_report_with_food_quantity: 0,
  medicine_report_fided_by: '',
  medicine_report_time: '',
});


const openCreateModal = () => {
  showCreateModal.value = true;
}

const printPage = () => {
  window.print();
}

const applyFilter = () => {
  router.get(route('medicine-reports.index'), {
    batch_id: filter.batch?.id,
    from: filter.from,
    to: filter.to,
  }, { preserveState: true });
}

const resetFilter = () => {
  filter.batch = null;
  filter.from = '';
  filter.to = '';
  router.get(route('medicine-reports.index'), {}, { preserveState: true });
}

const submitCreateForm = () => {
  isSubmit.value = true;
  router.post(route('medicine-reports.store'), createForm, {
    onSuccess: () => {
      showCreateModal.value = false;
      resetForm();
    },
    onError: () => {
      isSubmit.value = false;
    },
  });
}

const resetForm = () => {
  selectedBatch.value = null;
  selectedOfficer.value = null;
  selectedMedSixEl.value = null;
  selectedTewlFour.value = null;
  selectedMedFiveTen.value = null;
  selectedFood.value = null;
  selectedFidedBy.value = null;
  Object.keys(createForm).forEach(key => createForm[key] = '');
}

const deleteData = (id) => {
  router.delete(route('medicine-reports.destroy', id));
}

const formatDate = (date) => {
  return date ? format(new Date(date), 'dd MMM yyyy HH:mm') : '';
}

watch(selectedBatch, (val) => {
  createForm.batch_id = val?.id || null;
});
watch(selectedOfficer, (val) => {
  createForm.field_officer_id = val?.id || null;
});
watch(selectedMedSixEl, (val) => {
  createForm.medicine_report_at_six_eleven_id = val?.id || null;
});
watch(selectedTewlFour, (val) => {
  createForm.medicine_report_at_twelve_four_id = val?.id || null;
});
watch(selectedMedFiveTen, (val) => {
  createForm.medicine_report_at_five_ten_id = val?.id || null;
});
watch(selectedFood, (val) => {
  createForm.medicine_report_with_food_id = val?.id || null;
});
watch(selectedFidedBy, (val) => {
  createForm.medicine_report_fided_by = val?.id || null;
});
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



  "date": "Date",
  "age": "Age",
  "std": "STD",
  "total": "Total",
  "weight": "Weight",
  "sale": "বিক্রয়",
