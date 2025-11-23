<template>
  <Head title="Shades" />
  <CustomLayout>
    <!-- Header & Breadcrumbs -->
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('shade') }}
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
        <div class="box-title text-lg font-semibold">{{ $t('shadeList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('shade-add')" @click.prevent="openCreateModal" class="ti-btn ti-btn-primary-full py-2 px-3 font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <button @click.prevent="showFilter = !showFilter"
            class="ti-btn ti-btn-info-full py-2 px-3 font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- Filter Panel -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
              <div>
                <label class="form-label">Khamari</label>
                <Multiselect v-model="filterKhamari" :options="khamaris" label="party_name" track-by="id" />
              </div>
              <div>
                <label class="form-label">District</label>
                <Multiselect v-model="filterDistrict" :options="districts" label="name" track-by="id" />
              </div>
              <div>
                <label class="form-label">Upazila</label>
                <Multiselect v-model="filterUpazila" :options="filteredUpazilas" label="name" track-by="id" />
              </div>
              <div>
                <label class="form-label">Shade Name</label>
                <input v-model="filter.shade_name" type="text" class="form-control" />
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
                <th class="text-start">SN</th>
                <th class="text-start">Shade Name</th>
                <th class="text-start">Khamari</th>
                <th class="text-start">District</th>
                <th class="text-start">Upazila</th>
                <th class="text-start">Capacity</th>
                <th class="text-start">Condition</th>
                <th class="text-start">Status</th>
                <th class="flex justify-end">Action</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(shade, index) in shades" :key="shade.id"
                class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                <td>{{ ++index }}</td>
                <td>{{ shade.shade_name }}</td>
                <td>{{ shade.khamari?.party_name }}</td>
                <td>{{ shade.district?.name }}</td>
                <td>{{ shade.upazila?.name }}</td>
                <td>{{ shade.shade_capacity || '-' }}</td>
                <td>{{ shade.shade_condition || '-' }}</td>
                <td>{{ shade.status ? 'Active' : 'Inactive' }}</td>
                <td class="flex justify-end gap-2">
                  <a  :href="`/shades/${shade.id}`" class="ti-btn ti-btn-sm ti-btn-info"
                    target="_blank">
                    <i class="ri-eye-line"></i>
                  </a>
                  <button  v-if="can('shade-edit')"  @click="openEditModal(shade)" class="ti-btn ti-btn-sm ti-btn-warning">
                    <i class="ri-edit-line"></i>
                  </button>
                  <!--<Alert @confirm="deleteData(shade.id)" title="Delete" text="Are you sure?"
                    confirm-button-text="Delete">
                    <button class="ti-btn ti-btn-sm ti-btn-danger">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </Alert>-->
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Create/Edit Modal -->
    <MyModal size="lg" v-model="showCreateModal" :title="editing ? 'Edit Shade' : 'Add Shade'"
      :submit="editing ? submitEditForm : submitCreateForm" :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="grid grid-cols-1 gap-4">
        <div>
          <label class="form-label required">Khamari</label>
          <Multiselect required v-model="selectedKhamari" :options="khamaris" label="party_name" track-by="id" />
        </div>
        <div>
          <label class="form-label required">Shade Name</label>
          <input required v-model="form.shade_name" type="text" class="form-control" />
        </div>
        <div>
          <label class="form-label">Shade Address</label>
          <input v-model="form.shade_address" type="text" class="form-control" />
        </div>
        <div>
          <label class="form-label">District</label>
          <Multiselect v-model="selectedDistrict" :options="districts" label="name" track-by="id" />
        </div>
        <div>
          <label class="form-label">Upazila</label>
          <Multiselect v-model="selectedUpazila" :options="filteredUpazilas" label="name" track-by="id" />
        </div>
        <!--<div>
          <label class="form-label">Width</label>
          <input v-model="form.shade_width" type="number" class="form-control" />
        </div>
        <div>
          <label class="form-label">Length</label>
          <input v-model="form.shade_length" type="number" class="form-control" />
        </div>
        <div>
          <label class="form-label">Height</label>
          <input v-model="form.shade_height" type="number" class="form-control" />
        </div>-->
        <div>
          <label class="form-label">Capacity</label>
          <input v-model="form.shade_capacity" type="number" class="form-control" />
        </div>
        <div>
          <label class="form-label">Condition</label>
          <input v-model="form.shade_condition" type="text" class="form-control" />
        </div>
        <div>
          <label class="form-label">Status</label>
          <select v-model="form.status" class="form-control">
            <option value="1">Active</option>
            <option value="0">Inactive</option>
          </select>
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, watch, computed } from 'vue';
import { router, usePage } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)


const props = defineProps({
  shades: Array,
  khamaris: Array,
  districts: Array,
  upazilas: Array,
});

const showFilter = ref(false);
const showCreateModal = ref(false);
const isSubmit = ref(false);
const editing = ref(false);

// Separate refs for Multiselects in filter
const filterKhamari = ref(null);
const filterDistrict = ref(null);
const filterUpazila = ref(null);

// Separate refs for Multiselects in form
const selectedKhamari = ref(null);
const selectedDistrict = ref(null);
const selectedUpazila = ref(null);

const filter = reactive({
  khamari_id: null,
  shade_district_id: null,
  shade_upazila_id: null,
  shade_name: '',
});

const form = reactive({
  id: null,
  khamari_id: null,
  shade_name: '',
  shade_address: '',
  shade_district_id: null,
  shade_upazila_id: null,
  shade_width: '',
  shade_length: '',
  shade_height: '',
  shade_capacity: '',
  shade_condition: '',
  status: 1,
});


// Computed property to filter upazilas based on selected district
const filteredUpazilas = computed(() => {
  const districtId = filterDistrict.value?.id || selectedDistrict.value?.id;
  if (!districtId) return props.upazilas; // Return all upazilas if no district is selected
  return props.upazilas.filter(upazila => upazila.district_id === districtId);
});

// Watchers for filter Multiselects
watch(filterKhamari, (val) => {
  filter.khamari_id = val?.id || null;
});
watch(filterDistrict, (val) => {
  filter.shade_district_id = val?.id || null;
  filterUpazila.value = null; // Reset upazila when district changes
  filter.shade_upazila_id = null;
});
watch(filterUpazila, (val) => {
  filter.shade_upazila_id = val?.id || null;
});

// Watchers for form Multiselects
watch(selectedKhamari, (val) => {
  form.khamari_id = val?.id || null;
});
watch(selectedDistrict, (val) => {
  form.shade_district_id = val?.id || null;
  selectedUpazila.value = null; // Reset upazila when district changes
  form.shade_upazila_id = null;
});
watch(selectedUpazila, (val) => {
  form.shade_upazila_id = val?.id || null;
});

function applyFilter() {
  router.get(route('shades.index'), filter, { preserveState: true, replace: true });
}

function resetFilter() {
  filterKhamari.value = null;
  filterDistrict.value = null;
  filterUpazila.value = null;
  Object.assign(filter, { khamari_id: null, shade_district_id: null, shade_upazila_id: null, shade_name: '' });
  applyFilter();
}

function findLabel(list, id) {
  const item = list.find(i => i.id === id);
  return item ? item.label || item.name : '-';
}

function openCreateModal() {
  editing.value = false;
  showCreateModal.value = true;
  selectedKhamari.value = null;
  selectedDistrict.value = null;
  selectedUpazila.value = null;
  Object.assign(form, {
    id: null,
    khamari_id: null,
    shade_name: '',
    shade_address: '',
    shade_district_id: null,
    shade_upazila_id: null,
    shade_width: '',
    shade_length: '',
    shade_height: '',
    shade_capacity: '',
    shade_condition: '',
    status: 1,
  });
}

function openEditModal(shade) {
  editing.value = true;
  Object.assign(form, shade);
  selectedKhamari.value = props.khamaris.find(k => k.id === shade.khamari_id) || null;
  selectedDistrict.value = props.districts.find(d => d.id === shade.shade_district_id) || null;
  selectedUpazila.value = props.upazilas.find(u => u.id === shade.shade_upazila_id) || null;
  showCreateModal.value = true;
}

function submitCreateForm() {
  isSubmit.value = true;
  router.post(route('shades.store'), form, {
    onFinish: () => {
      isSubmit.value = false;
      showCreateModal.value = false;
    },
  });
}

function submitEditForm() {
  isSubmit.value = true;
  router.put(route('shades.update', form.id), form, {
    onFinish: () => {
      isSubmit.value = false;
      showCreateModal.value = false;
    },
  });
}

function deleteData(id) {
  router.delete(route('shades.destroy', id));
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