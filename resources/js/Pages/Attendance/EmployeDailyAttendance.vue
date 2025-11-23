<template>
  <Head title="EmployeDailyAttendance" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('dailyAttendance') }} 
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
            href="/attendence-types">
            {{ $t('attendenceType') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/employee-daily-attendences">
            {{ $t('employeeDailyAttendence') }}
          </a>
        </li>        
      </ol>
    </div>


    <!-- Table -->
    <div class="box custom-box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('dailyAttendanceList') }}</div>
        <div class="prism-toggle flex gap-2">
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
        <!-- Filter Section -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
              <div>
                <label class="form-label">Select Date</label>
                <input v-model="filterForm.emp_att_date" type="date" class="form-control" @change="applyFilter" />
              </div>
              <div>
                <label class="form-label">Search by Employe Name</label>
                <input v-model="filterForm.search" type="text" class="form-control" placeholder="Enter employe name" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button  @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button  @click.prevent="resetFilter"  class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
            </div>
          </div>
        </transition>
        <transition name="slide-fade">
          <div v-if="parties.length > 0" class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="border border-gray-300 px-2 ">Date</th>
                  <th class="border border-gray-300 px-2 text-start">Employe Name</th>
                  <th v-for="type in attendanceTypes" :key="type.id" class="border border-gray-300 px-2">
                    {{ type.attendence_type }}
                  </th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="party in parties" :key="party.id" class="border-b border-gray-300 hover:bg-gray-50">
                  <td class="border border-gray-300 px-2 text-end">{{ formatDate(filterForm.emp_att_date) }}</td>
                  <td class="border border-gray-300 px-2">{{ party.party_name }}</td>
                  <td v-for="type in attendanceTypes" :key="type.id" class="border border-gray-300 px-2 text-center">
                    <input type="radio" :name="'attendance_' + party.id" :value="type.id"
                      :checked="getAttendanceTypeId(party.id) == type.id" @change="submitAttendance(party.id, type.id)"
                      class="form-radio h-4 w-4 text-primary" />
                    <!--{{ getAttendanceTypeId(party.id) }}-->
                  </td>
                </tr>
                <tr v-if="parties?.length == 0">
                  <td :colspan="2 + attendanceTypes.length" class="text-center py-4">No employees found.</td>
                </tr>
              </tbody>
            </table>
          </div>
        </transition>
      </div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, computed, watch } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import Alert from '@/Components/Alert.vue';

const props = defineProps({
  attendances: Array,
  parties: Array,
  attendanceTypes: Array,
  users: Array,
  filters: Object,
});

// UI state
const showFilter = ref(false);
const errors = reactive({});

// Filter state
const filterForm = reactive({
  emp_att_date: props.filters.emp_att_date || '2025-08-06', // Default to today (August 06, 2025, 11:53 PM +06)
  search: props.filters.search || '',
  status: props.filters.status || '',
});

// Default date for initialization
const defaultDate = computed(() => '2025-08-06'); // Current date: August 06, 2025

function getAttendanceTypeId(partyId) {
  //vvvv
  const attendance = props.attendances.find(
    (att) => {
      const attDate = att.emp_att_date.substring(0, 10); // Extract first 10 characters (YYYY-MM-DD)
      console.log('partyId:' + partyId);
      console.log('emp_att_date:' + attDate);
      console.log('filterForm.emp_att_date:' + filterForm.emp_att_date);
      console.log('att.party_id:' + att.party_id);
      return att.party_id === partyId && attDate === filterForm.emp_att_date;
    }
  );
  //console.log('Found attendance:', attendance);
  return attendance ? attendance.attendence_type_id : null;
}

// Format date for display
function formatDate(date) {
  if (!date) return '-';
  return new Date(date).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'short',
    day: 'numeric',
  });
}

// Submit attendance
async function submitAttendance(partyId, attendenceTypeId) {
  const existingAttendance = props.attendances.find(
    (att) => {
      //att.id == partyId && att.emp_att_date == filterForm.emp_att_date && att.status === 1

      const attDate = att.emp_att_date.substring(0, 10); // Extract first 10 characters (YYYY-MM-DD)
      console.log('partyId:' + partyId);
      console.log('emp_att_date:' + attDate);
      console.log('filterForm.emp_att_date:' + filterForm.emp_att_date);
      console.log('att.party_id:' + att.party_id);

      return att.party_id === partyId && attDate === filterForm.emp_att_date;

    }
  );
  //vvvvvv
  const data = {
    party_id: partyId,
    emp_att_date: filterForm.emp_att_date,
    attendence_type_id: attendenceTypeId,
    status: 1,
  };

  try {
    if (existingAttendance) {
      // Update existing record
      await router.put(`/employee-daily-attendences/${existingAttendance.id}`, data, {
        onError: (errs) => {
          Object.assign(errors, errs);
        },
        preserveState: true,
        preserveScroll: true,
        onSuccess: () => {
          // Refresh data after update
          applyFilter();
        },
      });
    } else {
      // Create new record or update if another record exists for the same date
      const response = await router.post('/employee-daily-attendences', data, {
        onError: (errs) => {
          Object.assign(errors, errs);
        },
        preserveState: true,
        preserveScroll: true,
        onSuccess: () => {
          // Refresh data after creation
          applyFilter();
        },
      });
    }
  } catch (error) {
    console.error('Submission error:', error);
  }
}

// Filter
function applyFilter() {
  router.get('/employee-daily-attendences', filterForm, {
    preserveState: true,
    preserveScroll: true,
    onSuccess: () => {
      console.log('Filter applied, data refreshed');
    },
  });
}

// Reset Filter
function resetFilter() {
  filterForm.emp_att_date = '2025-08-06'; // Reset to today
  filterForm.search = '';
  filterForm.status = '';
  applyFilter();
}

// Print
function printPage() {
  window.print();
}

// Watch for changes in filterForm to reapply filter
watch(() => filterForm.emp_att_date, () => {
  applyFilter();
});
</script>

<style scoped>
/* Slide-fade transition */
.slide-fade-enter-active,
.slide-fade-leave-active {
  transition: all 0.3s ease;
}

.slide-fade-enter-from,
.slide-fade-leave-to {
  transform: translateY(-10px);
  opacity: 0;
}
</style>