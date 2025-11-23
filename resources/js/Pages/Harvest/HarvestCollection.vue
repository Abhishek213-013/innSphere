<template>
  <Head title="HarvestCollection" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('harvestCollection') }} 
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
            href="/egg-collections">
            {{ $t('harvestCollection') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
                     
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/egg-sales">
            {{ $t('harvestSale') }}
          </a>
        </li>        
      </ol>
    </div>
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('harvestCollectionList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('harvest-add')" @click.prevent="openCreateModal" type="button"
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
        <!-- Filter block with transition -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Shade</label>
                <Multiselect v-model="filter.shade" :options="props.shades" label="shade_name" track-by="id"
                  placeholder="Select Shade" />
              </div>
              <div>
                <label class="form-label">Batch</label>
                <Multiselect v-model="filter.batch" :options="props.batches" label="batch_name" track-by="id"
                  placeholder="Select Batch" />
              </div>
              <div>
                <label class="form-label">From Date</label>
                <input type="date" v-model="filter.from" class="form-control" />
              </div>
              <div>
                <label class="form-label">To Date</label>
                <input type="date" v-model="filter.to" class="form-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th>SN</th>
                  <th>Date</th>
                  <th>Shade</th>
                  <th>Batch</th>
                  <th>Product</th>
                  <th>Category</th>
                  <th>Quantity</th>
                  <th>Live Chickens</th>
                  <th scope="row" class="text-end">Collected By</th>
                  <!--<th class="no-print">Actions</th>-->
                </tr>
              </thead>
              <tbody>
                <tr v-for="(collection, index) in eggCollections" :key="collection.id">
                  <td>{{ index + 1 }}</td>
                  <td>{{ formatDate(collection.egg_collection_date) }}</td>
                  <td>{{ collection.shade?.shade_name }}</td>
                  <td>{{ collection.batch?.batch_title || 'N/A' }}</td>
                  <td>{{ collection.product?.product_name || 'N/A' }}</td>
                  <td>{{ collection.egg_category }}</td>
                  <td>{{ collection.egg_collection_quantity }}</td>
                  <td>{{ collection.egg_collection_on_live_chicken }}</td>
                  <td>{{ collection.egg_collection_by?.party_name }}</td>
                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>

      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>

    <MyModal size="lg" class="no-print" v-model="showCreateModal" title="Add Harvest Collection"
      :submit="submitCreateForm" :submitBtn="true" :closeBtn="true">

      <div class="grid grid-cols-12 gap-3">
        <div class="md:col-span-6">
          <label class="form-label block required">Shade</label>
          <Multiselect required v-model="selectedShade" :options="props.shades" label="shade_name" track-by="id"
            placeholder="Select Shade" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block required">Batch</label>
          <Multiselect required v-model="selectedBatch" :options="filteredBatches"
            :custom-label="batch => `${batch.batch_title} (Type: ${batch.production_item_type})  `" label="batch_title"
            track-by="id" placeholder="Select Batch" />
        </div>
        <div class="md:col-span-4">
          <label class="form-label block required">Product</label>
          <Multiselect required v-model="selectedProduct" :options="props.products" label="product_name" track-by="id"
            placeholder="Select Shade" />
        </div>

        <div class="md:col-span-4" v-if="selectedProduct?.product_name?.toLowerCase() == 'egg'">
          <label class="form-label block required">Egg Category</label>
          <Multiselect required v-model="createForm.egg_category" mode="single" :close-on-select="true"
            :options="eggCategories" :searchable="true" placeholder="Select Category" />
        </div>
        <div class="md:col-span-4" v-if="selectedProduct?.product_name?.toLowerCase() == null">
          <label class="form-label block ">Category</label>
          <Multiselect v-model="createForm.egg_category" mode="single" :close-on-select="true" :options=[]
            :searchable="true" placeholder="Select Category" />
        </div>

        <div class="md:col-span-4"
          v-if="selectedProduct?.product_name?.toLowerCase() != 'livestock' && selectedProduct?.product_name?.toLowerCase() != 'layer'">
          <label class="form-label block">Quantity</label>
          <input type="number" v-model="createForm.egg_collection_quantity" class="form-control" min="0"
            max="9999999" />
        </div>
        <div class="md:col-span-4"
          v-if="selectedProduct?.product_name?.toLowerCase() == 'livestock' || selectedProduct?.product_name?.toLowerCase() == 'layer'">
          <label class="form-label block">Live Chickens</label>
          <input type="number" v-model="createForm.egg_collection_on_live_chicken" class="form-control" min="0"
            max="9999999" />
        </div>
        <div class="md:col-span-4"
          v-if="selectedProduct?.product_name?.toLowerCase() == 'livestock' || selectedProduct?.product_name?.toLowerCase() == 'layer'">
          <label class="form-label block">Weight</label>
          <input type="number" v-model="createForm.egg_collection_quantity" class="form-control" min="0" />
        </div>

        <div class="md:col-span-4">
          <label class="form-label block required">Field Officer</label>
          <Multiselect required v-model="selectedOfficer" :options="props.officers" :custom-label="option => option.officer.party_name || 'N/A'" track-by="id"
            placeholder="Select Field Officer" />
        </div>
        <div class="md:col-span-4">
          <label class="form-label block required">Collection Date</label>
          <input type="datetime-local" required v-model="createForm.egg_collection_date" class="form-control" />
        </div>
        <div class="md:col-span-4">
          <label class="form-label block required">Collected By</label>
          <Multiselect required v-model="selectedCollector" :options="props.parties" label="party_name" track-by="id"
            placeholder="Select Collector" />
        </div>
        <!--{{ selectedProduct }}-->



      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, watch, computed } from 'vue'
import { router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import PrintLayout from '../Print/PrintLayout.vue';
import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
const page = usePage()
const appSettings = page.props.appSettings
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}
function getCurrentDateTimeLocal() {
  const now = new Date();
  const offset = now.getTimezoneOffset();
  const localTime = new Date(now.getTime() - offset * 60 * 1000);
  return localTime.toISOString().slice(0, 16); // YYYY-MM-DDTHH:MM
}
function padToSixDigits(num) {
  return num.toString().padStart(6, '0');
}



const props = defineProps({
  eggCollections: Array,
  shades: Array,
  batches: Array,
  users: Array,
  officers: Array,
  parties: Array,
  products: Array,
})

const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);


const filter = reactive({
  shade: null,
  batch: null,
  from: '',
  to: '',
});

const selectedShade = ref(null);
const selectedProduct = ref(null);
const selectedBatch = ref(null);
const selectedOfficer = ref(null);
const selectedCollector = ref(null);
const eggCategories = ref(['A', 'B', 'C', 'D', 'E', 'F']);

const createForm = reactive({
  shade_id: '',
  product_id: '',
  batch_id: '',
  meat_weight: '',
  field_officer_id: '',
  egg_collection_date: getCurrentDateTimeLocal(),
  egg_category: '',
  egg_collection_quantity: '',
  egg_collection_on_live_chicken: '',
  egg_collection_by: '',

});

const openCreateModal = () => {
  Object.assign(createForm, {
    shade_id: '',
    product_id: '',
    batch_id: '',
    meat_weight: '',
    field_officer_id: '',
    egg_collection_date: getCurrentDateTimeLocal(),
    egg_category: '',
    egg_collection_quantity: '',
    egg_collection_on_live_chicken: '',
    egg_collection_by: '',

  });
  showCreateModal.value = true;
}

const printPage = () => {
  window.print();
}

const applyFilter = () => {
  router.get(route('egg-collections.index'), {
    shade_id: filter.shade?.id,
    //product_id: filter.product.id,
    batch_id: filter.batch?.id,
    from: filter.from,
    to: filter.to,
  }, { preserveState: true });
}

const resetFilter = () => {
  filter.shade = null;
  filter.batch = null;
  filter.from = '';
  filter.to = '';
  router.get(route('egg-collections.index'), {}, { preserveState: true });
}

const submitCreateForm = () => {
  isSubmit.value = true;
  router.post(route('egg-collections.store'), createForm, {
    onSuccess: () => {
      showCreateModal.value = false;
      resetForm();
    },
    onError: () => {
      isSubmit.value = false;
    },
  });
}

const resetForm = () => {
  selectedShade.value = null;
  selectedProduct.value = null;

  selectedBatch.value = null;
  selectedOfficer.value = null;
  selectedCollector.value = null;
  Object.keys(createForm).forEach(key => createForm[key] = '');
}

const deleteData = (id) => {
  router.delete(route('egg-collections.destroy', id));
}



watch(selectedShade, (val) => {
  createForm.shade_id = val?.id || null;
});
watch(selectedProduct, (val) => {
  createForm.product_id = val?.id || null;
});
watch(selectedBatch, (val) => {
  createForm.batch_id = val?.id || null;
});
watch(selectedOfficer, (val) => {
  createForm.field_officer_id = val?.id || null;
});
watch(selectedCollector, (val) => {
  createForm.egg_collection_by = val?.id || null;
});


const filteredBatches = computed(() => {
  if (!selectedShade.value) return []
  return props.batches.filter(batch => batch.shade_id == selectedShade.value.id)
})


</script>

<style scoped>
/* Slide-fade transition */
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