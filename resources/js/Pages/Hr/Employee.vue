<template>
  <Head title="HR Employee" />
  <CustomLayout>
    <!-- Page Header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('employee') }} 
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

    <!-- Box -->
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('employeeList') }}</div>
        <div class="prism-toggle flex gap-2">
        </div>
      </div>

      <div class="box-body">
        <!-- Filter block -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Search by Name</label>
                <input v-model="filters.name" type="text" class="form-control" placeholder="Employee name..." />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button @click="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
            </div>
          </div>
        </transition>

        <!-- Employee Table -->
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start">SN</th>
                  <th scope="col" class="text-start">Name</th>
                  <th scope="col" class="text-start">Email</th>
                  <th scope="col" class="text-start">Phone</th>
                  <!--<th scope="col" class="text-start">Status</th>-->
                  <th scope="col" class="flex justify-end no-print">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(item,index) in filteredEmployees" :key="item.id" class="border-b border-defaultborder">
                  <td>{{index + 1}}</td>
                  <td>
                    <Link :href="`/hr/employees/${item.id}`" class="text-primary font-semibold hover:underline">
                      {{ item.party_name }}
                    </Link>
                  </td>
                  <td>{{ item.party_email ?? '-' }}</td>
                  <td>{{ item.party_mobile ?? '-' }}</td>
                  <!--<td>
                    <span class="badge" :class="item.status === 'active' ? 'bg-outline-success' : 'bg-outline-warning'">
                      {{ item.status ?? 'N/A' }}
                    </span>
                  </td>-->
                  <td class="flex justify-end no-print gap-2">
                    <Link  v-if="can('employee-view')" :href="`/hr/employees/${item.id}`" class="ti-btn ti-btn-sm ti-btn-info">
                      <i class="ri-eye-line"></i>
                    </Link>
                    <Alert v-if="can('employee-delete')" @confirm="deleteData(item.id)" title="Delete" text="Are you sure?" confirm-button-text="Delete">
                      <button class="ti-btn ti-btn-sm ti-btn-danger">
                        <i class="ri-delete-bin-line"></i>
                      </button>
                    </Alert>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>
    </div>

    <!-- Create Modal -->
    <MyModal class="no-print" v-model="showCreateModal" title="Add Employee" :submit="submitCreateForm" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit">
      <div class="mb-3">
        <label class="form-label">Name</label>
        <input v-model="createForm.name" type="text" class="form-control" />
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, computed } from 'vue'
import { usePage, Link, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import Alert from '@/Components/Alert.vue'
import PrintLayout from '../Print/PrintLayout.vue'
import { format } from "date-fns"

const props = defineProps({
  employee: Array,
})


const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const showFilter = ref(false)
const isSubmit = ref(false)
const showCreateModal = ref(false)

const createForm = reactive({
  name: ''
})

const filters = reactive({
  name: ''
})

const filteredEmployees = computed(() => {
  if (!filters.name) return props.employee
  return props.employee.filter(e =>
    e.party_name.toLowerCase().includes(filters.name.toLowerCase())
  )
})

const openCreateModal = () => {
  showCreateModal.value = true
}

const printPage = () => {
  window.print()
}

const formatDate = (date) => {
  return date ? format(new Date(date), "dd MMM, yyyy") : '-'
}

const submitCreateForm = () => {
  isSubmit.value = true
  router.post(route('employee.store'), { ...createForm }, {
    onSuccess: () => {
      showCreateModal.value = false
      isSubmit.value = false
    },
    onError: () => {
      isSubmit.value = false
    }
  })
}

const deleteData = (id) => {
  router.delete(route('employees.destroy', id))
}

const applyFilter = () => {
  // Inertia call if backend filtering is needed
}

const resetFilter = () => {
  filters.name = ''
}
</script>
