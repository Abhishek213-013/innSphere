<template>
  <Head title="Manufacturer" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3 class="!text-defaulttextcolor text-[1.125rem] font-semibold">{{ $t('manufacturer') }}</h3>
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
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('manufacturerList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('manufacture-add')"  @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- Filter UI -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Manufacturer Name</label>
                <input v-model="filters.manuf_name" type="text" class="form-control" placeholder="Search by name" />
              </div>
              <div>
                <label class="form-label">Phone</label>
                <input v-model="filters.manuf_phone" type="text" class="form-control" placeholder="Search by phone" />
              </div>
              <div>
                <label class="form-label">Email</label>
                <input v-model="filters.manuf_email" type="email" class="form-control" placeholder="Search by email" />
              </div>
              <div>
                <label class="form-label">Division</label>
                <Multiselect v-model="selectedDivision" :options="divisions" label="name" track-by="id"
                  placeholder="Select Division" />
              </div>
              <div>
                <label class="form-label">District</label>
                <Multiselect v-model="selectedDistrict" :options="districts" label="name" track-by="id"
                  placeholder="Select District" />
              </div>
              <div>
                <label class="form-label">Upazila</label>
                <Multiselect v-model="selectedUpazila" :options="upazilas" label="name" track-by="id"
                  placeholder="Select Upazila" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click="applyFilters" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button @click="resetFilters" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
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
                <th scope="col" class="text-start">Name</th>
                <th scope="col" class="text-start">Address</th>
                <th scope="col" class="text-start">Division</th>
                <th scope="col" class="text-start">District</th>
                <th scope="col" class="text-start">Upazila</th>
                <th scope="col" class="text-start">Phone</th>
                <th scope="col" class="text-start">Email</th>
                <th scope="col" class="text-start">Status</th>
                <th scope="col" class="flex justify-end">Action</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="item in manufacturers" :key="item.id" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                <td>{{ item.manuf_name }}</td>
                <td>{{ item.manuf_address || '-' }}</td>
                <td>{{ item.division?.name || '-' }}</td>
                <td>{{ item.district?.name || '-' }}</td>
                <td>{{ item.upazila?.name || '-' }}</td>
                <td>{{ item.manuf_phone || '-' }}</td>
                <td>{{ item.manuf_email || '-' }}</td>
                <td>
                  <span :class="item.status === 1 ? 'badge bg-outline-success' : 'badge bg-outline-secondary'">
                    {{ item.status === 1 ? 'Active' : 'Deleted' }}
                  </span>
                </td>
                <td class="flex justify-end gap-2">
                  <button v-if="can('manufacture-edit')" @click="openEditModal(item)" class="ti-btn ti-btn-sm ti-btn-warning">
                    <i class="ri-edit-line"></i>
                  </button>
                  <Alert v-if="can('manufacture-delete')" @confirm="deleteData(item.id)" title="Delete Manufacturer"
                    text="Are you sure you want to delete this manufacturer?" confirm-button-text="Delete">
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
    <MyModal v-model="showCreateModal" :title="modalTitle" :submit="submitForm" :submitBtn="true" :closeBtn="true"
      :loading="isSubmit">
      <div class="mb-3">
        <label class="form-label">Manufacturer Name</label>
        <input v-model="form.manuf_name" type="text" class="form-control" placeholder="Enter manufacturer name" />
      </div>
      <div class="mb-3">
        <label class="form-label">Address</label>
        <input v-model="form.manuf_address" type="text" class="form-control" placeholder="Enter address" />
      </div>
      <div class="mb-3">
        <label class="form-label">Division</label>
        <Multiselect v-model="form.division_id" :options="divisions" label="name" track-by="id"
          placeholder="Select Division" />
      </div>
      <div class="mb-3">
        <label class="form-label">District</label>
        <Multiselect v-model="form.district_id" :options="districts" label="name" track-by="id"
          placeholder="Select District" />
      </div>
      <div class="mb-3">
        <label class="form-label">Upazila</label>
        <Multiselect v-model="form.upazila_id" :options="upazilas" label="name" track-by="id"
          placeholder="Select Upazila" />
      </div>
      <div class="mb-3">
        <label class="form-label">Origin</label>
        <input v-model="form.manuf_origin" type="text" class="form-control" placeholder="Enter origin" />
      </div>
      <div class="mb-3">
        <label class="form-label">Phone</label>
        <input v-model="form.manuf_phone" type="text" class="form-control" placeholder="Enter phone number" />
      </div>
      <div class="mb-3">
        <label class="form-label">Email</label>
        <input v-model="form.manuf_email" type="email" class="form-control" placeholder="Enter email" />
      </div>
      <div class="mb-3">
        <label class="form-label">Web Address</label>
        <input v-model="form.manuf_web_address" type="text" class="form-control" placeholder="Enter web address" />
      </div>
      <div class="mb-3">
        <label class="form-label">Note</label>
        <textarea v-model="form.manuf_note" class="form-control" placeholder="Enter note"></textarea>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { ref, watch } from 'vue';
import { router, usePage } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import { Head } from '@inertiajs/vue3';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  manufacturers: Array,
  divisions: Array,
  districts: Array,
  upazilas: Array,
  filters: {
    type: Object,
    default: () => ({
      manuf_name: '',
      manuf_phone: '',
      manuf_email: '',
      division_id: null,
      district_id: null,
      upazila_id: null,
    }),
  },
});

