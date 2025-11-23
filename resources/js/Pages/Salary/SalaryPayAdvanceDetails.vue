<template>
  <Head title="SalaryAdvances Details" />
  <CustomLayout>

    <div class="block justify-between page-header md:flex">
      <div>
        <h3 class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white text-[1.125rem] font-semibold">
          Salary Advances Details
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="javascript:void(0);">
            Salary Advances
            <i
              class="ti ti-chevrons-right flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible rtl:rotate-180"></i>
          </a>
        </li>
        <li class="text-[0.813rem] text-defaulttextcolor font-semibold dark:text-[#8c9097]" aria-current="page">
          Details
        </li>
      </ol>
    </div>
    <div class="box mb-4">
      <div class="box-header font-semibold text-lg">Employee Info</div>
      <div class="grid grid-cols-12 gap-6 p-4">
        <!-- Employee Details -->
        <div class="col-span-12 md:col-span-8">
          <div class="[&>*:nth-child(odd)]:bg-gray-100 dark:[&>*:nth-child(odd)]:bg-black/20">
            <!-- Name -->
            <div class="b-setup b-setup-form grid grid-cols-12 gap-4 table table-hover table-striped mb-3 
                   dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
              <div class="col-span-6">
                <label class="form-label">Employee Name</label>
              </div>
              <div class="col-span-6">
                {{ employee?.party_name || 'N/A' }}
              </div>
            </div>

            <!-- Advance Amount -->
            <div class="b-setup b-setup-form grid grid-cols-12 gap-4 table table-hover table-striped mb-3 
                   dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
              <div class="col-span-6">
                <label class="form-label">Advance Amount</label>
              </div>
              <div class="col-span-6">
                {{ currencySymbol }} {{ advance.sal_pay_advance_amount || 0 }}
              </div>
            </div>

            <!-- Advance Date -->
            <div class="b-setup b-setup-form grid grid-cols-12 gap-4 table table-hover table-striped mb-3 
                   dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
              <div class="col-span-6">
                <label class="form-label">Advance Date</label>
              </div>
              <div class="col-span-6">
                {{ formatDate(advance.sal_pay_advance_date) }}
              </div>
            </div>

            <!-- Note -->
            <div class="b-setup b-setup-form grid grid-cols-12 gap-4 table table-hover table-striped mb-3 
                   dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
              <div class="col-span-6">
                <label class="form-label">Note</label>
              </div>
              <div class="col-span-6">
                {{ advance.sal_pay_advance_note || 'N/A' }}
              </div>
            </div>
          </div>
        </div>

        <!-- Employee Image -->
        <div class="col-span-12 md:col-span-4">
          <div @click="logoModalOpen = true" class="cursor-pointer">
            <div v-if="employee?.image" class="w-full p-4 border rounded bg-white shadow text-center">
              <img :src="`/storage/${employee.image}`" alt="Employee Image"
                class="w-auto h-auto max-h-48 object-contain mx-auto rounded" />
            </div>
            <div v-else class="w-full p-4 border rounded bg-white shadow text-center text-gray-400">
              <div class="w-full h-32 flex items-center justify-center bg-gray-100 mx-auto rounded">
                No Image
              </div>
              <p class="mt-2 text-sm">No Image uploaded</p>
            </div>
          </div>
        </div>
      </div>
      <!--<div class="box-body grid grid-cols-2 gap-4">
        <div>
          <label class="form-label">Employee Name</label>
          {{ employee?.party_name }}
        </div>
        <div>
          <label class="form-label">Advance Amount</label>
          <div class="form-control">{{ currencySymbol }} {{ advance.sal_pay_advance_amount }}</div>
        </div>
        <div>
          <label class="form-label">Advance Date</label>
          <div class="form-control">{{ formatDate(advance.sal_pay_advance_date) }}</div>
        </div>
        <div>
          <label class="form-label">Note</label>
          <div class="form-control">{{ advance.sal_pay_advance_note || 'N/A' }}</div>
        </div>
      </div>-->
    </div>

    <!-- Monthly Breakdown Table -->
    <div class="box">
      <div class="box-header font-semibold text-lg">Monthly Breakdown</div>
      <div class="box-body table-responsive">
        <!--<table class="table table-bordered table-striped min-w-full">
          <thead class="bg-gray-200">
            <tr>
              <th>SN</th>
              <th>Month</th>
              <th>Year</th>
              <th>Amount</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(row, index) in rows" :key="row.id">
              <td>{{ index + 1 }}</td>
              <td>
                <select v-model.number="row.month" class="form-control" :disabled="isPastMonth(row.year, row.month)">
                  <option v-for="(m, i) in months" :key="i" :value="i + 1">{{ m }}</option>
                </select>
              </td>
              <td>
                <input type="number" v-model.number="row.year" class="form-control"
                  :disabled="isPastMonth(row.year, row.month)" />
              </td>
              <td>
                <input type="number" step="0.01" v-model.number="row.amount" class="form-control"
                  :disabled="isPastMonth(row.year, row.month)" />
              </td>
            </tr>
          </tbody>
        </table>-->
        <table class="table table-bordered table-striped min-w-full">
          <thead class="bg-gray-200">
            <tr>
              <th>SN</th>
              <th>Month</th>
              <th>Year</th>
              <th>Amount</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="(row, index) in rows" :key="row.id">
              <td>{{ index + 1 }}</td>
              <td>{{ months[row.month - 1] }}</td>
              <td>{{ row.year }}</td>
              <td>{{ currencySymbol }} {{ row.amount.toFixed(2) }}</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref } from 'vue'
import { router, usePage } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import { format } from 'date-fns'

const page = usePage()
const props = defineProps({
  employee: Array,
  advance: Object,
  monthlyBreakdowns: Array
})

const currencySymbol = page.props.appSettings.currency_symbol || ''
const rows = ref([...props.monthlyBreakdowns])

const months = [
  'January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'
]

function formatDate(date) {
  if (!date) return 'N/A'
  return format(new Date(date), 'MMM dd yyyy')
}

// Disable past months
function isPastMonth(year, month) {
  const current = new Date()
  const target = new Date(year, month - 1, 1)
  return target <= new Date(current.getFullYear(), current.getMonth(), 1)
}

// Save all rows
function saveRows() {
  const total = rows.value.reduce((sum, r) => sum + Number(r.amount), 0)
  if (total !== Number(props.advance.sal_pay_advance_amount)) {
    alert('Total of all monthly amounts must equal the advance amount.')
    return
  }

  router.post(`/salary_setup/pay_advance/${props.advance.id}/update-breakdowns`, {
    rows: rows.value
  }, {
    preserveScroll: true,
    onSuccess: () => {
      alert('Monthly breakdown updated successfully.')
    }
  })
}
</script>

<style scoped>
.table th,
.table td {
  text-align: center;
  vertical-align: middle;
}
</style>
