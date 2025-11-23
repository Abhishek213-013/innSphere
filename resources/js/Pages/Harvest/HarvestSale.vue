<template>

  <Head title="HarvestSale" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('harvestSale') }}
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
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/egg-collections">
            {{ $t('harvestCollection') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>

        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/egg-sales">
            {{ $t('harvestSale') }}
          </a>
        </li>
      </ol>
    </div>
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('harvestSaleList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button v-if="can('harvest-product-sale-add')" @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <!--<button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i> Filter
          </button>-->
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i> Print
          </button>
        </div>
      </div>

      <div class="box-body">
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="createForm-label">Shade</label>
                <Multiselect v-model="filter.shade" :options="props.shades" label="shade_name" track-by="id"
                  placeholder="Select Shade" />
              </div>
              <div>
                <label class="createForm-label">Batch</label>
                <Multiselect v-model="filter.batch" :options="props.batches" label="batch_name" track-by="id"
                  placeholder="Select Batch" />
              </div>
              <div>
                <label class="createForm-label">From Date</label>
                <input type="date" v-model="filter.from" class="createForm-control" />
              </div>
              <div>
                <label class="createForm-label">To Date</label>
                <input type="date" v-model="filter.to" class="createForm-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button @click.prevent="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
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
                  <th>Customer</th>
                  <th>Category</th>
                  <th>Quantity</th>
                  <th class="text-end">Sell By</th>
                  <!--<th scope="row" class="text-end">Deliverd By</th>-->
                </tr>
              </thead>
              <tbody>
                <tr v-for="(sale, index) in eggSale" :key="sale.id">
                  <td>{{ index + 1 }}</td>
                  <td>
                    <!--{{ formatDate(sale?.egg_sale_date) }}-->
                    <a @click="can('harvest-product-sale-view') && viewInvoice(sale.id)" target="_blank"
                      class="text-primary hover:text-primary dark:text-primary truncate">
                      <div>
                        <div class="leading-none pb-1">
                          <span class="font-extrabold">H-INV-{{ padToSixDigits(sale.id) }}</span>
                        </div>
                        <div class="leading-none">
                          <span class="text-[0.6875rem] font-bold"> </span> <span class="text-[0.6875rem] ">{{
                            formatDate(sale?.egg_sale_date) }}</span>
                        </div>
                      </div>
                    </a>


                  </td>
                  <td>{{ sale.shade?.shade_name }}</td>
                  <td>{{ sale.batch?.batch_title || 'N/A' }}</td>
                  <td>{{ sale.product?.product_name || 'N/A' }}</td>
                  <td>{{ sale.party?.party_name }}</td>
                  <td>{{ sale.egg_sale_category }}</td>
                  <td>{{ sale.egg_sale_quantity }}</td>
                  <td class="text-end">{{ sale.seller.name }}</td>
                  <!--<td>{{ sale.delivery_by?.name || 'Pending' }}</td>-->
                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>

      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>

    <MyModal size="lg" class="no-print" v-model="showCreateModal" title="Add Harvest Sale" :submit="submitCreateForm"
      :submitBtn="true" :closeBtn="true">
      <!--{{ selectedShade }}-->
      <div class="grid grid-cols-12 gap-3">
        <div class="md:col-span-4">
          <label class="form-label block required">Shade</label>
          <Multiselect required v-model="selectedShade" :options="props.shades" label="shade_name" track-by="id"
            placeholder="Select Shade" />
        </div>
        <div class="md:col-span-4">
          <label class="form-label block required">Batch</label>
          <Multiselect required v-model="selectedBatch" :options="filteredBatches"
            :custom-label="batch => `${batch.batch_title} (Type: ${batch.production_item_type})  `" track-by="id"
            placeholder="Select Batch" />
        </div>
        <div class="md:col-span-4">
          <label class="form-label block required">Sale Date</label>
          <input required type="datetime-local" v-model="createForm.egg_sale_date" class="form-control" />
        </div>
        <div class="md:col-span-4">
          <label class="form-label block required">Customer</label>
          <Multiselect required v-model="selectedCustomer" :options="props.parties" label="party_name" track-by="id"
            placeholder="Select Field Officer" />
        </div>
        <div class="md:col-span-4">
          <label class="form-label block required">Sell By</label>
          <Multiselect required v-model="selectedSeller" :options="props.users" label="name" track-by="id"
            placeholder="Select Collector" />
        </div>
        <div class="md:col-span-4">
          <label class="form-label block required">Product</label>
          <Multiselect required v-model="selectedProduct" :options="broilarProducts" label="product_name" track-by="id"
            placeholder="Select Shade" />
        </div>
        <!--<div v-if="selectedProduct?.product_name?.toLowerCase() == 'egg'" class="md:col-span-4">
          <label class="form-label block required">Egg Category</label>
          <Multiselect required v-model="selectedType" mode="single" :close-on-select="true" :options="eggCategories"
            :searchable="true" placeholder="Select Category" />
        </div>-->
        <div class="md:col-span-4" v-if="selectedProduct?.product_name?.toLowerCase() != 'egg'">
          <label class="form-label block">Stock</label>
          <input disabled type="number" v-model="stock" class="form-control" min="1" />
        </div>
        <div class="md:col-span-4" v-if="selectedProduct?.product_name?.toLowerCase() != 'egg'">
          <label class="form-label block required">Quantity</label>
          <input type="number" required :max="stock" @input="updateAmount()" v-model="createForm.egg_sale_quantity"
            class="form-control" min="1" />
        </div>
        <div class="md:col-span-4" v-if="selectedProduct?.product_name?.toLowerCase() != 'egg'">
          <label class="form-label block">Weight</label>
          <input type="number" step="0.01" @input="updateAmount()" v-model="createForm.meat_weight" class="form-control"
            min="0" />
        </div>
        <div class="md:col-span-6" v-if="selectedProduct?.product_name?.toLowerCase() != 'egg'">
          <label class="form-label block">Sale Rate</label>
          <input type="number" step="0.01" @input="updateAmount()" v-model="createForm.egg_sale_rate"
            class="form-control" min="0" />
        </div>
        <div class="md:col-span-6" v-if="selectedProduct?.product_name?.toLowerCase() != 'egg'">
          <label class="form-label block">Total Amount</label>
          <input type="number" v-model="createForm.egg_sale_collection_amount" class="form-control" step="0.01" min="0"
            max="9999999" />
        </div>


        <div class="col-span-12" v-if="selectedProduct?.product_name?.toLowerCase() === 'egg'">
          <table class="w-full border border-gray-300 mt-3">
            <thead class="bg-gray-100">
              <tr>
                <th class="border px-2 py-1">SN</th>
                <th class="border px-2 py-1">Category</th>
                <th class="border px-2 py-1">Stock</th>
                <th class="border px-2 py-1">Quantity</th>
                <th class="border px-2 py-1">Rate</th>
                <th class="border px-2 py-1">Total</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(row, index) in tableWithTotals" :key="row.category">
                <td class="border px-2 py-1 text-center">{{ index + 1 }}</td>
                <td class="border px-2 py-1 text-center">{{ row.category }}</td>
                <td class="border px-2 py-1 text-center">{{ row.stock }}</td>
                <td class="border px-2 py-1">
                  <input type="number" v-model.number="stockTable[index].quantity"
                    class="w-full border rounded px-1 py-0.5" />
                </td>
                <td class="border px-2 py-1">
                  <input step="0.01" type="number" v-model.number="stockTable[index].rate"
                    class="w-full border rounded px-1 py-0.5" />
                </td>
                <td class="border px-2 py-1 text-right">{{ row.total }}</td>
              </tr>
              <tr class="font-bold bg-gray-50">
                <td colspan="3" class="border px-2 py-1 text-right">Total Quantity</td>
                <td class="border px-2 py-1 text-right">{{ totalEgg }}</td>

                <td class="border px-2 py-1 text-right">Grand Total</td>
                <td class="border px-2 py-1 text-right">{{ grandTotal }}</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </MyModal>


    <MyModal size="md" class="no-print" v-model="showDeliveryModal" title="Delivery Details"
      :submit="submitDeliveryForm" :submitBtn="true" :closeBtn="true">
      <div class="grid grid-cols-12 gap-3">
        <div class="md:col-span-12">
          <label class="form-label block">Delivered By</label>
          <Multiselect v-model="selectedDeliveredBy" :options="props.users" label="name" track-by="id"
            placeholder="Select" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block">Delivered Quantity</label>
          <input type="number" v-model="deliveryInfo.egg_sale_delivery_quantity" class="form-control" min="0" />
        </div>
        <div class="md:col-span-6">
          <label class="form-label block">Delivery Date</label>
          <input type="datetime-local" v-model="deliveryInfo.egg_sale_delivery_date" class="form-control" />
        </div>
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
import { format } from "date-fns";
import PrintLayout from '../Print/PrintLayout.vue';
import { usePage } from '@inertiajs/vue3'

const stockTable = ref([]);
const props = defineProps({
  eggSale: Array,
  shades: Array,
  batches: Array,
  users: Array,
  parties: Array,
  products: Array,
  bankAccount: Array,
})
const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const appSettings = page.props.appSettings

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}

const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);
const showDeliveryModal = ref(false)
const selectedAccForBank = ref();
const selectedAccForMfs = ref()
const bankMethods = ['transfer', 'cheque'];
const mfsTypes = ['bkash', 'nagad', 'rocket'];
const selectedProduct = ref(null);
const productType = ref();

const filter = reactive({
  shade: null,
  batch: null,
  from: '',
  to: '',
});

const viewInvoice = (id) => {
  window.open(`/egg-sales/${id}`, '_blank')
};

const padToSixDigits = (num) => {
  return num.toString().padStart(6, '0');
};


function getCurrentDateTimeLocal() {
  const now = new Date();
  const offset = now.getTimezoneOffset();
  const localTime = new Date(now.getTime() - offset * 60 * 1000);
  return localTime.toISOString().slice(0, 16); // YYYY-MM-DDTHH:MM
}

const selectedShade = ref(null);
const selectedType = ref(null)
const selectedBatch = ref(null);
const selectedCustomer = ref(null);
const selectedSeller = ref(null);
const selectedDeliveredBy = ref(null);
const eggCategories = ref(['A', 'B', 'C', 'D', 'E', 'F']);
const stock = ref()
const price = ref()
const filteredProducts = ref()

const createForm = reactive({
  shade_id: '',
  batch_id: '',
  party_id: '',
  product_id: '',
  egg_sale_date: getCurrentDateTimeLocal(),
  egg_sale_category: '',
  egg_sale_quantity: '',
  meat_weight: '',
  egg_sale_collection_amount: '',
  egg_sale_by: '',
  egg_sale_rate: '',
  egg_sale_details: [],
  type: '',
  grandTotal: 0,
  avgRate: 0,

});

const deliveryInfo = reactive({
  id: '',
  egg_sale_delivery_by: '',
  egg_sale_delivery_date: '',
  egg_sale_delivery_quantity: '',
})

const openCreateModal = () => {
  resetForm()
  showCreateModal.value = true;
}

const openDeliveryModal = (item) => {
  deliveryInfo.id = item.id
  console.log(item)
  showDeliveryModal.value = true;
}

const printPage = () => {
  window.print();
}

const applyFilter = () => {
  router.get(route('egg-sales.index'), {
    shade_id: filter.shade?.id,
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
  router.get(route('egg-sales.index'), {}, { preserveState: true });
}

const submitCreateForm = () => {
  //alert(createForm.type);
  isSubmit.value = true;
  if (createForm.type == 'egg') {
    router.post(route('egg-sale-store'), createForm, {
      onSuccess: () => {
        showCreateModal.value = false;
        resetForm();
      },
      onError: () => {
        isSubmit.value = false;
      },
    });
  } else {
    router.post(route('egg-sales.store'), createForm, {
      onSuccess: () => {
        showCreateModal.value = false;
        resetForm();
      },
      onError: () => {
        isSubmit.value = false;
      },
    });
  }
}

const submitDeliveryForm = () => {
  isSubmit.value = true;
  router.post(route('egg-sale-deliver.deliver'), deliveryInfo, {
    onSuccess: () => {
      showDeliveryModal.value = false;
      resetForm();
    },
    onError: () => {
      isSubmit.value = false;
    },
  });
}

const resetForm = () => {
  selectedShade.value = null;
  selectedBatch.value = null;
  selectedCustomer.value = null;
  selectedSeller.value = null;
  selectedAccForMfs.value = null;
  selectedAccForBank.value = null;
  selectedProduct.value = null;


  price.value = null;
  stock.value = null;
  Object.assign(createForm, {
    shade_id: '',
    batch_id: '',
    product_id: '',
    party_id: '',
    egg_sale_date: getCurrentDateTimeLocal(),
    egg_sale_category: '',
    egg_sale_quantity: '',
    meat_weight: '',
    egg_sale_collection_amount: '',
    egg_sale_by: '',
    egg_sale_rate: '',
    egg_sale_details: [],
    type: '',
    grandTotal: 0,
    totalEgg: 0,
    avgRate: 0,

    isBank: false,
    isMfs: false,
    isCash: true,
    cash: {
      date: getCurrentDateTimeLocal(),
      amount: 0,
    },
    mfs: {
      type: '',
      date: getCurrentDateTimeLocal(),
      amount: 0,
      transaction_number: '',
      receiver_number: '',
      receiver_account_id: '',
      client_number: '',
    },
    bank: {
      method: '',
      receiver_account_id: null,
      amount: 0,
      date: getCurrentDateTimeLocal(),
      client_bank_name: '',
      client_bank_account: '',
      transaction_number: '',
      cheque_number: '',
    },
  });
}

const deleteData = (id) => {
  router.delete(route('egg-sales.destroy', id));
}

watch(selectedShade, (val) => {
  createForm.shade_id = val?.id || null;
  createForm.egg_sale_rate = val?.shade_last_sale_price || null;
  stock.value = null
  price.value = val?.shade_last_sale_price


});

watch(selectedType, (val) => {
  const eggProduct = filteredProducts.value?.find(
    (p) => p.product_name.toLowerCase() == 'egg'
  );
  createForm.egg_sale_category = val;
  stock.value = eggProduct?.egg_quantities_by_type[val] || 0;
})



watch(selectedProduct, (val) => {
  createForm.product_id = val?.id || null;
  createForm.egg_sale_category = null;
  productType.value = val?.product_name

  const saleProduct = filteredProducts.value?.find(
    (p) => p.product_id == val?.id
  );

  if (val?.product_name?.toLowerCase() != 'egg') {
    stock.value = saleProduct?.egg_quantity
    createForm.type = ''

  } else {
    stockTable.value = eggCategories.value.map((cat) => ({
      category: cat,
      stock: saleProduct?.egg_quantities_by_type?.[cat] ?? 0,
      quantity: 0,
      rate: 0,
    }));
    createForm.type = 'egg'
  }
});

watch(
  stockTable,
  (rows) => {
    rows.forEach((row) => {
      row.total = row.quantity * row.rate;
    });

    // Sync into form
    createForm.egg_sale_details = rows
      .filter((row) => row.quantity > 0) // only include meaningful entries
      .map((row) => ({
        category: row.category,
        stock: row.stock,
        quantity: row.quantity,
        rate: row.rate,
        total: row.total,
      }));
  },
  { deep: true }
);

watch(stockTable, (newVal) => {
  const totalQty = newVal.reduce((sum, row) => sum + (row.quantity || 0), 0);
  const totalAmount = newVal.reduce((sum, row) => sum + ((row.quantity || 0) * (row.rate || 0)), 0);
  createForm.avgRate = totalQty ? totalAmount / totalQty : 0;
}, { deep: true, immediate: true });

// 🟢 Grand total
const grandTotal = computed(() =>
  stockTable.value.reduce((sum, r) => sum + r.total, 0)
);
const totalEgg = computed(() => {
  return stockTable.value.reduce((sum, row) => sum + (row.quantity || 0), 0);
});

watch(grandTotal, (val) => {
  createForm.grandTotal = val
}, { immediate: true })

watch(totalEgg, (val) => {
  createForm.totalEgg = val
}, { immediate: true })

watch(selectedAccForBank, (val) => {
  createForm.bank.receiver_account_id = val?.id || null;
});

watch(selectedAccForMfs, (val) => {
  createForm.mfs.receiver_account_id = val?.id || null;
});

watch(selectedBatch, (val) => {
  createForm.batch_id = val?.id || null;
  price.value = null
  stock.value = null
  selectedProduct.value = null
  createForm.product_id = null

  if (val?.id) {
    // filter products that belong to this batch
    filteredProducts.value = selectedShade.value?.products?.filter(
      (p) => p.batch_id === val.id
    );
  } else {
    // if no batch selected, show only null batch products
    filteredProducts.value = selectedShade.value?.products?.filter(
      (p) => p.batch_id === null
    );
  }
});

// Calculate totals
const tableWithTotals = computed(() => {
  return stockTable.value.map((row) => ({
    ...row,
    total: row.quantity * row.rate,
  }));
});


watch(selectedCustomer, (val) => {
  createForm.party_id = val?.id || null;
});
watch(selectedSeller, (val) => {
  createForm.egg_sale_by = val?.id || null;
});
watch(selectedDeliveredBy, (val) => {
  deliveryInfo.egg_sale_delivery_by = val?.id || null;
});


const updateAmount = () => {
  console.log(productType.value?.toLowerCase())
  if (productType.value?.toLowerCase() == 'egg') {
    console.log('qtt')
    createForm.egg_sale_collection_amount = createForm.egg_sale_rate * createForm.egg_sale_quantity
  } else {
    console.log('kg')
    createForm.egg_sale_collection_amount = createForm.egg_sale_rate * createForm.meat_weight
  }
}

const filteredBatches = computed(() => {
  if (!selectedShade.value) return []
  return props.batches.filter(batch => batch.shade_id == selectedShade.value.id)
})

const broilarProducts = computed(() => {
  console.log('kefjpew')
  console.log(selectedBatch.value)
  if (!selectedBatch.value) return props.products

  if (selectedBatch.value.production_item_type == 'broiler') {

    return props.products.filter(p => p.product_name != 'Egg')

    //return props.products.filter(p => {
    //  //console.log(p.product_name)

    //  p.product_name == 'Egg'
    //})
  }

  return props.products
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