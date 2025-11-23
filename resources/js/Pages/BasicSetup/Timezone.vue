<script setup>
import { ref, reactive } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import { Head } from '@inertiajs/vue3';

const props = defineProps({
  timezones: Array,
  flash: Object,
});

const showCreateModal = ref(false);
const showEditModal = ref(false);
const isSubmitting = ref(false);
const errors = reactive({});

const createForm = reactive({
  name: '',
  value: '',
  status: true,
});

const editForm = reactive({
  id: null,
  name: '',
  value: '',
  status: true,
});

function clearErrors() {
  Object.keys(errors).forEach((key) => delete errors[key]);
}

function openCreateModal() {
  clearErrors();
  createForm.name = '';
  createForm.value = '';
  createForm.status = true;
  showCreateModal.value = true;
}

function closeCreateModal() {
  showCreateModal.value = false;
}

function createTimezone() {
  clearErrors();
  isSubmitting.value = true;
  router.post('/timezones', { ...createForm }, {
    onSuccess: () => {
      showCreateModal.value = false;
      isSubmitting.value = false;
    },
    onError: (errs) => {
      Object.assign(errors, errs);
      isSubmitting.value = false;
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

function updateTimezone() {
  clearErrors();
  isSubmitting.value = true;
  router.put(`/timezones/${editForm.id}`, {
    name: editForm.name,
    value: editForm.value,
    status: editForm.status,
  }, {
    onSuccess: () => {
      showEditModal.value = false;
      isSubmitting.value = false;
    },
    onError: (errs) => {
      Object.assign(errors, errs);
      isSubmitting.value = false;
    },
  });
}

function deleteTimezone(id) {
  router.delete(`/timezones/${id}`);
}
</script>

<template>
  <Head title="Timezones" />
  <CustomLayout>
    <div>
      <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('timeZone') }}</h3>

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

      <div class="box custom-box">
        <div class="box-header justify-between">
          <div class="box-title">{{ $t('timeZone') }}</div>
            <div class="prism-toggle flex gap-2">
              <button @click.prevent="openCreateModal" type="button"
              class="hs-dropdown-toggle ti-btn ti-btn-primary-full !py-1 !px-2 !text-[0.75rem]"
              data-hs-overlay="#create-task">
              <i class="ri-add-line font-semibold align-middle"></i>
            </button>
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
                    <th>ID</th>
                    <th>Name</th>
                    <th>Value</th>
                    <th>Status</th>
                    <th class="text-right no-print">Actions</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="tz in timezones" :key="tz.id" class="border-b border-defaultborder hover:bg-gray-50">
                    <td>{{ tz.id }}</td>
                    <td>{{ tz.name }}</td>
                    <td>{{ tz.value }}</td>
                    <td>
                      <span :class="['badge', tz.status ? 'bg-outline-success' : 'bg-outline-secondary']">
                        {{ tz.status ? 'Active' : 'Inactive' }}
                      </span>
                    </td>
                    <td class="flex space-x-2 justify-end no-print">
                      <div class="hs-tooltip ti-main-tooltip text-right">
                        <button type="button" class="hs-tooltip-toggle ti-btn ti-btn-primary ti-btn-sm"
                          @click="openEditModal(tz)">
                          <i class="ri-edit-line"></i>
                          <span
                            class="hs-tooltip-content ti-main-tooltip-content py-1 px-2 !bg-black !text-xs !font-medium !text-white shadow-sm">Edit</span>
                        </button>
                      </div>
                      <Alert @confirm="deleteTimezone(tz.id)" title="Delete Timezone"
                        text="Are you sure you want to delete this timezone?" confirm-button-text="Delete"
                        cancel-button-text="Cancel" after-title="Deleted!"
                        after-text="The timezone has been successfully deleted." after-icon="success">
                        <div class="hs-tooltip ti-main-tooltip">
                          <button type="button" class="hs-tooltip-toggle ti-btn ti-btn-danger ti-btn-sm">
                            <i class="ri-delete-bin-5-line"></i>
                            <span
                              class="hs-tooltip-content ti-main-tooltip-content py-1 px-2 !bg-black !text-xs !font-medium !text-white shadow-sm">Delete</span>
                          </button>
                        </div>
                      </Alert>
                    </td>
                  </tr>
                  <tr v-if="timezones.length === 0">
                    <td colspan="5" class="text-center py-4">No timezones found.</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </PrintLayout>
        </div>
      </div>

      <!-- Create Modal -->
      <MyModal v-model="showCreateModal" title="Create Timezone" :submit="createTimezone" :submitBtn="true"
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
      <MyModal v-model="showEditModal" title="Edit Timezone" :submit="updateTimezone" :submitBtn="true" :closeBtn="true"
        :loading="isSubmitting" size="sm">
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
