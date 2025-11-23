<template>
  <Head title="SalaryAdvances" />
  <CustomLayout>
    <!-- Page Header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('salaryAdvance') }} 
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
            href="/employees">
            {{ $t('employee') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/designations">
            {{ $t('designation') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/salary_setup/pay_advance">
            {{ $t('salaryAdvance') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/salary_setup/monthly">
            {{ $t('salaryMonthly') }}
          </a>
        </li>        
      </ol>
    </div>

    <!-- Main Box -->
    <div class="box custom-box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('salaryAdvanceList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <div v-if="payAdvances.length" class="table-responsive">
          <PrintLayout>
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="border border-gray-300 px-2">Employee</th>
                  <th class="border border-gray-300 px-2">Advance Date</th>
                  <th class="border border-gray-300 px-2">Amount</th>
                  <th class="border border-gray-300 px-2">Note</th>
                  <!--<th class="border border-gray-300 px-2">Status</th>-->
                  <th class="border border-gray-300 px-2 no-print">Actions</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="payAdvance in payAdvances" :key="payAdvance.id"
                  class="border-b border-gray-300 hover:bg-gray-50">
                  <td class="border  px-2">{{ payAdvance.employee.party_name }}</td>
                  <td class="border border-gray-300 px-2">{{ formatDate(payAdvance.date) }}</td>
                  <td class="border border-gray-300 px-2">{{ currencySymbol }} {{ payAdvance.sal_pay_advance_amount }}
                  </td>
                  <td class="border border-gray-300 px-2">{{ payAdvance.sal_pay_advance_note || 'N/A' }}</td>
                  <!--<td class="border border-gray-300 px-2 py-2">
                    <select v-model="payAdvance.status" @change="updateStatus(payAdvance.id, $event)" class="w-40"
                      :class="getStatusClass(payAdvance.status)">
                      <option v-for="status in statusOptions" :key="status.value" :value="status.value">{{ status.text
                        }}</option>
                    </select>
                  </td>-->
                  <td class="border border-gray-300 px-2">
                    <a :href="route('salary.pay.advance.show', payAdvance.id)" class="ti-btn ti-btn-sm ti-btn-info"
                      target="_blank">
                      <i class="ri-eye-line"></i>
                    </a>
                    <!--<button @click="openEditModal(payAdvance)" class="ti-btn ti-btn-sm ti-btn-primary m-1"><i
                        class="ri-edit-line"></i></button>-->
                    <button @click="deletePayAdvance(payAdvance.id)" class="ti-btn ti-btn-sm ti-btn-danger m-1"><i
                        class="ri-delete-bin-line"></i></button>
                  </td>
                </tr>
                <tr v-if="payAdvances.length === 0" class="no-print">
                  <td :colspan="7" class="text-center py-4">No records found.</td>
                </tr>
              </tbody>
            </table>
          </PrintLayout>
        </div>
      </div>
    </div>

    <!-- Modal -->
    <MyModal size="md" v-model="showCreateModal" :title="editingId ? 'Edit Salary Advance' : 'Add Salary Advance'"
      :submit="savePayAdvance" :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="grid grid-cols-12 gap-3">
        <div class="col-span-6">
          <label class="form-label required">Employee</label>
          <Multiselect v-model="selectedEmployee" :options="employees" label="party_name" track-by="id"
            placeholder="Select Employee" />
        </div>
        <div class="col-span-6">
          <label class="form-label required">Advance Date</label>
          <input type="date" v-model="form.sal_pay_advance_date" class="form-control" />
        </div>
        <div class="col-span-6">
          <label class="form-label required">Advance Amount</label>
          <input type="number" v-model="form.sal_pay_advance_amount" class="form-control" />
        </div>
        <div class="col-span-6">
          <label class="form-label required">Number of Months</label>
          <input type="number" v-model="form.number_of_month_payment" class="form-control" />
        </div>
        <div class="col-span-12">
          <label class="form-label">Note</label>
          <textarea v-model="form.sal_pay_advance_note" class="form-control"></textarea>
        </div>

        <!-- Dynamic Month Breakdown Table -->
        <div class="col-span-12" v-if="form.rows.length">
          <table class="table-auto w-full border mt-2">
            <thead>
              <tr class="bg-gray-100">
                <th>SN</th>
                <th>Month</th>
                <th>Year</th>
                <th>Amount</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="row in form.rows" :key="row.sn">
                <td>{{ row.sn }}</td>
                <select v-model="row.month" class="form-control">
                  <option v-for="(month, index) in months" :key="index" :value="index + 1">
                    {{ month }}
                  </option>
                </select>
                <td><input type="number" v-model="row.year" class="form-control" /></td>
                <td><input type="number" v-model="row.amount" class="form-control" /></td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, watch, computed } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import Swal from 'sweetalert2';
import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
const page = usePage()
const appSettings = page.props.appSettings

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

const props = defineProps({
  payAdvances: Array,
  employees: Array,
});

const showCreateModal = ref(false);
const editingId = ref(null);
const selectedEmployee = ref(null);
const isSubmit = ref(false);
const errors = reactive({});

const form = reactive({
  employee_id: null,
  sal_pay_advance_for_month: null,
  sal_pay_advance_for_year: null,
  sal_pay_advance_date: null,
  sal_pay_advance_amount: 0.0,
  sal_pay_advance_note: '',
  status: 1,
  number_of_month_payment: 0,
  rows: [],
});

const statusOptions = [
  { value: 1, text: 'Active' },
  { value: 2, text: 'Inactive' },
  { value: 3, text: 'Paid' },
  { value: 9, text: 'Deleted' },
];

// Watch number_of_month_payment and generate rows
watch(
  [() => form.number_of_month_payment, () => form.sal_pay_advance_amount, () => form.sal_pay_advance_date],
  () => {
    form.rows = [];
    const totalAmount = Number(form.sal_pay_advance_amount);
    const monthsCount = Number(form.number_of_month_payment);
    if (totalAmount && monthsCount && form.sal_pay_advance_date) {
      const baseAmount = Math.floor(totalAmount / monthsCount); // integer division
      let remaining = totalAmount - baseAmount * monthsCount;   // remainder to add to last month
      const baseDate = new Date(form.sal_pay_advance_date);

      for (let i = 1; i <= monthsCount; i++) {
        const nextMonth = new Date(baseDate);
        nextMonth.setMonth(baseDate.getMonth() + i);
        let amount = baseAmount;
        if (i === monthsCount) amount += remaining; // add remainder to last month
        form.rows.push({
          sn: i,
          month: nextMonth.getMonth() + 1,
          year: nextMonth.getFullYear(),
          amount: amount,
        });
      }
    }
  },
  { deep: true }
);
//watch([() => form.number_of_month_payment, () => form.sal_pay_advance_amount, () => form.sal_pay_advance_date], () => {
//  form.rows = [];
//  if (form.number_of_month_payment && form.sal_pay_advance_amount && form.sal_pay_advance_date) {
//    const perAmount = form.sal_pay_advance_amount / form.number_of_month_payment;
//    const baseDate = new Date(form.sal_pay_advance_date);
//    for (let i = 1; i <= form.number_of_month_payment; i++) {
//      const nextMonth = new Date(baseDate);
//      nextMonth.setMonth(baseDate.getMonth() + i);
//      form.rows.push({
//        sn: i,
//        month: nextMonth.getMonth() + 1,
//        year: nextMonth.getFullYear(),
//        amount: perAmount,
//      });
//    }
//  }
//}, { deep: true });

function openCreateModal(payAdvance = null) {
  editingId.value = payAdvance ? payAdvance.id : null;
  if (payAdvance) {
    Object.assign(form, {
      employee_id: payAdvance.employee_id,
      sal_pay_advance_for_month: payAdvance.sal_pay_advance_for_month,
      sal_pay_advance_for_year: payAdvance.sal_pay_advance_for_year,
      sal_pay_advance_date: payAdvance.sal_pay_advance_date,
      sal_pay_advance_amount: payAdvance.sal_pay_advance_amount,
      sal_pay_advance_note: payAdvance.sal_pay_advance_note,
      status: payAdvance.status,
      number_of_month_payment: payAdvance.number_of_month_payment || 1,
      rows: payAdvance.advance_month_list || [],
    });
    selectedEmployee.value = props.employees.find((e) => e.id === payAdvance.employee_id);
  } else {
    Object.assign(form, {
      employee_id: null,
      sal_pay_advance_for_month: null,
      sal_pay_advance_for_year: null,
      sal_pay_advance_date: null,
      sal_pay_advance_amount: 0,
      sal_pay_advance_note: '',
      status: 1,
      number_of_month_payment: 1,
      rows: [],
    });
    selectedEmployee.value = null;
  }
  showCreateModal.value = true;
}

function savePayAdvance() {
  const total = form.rows.reduce((acc, r) => acc + Number(r.amount), 0);
  if (total !== Number(form.sal_pay_advance_amount)) {
    Swal.fire('Amount Mismatch', `Total of month rows (${total}) must equal advance amount (${form.sal_pay_advance_amount})`, 'error');
    return;
  }

  isSubmit.value = true;
  const data = { ...form, employee_id: selectedEmployee.value?.id };

  if (editingId.value) {
    router.put(`/salary_setup/pay_advance/${editingId.value}`, data, {
      onSuccess: () => showCreateModal.value = false,
      onError: (errs) => Object.assign(errors, errs),
      onFinish: () => (isSubmit.value = false),
    });
  } else {
    router.post('/salary_setup/pay_advance', data, {
      onSuccess: () => showCreateModal.value = false,
      onError: (errs) => Object.assign(errors, errs),
      onFinish: () => (isSubmit.value = false),
    });
  }
}

//function deletePayAdvance(id) {
//  if (confirm('Are you sure you want to delete this record?')) {
//    router.delete(`/salary_setup/pay_advance/${id}`);
//  }
//}

function deletePayAdvance(id) {
  Swal.fire({
    title: 'Are you sure?',
    text: "This will delete the advance and related transactions!",
    icon: 'warning',
    showCancelButton: true,
    confirmButtonColor: '#3085d6',
    cancelButtonColor: '#d33',
    confirmButtonText: 'Yes, delete it!',
    cancelButtonText: 'Cancel'
  }).then((result) => {
    if (result.isConfirmed) {
      router.delete(`/salary_setup/pay_advance/${id}`, {
        onSuccess: () => {
          Swal.fire(
            'Deleted!',
            'Salary advance has been deleted.',
            'success'
          );
        },
        onError: (err) => {
          Swal.fire(
            'Error!',
            'Something went wrong while deleting.',
            'error'
          );
        }
      });
    }
  });
}

function updateStatus(id, event) {
  router.post(`/salary_setup/pay_advance_status_update/${id}`, { status: event.target.value });
}

function formatDate(date) {
  if (!date) return 'N/A';
  return new Date(date).toLocaleDateString();
}

function getStatusClass(status) {
  switch (status) {
    case 1: return 'badge bg-warning text-white';
    case 2: return 'badge bg-warning text-black';
    case 3: return 'badge bg-success text-white';
    case 9: return 'badge bg-danger text-white';
    default: return 'badge bg-light text-white';
  }
}
const months = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December'
];

</script>


<style scoped>
.table {
  border-collapse: collapse;
  width: 100%;
}
</style>
