<template>
  <Head title="Batch" />
  <CustomLayout>
    <!-- Header & Breadcrumbs -->
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('batch') }}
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
            href="/shades">{{ $t('shades') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/feed-combine-reports">{{ $t('feedConsume') }}
          </a>
        </li>        
      </ol>
    </div>

    <!-- Controls -->
    <div class="box">
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('batchList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('batch-add')"  @click.prevent="openCreateModal" class="ti-btn ti-btn-primary-full py-2 px-3 font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <button @click.prevent="showFilter = !showFilter"
            class="ti-btn ti-btn-info-full py-2 px-3 font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- Filter Panel -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
              <div>
                <label class="form-label">Shade</label>
                <Multiselect v-model="filterShade" :options="shades" label="shade_name" track-by="id"
                  @input="applyFilter" />
              </div>
              <div>
                <label class="form-label">Production Type</label>
                <Multiselect v-model="filterType" :options="types" label="label" track-by="value"
                  @input="applyFilter" />
              </div>
              <div>
                <label class="form-label">Status</label>
                <Multiselect v-model="filterStatus" :options="statuses" label="label" track-by="value"
                  @input="applyFilter" />
              </div>
              <div>
                <label class="form-label">Batch Number</label>
                <input v-model="filter.batch_number" type="text" class="form-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button @click="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
            </div>
          </div>
        </transition>

        <!-- Table -->
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th class="text-start">SN</th>
                <th class="text-start">Title</th>
                <th class="text-start">Batch Number</th>
                <th class="text-start">Shade</th>
                <th class="text-start">Production Type</th>
                <th class="text-start">Standard Quantity</th>
                <th class="text-start">Start Date</th>
                <th class="text-start">Status</th>
                <th class="flex justify-end">Action</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(batch, index) in batches" :key="batch.id"
                class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                <td>{{ index + 1 }}</td>
                <td>{{ batch.batch_title }}</td>
                <td>{{ batch.batch_number }}</td>
                <td>{{ findLabel(shades, batch.shade_id) }}</td>
                <td class="capitalize font-semibold">
                  <span
                    :class="[batch.production_item_type == 'broiler' ? 'badge bg-outline-primary' : batch.production_item_type == 'layer' ? 'badge bg-outline-warning' : 'badge bg-outline-secondary']"
                    style="width:50px; text-align: center !important;"> {{ batch.production_item_type }} </span>
                </td>
                <td>{{ batch.batch_standard_quantity }}</td>
                <td>{{ formatDate(batch.batch_start_date) }}</td>
                <td>{{ getStatusLabel(batch.status) }}</td>
                <td class="flex justify-end gap-2">
                  <a :href="`/batches/${batch.id}`" class="ti-btn ti-btn-sm ti-btn-info" target="_blank">
                    <i class="ri-eye-line"></i>
                  </a>
                  <button  v-if="can('batch-edit')"  @click="openEditModal(batch)" class="ti-btn ti-btn-sm ti-btn-warning">
                    <i class="ri-edit-line"></i>
                  </button>
                  <!--<Alert @confirm="deleteData(batch.id)" title="Delete Batch"
                    text="Are you sure you want to delete this batch?" confirm-button-text="Delete">
                    <button class="ti-btn ti-btn-sm ti-btn-danger">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </Alert>-->
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Create/Edit Modal -->
    <MyModal size="lg" v-model="showCreateModal" :title="editing ? 'Edit Batch' : 'Add Batch'"
      :submit="editing ? submitEditForm : submitCreateForm" :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="grid md:grid-cols-4 gap-4">
        <div class="col-span-1">
          <label class="form-label required">Shade</label>
          <Multiselect required v-model="selectedShade" :options="shades" label="shade_name" track-by="id" />
        </div>
        <div class="col-span-1">
          <label class="form-label required">Batch Number</label>
          <input required v-model="form.batch_number" type="text" class="form-control" />
        </div>
        <div class="col-span-2">
          <label class="form-label required">Batch Title</label>
          <input required v-model="form.batch_title" type="text" class="form-control" />
        </div>

        <div>
          <label class="form-label required">Production Type</label>
          <Multiselect required v-model="selectedType" :options="types" label="label" track-by="value" />
        </div>
        <div>
          <label class="form-label required">Standard Quantity</label>
          <input required v-model="form.batch_standard_quantity" type="number" class="form-control" />
        </div>
        <div>
          <label class="form-label required">Fixed Egg production cost [BDT]</label>
          <input required v-model="form.batch_fixed_production_cost" type="number" value="3" class="form-control" />
        </div>
        <div>
          <label class="form-label required">Fixed meat production cost [BDT]</label>
          <input required v-model="form.batch_fixed_cost_for_meat" type="number" value="3" class="form-control" />
        </div>
        <div>
          <label class="form-label required">Processing Fee [BDT]</label>
          <input required v-model="form.batch_processing_fee" type="number" value="3" class="form-control" />
        </div>
        <div>
          <label class="form-label required">Khamari Incentive [BDT]</label>
          <input required v-model="form.batch_khamari_incentive" type="number" value="10" class="form-control" />
        </div>
        <div>
          <label class="form-label required">Khamari Profit Share [%]</label>
          <input required v-model="form.batch_khamari_profit_share" type="number" value="35" class="form-control" />
        </div>
        <div>
          <label class="form-label required">Khamari processing fee share [%]</label>
          <input required v-model="form.batch_khamari_processing_fee_share" type="number" value="25"
            class="form-control" />
        </div>
        <div>
          <label class="form-label required">Khamari Loss Share [%]</label>
          <input required v-model="form.batch_khamari_loss_share" type="number" value="0" class="form-control" />
        </div>
        <div class="col-span-1">
          <label class="form-label required">Start Date</label>
          <input v-model="form.batch_start_date" type="datetime-local" class="form-control" />
        </div>
        <div class="col-span-1">
          <label class="form-label">Batch Duration [Days]</label>
          <input v-model="form.batch_duration" type="number" class="form-control" />
        </div>
        <div class="col-span-1">
          <label class="form-label">Approxiamte Close Date</label>
          <input disabled v-model="form.batch_end_date" type="datetime-local" class="form-control" />
        </div>

        <div class="sm:col-span-2 md:col-span-4">
          <label class="form-label">Batch Note</label>
          <textarea v-model="form.batch_note" class="form-control" name="" id="" cols="30" rows="5"></textarea>
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import Alert from '@/Components/Alert.vue'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
const page = usePage()

const appSettings = page.props.appSettings
import { Head } from '@inertiajs/vue3';

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}

function getCurrentDateTimeLocal(daysToAdd = 0) {
  const date = new Date();
  if (daysToAdd) {
    // daysToAdd could be number, e.g., 30
    date.setDate(date.getDate() + daysToAdd);
  }
  // Format date to 'YYYY-MM-DDTHH:mm' for datetime-local input
  const yyyy = date.getFullYear();
  const mm = String(date.getMonth() + 1).padStart(2, '0');
  const dd = String(date.getDate()).padStart(2, '0');
  const hh = String(date.getHours()).padStart(2, '0');
  const min = String(date.getMinutes()).padStart(2, '0');
  return `${yyyy}-${mm}-${dd}T${hh}:${min}`;
}


const props = defineProps({
  batches: Object,
  shades: Array,
})

const showFilter = ref(false)
const showCreateModal = ref(false)
const isSubmit = ref(false)
const editing = ref(false)

// Filter Multiselects
const filterShade = ref(null)
const filterType = ref(null)
const filterStatus = ref(null)

// Form Multiselects
const selectedShade = ref(null)
const selectedType = ref(null)
const selectedStatus = ref(null)

// Production types and statuses
const types = [
  { value: 'broiler', label: 'Broiler' },
  //{ value: 'layer', label: 'Layer' },
  { value: 'egg', label: 'Egg' },
]
const statuses = [
  { value: 0, label: 'Inactive' },
  { value: 1, label: 'Active' },
  { value: 2, label: 'Ready for Sale' },
  { value: 3, label: 'Sold' },
  { value: 4, label: 'Delivered and Closed' },
]

const filter = reactive({
  shade_id: null,
  production_item_type: null,
  status: null,
  batch_number: '',
})

function formatDateTimeLocal(date) {
  const yyyy = date.getFullYear();
  const mm = String(date.getMonth() + 1).padStart(2, '0');
  const dd = String(date.getDate()).padStart(2, '0');
  const hh = String(date.getHours()).padStart(2, '0');
  const min = String(date.getMinutes()).padStart(2, '0');
  return `${yyyy}-${mm}-${dd}T${hh}:${min}`;
}

// Calculate batch_end_date = batch_start_date + batch_duration days
function calculateEndDate(startDateStr, durationDays) {
  if (!startDateStr || isNaN(durationDays)) return '';
  const startDate = new Date(startDateStr);
  if (isNaN(startDate.getTime())) return '';
  const endDate = new Date(startDate);
  endDate.setDate(endDate.getDate() + Number(durationDays));
  return formatDateTimeLocal(endDate);
}

const form = reactive({
  id: null,
  shade_id: null,
  batch_number: '',
  batch_title: '',
  batch_note: '',
  production_item_type: null,
  batch_standard_quantity: '',
  batch_start_date: getCurrentDateTimeLocal(),
  batch_duration: 30,
  batch_end_date: '', // Default to 30 days later
  status: 1,
})

// Watchers for filter Multiselects
watch(filterShade, (val) => {
  filter.shade_id = val?.id || null
})
watch(filterType, (val) => {
  filter.production_item_type = val?.value || null
})
watch(filterStatus, (val) => {
  filter.status = val?.value || null
})

// Watchers for form Multiselects
watch(selectedShade, (val) => {
  form.shade_id = val?.id || null
})
watch(selectedType, (val) => {
  form.production_item_type = val?.value || null
})
watch(selectedStatus, (val) => {
  form.status = val?.value || null
})

// Watch start date and recalc
watch(
  () => form.batch_start_date,
  (newStart) => {
    form.batch_end_date = calculateEndDate(newStart, form.batch_duration);
  },
  { immediate: true } // calculate immediately at init
);

// Watch duration and recalc
watch(
  () => form.batch_duration,
  (newDuration) => {
    form.batch_end_date = calculateEndDate(form.batch_start_date, newDuration);
  },
  { immediate: true }
);


function applyFilter() {
  router.get(route('batches.index'), filter, { preserveState: true, replace: true })
}

function resetFilter() {
  filterShade.value = null
  filterType.value = null
  filterStatus.value = null
  Object.assign(filter, { shade_id: null, production_item_type: null, status: null, batch_number: '' })
  applyFilter()
}

function findLabel(list, id) {
  const item = list.find(i => i.id === id)
  return item ? item.shade_name : '-'
}

function getStatusLabel(status) {
  const statusItem = statuses.find(s => s.value === status)
  return statusItem ? statusItem.label : '-'
}


function openCreateModal() {
  editing.value = false
  showCreateModal.value = true
  selectedShade.value = null
  selectedType.value = null
  selectedStatus.value = statuses.find(s => s.value === 1) // Default to Active
  Object.assign(form, {
    id: null,
    shade_id: null,
    batch_number: '',
    batch_title: '',
    batch_note: '',
    production_item_type: null,
    batch_standard_quantity: '',
    batch_fixed_production_cost: 5,
    batch_fixed_cost_for_meat: 150,
    batch_processing_fee: 3,
    batch_khamari_incentive: 10,
    batch_khamari_profit_share: 35,
    batch_khamari_processing_fee_share: 25,
    batch_khamari_loss_share: 0,
    batch_start_date: getCurrentDateTimeLocal(),
    batch_end_date: getCurrentDateTimeLocal(30),
    batch_duration: 30, // Default to 30 days
    status: 1,
  })
}

function openEditModal(batch) {
  editing.value = true
  Object.assign(form, {
    id: batch.id,
    shade_id: batch.shade_id,
    batch_number: batch.batch_number,
    batch_title: batch.batch_title,
    batch_note: batch.batch_note,
    production_item_type: batch.production_item_type,
    batch_standard_quantity: batch.batch_standard_quantity,
    batch_fixed_production_cost: batch.batch_fixed_production_cost,
    batch_fixed_cost_for_meat: batch.batch_fixed_cost_for_meat,
    batch_processing_fee: batch.batch_processing_fee,
    batch_khamari_incentive: batch.batch_khamari_incentive,
    batch_khamari_profit_share: batch.batch_khamari_profit_share,
    batch_khamari_processing_fee_share: batch.batch_khamari_processing_fee_share,
    batch_khamari_loss_share: batch.batch_khamari_loss_share,
    batch_start_date: batch.batch_start_date ? new Date(batch.batch_start_date).toISOString().slice(0, 16) : '',
    batch_end_date: batch.batch_end_date ? new Date(batch.batch_end_date).toISOString().slice(0, 16) : '',
    status: batch.status,
  })
  selectedShade.value = props.shades.find(s => s.id === batch.shade_id) || null
  selectedType.value = types.find(t => t.value === batch.production_item_type) || null
  selectedStatus.value = statuses.find(s => s.value === batch.status) || null
  showCreateModal.value = true
}

function submitCreateForm() {
  isSubmit.value = true
  router.post(route('batches.store'), form, {
    onFinish: () => { isSubmit.value = false; showCreateModal.value = false }
  })
}


function submitEditForm() {
  isSubmit.value = true
  router.put(route('batches.update', form.id), form, {
    onFinish: () => { isSubmit.value = false; showCreateModal.value = false }
  })
}

function deleteData(id) {
  router.delete(route('batches.destroy', id))
}
</script>

<style scoped>
.slide-fade-enter-active,
.slide-fade-leave-active {
  transition: all 0.3s ease;
}

.slide-fade-enter-from,
.slide-fade-leave-to {
  opacity: 0;
  transform: translateY(-10px);
}

.slide-fade-enter-to,
.slide-fade-leave-from {
  opacity: 1;
  transform: translateY(0);
}
</style>