<template>
  <Head title="Designation Wise Salary Setup" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          Designation Wise Salary Setup
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="javascript:void(0);">
            Salary Setup
            <i
              class="ti ti-chevrons-right flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible rtl:rotate-180"></i>
          </a>
        </li>
        <li
          class="text-[0.813rem] text-defaulttextcolor font-semibold hover:text-primary dark:text-[#8c9097] dark:text-white/50"
          aria-current="page">
          Designation Wise
        </li>
      </ol>
    </div>

    <div class="box custom-box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Designation Wise Salary List</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
          <button @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i> Add New
          </button>
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>
      <div class="box-body">
        <transition class="no-print" name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-2">
              <div>
                <label class="form-label">Designation</label>
                <select v-model="filterForm.designition_id" class="form-control">
                  <option value="">All Designations</option>
                  <option v-for="designation in designations" :key="designation.id" :value="designation.id">
                    {{ designation.name }}
                  </option>
                </select>
              </div>
              <div>
                <label class="form-label">Effective From</label>
                <input v-model="filterForm.sal_desig_effective_from" type="date" class="form-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>
        <transition name="slide-fade">
          <div v-if="designationWises.length > 0" class="table-responsive">
            <PrintLayout>
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                  <tr class="border-b border-defaultborder">
                    <th class="border border-gray-300 px-2">Designation</th>
                    <th class="border border-gray-300 px-2">Basic</th>
                    <th class="border border-gray-300 px-2">Medical</th>
                    <th class="border border-gray-300 px-2">House Rent</th>
                    <th class="border border-gray-300 px-2">Transport</th>
                    <th class="border border-gray-300 px-2">Dining</th>
                    <th class="border border-gray-300 px-2">Attendance Bonus</th>
                    <th class="border border-gray-300 px-2">Other Pay</th>
                    <th class="border border-gray-300 px-2">Effective From</th>
                    <th class="border border-gray-300 px-2">Effective To</th>
                    <th class="border border-gray-300 px-2 no-print">Actions</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="designationWise in designationWises" :key="designationWise.id"
                    class="border-b border-gray-300 hover:bg-gray-50">
                    <td class="border border-gray-300 px-2">{{ designationWise.designation.designation_title }}</td>
                    <td class="border border-gray-300 px-2">{{ designationWise.sal_desig_basic }}</td>
                    <td class="border border-gray-300 px-2">{{ designationWise.sal_desig_medical }}</td>
                    <td class="border border-gray-300 px-2">{{ designationWise.sal_desig_house_rent }}</td>
                    <td class="border border-gray-300 px-2">{{ designationWise.sal_desig_transport_allowence }}</td>
                    <td class="border border-gray-300 px-2">{{ designationWise.sal_desig_dining_allowance }}</td>
                    <td class="border border-gray-300 px-2">{{ designationWise.sal_desig_attendence_bounus }}</td>
                    <td class="border border-gray-300 px-2">{{ designationWise.sal_desig_other_pay }}</td>
                    <td class="border border-gray-300 px-2">{{ formatDate(designationWise.sal_desig_effective_from) }}
                    </td>
                    <td class="border border-gray-300 px-2">{{ designationWise.sal_desig_effective_to || '-' }}</td>
                    <td class="border border-gray-300 px-2">
                      <button @click="openEditModal(designationWise)" class="ti-btn ti-btn-sm ti-btn-primary m-1"><i
                          class="ri-edit-line"></i></button>
                      <button @click="deleteDesignationWise(designationWise.id)"
                        class="ti-btn ti-btn-sm ti-btn-danger m-1"><i class="ri-delete-bin-line"></i></button>
                    </td>
                  </tr>
                  <tr class="no-print" v-if="designationWises.length === 0">
                    <td :colspan="12" class="text-center py-4 no-print">No records found.</td>
                  </tr>
                </tbody>
              </table>
            </PrintLayout>
          </div>
        </transition>
      </div>
    </div>

    <MyModal class="no-print" v-model="showCreateModal" :title="modalTitle" :submit="saveDesignationWise"
      :submitBtn="true" :closeBtn="true" :loading="isSubmit" size="md">
      <div class="grid grid-cols-12 gap-3">
        <!--{{ designations }}-->

        <!--{{ selectedDesignation }}dfsdfsdf-->

        <div v-if="selectedDesignation" class="xl:col-span-6 col-span-12">
          <label class="form-label required">Designation</label>
          <Multiselect required v-model="selectedDesignation" disabled :options="designations" label="designation_title"
            track-by="id" placeholder="Select Designation" />
          <p v-if="errors.designition_id" class="text-red-600 text-sm mt-1">{{ errors.designition_id[0] }}</p>
        </div>

        <div v-else class="xl:col-span-6 col-span-12">
          <label class="form-label required">Designation</label>
          <Multiselect required v-model="selectedDesignation" :options="filteredDesignations" label="designation_title"
            track-by="id" placeholder="Select Designation" />
          <p v-if="errors.designition_id" class="text-red-600 text-sm mt-1">{{ errors.designition_id[0] }}</p>
        </div>




        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Basic</label>
          <input v-model.number="form.sal_desig_basic" type="number" step="0.01" class="form-control" required />
          <p v-if="errors.sal_desig_basic" class="text-red-600 text-sm mt-1">{{ errors.sal_desig_basic[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Medical</label>
          <input v-model.number="form.sal_desig_medical" type="number" step="0.01" class="form-control" required />
          <p v-if="errors.sal_desig_medical" class="text-red-600 text-sm mt-1">{{ errors.sal_desig_medical[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">House Rent</label>
          <input v-model.number="form.sal_desig_house_rent" type="number" step="0.01" class="form-control" required />
          <p v-if="errors.sal_desig_house_rent" class="text-red-600 text-sm mt-1">{{ errors.sal_desig_house_rent[0] }}
          </p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Transport Allowance</label>
          <input v-model.number="form.sal_desig_transport_allowence" type="number" step="0.01" class="form-control"
            required />
          <p v-if="errors.sal_desig_transport_allowence" class="text-red-600 text-sm mt-1">{{
            errors.sal_desig_transport_allowence[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Dining Allowance</label>
          <input v-model.number="form.sal_desig_dining_allowance" type="number" step="0.01" class="form-control"
            required />
          <p v-if="errors.sal_desig_dining_allowance" class="text-red-600 text-sm mt-1">{{
            errors.sal_desig_dining_allowance[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Attendance Bonus</label>
          <input v-model.number="form.sal_desig_attendence_bounus" type="number" step="0.01" class="form-control"
            required />
          <p v-if="errors.sal_desig_attendence_bounus" class="text-red-600 text-sm mt-1">{{
            errors.sal_desig_attendence_bounus[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Other Pay</label>
          <input v-model.number="form.sal_desig_other_pay" type="number" step="0.01" class="form-control" required />
          <p v-if="errors.sal_desig_other_pay" class="text-red-600 text-sm mt-1">{{ errors.sal_desig_other_pay[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Effective From</label>
          <input v-model="form.sal_desig_effective_from" type="date" class="form-control" required />
          <p v-if="errors.sal_desig_effective_from" class="text-red-600 text-sm mt-1">{{
            errors.sal_desig_effective_from[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label">Effective To</label>
          <input v-model="form.sal_desig_effective_to" type="date" class="form-control" />
          <p v-if="errors.sal_desig_effective_to" class="text-red-600 text-sm mt-1">{{ errors.sal_desig_effective_to[0]
          }}</p>
        </div>
        <div class="xl:col-span-12 col-span-12">
          <label class="form-label">Note</label>
          <textarea v-model="form.sal_desig_note" class="form-control" rows="4" maxlength="256"></textarea>
          <p v-if="errors.sal_desig_note" class="text-red-600 text-sm mt-1">{{ errors.sal_desig_note[0] }}</p>
        </div>
        <div class="xl:col-span-12 col-span-12">
          <label class="form-label required">Status</label>
          <select v-model.number="form.status" class="form-control" required>
            <option value="0">Created</option>
            <option value="1">Active</option>
            <option value="2">Inactive</option>
            <option value="9">Deleted</option>
          </select>
          <p v-if="errors.status" class="text-red-600 text-sm mt-1">{{ errors.status[0] }}</p>
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, computed, watch } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import PrintLayout from '../Print/PrintLayout.vue';
import Swal from 'sweetalert2'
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

const props = defineProps({
  designationWises: Array,
  designations: Array,
  filters: Object,
});

const showFilter = ref(false);
const showCreateModal = ref(false);
const isSubmit = ref(false);
const editingId = ref(null);
const errors = reactive({});
const modalTitle = computed(() => (editingId.value ? 'Edit Designation Salary' : 'Add Designation Salary'));
const selectedDesignation = ref();

const filteredDesignations = computed(() => {
  const existingDesignationIds = props.designationWises.map(d => d.designition_id);
  return props.designations.filter(designation => !existingDesignationIds.includes(designation.id));
});

const form = reactive({
  designition_id: null,
  sal_desig_basic: 0.00,
  sal_desig_medical: 0.00,
  sal_desig_house_rent: 0.00,
  sal_desig_transport_allowence: 0.00,
  sal_desig_dining_allowance: 0.00,
  sal_desig_attendence_bounus: 0.00,
  sal_desig_other_pay: 0.00,
  sal_desig_effective_from: '2025-08-07',
  sal_desig_effective_to: null,
  sal_desig_note: null,
  status: 0,
});

const printPage = () => {
  window.print();
};

const filterForm = reactive({
  designition_id: props.filters.designition_id || '',
  status: props.filters.status || '',
  sal_desig_effective_from: props.filters.sal_desig_effective_from || '',
});

function openCreateModal() {
  editingId.value = null;
  Object.assign(form, {
    designition_id: null,
    sal_desig_basic: 0.00,
    sal_desig_medical: 0.00,
    sal_desig_house_rent: 0.00,
    sal_desig_transport_allowence: 0.00,
    sal_desig_dining_allowance: 0.00,
    sal_desig_attendence_bounus: 0.00,
    sal_desig_other_pay: 0.00,
    sal_desig_effective_from: '2025-08-07',
    sal_desig_effective_to: null,
    sal_desig_note: null,
    status: 0,
  });
  showCreateModal.value = true;
  selectedDesignation.value = null;
}

watch(selectedDesignation, (val) => {
  form.designition_id = val?.id || null;
});

function openEditModal(designationWise) {
  editingId.value = designationWise.id;
  Object.assign(form, {
    designition_id: designationWise.designition_id,
    sal_desig_basic: designationWise.sal_desig_basic,
    sal_desig_medical: designationWise.sal_desig_medical,
    sal_desig_house_rent: designationWise.sal_desig_house_rent,
    sal_desig_transport_allowence: designationWise.sal_desig_transport_allowence,
    sal_desig_dining_allowance: designationWise.sal_desig_dining_allowance,
    sal_desig_attendence_bounus: designationWise.sal_desig_attendence_bounus,
    sal_desig_other_pay: designationWise.sal_desig_other_pay,
    sal_desig_effective_from: designationWise.sal_desig_effective_from,
    sal_desig_effective_to: designationWise.sal_desig_effective_to,
    sal_desig_note: designationWise.sal_desig_note,
    status: designationWise.status,
  });
  showCreateModal.value = true;
  selectedDesignation.value = props.designations.find(i => i.id == designationWise.designition_id);

}

async function saveDesignationWise() {
  isSubmit.value = true;
  const data = { ...form };
  try {
    if (editingId.value) {
      await router.put(`/salary_setup/designation_wise/${editingId.value}`, data, {
        onError: (errs) => Object.assign(errors, errs),
        onSuccess: () => {
          showCreateModal.value = false;
          applyFilter();
        },
      });
    } else {
      await router.post('/salary_setup/designation_wise', data, {
        onError: (errs) => Object.assign(errors, errs),
        onSuccess: () => {
          showCreateModal.value = false;
          applyFilter();
        },
      });
    }
  } catch (error) {
    console.error('Save error:', error);
  } finally {
    isSubmit.value = false;
  }
}

function deleteDesignationWise(id) {
  if (confirm('Are you sure you want to delete this record?')) {
    router.delete(`/salary_setup/designation_wise/${id}`, {
      onSuccess: () => applyFilter(),
    });
  }
}

function applyFilter() {
  router.get('/salary_setup/designation_wise', filterForm, {
    preserveState: true,
    preserveScroll: true,
  });
}

function resetFilter() {
  filterForm.designition_id = '';
  filterForm.status = '';
  filterForm.sal_desig_effective_from = '';
  applyFilter();
}

function getStatusText(status) {
  const statusMap = {
    0: 'Created',
    1: 'Active',
    2: 'Inactive',
    9: 'Deleted',
  };
  return statusMap[status] || 'Unknown';
}
</script>

<style scoped>
.slide-fade-enter-active,
.slide-fade-leave-active {
  transition: all 0.3s ease;
}

.slide-fade-enter-from,
.slide-fade-leave-to {
  transform: translateY(-10px);
  opacity: 0;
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