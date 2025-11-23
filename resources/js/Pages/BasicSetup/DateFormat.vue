<script setup>
import { ref, reactive, watch } from 'vue';
import { usePage, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue'
import { Head } from '@inertiajs/vue3';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  dateFormats: Array,
  flash: Object,
});

const showCreateModal = ref(false);
const showEditModal = ref(false);
const errors = reactive({});

// Form for create
const createForm = reactive({
  name: '',
  value: '',
  status: true,
});

// Form for edit
const editForm = reactive({
  id: null,
  name: '',
  value: '',
  status: true,
});

function openCreateModal() {
  clearCreateForm();
  clearErrors();
  showCreateModal.value = true;
}

function closeCreateModal() {
  showCreateModal.value = false;
}

function clearCreateForm() {
  createForm.name = '';
  createForm.value = '';
  createForm.status = true;
}

function clearErrors() {
  for (const key in errors) {
    delete errors[key];
  }
}

function createDateFormat() {
  clearErrors();
  router.post('/dateformats', { ...createForm }, {
    onSuccess: () => {
      closeCreateModal();
    },
    onError: (errs) => {
      Object.assign(errors, errs);
    },
  });
}

function openEditModal(tz) {
  clearErrors();
  editForm.id = tz.id;
  editForm.name = tz.name;
  editForm.value = tz.value;
  editForm.status = tz.status;
  showEditModal.value = true;
}

function closeEditModal() {
  showEditModal.value = false;
}

function updateDateFormat() {
  clearErrors();
  router.put(`/dateformats/${editForm.id}`, {
    name: editForm.name,
    value: editForm.value,
    status: editForm.status,
  }, {
    onSuccess: () => {
      closeEditModal();
    },
    onError: (errs) => {
      Object.assign(errors, errs);
    },
  });
}

function deleteDateFormat(id) {
  //if (confirm('Are you sure you want to delete this dateFormat?')) {
  router.delete(`/dateformats/${id}`);
  //}
}
</script>

