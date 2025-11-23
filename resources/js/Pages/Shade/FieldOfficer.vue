<template>
  <Head title="Field Officers" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('fieldOfficer') }}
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
            href="/shades">
            {{ $t('shade') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/shade-equipments">
            {{ $t('shadeEquipment') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/field_officers">
            {{ $t('fieldOfficer') }}
          </a>
        </li>        
      </ol>
    </div>

    <!--{{ fieldOfficers }}-->

    <div class="box custom-box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('fieldOfficerList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button   v-if="can('field-officer-add')" @click.prevent="openCreateModal" type="button"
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
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
              <div>
                <label class="form-label">Officer</label>
                <Multiselect v-model="filterForm.officer_id" :options="officers" label="party_name" track-by="id"
                  placeholder="Select Officer" @input="applyFilter" />
              </div>
              <div>
                <label class="form-label">Status</label>
                <select v-model="filterForm.status" class="form-control" @change="applyFilter">
                  <option value="">All Statuses</option>
                  <option value="0">Inactive</option>
                  <option value="1">Active</option>
                  <option value="2">Inactive</option>
                  <option value="9">Deleted</option>
                </select>
              </div>
              <div class="flex items-end">
                <button @click.prevent="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                  <i class="ti ti-refresh me-1"></i> Reset
                </button>
              </div>
            </div>
          </div>
        </transition>
        <transition name="slide-fade">
          <div v-if="fieldOfficers.length > 0">
            <PrintLayout>
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                  <tr class="border-b border-defaultborder">
                    <th class="p-2">SN</th>
                    <th class="p-2">Officer</th>
                    <th class="p-2">Shade</th>
                    <th class="p-2">Assigned Date</th>
                    <th class="p-2">Status</th>
                    <th class="p-2 text-right">Actions</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="(fieldOfficer, i) in fieldOfficers" :key="fieldOfficer.id" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td class="p-2">{{ i + 1 }}</td>
                    <td class="p-2">{{ fieldOfficer.officer?.party_name || 'N/A' }}</td>
                    <td class="p-2">{{ fieldOfficer.shade?.shade_name || 'N/A' }}</td>
                    <td class="p-2">{{ formatDate(fieldOfficer.assigned_date) }}</td>
                    <td class="p-2">
                      <select :disabled="fieldOfficer.status == 2 && !can('field-officer-edit')" v-model="fieldOfficer.status" @change="updateStatus(fieldOfficer.id, $event)" class="w-40"
                        :class="getStatusClass(fieldOfficer.status)">
                        <option v-for="status in statusOptions"  :value="status.value" :key="status.value">
                          {{ status.text }}
                        </option>
                      </select>
                    </td>
                    <td class="p-2 text-right space-x-2">
                      <button  v-if="can('field-officer-edit')" @click="openEditModal(fieldOfficer)" class="ti-btn ti-btn-sm ti-btn-primary m-1">
                        <i class="ri-edit-line"></i>
                      </button>
                      <button  v-if="can('field-officer-delete')" @click="deleteFieldOfficer(fieldOfficer.id)" class="ti-btn ti-btn-sm ti-btn-danger m-1">
                        <i class="ri-delete-bin-line"></i>
                      </button>
                    </td>
                  </tr>
                  <tr v-if="fieldOfficers?.length == 0">
                    <td colspan="4" class="text-center py-4 text-gray-500">No party types found.</td>
                  </tr>
                </tbody>
              </table>
            </PrintLayout>
          </div>
        </transition>
      </div>
    </div>

    <MyModal class="no-print" v-model="showCreateModal" :title="modalTitle" :submit="saveFieldOfficer" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit" size="md">
      <div class="grid grid-cols-12 gap-3">
        <div v-if="editingId" class="xl:col-span-12 col-span-12">
          <label class="form-label required">Officer</label>
          <Multiselect required v-model="selectedOfficer" disabled :options="officers" label="party_name" track-by="id"
            placeholder="Select Officer" />
          <p v-if="errors.officer_id" class="text-red-600 text-sm mt-1">{{ errors.officer_id }}</p>
        </div>
        <div v-else class="xl:col-span-12 col-span-12">
          <label class="form-label required">Officer</label>
          <Multiselect required v-model="selectedOfficer" :options="filteredOfficer" label="party_name" track-by="id"
            placeholder="Select Officer" />
          <p v-if="errors.officer_id" class="text-red-600 text-sm mt-1">{{ errors.officer_id }}</p>
        </div>
        <div class="xl:col-span-12 col-span-12">
          <label class="form-label required">Shade</label>
          <Multiselect required v-model="selectedShade" :options="shades" label="shade_name" track-by="id"
            placeholder="Select Shade" />
          <p v-if="errors.shade_id" class="text-red-600 text-sm mt-1">{{ errors.shade_id }}</p>
        </div>
        <div class="xl:col-span-12 col-span-12">
          <label class="form-label required">Assigned Date</label>
          <input required v-model="form.assigned_date" type="datetime-local" class="form-control" />
          <p v-if="errors.assigned_date" class="text-red-600 text-sm mt-1">{{ errors.assigned_date }}</p>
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
import PrintLayout from '../Print/PrintLayout.vue';
import { usePage } from '@inertiajs/vue3';
import { format } from 'date-fns';
import Multiselect from 'vue-multiselect';
import Swal from 'sweetalert2';
import 'vue-multiselect/dist/vue-multiselect.css';

const page = usePage();
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)
const appSettings = page.props.appSettings;
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy';

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A';
  return format(new Date(val), `${dateFormat} HH:mm`);
}

const props = defineProps({
  fieldOfficers: Array,
  officers: Array,
  shades: Array,
  filters: Object,
});

const showFilter = ref(false);
const showCreateModal = ref(false);
const isSubmit = ref(false);
const editingId = ref(null);
const selectedOfficer = ref(null);
const selectedShade = ref(null);
const errors = reactive({});
const modalTitle = computed(() => (editingId.value ? 'Edit Field Officer' : 'Add Field Officer'));

const form = reactive({
  officer_id: null,
  shade_id: null,
  assigned_date: null,
  status: 1,
});

const filterForm = reactive({
  officer_id: props.filters.officer_id || '',
  status: props.filters.status || '',
});

const statusOptions = [
  { value: 1, text: 'Active' },
  { value: 2, text: 'Inactive' },
];

const printPage = () => {
  window.print();
};

function openCreateModal() {
  editingId.value = null;
  Object.assign(form, {
    officer_id: null,
    shade_id: null,
    assigned_date: null,
    status: 1,
  });
  showCreateModal.value = true;
  selectedOfficer.value = null;
  selectedShade.value = null;
}

function openEditModal(fieldOfficer) {
  editingId.value = fieldOfficer.id;
  Object.assign(form, {
    officer_id: fieldOfficer.officer_id,
    shade_id: fieldOfficer.shade_id,
    assigned_date: fieldOfficer.assigned_date,
    status: fieldOfficer.status,
  });
  showCreateModal.value = true;
  selectedOfficer.value = props.officers.find(i => i.id == fieldOfficer.officer_id);
  selectedShade.value = props.shades.find(i => i.id == fieldOfficer.shade_id);
}

watch(selectedOfficer, (val) => {
  form.officer_id = val?.id || null;
});

watch(selectedShade, (val) => {
  form.shade_id = val?.id || null;
});

async function saveFieldOfficer() {
  isSubmit.value = true;
  const data = { ...form };
  try {
    if (editingId.value) {
      await router.put(`/field_officers/${editingId.value}`, data, {
        onError: (errs) => Object.assign(errors, errs),
        onSuccess: () => {
          showCreateModal.value = false;
          applyFilter();
          Swal.fire({
            icon: 'success',
            title: 'Success',
            text: 'Field Officer updated successfully.',
            timer: 1500,
            showConfirmButton: false,
          });
        },
      });
    } else {
      await router.post('/field_officers', data, {
        onError: (errs) => Object.assign(errors, errs),
        onSuccess: () => {
          showCreateModal.value = false;
          applyFilter();
          Swal.fire({
            icon: 'success',
            title: 'Success',
            text: 'Field Officer created successfully.',
            timer: 1500,
            showConfirmButton: false,
          });
        },
      });
    }
  } catch (error) {
    console.error('Save error:', error);
    Swal.fire({
      icon: 'error',
      title: 'Error',
      text: 'An error occurred while saving.',
    });
  } finally {
    isSubmit.value = false;
  }
}

function deleteFieldOfficer(id) {
  Swal.fire({
    title: 'Are you sure?',
    text: 'This action will mark the field officer as deleted!',
    icon: 'warning',
    showCancelButton: true,
    confirmButtonText: 'Yes, delete it!',
    cancelButtonText: 'Cancel',
  }).then((result) => {
    if (result.isConfirmed) {
      router.delete(`/field_officers/${id}`, {
        onSuccess: () => {
          applyFilter();
          Swal.fire({
            icon: 'success',
            title: 'Deleted',
            text: 'Field Officer deleted successfully.',
            timer: 1500,
            showConfirmButton: false,
          });
        },
        onError: () => {
          Swal.fire({
            icon: 'error',
            title: 'Error',
            text: 'An error occurred while deleting.',
          });
        },
      });
    }
  });
}

async function updateStatus(id, event) {
  const status = event.target.value;
  try {
    await router.post(`/field_officers/status/${id}`, { status }, {
      onError: (errs) => {
        console.error('Status update error:', errs);
        Swal.fire({
          icon: 'error',
          title: 'Error',
          text: 'An error occurred while updating status.',
        });
      },
      onSuccess: () => {
        applyFilter();
        Swal.fire({
          icon: 'success',
          title: 'Success',
          text: 'Status updated successfully.',
          timer: 1500,
          showConfirmButton: false,
        });
      },
    });
  } catch (error) {
    console.error('Status update error:', error);
    Swal.fire({
      icon: 'error',
      title: 'Error',
      text: 'An error occurred while updating status.',
    });
  }
}

function applyFilter() {
  router.get('/field_officers', filterForm, {
    preserveState: true,
    preserveScroll: true,
  });
}

function resetFilter() {
  filterForm.officer_id = '';
  filterForm.status = '';
  applyFilter();
}

const getStatusClass = (status) => {
  switch (status) {
    case 1:
      return 'badge bg-success text-white';
    case 2:
      return 'badge bg-warning text-black';
    default:
      return 'badge bg-light text-black';
  }
};

const filteredOfficer = computed(() => {
  //const existingOfficerIds = props.fieldOfficers.filter(i=> i.status != 2).map(d => d.officer_id);
  //return props.officers.filter(emp => !existingOfficerIds.includes(emp.id));
  return props.officers;
});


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