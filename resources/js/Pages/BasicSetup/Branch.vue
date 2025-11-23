<script setup>
import { ref, reactive, watch } from 'vue';
import { router } from '@inertiajs/vue3';
import { Head } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue'
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import { format } from 'date-fns';
import PrintLayout from '../Print/PrintLayout.vue';


const props = defineProps({
  branches: Array,
  users: Array,
  flash: Object,
});

// UI state
const showCreateModal = ref(false);
const showEditModal = ref(false);
const errors = reactive({});
const isSubmit = ref(false);
const selectedManager = ref([])

// Form for create
const createForm = reactive({
  company_id: 1, // only one record in company_setups
  branch_name: '',
  branch_address: '',
  company_mobile: '',
  company_email: '',
  branch_manager: '',
  branch_manager_id: '',
  branch_reg_no: '',
  branch_start_date: '',
  branch_last_reg_date: '',
  branch_next_reg_renewal_date: '',
  status: true,
});

// Form for edit
const editForm = reactive({
  id: null,
  company_id: 1,
  branch_name: '',
  branch_address: '',
  company_mobile: '',
  company_email: '',
  branch_manager: '',
  branch_manager_id: '',
  branch_reg_no: '',
  branch_start_date: '',
  branch_last_reg_date: '',
  branch_next_reg_renewal_date: '',
  status: true,
});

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
  for (const key in createForm) {
    if (key === 'company_id') continue;
    createForm[key] = typeof createForm[key] === 'boolean' ? true : '';
  }
  selectedManager.value = null
}