<template>
  <Head title="Date Format" />
  <CustomLayout>
    <div class="">
      <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('dateFormat') }}</h3>

      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/company-setup">{{ $t('companySetup') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/shades">{{ $t('shades') }}
          </a>
        </li>
      </ol>
    </div>
    
      <div class="box">
        <div class="box-header justify-between">
          <div class="box-title">{{ $t('dateFormatList') }}
          </div>
          <div class="prism-toggle flex gap-2">
          <button v-if="can('date-add')" @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <!--<button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>-->
          <button @click.prevent="printOp" type="button" class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
        </div>
        <div class="box-body">
          <PrintLayout ref="printLayoutRef">
            <div class="table-responsive">
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                  <tr class="border-b border-defaultborder">
                    <th class="text-start">ID</th>
                    <th class="text-start">Name</th>
                    <th class="text-start">Value</th>
                    <th class="text-start">Status</th>
                    <th class="flex justify-end">Actions</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="tz in dateFormats" :key="tz.id" class="border-b border-defaultborder hover:bg-gray-50">
                    <td>{{ tz.id }}</td>
                    <td>{{ tz.name }}</td>
                    <td>{{ tz.value }}</td>
                    <td>
                      <span :class="['badge', tz.status ? 'bg-outline-success' : 'bg-outline-secondary']">
                        {{ tz.status ? 'Active' : 'Inactive' }}
                      </span>
                    </td>
                    <td class="flex justify-end space-x-2">
                      <!-- Edit Button -->
                      <div class="hs-tooltip ti-main-tooltip">
                        <button  v-if="can('date-edit')"  type="button" class="hs-tooltip-toggle ti-btn ti-btn-primary ti-btn-sm"
                          @click="openEditModal(tz)">
                          <i class="ri-edit-line"></i>
                          <span
                            class="hs-tooltip-content ti-main-tooltip-content py-1 px-2 !bg-black !text-xs !font-medium !text-white shadow-sm"
                            role="tooltip">
                            Edit
                          </span>
                        </button>
                      </div>
  
                      <!-- Delete Button with Alert -->
                      <Alert  v-if="can('date-delete')"  @confirm="deleteDateFormat(tz.id)" title="Delete Date Format"
                        text="Are you sure you want to delete this date format?" confirm-button-text="Delete"
                        cancel-button-text="Cancel" after-title="Deleted!"
                        after-text="The item has been successfully deleted." after-icon="success">
                        <div class="hs-tooltip ti-main-tooltip">
                          <button type="button" class="hs-tooltip-toggle ti-btn ti-btn-danger ti-btn-sm ms-1">
                            <i class="ri-delete-bin-5-line"></i>
                            <span
                              class="hs-tooltip-content ti-main-tooltip-content py-1 px-2 !bg-black !text-xs !font-medium !text-white shadow-sm"
                              role="tooltip">
                              Delete
                            </span>
                          </button>
                        </div>
                      </Alert>
                    </td>
                  </tr>
  
                  <tr v-if="dateFormats.length === 0">
                    <td colspan="5" class="text-center py-4">No date formats found.</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </PrintLayout>
        </div>
      </div>

      <!-- Create Modal -->
      <MyModal v-model="showCreateModal" title="Create Date Format" :submit="createDateFormat" :submitBtn="true"
        :closeBtn="true" :loading="isSubmitting" size="sm">
        <div class="mb-3">
          <label class="form-label">Name</label>
          <input v-model="createForm.name" type="text" class="form-control" />
          <p v-if="errors.name" class="text-red-600 text-sm mt-1">{{ errors.name[0] }}</p>
        </div>

        <div class="mb-3">
          <label class="form-label">Value</label>
          <input v-model="createForm.value" type="text" class="form-control" />
          <p v-if="errors.value" class="text-red-600 text-sm mt-1">{{ errors.value[0] }}</p>
        </div>

        <div class="mb-3">
          <label class="inline-flex items-center">
            <input type="checkbox" v-model="createForm.status" class="mr-2" />
            Active
          </label>
        </div>
      </MyModal>

      <!-- Edit Modal -->
      <MyModal v-model="showEditModal" title="Edit Date Format" :submit="updateDateFormat" :submitBtn="true"
        :closeBtn="true" :loading="isSubmitting" size="sm">
        <div class="mb-3">
          <label class="form-label">Name</label>
          <input v-model="editForm.name" type="text" class="form-control" />
          <p v-if="errors.name" class="text-red-600 text-sm mt-1">{{ errors.name[0] }}</p>
        </div>

        <div class="mb-3">
          <label class="form-label">Value</label>
          <input v-model="editForm.value" type="text" class="form-control" />
          <p v-if="errors.value" class="text-red-600 text-sm mt-1">{{ errors.value[0] }}</p>
        </div>

        <div class="mb-3">
          <label class="inline-flex items-center">
            <input type="checkbox" v-model="editForm.status" class="mr-2" />
            Active
          </label>
        </div>
      </MyModal>
    </div>
  </CustomLayout>
</template>

<style scoped>
/* Ensure non-printable elements are hidden during printing */
@media print {

  .no-print,
  .no-print * {
    display: none !important;
  }

  /* Ensure PrintLayout content is visible */
  #printArea {
    display: block !important;
    width: 100%;
    margin: 0;
    padding: 0.25in;
  }

  /* Adjust table styling for print */
  .table {
    width: 100%;
    border-collapse: collapse;
  }

  .table th,
  .table td {
    /* border: 1px solid #d41717; */
    padding: 8px;
    text-align: left;
  }

  .table thead {
    display: table-header-group;
  }

  .table tbody {
    display: table-row-group;
  }  
  th, td {
    font-size: 10px;
    padding: .25rem;
    border: 1px solid #a3a3a3 !important;
  }
  .text-right-print-only {
    text-align: right !important;
  }
}

</style>
