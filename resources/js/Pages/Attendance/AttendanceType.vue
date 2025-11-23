<template>
  <Head title="AttendenceType" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('employee') }} 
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
            href="/attendence-types">
            {{ $t('attendenceType') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/employee-daily-attendences">
            {{ $t('employeeDailyAttendence') }}
          </a>
        </li>        
      </ol>
    </div>



    <!-- Table -->
    <div class="box custom-box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('attendenceTypeList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="openCreateModal" type="button"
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
        <!-- Filter Section -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
              <div>
                <label class="form-label">Search by Type</label>
                <input v-model="filterForm.search" type="text" class="form-control"
                  placeholder="Enter attendance type" />
              </div>
              <div>
                <label class="form-label">Status</label>
                <select v-model="filterForm.status" class="form-control">
                  <option value="">All Statuses</option>
                  <option value="0">Created</option>
                  <option value="1">Active</option>
                  <option value="2">Inactive</option>
                  <option value="9">Deleted</option>
                </select>
              </div>
              <div class="flex items-end">
                <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                  <i class="ti ti-search me-1"></i> Search
                </button>
                <button @click="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm ms-2">
                  <i class="ti ti-refresh me-1"></i> Reset
                </button>
              </div>
            </div>
          </div>
        </transition>
        <transition name="slide-fade">
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="text-start">ID</th>
                  <th class="text-start">Type</th>
                  <th class="text-start">Status</th>
                  <th class="flex justify-end">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="attendanceType in attendanceTypes" :key="attendanceType.id"
                  class="border-b border-defaultborder hover:bg-gray-50">
                  <td>{{ attendanceType.id }}</td>
                  <td>{{ attendanceType.attendence_type }}</td>
                  <td>
                    <span :class="['badge', statusClass(attendanceType.status)]">
                      {{ statusLabel(attendanceType.status) }}
                    </span>
                  </td>
                  <td class="flex justify-end gap-2">
                    <div class="hs-tooltip ti-main-tooltip">
                      <button type="button" class="hs-tooltip-toggle ti-btn ti-btn-primary ti-btn-sm"
                        @click="openEditModal(attendanceType)">
                        <i class="ri-edit-line"></i>
                        <span
                          class="hs-tooltip-content ti-main-tooltip-content py-1 px-2 !bg-black !text-xs !font-medium !text-white shadow-sm">
                          Edit
                        </span>
                      </button>
                    </div>
                    <Alert @confirm="deleteAttendanceType(attendanceType.id)" title="Delete Attendance Type"
                      text="Are you sure you want to delete this attendance type?" confirm-button-text="Delete"
                      cancel-button-text="Cancel" after-title="Deleted!"
                      after-text="The attendance type has been successfully deleted." after-icon="success">
                      <div class="hs-tooltip ti-main-tooltip">
                        <button type="button" class="hs-tooltip-toggle ti-btn ti-btn-danger ti-btn-sm ms-1">
                          <i class="ri-delete-bin-line"></i>
                          <span
                            class="hs-tooltip-content ti-main-tooltip-content py-1 px-2 !bg-black !text-xs !font-medium !text-white shadow-sm">
                            Delete
                          </span>
                        </button>
                      </div>
                    </Alert>
                  </td>
                </tr>
                <tr v-if="attendanceTypes.length === 0">
                  <td colspan="4" class="text-center py-4">No attendance types found.</td>
                </tr>
              </tbody>
            </table>
          </div>
        </transition>
      </div>
    </div>

    <!-- Create Modal -->
    <MyModal v-model="showCreateModal" title="Create Attendance Type" :submit="storeAttendanceType" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit" size="sm">
      <div class="grid grid-cols-12 gap-3">
        <div class="xl:col-span-12 col-span-12">
          <label class="form-label required">Attendance Type</label>
          <input v-model="createForm.attendence_type" type="text" class="form-control"
            placeholder="Enter attendance type" />
          <p v-if="errors.attendence_type" class="text-red-600 text-sm mt-1">{{ errors.attendence_type[0] }}</p>
        </div>
      </div>
    </MyModal>

    <!-- Edit Modal -->
    <MyModal v-model="showEditModal" title="Edit Attendance Type" :submit="updateAttendanceType" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit" size="sm">
      <div class="grid grid-cols-12 gap-3">
        <div class="xl:col-span-12 col-span-12">
          <label class="form-label required">Attendance Type</label>
          <input v-model="editForm.attendence_type" type="text" class="form-control"
            placeholder="Enter attendance type" />
          <p v-if="errors.attendence_type" class="text-red-600 text-sm mt-1">{{ errors.attendence_type[0] }}</p>
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';

const props = defineProps({
  attendanceTypes: Array,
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
  status: props.filters.status || '',
});

// Form for create
const createForm = reactive({
  attendence_type: '',
  status: 1,
});

// Form for edit
const editForm = reactive({
  id: null,
  attendence_type: '',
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
    attendence_type: '',
    status: 1,
  });
}

// Edit Modal logic
function openEditModal(attendanceType) {
  clearErrors();
  editForm.id = attendanceType.id;
  editForm.attendence_type = attendanceType.attendence_type || '';
  editForm.status = attendanceType.status ?? 1;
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
function storeAttendanceType() {
  isSubmit.value = true;
  clearErrors();

  router.post('/attendence-types', createForm, {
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
function updateAttendanceType() {
  isSubmit.value = true;
  clearErrors();

  router.put(`/attendence-types/${editForm.id}`, editForm, {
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
function deleteAttendanceType(id) {
  router.delete(`/attendence-types/${id}`);
}

// Filter
function applyFilter() {
  router.get('/attendence-types', filterForm, {
    preserveState: true,
    preserveScroll: true,
  });
}

// Reset Filter
function resetFilter() {
  filterForm.search = '';
  filterForm.status = '';
  applyFilter();
}

// Print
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

.slide-fade-enter-from,
.slide-fade-leave-to {
  transform: translateY(-10px);
  opacity: 0;
}
</style>