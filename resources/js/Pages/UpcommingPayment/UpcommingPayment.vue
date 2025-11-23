<template>
  <Head title="Upcoming Payments" />
  <CustomLayout>
    <!-- PAGE HEADER -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3 class="text-[1.125rem] font-semibold text-defaulttextcolor dark:text-white">
          {{ $t('upcomingPayment') }}
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a href="/dashboard" class="flex items-center text-primary hover:text-primary">
            Dashboard <i class="ti px-[0.5rem]">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem] text-primary">
          Upcoming Payments
        </li>
      </ol>
    </div>

    <!-- BOX -->
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Upcoming Payment List</div>
        <div class="flex gap-2">
          <button @click.prevent="openCreateModal" class="ti-btn ti-btn-primary-full py-2 px-3 text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i> Add New
          </button>
          <button @click.prevent="showFilter = !showFilter" class="ti-btn ti-btn-info-full py-2 px-3 text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i> Filter
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- FILTER -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-12 gap-3">
              <div class="col-span-12 md:col-span-3">
                <label class="form-label">Party</label>
                <Multiselect v-model="filter.party" :options="parties" label="party_name" track-by="id"
                  placeholder="Select Party" />
              </div>
              <div class="col-span-12 md:col-span-3">
                <label class="form-label">From Date</label>
                <input v-model="filter.from_date" type="date" class="form-control" />
              </div>
              <div class="col-span-12 md:col-span-3">
                <label class="form-label">To Date</label>
                <input v-model="filter.to_date" type="date" class="form-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
         
              <button @click="resetFilter" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
                   <button @click="applyFilter" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>

        <!-- TABLE -->
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20">
              <tr>
                <th>SN</th>
                <th>Party</th>
                <th>Reminder Date</th>
                <th class="text-end">Amount</th>
                <th class="text-center">Status</th>
                <th class="text-end no-print">Action</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(item, index) in upcommingPayments" :key="item.id">
                <td>{{ index + 1  }}</td>
                <td>{{ item.party?.party_name || 'N/A' }}</td>
                <td>{{ formatDate(item.reminder_date) }}</td>
                <td class="text-end">{{ formatAmount(item.amount) }}</td>
                <td class="text-center">
                  <span :class="statusClass(item.status)">{{ statusLabel(item.status) }}</span>
                </td>
                <td class="flex justify-end gap-1 no-print">
                  <button @click="editPayment(item)" class="ti-btn ti-btn-sm ti-btn-primary">
                    <i class="ri-edit-line"></i>
                  </button>
                  <Alert @confirm="deletePayment(item.id)" title="Delete Payment" text="Are you sure?"
                    confirm-button-text="Delete">
                    <button class="ti-btn ti-btn-sm ti-btn-danger">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </Alert>
                </td>
              </tr>
              <tr v-if="!upcommingPayments.length">
                <td colspan="6" class="text-center text-gray-500 py-4">No data found</td>
              </tr>
            </tbody>
          </table>
        </div>

        <!-- PAGINATION -->
        <!--<div class="flex justify-end mt-4">
          <Pagination :links="upcommingPayments.links" />
        </div>-->
      </div>
    </div>

    <!-- CREATE / EDIT MODAL -->
    <MyModal size="md" v-model="showCreateModal" :title="editMode ? 'Edit Payment' : 'Add New Payment'"
      :submit="submitCreateForm" :submitBtn="true" :closeBtn="true">
      <div class="grid grid-cols-12 gap-3">
        <div class="col-span-12">
          <label class="form-label required">Party</label>
          <Multiselect v-model="selectedParty" :options="parties" label="party_name" track-by="id"
            placeholder="Select Party" />
        </div>

        <div class="col-span-12">
          <label class="form-label required">Reminder Date</label>
          <input v-model="createForm.reminder_date" type="datetime-local" class="form-control" />
        </div>

        <div class="col-span-12">
          <label class="form-label required">Amount</label>
          <input v-model.number="createForm.amount" type="number" class="form-control" min="0" />
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { router, usePage } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import Alert from '@/Components/Alert.vue'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css';
import Swal from 'sweetalert2'
import { format } from 'date-fns'

const props = defineProps({
  parties: Array,
  upcommingPayments: Object,
  filters: Object,
})

const showFilter = ref(false)
const showCreateModal = ref(false)
const editMode = ref(false)
const selectedParty = ref(null)
const filter = reactive({
  party: props.filters.party_id
    ? props.parties.find(p => p.id === props.filters.party_id)
    : null,
  from_date: props.filters.from_date || '',
  to_date: props.filters.to_date || '',
})

const createForm = reactive({
  id: null,
  party_id: null,
  reminder_date: '',
  amount: '',
})

// --- METHODS ---
const formatDate = (val) => (val ? format(new Date(val), 'MMM dd yyyy HH:mm') : 'N/A')
const formatAmount = (val) => parseFloat(val || 0).toFixed(2)
const statusLabel = (s) => ({ 0: 'Inactive', 1: 'Active', 9: 'Deleted' }[s] || 'Unknown')
const statusClass = (s) => ({
  'badge bg-outline-primary': s === 1,
  'badge bg-outline-warning': s === 0,
  'badge bg-outline-danger': s === 9,
})

const openCreateModal = () => {
  resetForm()
  editMode.value = false
  showCreateModal.value = true
}
const resetForm = () => {
  createForm.id = null
  createForm.party_id = null
  createForm.reminder_date = ''
  createForm.amount = ''
  selectedParty.value = null
}
const editPayment = (item) => {
  Object.assign(createForm, item)
  selectedParty.value = item.party
  editMode.value = true
  showCreateModal.value = true
}
const applyFilter = () => {
  router.get(route('upcomming-payments.index'), {
    party_id: filter.party?.id || '',
    from_date: filter.from_date,
    to_date: filter.to_date,
    showFilter: true, // custom flag
  }, {
    preserveScroll: true,
    preserveState: true,
  })
}

const resetFilter = () => {
  filter.party = null
  filter.from_date = ''
  filter.to_date = ''
  router.get(route('upcomming-payments.index'))
}

const submitCreateForm = () => {
  createForm.party_id = selectedParty.value?.id || null
  if (!createForm.party_id || !createForm.reminder_date || !createForm.amount) {
    Swal.fire('Error', 'Please fill all required fields', 'error')
    return
  }

  const url = editMode.value
    ? route('upcomming-payments.update', createForm.id)
    : route('upcomming-payments.store')

  const method = editMode.value ? 'put' : 'post'

  router[method](url, createForm, {
    onSuccess: () => {
      showCreateModal.value = false
      Swal.fire('Success', `Payment ${editMode.value ? 'updated' : 'created'} successfully`, 'success')
    },
  })
}

const deletePayment = (id) => {
  router.delete(route('upcomming-payments.destroy', id), {
    onSuccess: () => Swal.fire('Deleted', 'Payment deleted successfully', 'success'),
  })
}

watch(selectedParty, (val) => (createForm.party_id = val?.id || null))
</script>
