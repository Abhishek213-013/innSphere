<template>
  <Head title="EmployeeBenefits" />  
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          Employee Extra Benefits Setup
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="javascript:void(0);">
            Salary Setup
            <i
              class="ti ti-chevrons-right flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible rtl:rotate-180"></i>
          </a>
        </li>
        <li
          class="text-[0.813rem] text-defaulttextcolor font-semibold hover:text-primary dark:text-[#8c9097] dark:text-white/50"
          aria-current="page">
          Employee Extra Benefits
        </li>
      </ol>
    </div>



    <div class="box custom-box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Employee Extra Benefits List</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="openCreateModal" type="button"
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
                <label class="form-label">Employee</label>
                <select v-model="filterForm.employee_id" class="form-control" @change="applyFilter">
                  <option value="">All Employees</option>
                  <option v-for="employee in employees" :key="employee.id" :value="employee.id">
                    {{ employee.party_name }}
                  </option>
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
          <div v-if="employeeBenefits.length > 0" class="table-responsive">
            <PrintLayout>
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                  <tr class="border-b border-defaultborder">
                    <th class="border border-gray-300 px-2 text-start">Employee</th>
                    <th class="border border-gray-300 px-2 text-end">Transport Allowance</th>
                    <th class="border border-gray-300 px-2 text-end">Dining Allowance</th>
                    <th class="border border-gray-300 px-2 text-end">Attendance Bonus</th>
                    <th class="border border-gray-300 px-2 text-end">Other Pay</th>
                    <!--<th class="border border-gray-300 px-2">Status</th>/-->
                    <th class="border border-gray-300 px-2 text-end no-print">Actions</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="employeeBenefit in employeeBenefits" :key="employeeBenefit.id"
                    class="border-b border-gray-300 hover:bg-gray-50">
                    <td class="border border-gray-300 px-2 ">{{ employeeBenefit.employee.party_name }}</td>
                    <td class="border border-gray-300 px-2 text-end">{{ employeeBenefit.sal_emp_ext_benifit_transport_allowence
                    }}</td>
                    <td class="border border-gray-300 px-2 text-end">{{ employeeBenefit.sal_emp_ext_benifit_dining_allowance }}
                    </td>
                    <td class="border border-gray-300 px-2 text-end">{{ employeeBenefit.sal_emp_ext_benifit_attendence_bonus }}
                    </td>
                    <td class="border border-gray-300 px-2 text-end" >{{ employeeBenefit.sal_emp_ext_benifit_other_pay }}</td>
                    <!--<td class="border border-gray-300 px-2">{{ getStatusText(employeeBenefit.status) }}</td>-->
                    <td class="border border-gray-300 px-2 text-end">
                      <button @click="openEditModal(employeeBenefit)" class="ti-btn ti-btn-sm ti-btn-primary m-1"><i
                          class="ri-edit-line"></i></button>
                      <button @click="deleteEmployeeBenefit(employeeBenefit.id)"
                        class="ti-btn ti-btn-sm ti-btn-danger m-1"><i class="ri-delete-bin-line"></i></button>
                    </td>
                  </tr>
                  <tr class="no-print" v-if="employeeBenefits.length === 0">
                    <td :colspan="7" class="text-center py-4 no-print">No records found.</td>
                  </tr>
                </tbody>
              </table>
            </PrintLayout>
          </div>
        </transition>
      </div>
    </div>

    <MyModal class="no-print" v-model="showCreateModal" :title="modalTitle" :submit="saveEmployeeBenefit"
      :submitBtn="true" :closeBtn="true" :loading="isSubmit" size="md">
      <div class="grid grid-cols-12 gap-3">
        {{ isSubmit }}sdfsf
        <span v-if="isSubmit" class="ti-spinner"></span>
        <div v-if="editingId" class="xl:col-span-6 col-span-12">
          <label class="form-label required">Employee</label>
          <Multiselect required v-model="selectedEmployee" disabled :options="employees" label="party_name"
            track-by="id" placeholder="Select Employee" />
          <p v-if="errors.employee_id" class="text-red-600 text-sm mt-1">{{ errors.employee_id[0] }}</p>
        </div>

        <div v-else class="xl:col-span-6 col-span-12">
          <label class="form-label required">Employee</label>
          <Multiselect required v-model="selectedEmployee" :options="filteredEmployee" label="party_name" track-by="id"
            placeholder="Select Employee" />
          <p v-if="errors.employee_id" class="text-red-600 text-sm mt-1">{{ errors.employee_id[0] }}</p>
        </div>


        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Transport Allowance</label>
          <input v-model.number="form.sal_emp_ext_benifit_transport_allowence" type="number" step="0.01"
            class="form-control" required />
          <p v-if="errors.sal_emp_ext_benifit_transport_allowence" class="text-red-600 text-sm mt-1">{{
            errors.sal_emp_ext_benifit_transport_allowence[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Dining Allowance</label>
          <input v-model.number="form.sal_emp_ext_benifit_dining_allowance" type="number" step="0.01"
            class="form-control" required />
          <p v-if="errors.sal_emp_ext_benifit_dining_allowance" class="text-red-600 text-sm mt-1">{{
            errors.sal_emp_ext_benifit_dining_allowance[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Attendance Bonus</label>
          <input v-model.number="form.sal_emp_ext_benifit_attendence_bonus" type="number" step="0.01"
            class="form-control" required />
          <p v-if="errors.sal_emp_ext_benifit_attendence_bonus" class="text-red-600 text-sm mt-1">{{
            errors.sal_emp_ext_benifit_attendence_bonus[0] }}</p>
        </div>
        <div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Other Pay</label>
          <input v-model.number="form.sal_emp_ext_benifit_other_pay" type="number" step="0.01" class="form-control"
            required />
          <p v-if="errors.sal_emp_ext_benifit_other_pay" class="text-red-600 text-sm mt-1">{{
            errors.sal_emp_ext_benifit_other_pay[0] }}</p>
        </div>
        <!--<div class="xl:col-span-12 col-span-12">
          <label class="form-label required">Status</label>
          <select v-model.number="form.status" class="form-control" required>
            <option value="0">Created</option>
            <option value="1">Active</option>
            <option value="2">Inactive</option>
            <option value="9">Deleted</option>
          </select>
          <p v-if="errors.status" class="text-red-600 text-sm mt-1">{{ errors.status[0] }}</p>
        </div>-->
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
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'

const page = usePage();
const appSettings = page.props.appSettings;
const currencySymbol = appSettings.currency_symbol;
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy';

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A';
  return format(new Date(val), `${dateFormat} HH:mm`);
}

const props = defineProps({
  employeeBenefits: Array,
  employees: Array,
  filters: Object,
});

const showFilter = ref(false);
const showCreateModal = ref(false);
const isSubmit = ref(false);
const editingId = ref(null);
const selectedEmployee = ref();
const errors = reactive({});
const modalTitle = computed(() => (editingId.value ? 'Edit Employee Extra Benefit' : 'Add Employee Extra Benefit'));

const form = reactive({
  employee_id: null,
  sal_emp_ext_benifit_transport_allowence: 0.00,
  sal_emp_ext_benifit_dining_allowance: 0.00,
  sal_emp_ext_benifit_attendence_bonus: 0.00,
  sal_emp_ext_benifit_other_pay: 0.00,
  status: 0,
});

const filterForm = reactive({
  employee_id: props.filters.employee_id || '',
  status: props.filters.status || '',
});

const printPage = () => {
  window.print();
};

function openCreateModal() {
  editingId.value = null;
  Object.assign(form, {
    employee_id: null,
    sal_emp_ext_benifit_transport_allowence: 0.00,
    sal_emp_ext_benifit_dining_allowance: 0.00,
    sal_emp_ext_benifit_attendence_bonus: 0.00,
    sal_emp_ext_benifit_other_pay: 0.00,
    status: 0,
  });
  showCreateModal.value = true;
  selectedEmployee.value = null;

}

function openEditModal(employeeBenefit) {
  editingId.value = employeeBenefit.id;
  Object.assign(form, {
    employee_id: employeeBenefit.employee_id,
    sal_emp_ext_benifit_transport_allowence: employeeBenefit.sal_emp_ext_benifit_transport_allowence,
    sal_emp_ext_benifit_dining_allowance: employeeBenefit.sal_emp_ext_benifit_dining_allowance,
    sal_emp_ext_benifit_attendence_bonus: employeeBenefit.sal_emp_ext_benifit_attendence_bonus,
    sal_emp_ext_benifit_other_pay: employeeBenefit.sal_emp_ext_benifit_other_pay,
    status: employeeBenefit.status,
  });
  showCreateModal.value = true;
  selectedEmployee.value = props.employees.find(i => i.id == employeeBenefit.employee_id);
}

watch(selectedEmployee, (val) => {
  form.employee_id = val?.id || null;
});

const saveEmployeeBenefit = async() => {
  isSubmit.value = true;
  const data = { ...form };
  try {
    if (editingId.value) {
      await router.put(`/salary_setup/employee_extra_benefit/${editingId.value}`, data, {
        onError: (errs) => Object.assign(errors, errs),
        onSuccess: () => {
          showCreateModal.value = false;
          applyFilter();
        },
      });
    } else {
      await router.post('/salary_setup/employee_extra_benefit', data, {
        onError: (errs) => Object.assign(errors, errs),
        onSuccess: () => {
          showCreateModal.value = false;
          applyFilter();
        },
      });
    }
  } catch (error) {
    console.error('Save error:', error);
  } finally {
    isSubmit.value = false;
  }
}

function deleteEmployeeBenefit(id) {
  if (confirm('Are you sure you want to delete this record?')) {
    router.delete(`/salary_setup/employee_extra_benefit/${id}`, {
      onSuccess: () => applyFilter(),
    });
  }
}

function applyFilter() {
  router.get('/salary_setup/employee_extra_benefit', filterForm, {
    preserveState: true,
    preserveScroll: true,
  });
}

function resetFilter() {
  filterForm.employee_id = '';
  filterForm.status = '';
  applyFilter();
}

function getStatusText(status) {
  const statusMap = {
    0: 'Created',
    1: 'Active',
    2: 'Inactive',
    9: 'Deleted',
  };
  return statusMap[status] || 'Unknown';
}

const filteredEmployee = computed(() => {
  const existingDesignationIds = props.employeeBenefits.map(d => d.employee_id);
  return props.employees.filter(emp => !existingDesignationIds.includes(emp.id));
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