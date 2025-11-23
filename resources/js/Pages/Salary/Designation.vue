<template>
  <Head title="Designation" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('designation') }} 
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
            href="/employees">
            {{ $t('employee') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/designations">
            {{ $t('designation') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/salary_setup/pay_advance">
            {{ $t('salaryAdvance') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/salary_setup/monthly">
            {{ $t('salaryMonthly') }}
          </a>
        </li>        
      </ol>
    </div>

    <div class="box custom-box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('designationList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('designation-add')" @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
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
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md p-4 mb-4">
            <div class="grid grid-cols-12 gap-4">
              <div class="md:col-span-3 col-span-12">
                <label class="form-label">Search by Title</label>
                <input v-model="filterForm.search" type="text" class="form-control"
                  placeholder="Enter designation title" />
              </div>
              <div class="md:col-span-3 col-span-12">
                <label class="form-label">Designation Type</label>
                <select v-model="filterForm.designation_type" class="form-control">
                  <option value="">All Types</option>
                  <option value="employee">Employee</option>
                  <option value="director">Director</option>
                  <option value="shareholder">Shareholder</option>
                  <option value="beneficiary">Beneficiary</option>
                </select>
              </div>
              <div class="md:col-span-3 col-span-12">
                <label class="form-label">Status</label>
                <select v-model="filterForm.status" class="form-control">
                  <option value="">All Statuses</option>
                  <option value="0">Created</option>
                  <option value="1">Active</option>
                  <option value="2">Inactive</option>
                  <option value="9">Deleted</option>
                </select>
              </div>
            </div>
            <div class="flex items-end">

              <button @click="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm me-2">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>

        <transition name="slide-fade">
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th>ID</th>
                  <th>Title</th>
                  <th>Type</th>
                  <th>Note</th>
                  <th>Status</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="designation in designations" :key="designation.id"
                  class="border-b border-defaultborder hover:bg-gray-50">
                  <td>{{ designation.id }}</td>
                  <td>{{ designation.designation_title }}</td>
                  <td>{{ designation.designation_type }}</td>
                  <td>{{ designation.designation_note || '-' }}</td>
                  <td>
                    <span :class="['badge', statusClass(designation.status)]">
                      {{ statusLabel(designation.status) }}
                    </span>
                  </td>
                  <td class="flex space-x-2">
                    <div class="hs-tooltip ti-main-tooltip">
                      <button   v-if="can('designation-edit')"  type="button" class="hs-tooltip-toggle ti-btn ti-btn-primary ti-btn-sm"
                        @click="openEditModal(designation)">
                        <i class="ri-edit-line"></i>
                        <span
                          class="hs-tooltip-content ti-main-tooltip-content py-1 px-2 !bg-black !text-xs !font-medium !text-white shadow-sm">
                          Edit
                        </span>
                      </button>
                    </div>
                    <Alert   v-if="can('designation-delete')"  @confirm="deleteDesignation(designation.id)" title="Delete Designation"
                      text="Are you sure you want to delete this designation?" confirm-button-text="Delete"
                      cancel-button-text="Cancel" after-title="Deleted!"
                      after-text="The designation has been successfully deleted." after-icon="success">
                      <div class="hs-tooltip ti-main-tooltip">
                        <button type="button" class="hs-tooltip-toggle ti-btn ti-btn-danger ti-btn-sm ms-1">
                          <i class="ri-delete-bin-5-line"></i>
                          <span
                            class="hs-tooltip-content ti-main-tooltip-content py-1 px-2 !bg-black !text-xs !font-medium !text-white shadow-sm">
                            Delete
                          </span>
                        </button>
                      </div>
                    </Alert>
                  </td>
                </tr>
                <tr v-if="designations.length === 0">
                  <td colspan="6" class="text-center py-4">No designations found.</td>
                </tr>
              </tbody>
            </table>
          </div>
        </transition>
      </div>
    </div>

    <!-- Create Modal -->
    <MyModal v-model="showCreateModal" title="Create Designation" :submit="storeDesignation" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit" size="md">
      <div class="grid grid-cols-12 gap-3">
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Designation Title</label>
          <input v-model="createForm.designation_title" type="text" class="form-control" />
          <p v-if="errors.designation_title" class="text-red-600 text-sm mt-1">{{ errors.designation_title[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Designation Type</label>
          <select v-model="createForm.designation_type" class="form-control">
            <option value="">Select Type</option>
            <option value="employee">Employee</option>
            <option value="director">Director</option>
            <option value="shareholder">Shareholder</option>
            <option value="beneficiary">Beneficiary</option>
          </select>
          <p v-if="errors.designation_type" class="text-red-600 text-sm mt-1">{{ errors.designation_type[0] }}</p>
        </div>
        <div class="xl:col-span-12 col-span-12">
          <label class="form-label">Note</label>
          <textarea v-model="createForm.designation_note" class="form-control" rows="4"></textarea>
          <p v-if="errors.designation_note" class="text-red-600 text-sm mt-1">{{ errors.designation_note[0] }}</p>
        </div>
      </div>
    </MyModal>

    <!-- Edit Modal -->
    <MyModal v-model="showEditModal" title="Edit Designation" :submit="updateDesignation" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit" size="md">
      <div class="grid grid-cols-12 gap-3">
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Designation Title</label>
          <input v-model="editForm.designation_title" type="text" class="form-control" />
          <p v-if="errors.designation_title" class="text-red-600 text-sm mt-1">{{ errors.designation_title[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Designation Type</label>
          <select v-model="editForm.designation_type" class="form-control">
            <option value="">Select Type</option>
            <option value="employee">Employee</option>
            <option value="director">Director</option>
            <option value="shareholder">Shareholder</option>
            <option value="beneficiary">Beneficiary</option>
          </select>
          <p v-if="errors.designation_type" class="text-red-600 text-sm mt-1">{{ errors.designation_type[0] }}</p>
        </div>
        <div class="xl:col-span-12 col-span-12">
          <label class="form-label">Designation Note</label>
          <textarea v-model="editForm.designation_note" class="form-control" rows="4"></textarea>
          <p v-if="errors.designation_note" class="text-red-600 text-sm mt-1">{{ errors.designation_note[0] }}</p>
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head,usePage } from '@inertiajs/vue3';
import { ref, reactive } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  designations: Array,
  users: Array,
  filters: Object,
});

// UI state
const showCreateModal = ref(false);
const showEditModal = ref(false);
const showFilter = ref(false);
const errors = reactive({});
const isSubmit = ref(false);

// Filter state
const filterForm = reactive({
  search: props.filters.search || '',
  designation_type: props.filters.designation_type || '',
  status: props.filters.status || '',
});

// Form for create
const createForm = reactive({
  designation_title: '',
  designation_type: '',
  designation_note: '',
  status: 1,
});

// Form for edit
const editForm = reactive({
  id: null,
  designation_title: '',
  designation_type: '',
  designation_note: '',
  status: 1,
});

// Status helpers
const statusClass = (status) => {
  return {
    0: 'bg-outline-info',
    1: 'bg-outline-success',
    2: 'bg-outline-secondary',
    9: 'bg-outline-danger',
  }[status] || 'bg-outline-secondary';
};

const statusLabel = (status) => {
  return {
    0: 'Created',
    1: 'Active',
    2: 'Inactive',
    9: 'Deleted',
  }[status] || 'Unknown';
};

// Create Modal logic
function openCreateModal() {
  clearCreateForm();
  clearErrors();
  showCreateModal.value = true;
}

function closeCreateModal() {
  showCreateModal.value = false;
}

function clearCreateForm() {
  Object.assign(createForm, {
    designation_title: '',
    designation_type: '',
    designation_note: '',
    status: 1,
  });
}

// Edit Modal logic
function openEditModal(designation) {
  clearErrors();
  editForm.id = designation.id;
  editForm.designation_title = designation.designation_title || '';
  editForm.designation_type = designation.designation_type || '';
  editForm.designation_note = designation.designation_note || '';
  editForm.status = designation.status ?? 1;
  showEditModal.value = true;
}

function closeEditModal() {
  showEditModal.value = false;
}

// Error handling
function clearErrors() {
  for (const key in errors) delete errors[key];
}

// Create
function storeDesignation() {
  isSubmit.value = true;
  clearErrors();

  router.post('/designations', createForm, {
    onSuccess: () => {
      closeCreateModal();
    },
    onError: (errs) => {
      Object.assign(errors, errs);
    },
    onFinish: () => {
      isSubmit.value = false;
    },
  });
}

// Update
function updateDesignation() {
  isSubmit.value = true;
  clearErrors();

  router.put(`/designations/${editForm.id}`, editForm, {
    onSuccess: () => {
      closeEditModal();
    },
    onError: (errs) => {
      Object.assign(errors, errs);
    },
    onFinish: () => {
      isSubmit.value = false;
    },
  });
}

// Delete
function deleteDesignation(id) {
  router.delete(`/designations/${id}`);
}

// Filter
function applyFilter() {
  router.get('/designations', filterForm, {
    preserveState: true,
    preserveScroll: true,
  });
}

// Print
function printPage() {
  window.print();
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
</style>