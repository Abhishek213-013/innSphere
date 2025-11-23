<template>
  <Head title="ShadeStore Log" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('shadeStoreLog') }} 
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
            href="/stores">
            {{ $t('store') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/store-logs">
            {{ $t('storeLog') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/shade-store">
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
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/sale_invoices">
            {{ $t('sale') }}
          </a>
        </li>        
      </ol>
    </div>
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('shadeStoreLogRecords') }}</div>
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
        <!-- Filter block with transition -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Shade</label>
                <Multiselect v-model="selectedShade" :options="props.shades" track-by="id" label="name"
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
                  <th class="text-start">SN</th>
                  <th class="text-start">Shade</th>
                  <th class="text-start">Batch</th>
                  <th class="text-start">Product</th>
                  <th class="text-start">Reference</th>
                  <th class="text-start">In Qty</th>
                  <th class="text-start">Out Qty</th>
                  <th class="text-start">Buy Price</th>
                  <th class="text-start">Sale Price</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(log, index) in props.logs" :key="log.id" class="border-b border-defaultborder">
                  <th scope="row" class="text-start">{{ index + 1 }}</th>
                  <td>{{ log.shade?.shade_name || 'N/A' }}</td>
                  <td>{{ log.batch?.batch_title || log.batch_id }}</td>
                  <td>{{ log.product?.product_name }}</td>
                  <td>{{ log.shade_store_log_reference }}</td>
                  <td>{{ log.shade_store_log_in_quantity }}</td>
                  <td>{{ log.shade_store_log_out_quantity }}</td>
                  <td>{{ log.shade_average_buy_price }}</td>
                  <td>{{ log.shade_sale_inv_item_price }}</td>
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
import { ref, reactive, watch } from 'vue';
import { Link, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';

// Receive props from Inertia
const props = defineProps({
  logs: {
    type: Array,
    required: true,
  },
  shades: {
    type: Array,
    required: true,
  },
  filters: {
    type: Object,
    default: () => ({}),
  },
});

// Filter state
const selectedShade = ref(null);
const filters = reactive({
  shade_id: props.filters?.shade_id || null,
  date_from: props.filters?.date_from || '',
  date_to: props.filters?.date_to || '',
});
const showFilter = ref(false);

// Watch for changes in selectedShade
watch(selectedShade, (val) => {
  filters.shade_id = val?.id || null;
});

// Methods
const printPage = () => {
  window.print();
};

const applyFilters = () => {
  router.get(route('shade-store-log.index'), filters, {
    preserveState: true,
    preserveScroll: true,
  });
};

const resetFilters = () => {
  selectedShade.value = null;
  filters.shade_id = null;
  filters.date_from = '';
  filters.date_to = '';
  router.get(route('shade-store-log.index'), {}, {
    preserveState: true,
    preserveScroll: true,
  });
};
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