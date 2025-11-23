<template>
  <Head title="Bank" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('bank') }}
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
            href="/ac-heads">
            {{ $t('accountHead') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/transaction">
            {{ $t('transaction') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/bank-accounts">
            {{ $t('bankAccount') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/bank-books">{{ $t('bankBook') }}
          </a>
        </li>
      </ol>
    </div>

    <div class="box">
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('bankList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('bank-add')"  @click.prevent="openCreateBankModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i> Add Bank
          </button>
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i> Filter
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- Filter block -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Bank Name</label>
                <input v-model="filter.bank_name" type="text" class="form-control" />
              </div>
              <div>
                <label class="form-label">Division</label>
                <Multiselect v-model="selectedDivisionFilter" :options="divisions" label="name" track-by="id"
                  placeholder="Select Division" />
              </div>
              <div>
                <label class="form-label">Status</label>
                <select v-model="filter.status" class="form-control">
                  <option value="">All Status</option>
                  <option value="1">Active</option>
                  <option value="0">Inactive</option>
                </select>
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">

              <button @click="resetFilter" class="ti-btn ti-btn-warning-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>

            </div>
          </div>
        </transition>

        <!-- Banks Table with Accordion -->
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th scope="col" class="text-start"></th>
                <th scope="col" class="text-start">Bank Name</th>
                <th scope="col" class="text-start">Head Office</th>
                <th scope="col" class="text-start">Swift Code</th>
                <th scope="col" class="text-start">Status</th>
                <th scope="col" class="text-start">Action</th>
              </tr>
            </thead>
            <tbody>
              <template v-for="bank in banks" :key="bank.id">
                <!-- Bank Row -->
                <tr class="border-b border-defaultborder">
                  <td>
                    <button @click="toggleAccordion(bank.id)" class="ti-btn ti-btn-sm ti-btn-primary">
                      <i :class="expandedBankId == bank.id
                        ? 'ti ti-chevron-up'
                        : 'ti ti-chevron-down'
                        "></i>
                    </button>
                  </td>
                  <th scope="row" class="text-start">{{ bank.bank_name }}</th>
                  <td>{{ bank.bank_head_office_address || '-' }}</td>
                  <td>{{ bank.bank_swift_code || '-' }}</td>
                  <td>
                    <span :class="bank.status === 1 ? 'badge bg-outline-primary' : 'badge bg-outline-danger'
                      ">
                      {{ bank.status === 1 ? 'Active' : 'Inactive' }}
                    </span>
                  </td>
                  <td>
                    <button  v-if="can('bank-edit')" @click="openEditBankModal(bank)" class="ti-btn ti-btn-sm ti-btn-warning mx-1">
                      <i class="ri-edit-line"></i>
                    </button>
                    <Alert  v-if="can('bank-delete')" class="me-1" @confirm="deleteBank(bank.id)" title="Delete Bank"
                      text="Are you sure you want to delete this bank?" confirm-button-text="Delete">
                      <button class="ti-btn ti-btn-sm ti-btn-danger  mx-1">
                        <i class="ri-delete-bin-line"></i>
                      </button>
                    </Alert>
                    <button  v-if="can('bank-add')" @click="openCreateBranchModal(bank)" class="ti-btn ti-btn-sm ti-btn-primary mx-1">
                      <i class="ti ti-plus"></i>
                    </button>
                  </td>
                </tr>
                <!-- Branch Accordion Row -->
                <tr v-if="expandedBankId === bank.id && bank.branches?.length" class="border-b border-defaultborder">
                  <td colspan="6" class="p-0">
                    <transition name="accordion-slide">
                      <div v-if="expandedBankId === bank.id" class="bg-gray-50 dark:bg-gray-800 p-4">
                        <div class="table-responsive">
                          <table class="table whitespace-nowrap w-full">
                            <thead>
                              <tr class="border-b border-defaultborder">
                                <th scope="col" class="text-start">Branch Name</th>
                                <th scope="col" class="text-start">Swift Code</th>
                                <th scope="col" class="text-start">Status</th>
                                <th scope="col" class="text-start">Action</th>
                              </tr>
                            </thead>
                            <tbody>
                              <tr v-for="branch in bank?.branches" :key="branch.id"
                                class="border-b border-defaultborder">
                                <th scope="row" class="text-start">{{ branch.bank_branch_name }}</th>
                                <td>{{ branch.branch_swift_code }}</td>
                                <td>
                                  <span :class="branch.status === 1
                                    ? 'badge bg-outline-primary'
                                    : 'badge bg-outline-danger'
                                    ">
                                    {{ branch.status === 1 ? 'Active' : 'Inactive' }}
                                  </span>
                                </td>
                                <td>
                                  <button  v-if="can('bank-edit')" @click="openEditBranchModal(branch)"
                                    class="ti-btn ti-btn-sm ti-btn-warning me-1">
                                    <i class="ri-edit-line"></i>
                                  </button>
                                  <Alert  v-if="can('bank-delete')" @confirm="deleteBranch(branch.id)" title="Delete Branch"
                                    text="Are you sure you want to delete this branch?" confirm-button-text="Delete">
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
                    </transition>
                  </td>
                </tr>
              </template>
            </tbody>

          </table>
        </div>
      </div>
    </div>

    <!-- Bank Create/Edit Modal -->
    <MyModal size="md" v-model="showBankModal" :title="editingBank ? 'Edit Bank' : 'Add Bank'" :submit="submitBankForm"
      :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="grid grid-cols-12 gap-4">
        <div class="md:col-span-4 col-span-12  mb-3">
          <label class="form-label">Bank Name</label>
          <input v-model="bankForm.bank_name" type="text" class="form-control" required />
        </div>
        <div class="md:col-span-8 col-span-12 mb-3">
          <label class="form-label">Head Office Address</label>
          <input v-model="bankForm.bank_head_office_address" type="text" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label">Division</label>
          <Multiselect v-model="selectedBankDivision" :options="divisions" label="name" track-by="id"
            placeholder="Select Division" />
        </div>
        <div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label">District</label>
          <Multiselect v-model="selectedBankDistrict" :options="filteredDistricts" label="name" track-by="id"
            placeholder="Select District" />
        </div>
        <div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label">Upazila</label>
          <Multiselect v-model="selectedBankUpazila" :options="filteredUpazilas" label="name" track-by="id"
            placeholder="Select Upazila" />
        </div>
        <div class="md:col-span-6 col-span-12 mb-3">
          <label class="form-label">Web Address</label>
          <input v-model="bankForm.bank_web_address" type="url" class="form-control" />
        </div>
        <div class="md:col-span-6 col-span-12 mb-3">
          <label class="form-label">Swift Code</label>
          <input v-model="bankForm.bank_swift_code" type="text" class="form-control" />
        </div>
        <!--<div class="mb-3">
          <label class="form-label">Status</label>
          <select v-model="bankForm.status" class="form-control">
            <option value="1">Active</option>
            <option value="0">Inactive</option>
          </select>
        </div>-->
      </div>
    </MyModal>

    <!-- Branch Create/Edit Modal -->
    <MyModal size="md" v-model="showBranchModal" :title="editingBranch ? 'Edit Branch' : 'Add Branch'"
      :submit="submitBranchForm" :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="grid grid-cols-12 gap-4">
        <div class="md:col-span-12 col-span-12 mb-3">
          <label class="form-label">Branch Name</label>
          <input v-model="branchForm.bank_branch_name" type="text" class="form-control" required />
        </div>
        <div class="md:col-span-12 col-span-12 mb-3">
          <label class="form-label">Branch Address</label>
          <input v-model="branchForm.branch_address" type="text" class="form-control" required />
        </div>
        <div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label">Division</label>
          <Multiselect v-model="selectedBranchDivision" :options="divisions" label="name" track-by="id"
            placeholder="Select Division" />
        </div>
        <div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label">District</label>
          <Multiselect v-model="selectedBranchDistrict" :options="filteredDistricts" label="name" track-by="id"
            placeholder="Select District" />
        </div>
        <div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label">Upazila</label>
          <Multiselect v-model="selectedBranchUpazila" :options="filteredUpazilas" label="name" track-by="id"
            placeholder="Select Upazila" />
        </div>
        <div class="md:col-span-12 col-span-12 mb-3">
          <label class="form-label">Swift Code</label>
          <input v-model="branchForm.branch_swift_code" type="text" class="form-control" required />
        </div>
        <!--<div class="mb-3">
          <label class="form-label">Status</label>
          <select v-model="branchForm.status" class="form-control">
            <option value="1">Active</option>
            <option value="0">Inactive</option>
          </select>
        </div>-->
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, computed, watch } from 'vue';
import { useForm, usePage, Link, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  divisions: Array,
  districts: Array,
  upazilas: Array,
  banks: Array
});

const showFilter = ref(false);
const isSubmit = ref(false);
const showBankModal = ref(false);
const showBranchModal = ref(false);
const editingBank = ref(false);
const editingBranch = ref(false);
const expandedBankId = ref(null);

// Bank form and Multiselect refs
const bankForm = reactive({
  id: null,
  bank_name: '',
  bank_head_office_address: '',
  bank_web_address: '',
  bank_swift_code: '',
  division_id: null,
  district_id: null,
  upazila_id: null,
  status: 1
});
const selectedBankDivision = ref(null);
const selectedBankDistrict = ref(null);
const selectedBankUpazila = ref(null);

// Branch form and Multiselect refs
const branchForm = reactive({
  bank_id: null,
  bank_branch_name: '',
  branch_address: '',
  branch_swift_code: '',
  division_id: null,
  district_id: null,
  upazila_id: null,
  status: 1
});
const selectedBranchDivision = ref(null);
const selectedBranchDistrict = ref(null);
const selectedBranchUpazila = ref(null);

// Filter
const filter = reactive({
  bank_name: '',
  division_id: null,
  status: ''
});
const selectedDivisionFilter = ref(null);

// Watch Multiselect values to sync IDs
watch(selectedBankDivision, (val) => {
  bankForm.division_id = val?.id || null;
});
watch(selectedBankDistrict, (val) => {
  bankForm.district_id = val?.id || null;
});
watch(selectedBankUpazila, (val) => {
  bankForm.upazila_id = val?.id || null;
});
watch(selectedBranchDivision, (val) => {
  branchForm.division_id = val?.id || null;
});
watch(selectedBranchDistrict, (val) => {
  branchForm.district_id = val?.id || null;
});
watch(selectedBranchUpazila, (val) => {
  branchForm.upazila_id = val?.id || null;
});
watch(selectedDivisionFilter, (val) => {
  filter.division_id = val?.id || null;
});

// Computed properties for filtered districts and upazilas
const filteredDistricts = computed(() => {
  const divisionId = selectedBankDivision.value?.id || selectedBranchDivision.value?.id;
  return divisionId
    ? props.districts.filter(district => district.division_id === divisionId)
    : props.districts;
});

const filteredUpazilas = computed(() => {
  const districtId = selectedBankDistrict.value?.id || selectedBranchDistrict.value?.id;
  return districtId
    ? props.upazilas.filter(upazila => upazila.district_id === districtId)
    : props.upazilas;
});

// Watch for changes in division_id to reset dependent fields
watch(selectedBankDivision, () => {
  selectedBankDistrict.value = null;
  selectedBankUpazila.value = null;
});
watch(selectedBankDistrict, () => {
  selectedBankUpazila.value = null;
});
watch(selectedBranchDivision, () => {
  selectedBranchDistrict.value = null;
  selectedBranchUpazila.value = null;
});
watch(selectedBranchDistrict, () => {
  selectedBranchUpazila.value = null;
});

const toggleAccordion = (bankId) => {
  expandedBankId.value = expandedBankId.value === bankId ? null : bankId;
};

const openCreateBankModal = () => {
  editingBank.value = false;
  Object.assign(bankForm, {
    id: null,
    bank_name: '',
    bank_head_office_address: '',
    bank_web_address: '',
    bank_swift_code: '',
    division_id: null,
    district_id: null,
    upazila_id: null,
    status: 1
  });
  selectedBankDivision.value = null;
  selectedBankDistrict.value = null;
  selectedBankUpazila.value = null;
  showBankModal.value = true;
};

const openEditBankModal = (bank) => {
  editingBank.value = true;
  Object.assign(bankForm, {
    id: bank.id,
    bank_name: bank.bank_name,
    bank_head_office_address: bank.bank_head_office_address,
    bank_web_address: bank.bank_web_address,
    bank_swift_code: bank.bank_swift_code,
    division_id: bank.division_id ? parseInt(bank.division_id) : null,
    district_id: bank.district_id ? parseInt(bank.district_id) : null,
    upazila_id: bank.upazila_id ? parseInt(bank.upazila_id) : null,
    status: bank.status
  });
  selectedBankDivision.value = bank.division_id ? props.divisions.find(d => d.id === parseInt(bank.division_id)) : null;
  selectedBankDistrict.value = bank.district_id ? props.districts.find(d => d.id === parseInt(bank.district_id)) : null;
  selectedBankUpazila.value = bank.upazila_id ? props.upazilas.find(u => u.id === parseInt(bank.upazila_id)) : null;
  showBankModal.value = true;
};

const submitBankForm = () => {
  isSubmit.value = true;
  const routeName = editingBank.value ? 'banks.update' : 'banks.store';
  router.post(route(routeName, bankForm.id), bankForm, {
    onSuccess: () => {
      showBankModal.value = false;
      isSubmit.value = false;
    },
    onError: () => {
      isSubmit.value = false;
    }
  });
};

const deleteBank = (id) => {
  router.delete(route('banks.destroy', id));
};

const openCreateBranchModal = (bank) => {
  editingBranch.value = false;
  Object.assign(branchForm, {
    bank_id: bank.id,
    bank_branch_name: '',
    branch_address: '',
    branch_swift_code: '',
    division_id: null,
    district_id: null,
    upazila_id: null,
    status: 1
  });
  selectedBranchDivision.value = null;
  selectedBranchDistrict.value = null;
  selectedBranchUpazila.value = null;
  showBranchModal.value = true;
};

const openEditBranchModal = (branch) => {
  editingBranch.value = true;
  Object.assign(branchForm, {
    id: branch.id,
    bank_id: branch.bank_id,
    bank_branch_name: branch.bank_branch_name,
    branch_address: branch.branch_address,
    branch_swift_code: branch.branch_swift_code,
    division_id: branch.division_id ? parseInt(branch.division_id) : null,
    district_id: branch.district_id ? parseInt(branch.district_id) : null,
    upazila_id: branch.upazila_id ? parseInt(branch.upazila_id) : null,
    status: branch.status
  });
  selectedBranchDivision.value = branch.division_id ? props.divisions.find(d => d.id === parseInt(branch.division_id)) : null;
  selectedBranchDistrict.value = branch.district_id ? props.districts.find(d => d.id === parseInt(branch.district_id)) : null;
  selectedBranchUpazila.value = branch.upazila_id ? props.upazilas.find(u => u.id === parseInt(branch.upazila_id)) : null;
  showBranchModal.value = true;
};


const submitBranchForm = () => {
  isSubmit.value = true;


  const routeName = editingBranch.value ? 'branches.update' : 'branches.store';

  router.post(route(routeName, branchForm.id), branchForm, {
    onSuccess: () => {
      isSubmit.value = false;
      showBranchModal.value = false;
    },
    onError: () => {
      isSubmit.value = false;
    },
  });
};


const deleteBranch = (id) => {
  router.delete(route('branches.destroy', id));
};

const applyFilter = () => {
  router.get(route('banks.index'), filter, { preserveState: true });
};

const resetFilter = () => {
  Object.assign(filter, { bank_name: '', division_id: null, status: '' });
  selectedDivisionFilter.value = null;
  applyFilter();
};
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

.accordion-slide-enter-active,
.accordion-slide-leave-active {
  transition: all 0.3s ease;
}

.accordion-slide-enter-from,
.accordion-slide-leave-to {
  opacity: 0;
  max-height: 0;
  overflow: hidden;
}

.accordion-slide-enter-to,
.accordion-slide-leave-from {
  opacity: 1;
  max-height: 500px;
  /* Adjust based on content */
}
</style>