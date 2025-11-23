<template>

  <Head title="AccountTransactions" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('journal') }}
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/ac-heads">
            {{ $t('accountHead') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/transaction">
            {{ $t('journal') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/ac-cash-book">
            {{ $t('cashBook') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/bank-books">{{
            $t('bankBook') }}
          </a>
        </li>
      </ol>
    </div>

    <div class="box ">
      <div class="box-header justify-between items-center  no-print">
        <div class="box-title text-lg font-semibold">{{ $t('journalList') }}</div>
        <button  @click.prevent="openCreateModal" type="button"
          class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
          <i class="ti ti-plus text-[0.8rem]"></i>
        </button>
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
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-1 md:grid-cols-4 xl:grid-cols-4 gap-4">
              <div>
                <label class="form-label">Party</label>
                <Multiselect v-model="selectedFilterParty" :options="parties" label="party_name" track-by="id"
                  placeholder="Select Party" />
              </div>
              <div class="col-span-2">
                <label class="form-label">Head</label>
                <Multiselect v-model="selectedFilterHead" :options="heads" label="name" track-by="id"
                  placeholder="Select Head" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">

              <button @click="resetFilters" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button> <button @click="applyFilters" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>

        <!-- Table -->
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th class="text-start">SN</th>
                  <th class="text-start">Date</th>
                  <th class="text-start">Type</th>
                  <th class="text-start">Party</th>
                  <th class="text-start">Head</th>
                  <th class="text-end">DR</th>
                  <th class="text-end">CR</th>
                </tr>
              </thead>
              <tbody>
                <template v-for="(journal, jIndex) in data" :key="journal.id">
                  <tr v-for="(item, iIndex) in journal.items" :key="item.id" class="border-b border-defaultborder">
                    <!-- Only show SN and Date on first row of each journal -->
                    <td v-if="iIndex === 0" :rowspan="journal.items.length" class="align-top">
                      {{ jIndex + 1 }}
                    </td>
                    <td v-if="iIndex === 0" :rowspan="journal.items.length" class="align-top">
                      {{ journal.posting_date }}
                    </td>
                    <td v-if="iIndex === 0" :rowspan="journal.items.length" class="align-top">
                      {{ journal.entry_type }}
                    </td>

                    <!-- Party -->
                    <td>{{ item.party?.party_name ?? '-' }}</td>

                    <!-- Head -->
                    <td>{{ item.head?.name ?? '-' }}</td>

                    <!-- DR / CR -->
                    <td class="text-end">{{ item.dr ?? 0 }}</td>
                    <td class="text-end">{{ item.cr ?? 0 }}</td>
                  </tr>

                  <!-- Journal total row -->
                  <tr class="bg-gray-100 font-semibold">
                    <td colspan="5" class="text-end">Total</td>
                    <td class="text-end">{{ journal.total_dr }}</td>
                    <td class="text-end">{{ journal.total_cr }}</td>
                  </tr>
                </template>
              </tbody>

            </table>
          </div>
        </PrintLayout>
      </div>
    </div>
    <MyModal size="lg" v-model="showJournalModal" title="Create Journal Voucher" :submit="submitJournal"
      :submitBtn="true" :closeBtn="true" :submit-disabled="!canSubmit">
      <div class="grid grid-cols-12 gap-3">
        <!-- Journal Type -->
        <div class="md:col-span-6 col-span-12">
          <label class="form-label required">Journal Type</label>
          <input readonly type="text" value="Journal entry" class="form-control" required />
        </div>

        <div class="md:col-span-6 col-span-12">
          <label class="form-label required">Company Settings</label>
          <input type="text" v-model="form.company_settings" class="form-control" required />
        </div>

        <div class="md:col-span-6 col-span-12">
          <label class="form-label required">Series</label>
          <input type="text" v-model="form.series" class="form-control" required />
        </div>

        <!-- Date -->
        <div class="md:col-span-6 col-span-12">
          <label class="form-label required">Date</label>
          <input type="date" v-model="form.posting_date" class="form-control" required />
        </div>

        <!-- Journal Table -->
        <div class="col-span-12 mt-4">
          <div class="">
            <table class="table table-bordered min-w-full">
              <thead class="bg-gray-100">
                <tr>
                  <th class="px-2">Note</th>
                  <th class="px-2">Head</th>
                  <th class="px-2">Party Type</th>
                  <th class="px-2">Party</th>
                  <th class="px-2">DR</th>
                  <th class="px-2">CR</th>
                  <th class="px-2">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(row, index) in form.items" :key="index">
                  <td>
                    <textarea v-model="row.note" class="form-control"></textarea>
                  </td>

                  <td>
                    <Multiselect v-model="row.selectedHead" :options="heads" label="name" track-by="id"
                      placeholder="Select Head" required @update:model-value="val => row.head_id = val?.id || null" />
                  </td>

                  <td>
                    <Multiselect v-model="row.selectedPartyType" :options="partyType" label="party_type_title"
                      track-by="id" placeholder="Select Party Type" required @update:model-value="val => {
                        row.party_type_id = val?.id || null
                        row.selectedParty = null
                        row.party_id = null
                      }" />
                  </td>

                  <td>
                    <Multiselect v-model="row.selectedParty"
                      :options="parties.filter(p => p.party_type_id === row.party_type_id)" label="party_name"
                      track-by="id" placeholder="Select Party" required
                      @update:model-value="val => row.party_id = val?.id || null" />
                  </td>

                  <td><input type="number" v-model.number="row.dr" class="form-control" step="0.0001" /></td>
                  <td><input type="number" v-model.number="row.cr" class="form-control" step="0.0001" /></td>
                  <td>
                    <button type="button" class="ti-btn ti-btn-danger ti-btn-sm" :disabled="form.items.length <= 2"
                      @click="removeRow(index)">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </td>
                </tr>
              </tbody>

              <tfoot>
                <tr class="font-semibold bg-gray-100">
                  <td colspan="4" class="text-end">Total:</td>
                  <td class="text-right">
                    {{form.items.reduce((sum, row) => sum + (row.dr || 0), 0).toFixed(2)}}
                  </td>
                  <td class="text-right">
                    {{form.items.reduce((sum, row) => sum + (row.cr || 0), 0).toFixed(2)}}
                  </td>
                  <td></td>
                </tr>
                <tr>
                  <td colspan="7" class="text-end">
                    <button type="button" class="ti-btn ti-btn-primary" @click="addRow">
                      + Add Row
                    </button>
                  </td>
                </tr>
              </tfoot>
            </table>
          </div>
        </div>

        <div class="md:col-span-6 col-span-12">
          <label class="form-label required">Reference Number</label>
          <input type="text" v-model="form.reference_number" class="form-control" />
        </div>

        <!-- Date -->
        <div class="md:col-span-6 col-span-12">
          <label class="form-label required">Total Dr</label>
          <input type="number" :value="totalDr" class="form-control" readonly />
        </div>

        <div class="md:col-span-6 col-span-12">
          <label class="form-label required">Reference Date</label>
          <input type="date" v-model="form.reference_date" class="form-control" />
        </div>

        <!-- Date -->
        <div class="md:col-span-6 col-span-12">
          <label class="form-label required">Total Cr</label>
          <input type="number" :value="totalCr" class="form-control" readonly />
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, watch, computed } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import Multiselect from 'vue-multiselect';
import { format } from 'date-fns';
import 'vue-multiselect/dist/vue-multiselect.css';
import PrintLayout from '../Print/PrintLayout.vue';
import { usePage } from '@inertiajs/vue3';
import MyModal from '@/Components/MyModal.vue';
import Swal from 'sweetalert2';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const appSettings = page.props.appSettings
const currencySymbol = appSettings.currency_symbol
const decimalPoint = appSettings.point_length || 2

const props = defineProps({
  data: Array,
  branches: Array,
  parties: Array,
  partyType: Array,
  heads: Array,
  filters: Object,
});

const showJournalModal = ref(false);
const isSubmit = ref(false)
const selectedFilterHead = ref();
const selectedFilterPartyType = ref();
const selectedFilterParty = ref();

const showFilter = ref(false);

const openCreateModal = () => {
  resetForm()
  showJournalModal.value = true
}

const printPage = () => {
  window.print();
};

// 🔹 Updated form fields
const form = ref({
  entry_type: 'Journal entry',
  company_settings: '',
  series: '',
  posting_date: '',
  reference_number: '',
  reference_date: '',
  total_dr: 0,
  total_cr: 0,
  items: [
    { note: '', selectedPartyType: null, selectedParty: null, selectedHead: null, head_id: null, party_id: null, dr: 0, cr: 0 },
    { note: '', selectedPartyType: null, selectedParty: null, selectedHead: null, head_id: null, party_id: null, dr: 0, cr: 0 },
  ],
});


const resetForm = () => {
  form.value.entry_type = ''
  form.value.company_settings = ''
  form.value.series = ''
  form.value.posting_date = ''
  form.value.reference_number = ''
  form.value.reference_date = ''
  form.value.total_dr = 0
  form.value.total_cr = 0
  form.value.items = [
    { note: '', selectedPartyType: null, selectedParty: null, selectedHead: null, head_id: null, party_id: null, dr: 0, cr: 0 },
    { note: '', selectedPartyType: null, selectedParty: null, selectedHead: null, head_id: null, party_id: null, dr: 0, cr: 0 },
  ]
}

const addRow = () => {
  form.value.items.push({
    note: '',
    selectedPartyType: null,
    selectedParty: null,
    selectedHead: null,
    head_id: null,
    party_id: null,
    dr: 0,
    cr: 0
  });
};

const removeRow = (index) => {
  if (form.value.items.length > 2) {
    form.value.items.splice(index, 1);
  }
};

// 🔹 Computed to check DR = CR and sum > 0
const canSubmit = computed(() => {
  const totalDr = form.value.items.reduce((sum, row) => sum + (row.dr || 0), 0);
  const totalCr = form.value.items.reduce((sum, row) => sum + (row.cr || 0), 0);
  return totalDr === totalCr && totalDr > 0;
});

// 🔹 Watchers for head/party mapping
watch(
  () => form.value.items.map(row => row.selectedHead),
  (newVals) => {
    newVals.forEach((head, index) => {
      form.value.items[index].head_id = head?.id || null
    })
  },
  { deep: true }
)

watch(
  () => form.value.items.map(row => row.selectedParty),
  (newVals) => {
    newVals.forEach((p, index) => {
      form.value.items[index].party_id = p?.id || null
    })
  },
  { deep: true }
)

// 🔹 Filter actions
const applyFilters = () => {
  router.get(route('journal.index'), {
    party_type_id: selectedFilterPartyType.value?.id || null,
    party_id: selectedFilterParty.value?.id || null,
    head_id: selectedFilterHead.value?.id || null,
  }, {
    preserveState: true,
    replace: true
  });
};

const resetFilters = () => {
  applyFilters();
};

// 🔹 Submit journal with updated fields
const submitJournal = () => {
  const totalDr = form.value.items.reduce((sum, row) => sum + (row.dr || 0), 0)
  const totalCr = form.value.items.reduce((sum, row) => sum + (row.cr || 0), 0)

  if (totalDr === 0 || totalCr === 0) {
    Swal.fire({
      icon: 'error',
      title: 'Invalid Entry',
      text: 'Debit and Credit amounts cannot be 0!',
    })
    return
  }

  if (totalDr !== totalCr) {
    Swal.fire({
      icon: 'error',
      title: 'Unbalanced Voucher',
      text: 'Total Debit and Credit must be equal!',
    })
    return
  }

  // Update totals before submit
  form.value.total_dr = totalDr
  form.value.total_cr = totalCr

  isSubmit.value = true
  const payload = {
    entry_type: form.value.entry_type,
    company_settings: form.value.company_settings,
    series: form.value.series,
    posting_date: form.value.posting_date,
    reference_number: form.value.reference_number,
    reference_date: form.value.reference_date,
    total_dr: parseFloat(totalDr),
    total_cr: parseFloat(totalCr),
    items: form.value.items.map(row => ({
      head_id: row.head_id || null,
      party_id: row.party_id || null,
      dr: row.dr || 0,
      cr: row.cr || 0,
      note: row.note || null,
    })),
  }

  router.post(route('journal.store'), payload, {
    onSuccess: () => {
      isSubmit.value = false
      showJournalModal.value = false
    },
    onError: () => {
      isSubmit.value = false
    },
  })
}

const totalDr = computed(() =>
  form.value.items.reduce((sum, row) => sum + (row.dr || 0), 0).toFixed(2)
);

const totalCr = computed(() =>
  form.value.items.reduce((sum, row) => sum + (row.cr || 0), 0).toFixed(2)
);
</script>



<style scoped>
.slide-fade-enter-active,
.slide-fade-leave-active {
  transition: all 0.3s ease;
}

.slide-fade-enter-from {
  opacity: 0;
  transform: translateY(-10px);
}

.slide-fade-enter-to {
  opacity: 1;
  transform: translateY(0);
}

.slide-fade-leave-from {
  opacity: 1;
  transform: translateY(0);
}

.slide-fade-leave-to {
  opacity: 0;
  transform: translateY(-10px);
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