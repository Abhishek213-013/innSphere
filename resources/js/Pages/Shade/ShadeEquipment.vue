<template>
  <Head title="Shade Equipment" />
  <CustomLayout>
    <!-- Header & Breadcrumbs -->
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('shadeEquipment') }}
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

    <!-- Controls -->
    <div class="box">
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('shadeEquipmentList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('shade-equipment-add')"  @click.prevent="openCreateModal" class="ti-btn ti-btn-primary-full py-2 px-3 font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <!--<button @click.prevent="showFilter = !showFilter" class="ti-btn ti-btn-info-full py-2 px-3 font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>-->
        </div>
      </div>

      <div class="box-body">
        <!-- Filter Panel -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Equipment Number</label>
                <input v-model="filter.shade_equipment_number" type="text" class="form-control" />
              </div>
              <div>
                <label class="form-label">Equipment Name</label>
                <input v-model="filter.shade_equipment_name" type="text" class="form-control" />
              </div>
              <div>
                <label class="form-label">Status</label>
                <Multiselect v-model="filterStatus" :options="statusOptions" label="label" track-by="value" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button @click="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
            </div>
          </div>
        </transition>

        <!-- Table -->
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th class="text-start">SN </th>
                <th class="text-start">Equipment Number</th>
                <th class="text-start">Equipment Name</th>
                <th class="text-start">Add Date</th>
                <th class="text-start">Warranty</th>
                <th class="text-start">Guarantee</th>
                <th class="text-start">Expiry Date</th>
                <th class="text-start">Status</th>
                <th class="flex justify-end">Action</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(equipment,index) in shadeEquipments" :key="equipment.id" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                <th>{{ index+1 }}</th>
                <td>{{ equipment.shade_equipment_number || '-' }}</td>
                <td>{{ equipment.shade_equipment_name || '-' }}</td>
                <td>{{ equipment.shade_equipment_add_date || '-' }}</td>
                <td>{{ equipment.shade_equipment_warenty ? 'Yes' : 'No' }}</td>
                <td>{{ equipment.shade_equipment_gauranty ? 'Yes' : 'No' }}</td>
                <td>{{ equipment.shade_equipment_expirity_date || '-' }}</td>
                <td>{{ equipment.status ? 'Active' : 'Inactive' }}</td>
                <td class="flex justify-end gap-2">
                  <button  v-if="can('shade-equipment-edit')"  @click="openEditModal(equipment)" class="ti-btn ti-btn-sm ti-btn-warning">
                    <i class="ri-edit-line"></i>
                  </button>
                  <Alert  v-if="can('shade-equipment-delete')"  @confirm="deleteData(equipment.id)" title="Delete" text="Are you sure?" confirm-button-text="Delete">
                    <button class="ti-btn ti-btn-sm ti-btn-danger">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </Alert>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Create/Edit Modal -->
    <MyModal size="lg" v-model="showCreateModal" :title="editing ? 'Edit Shade Equipment' : 'Add Shade Equipment'"
      :submit="editing ? submitEditForm : submitCreateForm" :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="grid grid-cols-1 gap-4">
        <div>
          <label class="form-label required">Equipment Number</label>
          <input required v-model="form.shade_equipment_number" type="text" class="form-control" />
        </div>
        <div>
          <label class="form-label required">Equipment Name</label>
          <input required v-model="form.shade_equipment_name" type="text" class="form-control" />
        </div>
        <div>
          <label class="form-label">Add Date</label>
          <input v-model="form.shade_equipment_add_date" type="datetime-local" class="form-control" />
        </div>
        <div>
          <label class="form-label">Warranty</label>
          <select v-model="form.shade_equipment_warenty" class="form-control">
            <option :value="1">Yes</option>
            <option :value="0">No</option>
          </select>
        </div>
        <div>
          <label class="form-label">Guarantee</label>
          <select v-model="form.shade_equipment_gauranty" class="form-control">
            <option :value="1">Yes</option>
            <option :value="0">No</option>
          </select>
        </div>
        <div>
          <label class="form-label">Expiry Date</label>
          <input v-model="form.shade_equipment_expirity_date" type="date" class="form-control" />
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head,usePage } from '@inertiajs/vue3';
import { ref, reactive, watch } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)


const props = defineProps({
  shadeEquipments: Array,
});

const showFilter = ref(false);
const showCreateModal = ref(false);
const isSubmit = ref(false);
const editing = ref(false);

// Filter status options
const statusOptions = [
  { value: 1, label: 'Active' },
  { value: 0, label: 'Inactive' },
];

const filter = reactive({
  shade_equipment_number: '',
  shade_equipment_name: '',
  status: null,
});

const filterStatus = ref(null);

const form = reactive({
  id: null,
  shade_equipment_number: '',
  shade_equipment_name: '',
  shade_equipment_add_date: '',
  shade_equipment_warenty: 0,
  shade_equipment_gauranty: 0,
  shade_equipment_expirity_date: '',
  status: 1,
});

// Watch filterStatus
watch(filterStatus, (val) => {
  filter.status = val?.value || null;
});

function applyFilter() {
  router.get(route('shade-equipments.index'), filter, { preserveState: true, replace: true });
}

function resetFilter() {
  filterStatus.value = null;
  Object.assign(filter, {
    shade_equipment_number: '',
    shade_equipment_name: '',
    status: null,
  });
  applyFilter();
}

function openCreateModal() {
  editing.value = false;
  showCreateModal.value = true;
  Object.assign(form, {
    id: null,
    shade_equipment_number: '',
    shade_equipment_name: '',
    shade_equipment_add_date: '',
    shade_equipment_warenty: 0,
    shade_equipment_gauranty: 0,
    shade_equipment_expirity_date: '',
    status: 1,
  });
}

function openEditModal(equipment) {
  editing.value = true;
  Object.assign(form, equipment);
  showCreateModal.value = true;
}

function submitCreateForm() {
  isSubmit.value = true;
  router.post(route('shade-equipments.store'), form, {
    onFinish: () => {
      isSubmit.value = false;
      showCreateModal.value = false;
    },
  });
}

function submitEditForm() {
  isSubmit.value = true;
  router.put(route('shade-equipments.update', form.id), form, {
    onFinish: () => {
      isSubmit.value = false;
      showCreateModal.value = false;
    },
  });
}

function deleteData(id) {
  router.delete(route('shade-equipments.destroy', id));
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