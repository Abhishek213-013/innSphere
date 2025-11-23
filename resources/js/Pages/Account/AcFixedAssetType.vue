<script setup>
import { Head ,usePage} from '@inertiajs/vue3';
import { ref, reactive } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';


const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  fixedAssetTypes: Array,
  flash: Object,
});

const showCreateModal = ref(false);
const showEditModal = ref(false);
const isSubmitting = ref(false);
const errors = reactive({});

// Form for create
const createForm = reactive({
  fixed_asset_type_title: '',
  status: true,
});

// Form for edit
const editForm = reactive({
  id: null,
  fixed_asset_type_title: '',
  status: true,
});

function clearErrors() {
  Object.keys(errors).forEach((key) => delete errors[key]);
}

function openCreateModal() {
  clearErrors();
  createForm.fixed_asset_type_title = '';
  createForm.status = true;
  showCreateModal.value = true;
}

function closeCreateModal() {
  showCreateModal.value = false;
}

function createLanguage() {
  clearErrors();
  isSubmitting.value = true;
  router.post('/fixed-asset-types', { ...createForm }, {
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

function openEditModal(lang) {
  clearErrors();
  editForm.id = lang.id;
  editForm.fixed_asset_type_title = lang.fixed_asset_type_title;
  editForm.status = lang.status;
  showEditModal.value = true;
}

function closeEditModal() {
  showEditModal.value = false;
}

function updateLanguage() {
  clearErrors();
  isSubmitting.value = true;
  router.put(`/fixed-asset-types/${editForm.id}`, {
    fixed_asset_type_title: editForm.fixed_asset_type_title,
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

function deleteItem(id) {
  router.delete(`/fixed-asset-types/${id}`);
}
</script>

<template>
  <Head title="FixedAssetType" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('fixedAsset') }} 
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
            href="/ac-cash-book">
            {{ $t('cashBook') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/bank-books">
            {{ $t('bankBook') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
                
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/transaction">
            {{ $t('sale') }}
          </a>
        </li>        
      </ol>
    </div>

    <div class="box">
      <div class="box custom-box">

        <div class="box-header justify-between items-center no-print">
          <div class="box-title text-lg font-semibold">{{ $t('fixedAssetTypeList') }}</div>
          <div class="prism-toggle flex gap-2">
            <button  v-if="can('fixed-asset-type-add')"  @click.prevent="openCreateModal" type="button"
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
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th>ID</th>
                  <th>Name</th>
                  <th>Status</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="lang in fixedAssetTypes" :key="lang.id" class="border-b border-defaultborder hover:bg-gray-50">
                  <td>{{ lang.id }}</td>
                  <td>{{ lang.fixed_asset_type_title }}</td>
                  <td>
                    <span :class="['badge', lang.status ? 'bg-outline-success' : 'bg-outline-secondary']">
                      {{ lang.status ? 'Active' : 'Inactive' }}
                    </span>
                  </td>
                  <td class="flex space-x-2">
                    <!-- Edit Button -->
                    <div class="hs-tooltip ti-main-tooltip">
                      <button   v-if="can('fixed-asset-type-edit')"  type="button" class="hs-tooltip-toggle ti-btn ti-btn-primary ti-btn-sm"
                        @click="openEditModal(lang)">
                        <i class="ri-edit-line"></i>
                        <span
                          class="hs-tooltip-content ti-main-tooltip-content py-1 px-2 !bg-black !text-xs !font-medium !text-white shadow-sm">
                          Edit
                        </span>
                      </button>
                    </div>

                    <!-- Delete Button with Alert -->
                    <Alert   v-if="can('fixed-asset-type-delete')"  @confirm="deleteItem(lang.id)" title="Delete Language"
                      text="Are you sure you want to delete this language?" confirm-button-text="Delete"
                      cancel-button-text="Cancel" after-title="Deleted!"
                      after-text="The language has been successfully deleted." after-icon="success">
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
                <tr v-if="fixedAssetTypes?.length === 0">
                  <td colspan="5" class="text-center py-4">No Type found.</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- Create Modal -->
      <MyModal v-model="showCreateModal" title="Create Type" :submit="createLanguage" :submitBtn="true" :closeBtn="true"
        :loading="isSubmitting" size="sm">
        <div class="mb-3">
          <label class="form-label">Name</label>
          <input v-model="createForm.fixed_asset_type_title" type="text" class="form-control" />
          <p v-if="errors.fixed_asset_type_title" class="text-red-600 text-sm mt-1">{{ errors.fixed_asset_type_title }}
          </p>
        </div>
      </MyModal>

      <!-- Edit Modal -->
      <MyModal v-model="showEditModal" title="Edit Type" :submit="updateLanguage" :submitBtn="true" :closeBtn="true"
        :loading="isSubmitting" size="sm">
        <div class="mb-3">
          <label class="form-label">Name</label>
          <input v-model="editForm.fixed_asset_type_title" type="text" class="form-control" />
          <p v-if="errors.fixed_asset_type_title" class="text-red-600 text-sm mt-1">{{ errors.fixed_asset_type_title }}
          </p>
        </div>
      </MyModal>
    </div>
  </CustomLayout>
</template>
