<script setup>
import { ref, reactive } from 'vue';
import { usePage, router } from '@inertiajs/vue3';
import { Head } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import MyAccordion from '@/Components/MyAccordion.vue';
import PrintLayout from '../Print/PrintLayout.vue';


const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)


const props = defineProps({
  currency: Array,
  flash: Object,
});

const showOffCanvas = ref(false);
const showCreateModal = ref(false);
const showEditModal = ref(false);
const errors = reactive({});
const showFilter = ref(false);
const isSubmit = ref(false);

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

function createLanguage() {
  clearErrors();
  router.post('/currency', { ...createForm }, {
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

function updateLanguage() {
  clearErrors();
  router.put(`/currency/${editForm.id}`, {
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

function deleteLanguage(id) {
  router.delete(`/currency/${id}`);
}

// Reference to PrintLayout's printPage method
const printLayoutRef = ref(null);

function openPrintWindow() {
  if (printLayoutRef.value && printLayoutRef.value.printPage) {
    printLayoutRef.value.printPage();
  } else {
    window.print();
  }
}

const printOp = () => {
    window.print();
}
</script>

<template>
  <Head title="Currency" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('currency')  }}
        </h3>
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

    <!-- ADD MODAL -->
    <MyModal v-model="showCreateModal" title="Add New Currency" :submit="createLanguage" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit" size="sm" class="no-print">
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

    <!-- EDIT MODAL -->
    <MyModal v-model="showEditModal" title="Edit Currency" :submit="updateLanguage" :submitBtn="true" :closeBtn="true"
      :loading="isSubmit" size="sm" class="no-print">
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

    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('currencyList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('currency-add')"  @click.prevent="openCreateModal" type="button"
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
      <PrintLayout ref="printLayoutRef">
        <div class="box-body">
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="text-start">ID</th>
                  <th class="text-start">Name</th>
                  <th class="text-start text-right-print-only">Value</th>
                  <th class="no-print text-right">Status</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="tz in currency" :key="tz.id" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                  <td>{{ tz.id }}</td>
                  <td>{{ tz.name }}</td>
                  <td class="text-right-print-only">{{ tz.value }}</td>
                  <td class="no-print text-right ">
                    <span :class="[
                      'badge cursor-pointer',
                      tz.status ? 'bg-outline-success' : 'bg-outline-secondary'
                    ]">
                      {{ tz.status ? 'Active' : 'Inactive' }}
                    </span>
                  </td>
                </tr>
                <tr v-if="currency.length === 0">
                  <td colspan="5" class="text-center py-4">No currency found.</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </PrintLayout>
      <div class="box-footer hidden border-t-0 no-print"></div>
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
}

</style>