// Edit Modal logic
function openEditModal(branch) {
  clearErrors();
  editForm.id = branch.id;
  editForm.company_id = 1;
  editForm.branch_name = branch.branch_name;
  editForm.branch_address = branch.branch_address;
  editForm.company_mobile = branch.company_mobile;
  editForm.company_email = branch.company_email;
  editForm.branch_manager = branch.branch_manager;
  editForm.branch_manager_id = branch.branch_manager_id;
  editForm.branch_reg_no = branch.branch_reg_no;
  editForm.branch_start_date = branch.branch_start_date;
  editForm.branch_last_reg_date = branch.branch_last_reg_date;
  editForm.branch_next_reg_renewal_date = branch.branch_next_reg_renewal_date;
  editForm.status = branch.status;
  selectedManager.value = props.users.filter((i) => i.id == branch.branch_manager_id)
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
function storeBranch() {
  isSubmit.value = true

  clearErrors();
  router.post('/company-branches', { ...createForm }, {
    onSuccess: () => {
      closeCreateModal();
    },
    onError: (errs) => {
      Object.assign(errors, errs);
    },
    onFinish: () => {
      isSubmit.value = false
    }
  });
}

// Update
function updateBranch() {
  isSubmit.value = true
  clearErrors();
  router.put(`/company-branches/${editForm.id}`, { ...editForm }, {
    onSuccess: () => {
      closeEditModal();
    },
    onError: (errs) => {
      Object.assign(errors, errs);
    },
    onFinish: () => {
      isSubmit.value = false
    }
  });
}

// Delete
function deleteBranch(id) {
  //if (confirm('Are you sure you want to delete this branch?')) {
  router.delete(`/company-branches/${id}`);
  //}
}
</script>

<template>
  <Head title="Branch" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          Branch Setup</h3>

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
        <div class="box-title">
          Branch List
          <button @click.prevent="openCreateModal" type="button"
            class="hs-dropdown-toggle ti-btn ti-btn-primary-full !py-1 !px-2 !text-[0.75rem]">
            <i class="ri-add-line font-semibold align-middle"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Mobile</th>
                <th>Manager</th>
                <th>Status</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="branch in branches" :key="branch.id" class="border-b hover:bg-gray-50">
                <td>{{ branch.id }}</td>
                <td>{{ branch.branch_name }}</td>
                <td>{{ branch.company_email || '-' }}</td>
                <td>{{ branch.company_mobile || '-' }}</td>
                <td>{{ branch.branch_manager || '-' }}</td>
                <td>
                  <span :class="[
                    'badge',
                    branch.status ? 'bg-outline-success' : 'bg-outline-secondary'
                  ]">
                    {{ branch.status ? 'Active' : 'Inactive' }}
                  </span>
                </td>
                <td>
                  <button @click="openEditModal(branch)" class="text-blue-600 mr-2">
                    <i class="ri-edit-line"></i>
                  </button>
                  <!--<button @click="deleteBranch(branch.id)" class="text-red-600">
                    <i class="ri-delete-bin-line"></i>
                  </button>-->
                  <!-- Delete Button with Alert -->
                  <Alert @confirm="deleteBranch(branch.id)" title="Delete Branch"
                    text="Are you sure you want to delete this branch?" confirm-button-text="Delete"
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
              <tr v-if="branches.length === 0">
                <td colspan="7" class="text-center py-4">No branches found.</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Create Modal -->
    <MyModal :loading="isSubmit" v-model="showCreateModal" title="Create Branch" :submit="storeBranch" :submitBtn="true"
      :closeBtn="true" size="lg">
      <div class="grid grid-cols-12 gap-3">
        <div class="md:col-span-8 col-span-12">
          <label class="form-label">Branch Name</label>
          <input v-model="createForm.branch_name" type="text" class="form-control" />
          <p v-if="errors.branch_name" class="text-red-600 text-sm mt-1">{{ errors.branch_name[0] }}</p>
        </div>

        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Email</label>
          <input v-model="createForm.company_email" type="email" class="form-control" />
        </div>
        <div class="col-span-12">
          <label class="form-label">Branch Address</label>
          <textarea v-model="createForm.branch_address" class="form-control"></textarea>
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Mobile</label>
          <input v-model="createForm.company_mobile" type="text" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Branch Manager</label>
          <Multiselect required v-model="selectedManager" :options="props.users" label="name" track-by="id"
            placeholder="Select Manager" />
          <span v-if="errors.branch_manager_id" class="text-red-500 text-sm">{{ errors.branch_manager_id }}</span>
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Reg. No</label>
          <input v-model="createForm.branch_reg_no" type="text" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Start Date</label>
          <input v-model="createForm.branch_start_date" type="date" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Last Reg. Date</label>
          <input v-model="createForm.branch_last_reg_date" type="date" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Next Renewal</label>
          <input v-model="createForm.branch_next_reg_renewal_date" type="date" class="form-control" />
        </div>
      </div>


    </MyModal>

    <!-- Edit Modal -->
    <MyModal :loading="isSubmit" v-model="showEditModal" title="Edit Branch" :submit="updateBranch" :submitBtn="true"
      :closeBtn="true" size="lg">

      <div class="grid grid-cols-12 gap-3">
        <div class="md:col-span-8 col-span-12">
          <label class="form-label">Branch Name</label>
          <input v-model="editForm.branch_name" type="text" class="form-control" />
          <p v-if="errors.branch_name" class="text-red-600 text-sm mt-1">{{ errors.branch_name[0] }}</p>
        </div>

        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Email</label>
          <input v-model="editForm.company_email" type="email" class="form-control" />
        </div>
        <div class=" col-span-12">
          <label class="form-label">Branch Address</label>
          <textarea v-model="editForm.branch_address" class="form-control"></textarea>
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Mobile</label>
          <input v-model="editForm.company_mobile" type="text" class="form-control" />
        </div>
        <!--<div class="md:col-span-4 col-span-12">
          <label class="form-label">Branch Manager</label>
          <input v-model="editForm.branch_manager" type="text" class="form-control" />
        </div>-->
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Branch Manager</label>
          <Multiselect required v-model="selectedManager" :options="props.users" label="name" track-by="id"
            placeholder="Select Manager" />
          <!--<input v-model="editForm.branch_manager_id" type="text" class="form-control" />-->
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Reg. No</label>
          <input v-model="editForm.branch_reg_no" type="text" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Start Date</label>
          <input v-model="editForm.branch_start_date" type="date" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Last Reg. Date</label>
          <input v-model="editForm.branch_last_reg_date" type="date" class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12">
          <label class="form-label">Next Renewal</label>
          <input v-model="editForm.branch_next_reg_renewal_date" type="date" class="form-control" />
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>
