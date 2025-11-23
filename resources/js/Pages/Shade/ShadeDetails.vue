<template>

  <Head title="Shade Details" />
  <CustomLayout>
    <!-- Page Header -->
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('shade') }}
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
            href="/shades">
            {{ $t('shade') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/shade-equipments">
            {{ $t('shadeEquipment') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/field_officers">
            {{ $t('fieldOfficer') }}
          </a>
        </li>        
      </ol>
    </div>

    <!-- Shade & Khamari Info -->
    <div class="box mb-4">
      <div class="box-header">
        <div class="box-title font-semibold text-lg">{{ $t('shadeInfo') }}</div>
      </div>
      <div class="box-body grid grid-cols-12 gap-4">
        <!-- Shade Info -->
        <div class="md:col-span-6 col-span-12 rounded-md">
          <div class="table-responsive">
            <table class="table table-striped table-hover table-bordered whitespace-nowrap min-w-full">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr>
                  <th colspan="2" class="border px-2 text-start">
                    <h6>Shade info</h6>
                  </th>
                </tr>
              </thead>
              <tbody>
                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                  <td class="text-start py-4">Name</td>
                  <td class="text-start py-4">{{ shade.shade_name }}</td>
                </tr>
                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                  <td class="text-start py-4">Address</td>
                  <td class="text-start py-4">{{ shade.district?.name || 'N/A' }} {{ shade.upazila?.name }}</td>
                </tr>
                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                  <td class="text-start py-4">Shade Size</td>
                  <td class="text-start py-4">
                    Width: {{ shade.shade_width }}, Height: {{ shade.shade_height || 'N/A' }}
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>

        <!-- Khamari Info -->
        <div class="md:col-span-6 col-span-12">
          <div class="table-responsive">
            <table class="table table-striped table-hover table-bordered whitespace-nowrap min-w-full">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr>
                  <th colspan="2" class="border px-2 text-start">
                    <h6>Khamari info</h6>
                  </th>
                </tr>
              </thead>
              <tbody>
                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                  <td class="text-start py-4">Name</td>
                  <td class="text-start py-4">{{ shade.khamari.party_name }}</td>
                </tr>
                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                  <td class="text-start py-4">Mobile</td>
                  <td class="text-start py-4">{{ shade.khamari.party_mobile || 'N/A' }}</td>
                </tr>
                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                  <td class="text-start py-4">Shade</td>
                  <td class="text-start py-4">{{ shadeCount }}</td>
                </tr>
                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                  <td class="text-start py-4">Balance</td>
                  <td class="text-start py-4">--</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>

        <!-- Batches Info -->
        <div class="col-span-12">
          <div class="box bg-gray-50 rounded-md">
            <PrintLayout>
              <div class="table-responsive">
                <table class="table table-striped table-hover table-bordered whitespace-nowrap min-w-full">
                  <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">

                    <tr>

                      <th colspan="6" class="border px-2 text-start">
                        <div class="w-full flex justify-between">
                          <h6>Batches Info</h6>
                          <button   v-if="can('batch-add')"  @click.prevent="openCreateModal"
                            class="ti-btn ti-btn-primary-full py-2 px-3 font-medium text-sm">
                            <i class="ti ti-plus text-[0.8rem]"></i>
                          </button>
                        </div>
                      </th>
                    </tr>
                  </thead>
                  <tbody>
                    <tr>
                      <td class="border px-2 text-start">SN</td>
                      <th class="border px-2 text-start">Batch</th>
                      <th class="border px-2 text-start">Start Date</th>
                      <th class="border px-2 text-start">End Date</th>
                      <th class="border px-2 text-end">Profit</th>
                      <th class="border px-2 text-end">Status</th>
                    </tr>
                    <tr v-for="(batch, index) in batches" :key="batch.id"
                      class="hover:bg-gray-200 dark:hover:bg-gray-800">
                      <td class="border px-2">{{ index + 1 }}</td>
                      <td class="border px-2">
                        <a :href="`/batches/${batch.id}`" target="_blank"
                          class="text-primary hover:text-primary dark:text-primary truncate">
                          {{ batch.batch_title || 'N/A' }}

                        </a>
                      </td>
                      <td class="border px-2">{{ formatDate(batch.batch_start_date) }}</td>
                      <td class="border px-2">{{ formatDate(batch.batch_end_date) }}</td>
                      <td class="border px-2 text-end">
                        {{batchProfits.find(p => p.batch_id === batch.id)?.gross_profit ?? 0}}
                      </td>
                      <td class="border px-2 text-end">
                        <span>{{ batch.status == 1 ? 'Active' : '' }}</span>
                      </td>
                    </tr>
                    <tr v-if="batches.length === 0" class="hover:bg-gray-200 dark:hover:bg-gray-800">
                      <td colspan="6" class="text-center py-4">No batches found for this shade.</td>
                    </tr>
                  </tbody>
                  <tfoot>
                    <tr class="bg-gray-200 font-semibold dark:bg-gray-700">
                      <td colspan="4" class="border px-2 text-right">Total Profit</td>
                      <td class="border px-2 text-end">
                        {{batchProfits.reduce((total, p) => total + (p.gross_profit || 0), 0)}}
                      </td>
                      <td class="border px-2"></td>
                    </tr>
                  </tfoot>
                </table>
              </div>
            </PrintLayout>
          </div>
        </div>
      </div>
    </div>

    <MyModal size="lg" v-model="showCreateModal" :title="editing ? 'Edit Batch' : 'Add Batch'"
      :submit="editing ? submitEditForm : submitCreateForm" :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="grid md:grid-cols-4 gap-4">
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
import { Head } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue'
import PrintLayout from '../Print/PrintLayout.vue'
import { usePage } from '@inertiajs/vue3';
import { format } from 'date-fns'
import MyModal from '@/Components/MyModal.vue'
import Alert from '@/Components/Alert.vue'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'





const page = usePage();
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)
const data = page.props.data;
const currencySymbol = page.props.appSettings.currency;

const formatDate = (date) => {
  if (!date) return 'N/A';
  const d = new Date(date);
  return `${d.getDate()}-${d.getMonth() + 1}-${d.getFullYear()}`;
};

const props = defineProps({
  shade: Object,
  batches: Array,
  batchProfits: Array,
  shadeCount: Number,
})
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

const showFilter = ref(false)
const showCreateModal = ref(false)
const isSubmit = ref(false)
const editing = ref(false)
const selectedType = ref(null)


const form = reactive({
  id: null,
  shade_id: props.shade?.id,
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

// Production types and statuses
const types = [
  { value: 'broiler', label: 'Broiler' },
  //{ value: 'layer', label: 'Layer' },
  { value: 'egg', label: 'Egg' },
]

function openCreateModal() {
  editing.value = false
  showCreateModal.value = true
  //selectedShade.value = null
  selectedType.value = null
  //selectedStatus.value = statuses.find(s => s.value === 1) // Default to Active
  Object.assign(form, {
    id: null,
    shade_id: props.shade?.id,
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
  //selectedShade.value = props.shade.find(s => s.id === batch.shade_id) || null
  selectedType.value = types.find(t => t.value === batch.production_item_type) || null
  //selectedStatus.value = statuses.find(s => s.value === batch.status) || null
  showCreateModal.value = true
}

function submitCreateForm() {
  isSubmit.value = true
  router.post(route('batches.store'), form, {
    onFinish: () => { isSubmit.value = false; showCreateModal.value = false }
  })
}

watch(selectedType, (val) => {
  form.production_item_type = val?.value || null
})

// Watch start date and recalc
watch(
  () => form.batch_start_date,
  (newStart) => {
    form.batch_end_date = calculateEndDate(newStart, form.batch_duration);
  },
  { immediate: true } // calculate immediately at init
);

</script>

<style scoped></style>