const showCreateModal = ref(false);
const isSubmit = ref(false);
const modalTitle = ref('Add Manufacturer');
const form = ref({
  id: null,
  manuf_name: '',
  manuf_address: '',
  division_id: null,
  district_id: null,
  upazila_id: null,
  manuf_origin: '',
  manuf_phone: '',
  manuf_email: '',
  manuf_web_address: '',
  manuf_note: '',
});

const showFilter = ref(false);
const selectedDivision = ref(props.filters.division_id ? props.divisions.find(d => d.id === +props.filters.division_id) : null);
const selectedDistrict = ref(props.filters.district_id ? props.districts.find(d => d.id === +props.filters.district_id) : null);
const selectedUpazila = ref(props.filters.upazila_id ? props.upazilas.find(u => u.id === +props.filters.upazila_id) : null);
const filters = ref({
  manuf_name: props.filters.manuf_name || '',
  manuf_phone: props.filters.manuf_phone || '',
  manuf_email: props.filters.manuf_email || '',
});

const openCreateModal = () => {
  modalTitle.value = 'Add Manufacturer';
  form.value = {
    id: null,
    manuf_name: '',
    manuf_address: '',
    division_id: null,
    district_id: null,
    upazila_id: null,
    manuf_origin: '',
    manuf_phone: '',
    manuf_email: '',
    manuf_web_address: '',
    manuf_note: '',
  };
  showCreateModal.value = true;
};

const openEditModal = (manufacturer) => {
  modalTitle.value = 'Edit Manufacturer';
  form.value = {
    id: manufacturer.id,
    manuf_name: manufacturer.manuf_name,
    manuf_address: manufacturer.manuf_address || '',
    division_id: manufacturer.division_id ? props.divisions.find(d => d.id === manufacturer.division_id) : null,
    district_id: manufacturer.district_id ? props.districts.find(d => d.id === manufacturer.district_id) : null,
    upazila_id: manufacturer.upazila_id ? props.upazilas.find(u => u.id === manufacturer.upazila_id) : null,
    manuf_origin: manufacturer.manuf_origin || '',
    manuf_phone: manufacturer.manuf_phone || '',
    manuf_email: manufacturer.manuf_email || '',
    manuf_web_address: manufacturer.manuf_web_address || '',
    manuf_note: manufacturer.manuf_note || '',
  };
  showCreateModal.value = true;
};

const submitForm = () => {
  isSubmit.value = true;
  const formData = {
    manuf_name: form.value.manuf_name,
    manuf_address: form.value.manuf_address,
    division_id: form.value.division_id?.id || null,
    district_id: form.value.district_id?.id || null,
    upazila_id: form.value.upazila_id?.id || null,
    manuf_origin: form.value.manuf_origin,
    manuf_phone: form.value.manuf_phone,
    manuf_email: form.value.manuf_email,
    manuf_web_address: form.value.manuf_web_address,
    manuf_note: form.value.manuf_note,
  };

  if (form.value.id) {
    router.put(route('manufacturers.update', form.value.id), formData, {
      onSuccess: () => {
        showCreateModal.value = false;
        isSubmit.value = false;
      },
      onError: () => {
        isSubmit.value = false;
      },
    });
  } else {
    router.post(route('manufacturers.store'), formData, {
      onSuccess: () => {
        showCreateModal.value = false;
        isSubmit.value = false;
      },
      onError: () => {
        isSubmit.value = false;
      },
    });
  }
};

const deleteData = (id) => {
  router.delete(route('manufacturers.destroy', id));
};

const applyFilters = () => {
  router.get(route('manufacturers.index'), {
    name: filters.value.manuf_name || null,
    manuf_phone: filters.value.manuf_phone || null,
    manuf_email: filters.value.manuf_email || null,
    division_id: selectedDivision.value?.id || null,
    district_id: selectedDistrict.value?.id || null,
    upazila_id: selectedUpazila.value?.id || null,
  }, {
    preserveState: true,
    replace: true,
  });
};

const resetFilters = () => {
  filters.value.manuf_name = '';
  filters.value.manuf_phone = '';
  filters.value.manuf_email = '';
  selectedDivision.value = null;
  selectedDistrict.value = null;
  selectedUpazila.value = null;
  applyFilters();
};

// Watch for changes in filters to trigger search
//watch(filters, () => applyFilters(), { deep: true });
//watch([selectedDivision, selectedDistrict, selectedUpazila], () => applyFilters());
</script>

<style scoped>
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
</style>