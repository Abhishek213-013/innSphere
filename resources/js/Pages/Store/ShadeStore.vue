<template>

  <Head title="Shade Store" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('shadeStore') }}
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
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/stores">
            {{ $t('store') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/store-logs">
            {{ $t('storeLog') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/shade-store">
            {{ $t('shadeStore') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/shade-store-log">
            {{ $t('shadeStoreLog') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>

        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/sale_invoices">
            {{ $t('sale') }}
          </a>
        </li>
      </ol>
    </div>
    <!--{{ data }}-->

    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('shadeStoreRecords') }}</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i> Filter
          </button>
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i> Print
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- Filter block with transition -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <!--{{ filters }}-->
              <div>
                <label class="form-label">Khamari</label>
                <Multiselect v-model="selectedKhamari" :options="props.khamari" track-by="id" label="party_name"
                  placeholder="Select Khamari" :searchable="true" />
              </div>
              <div>
                <label class="form-label">Shade</label>
                <Multiselect v-model="selectedShade" :options="filteredShades" track-by="id" label="shade_name"
                  placeholder="Select Shade" :searchable="true" />
              </div>
              <div>
                <label class="form-label">Date From</label>
                <input v-model="filters.date_from" type="date" class="form-control" />
              </div>
              <div>
                <label class="form-label">Date To</label>
                <input v-model="filters.date_to" type="date" class="form-control" />
              </div>
            </div>

            <div class="flex justify-end mt-4 gap-2">

              <button @click="resetFilters" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click="applyFilters" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>
        <PrintLayout>
          <!-- Table always visible -->
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start">Shade</th>
                  <th scope="col" class="text-start">Batch</th>
                  <th scope="col" class="text-start">Product</th>
                  <th scope="col" class="text-start">Min Stock</th>
                  <th scope="col" class="text-start">Avg Buy Price</th>
                  <th scope="col" class="text-start">Avg Sale Price</th>
                  <!--<th scope="col" class="text-start">Avg MRP</th>-->
                  <!--<th scope="col" class="text-start">Avg Wholesale</th>-->
                  <th scope="col" class="text-start">Last Buy Price</th>
                  <!--<th scope="col" class="text-start">Last MRP</th>-->
                  <th scope="col" class="text-start">Last Sale Price</th>
                  <!--<th scope="col" class="text-start">Last Wholesale</th>-->
                  <th scope="col" class="text-start">Stock Quantity</th>
                  <th scope="col" class="text-start">Updated On</th>
                  <th scope="col" class="text-start">Updated By</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="item in props.data" :key="item.id" class="border-b border-defaultborder">
                  <th scope="row" class="text-start">{{ item.shade_name }}</th>
                  <th scope="row" class="text-start">{{ item.batch_title }}</th>
                  <td>{{ item.product_name }}</td>
                  <td>{{ item.shade_minimum_stock_quantity }}</td>
                  <td>{{ item.shade_average_buy_price }}</td>
                  <td>{{ item.shade_average_sale_price }}</td>
                  <!--<td>{{ item.shade_average_mrp }}</td>-->
                  <!--<td>{{ item.shade_average_whole_sale_price }}</td>-->
                  <td>{{ item.shade_last_buy_price ?? 'N/A' }}</td>
                  <!--<td>{{ item.shade_last_mrp ?? 'N/A' }}</td>-->
                  <td>{{ item.shade_last_sale_price ?? 'N/A' }}</td>
                  <!--<td>{{ item.shade_last_whole_sale_price ?? 'N/A' }}</td>-->
                  <td>{{ item.shade_stock_quantity }}</td>
                  <td>{{ item.updated_at }}</td>
                  <td>{{ item.updated_by }}</td>

                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>

      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, watch,computed} from 'vue'
import { useForm, usePage, Link, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import Alert from '@/Components/Alert.vue'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import PrintLayout from '../Print/PrintLayout.vue'
import axios from 'axios'

const props = defineProps({
  data: Array,
  filters: Object,
  shades: Array,
  khamari: Array,
})
const selectedShade = ref(null)
const selectedKhamari = ref(null)


const showFilter = ref(false)
const isSubmit = ref(false)
const showCreateModal = ref(false)
const errors = reactive({})
const branches = ref([])
const products = ref([])

const createForm = reactive({
  branch_id: null,
  shade_id: null,
  product_id: null,
  shade_minimum_stock_quantity: '',
  shade_average_buy_price: '',
  shade_average_sale_price: '',
  shade_average_mrp: '',
  shade_average_whole_sale_price: '',
  shade_stock_quantity: '',
})

const filters = reactive({
  shade_id: props.filters?.shade_id || null,
  date_from: props.filters?.date_from || '',
  date_to: props.filters?.date_to || '',
})

const openCreateModal = async () => {
  try {
    const [branchResponse, productResponse] = await Promise.all([
      axios.get(route('branches.index')),
      axios.get(route('products.index'))
    ])
    branches.value = branchResponse.data
    products.value = productResponse.data
    showCreateModal.value = true
  } catch (error) {
    console.error('Error fetching dropdown data:', error)
  }
}

const applyFilters = () => {
  router.get(route('shade-store.index'), filters, {
    preserveState: true,
    preserveScroll: true,
  })
}

const resetFilters = () => {
  Object.assign(filters, {
    shade_id: null,
    date_from: '',
    date_to: '',
  })
  applyFilters()
}

const printPage = () => {
  window.print()
}
//filters.shade_id

watch(selectedShade, (val) => {
  filters.shade_id = val?.id || null;
});
watch(selectedKhamari, (val) => {
  filters.khamari_id = val?.id || null;
});
const submitCreateForm = () => {
  isSubmit.value = true
  router.post(route('shade-store.store'), { ...createForm }, {
    onSuccess: () => {
      showCreateModal.value = false
      isSubmit.value = false
      Object.assign(createForm, {
        branch_id: null,
        shade_id: null,
        product_id: null,
        shade_minimum_stock_quantity: '',
        shade_average_buy_price: '',
        shade_average_sale_price: '',
        shade_average_mrp: '',
        shade_average_whole_sale_price: '',
        shade_stock_quantity: '',
      })
    },
    onError: (errs) => {
      Object.assign(errors, errs)
      isSubmit.value = false
    },
  })
}

function deleteData(id) {
  router.delete(route('shade-store.destroy', id))
}

const filteredShades = computed(() => {
  if (!selectedKhamari.value) return props.shades
  return props.shades.filter(shade => shade.khamari_id === selectedKhamari.value.id)
})

//watch(filters, () => {
//  applyFilters()
//}, { deep: true })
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