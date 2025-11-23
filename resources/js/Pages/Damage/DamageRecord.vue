<script setup>
import { ref, reactive, computed, watch } from 'vue'
import { useForm, usePage, Link, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import axios from 'axios'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import { format } from "date-fns";
import PrintLayout from '../Print/PrintLayout.vue';
import { Head } from '@inertiajs/vue3';

const page = usePage()
const appSettings = page.props.appSettings
const currencySymbol = appSettings.currency_symbol
const decimalPoints = appSettings.point_length || 2

const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)


const props = defineProps({
  data: Object,
  branches: Array,
  bankAccount: Array,
  party: Array,
  products: Array,
  filters: Array,
});

function getCurrentDateTimeLocal() {
  const now = new Date();
  const offset = now.getTimezoneOffset();
  const localTime = new Date(now.getTime() - offset * 60 * 1000);
  return localTime.toISOString().slice(0, 16); // YYYY-MM-DDTHH:MM
}

const showQP = ref(false)
const quantity = ref(1);
const price = ref(0);
const bankMethods = ['transfer', 'cheque'];
const mfsTypes = ['bkash', 'nagad', 'rocket'];
const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);
const selectedProduct = ref(null);
const selectedSupplier = ref(null);
const selectedStatus = ref(null);
const selectedBranchFilter = ref(null);
const selectedSupplierFilter = ref(null);
const selectedStatusFilter = ref(null);
const errors = reactive({});
const selectedAccForBank = ref();
const createForm = reactive({
  isBank: false,
  isMfs: false,
  isCash: true,
  party_id: null,
  //purchase_chalan_number: '',
  //purhcase_chalan_date: '',
  sale_inv_memo_no: '',
  sale_inv_date: getCurrentDateTimeLocal(),
  transportation_cost: '',
  sale_inv_gross_amount: 0,
  sale_inv_vat_percent: 0,
  sale_inv_vat_amount: 0,
  sale_inv_tax_percent: 0,
  sale_inv_tax_amount: 0,
  sale_inv_gst_percent: 0,
  sale_inv_gst_amount: 0,
  sale_inv_adjustment_up_amount: 0,
  sale_inv_adjustment_down_amount: 0,
  sale_inv_discount_percent: 0,
  sale_inv_discount_amount: 0,
  sale_inv_neet_amount: 0,
  sale_inv_paid_amount: 0,
  sale_inv_due_amount: 0,
  sale_inv_return_amount: 0,
  status: 1,
  items: [],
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
    receiver_account_id: 1,
    client_number: '',
  },
  bank: {
    method: '',
    receiver_account_id: 1,
    amount: 0,
    date: getCurrentDateTimeLocal(),
    client_bank_name: '',
    client_bank_account: '',
    transaction_number: '',
    cheque_number: '',
  },
});

function padToSixDigits(num) {
  return num.toString().padStart(6, '0');
}
const printOp = () => {
  window.print();
}

const showQpFunction = (product) => {
  const existingItem = createForm.items.find(item => item.product_id === product.id);

  if (existingItem) {
    price.value = existingItem.purchase_price;
  } else {
    price.value = product.last_buy_price;
  }

  showQP.value = true;
};
const addProduct = (product, p, q) => {
  if (!product) return;

  console.log(product)

  const existingItemIndex = createForm.items.findIndex(item => item.product_id === product.id);

  if (existingItemIndex !== -1) {
    // Add new quantity to existing quantity
    createForm.items[existingItemIndex].purchase_prduct_quantity += q;
    // Update the price to the new price
    createForm.items[existingItemIndex].purchase_price = p || 0;
  } else {
    // Add new item
    createForm.items.push({
      product_id: product.id,
      product_name: product.product_name,
      purchase_prduct_quantity: q,
      total_quantity: product.stock_quantity || 0,
      purchase_price: p || 0,
      product_sale_price: product.sale_price || 0,
    });
  }

  updateTotals();

  selectedProduct.value = null;
  price.value = 0;
  quantity.value = 1;
  showQP.value = false;
};


const removeProduct = (index) => {
  createForm.items.splice(index, 1);
  updateTotals();
};


const openCreateModal = () => {
  Object.assign(createForm, {
    party_id: null,
    sale_inv_memo_no: '',
    //purhcase_chalan_date: '',
    sale_inv_date: getCurrentDateTimeLocal(),
    sale_inv_gross_amount: 0,
    sale_inv_vat_percent: 0,
    sale_inv_vat_amount: 0,
    sale_inv_tax_percent: 0,
    sale_inv_tax_amount: 0,
    sale_inv_gst_percent: 0,
    sale_inv_gst_amount: 0,
    sale_inv_adjustment_up_amount: 0,
    sale_inv_adjustment_down_amount: 0,
    sale_inv_discount_percent: 0,
    sale_inv_discount_amount: 0,
    sale_inv_neet_amount: 0,
    sale_inv_paid_amount: 0,
    sale_inv_due_amount: 0,
    sale_inv_return_amount: 0,
    status: 1,
    items: [],
    cash: { date: getCurrentDateTimeLocal(), amount: 0 },
    mfs: { type: '', date: getCurrentDateTimeLocal(), amount: 0, transaction_number: '', receiver_number: '', receiver_account_id: 1, client_number: '' },
    bank: {
      method: '',
      receiver_account_id: 1,
      amount: 0,
      date: getCurrentDateTimeLocal(),
      client_bank_name: '',
      client_bank_account: '',
      transaction_number: '',
      cheque_number: '',
    },
  });
  selectedSupplier.value = null;
  //selectedStatus.value = statusOptions[0];
  selectedAccForBank.value = null;
  errors.value = {};
  showCreateModal.value = true;
};

const updateTotals = () => {
  createForm.sale_inv_gross_amount = createForm.items
    .reduce((sum, item) => sum + item.purchase_prduct_quantity * item.purchase_price, 0)
    .toFixed(2);

  const gross = parseFloat(createForm.sale_inv_gross_amount);
  const vat = parseFloat(createForm.sale_inv_vat_amount || 0);
  const tax = parseFloat(createForm.sale_inv_tax_amount || 0);
  const gst = parseFloat(createForm.sale_inv_gst_amount || 0);
  const adjUp = parseFloat(createForm.sale_inv_adjustment_up_amount || 0);
  const adjDown = parseFloat(createForm.sale_inv_adjustment_down_amount || 0);
  const discount = parseFloat(createForm.sale_inv_discount_amount || 0);

  let net = gross + vat + tax + gst + adjUp - adjDown - discount;
  const roundedNet = Math.round(net);

  const roundingDiff = roundedNet - net;
  if (roundingDiff > 0) {
    createForm.sale_inv_adjustment_up_amount = roundingDiff.toFixed(2);
    createForm.sale_inv_adjustment_down_amount = 0;
  } else if (roundingDiff < 0) {
    createForm.sale_inv_adjustment_down_amount = Math.abs(roundingDiff).toFixed(2);
    createForm.sale_inv_adjustment_up_amount = 0;
  } else {
    createForm.sale_inv_adjustment_up_amount = 0;
    createForm.sale_inv_adjustment_down_amount = 0;
  }

  createForm.sale_inv_neet_amount = roundedNet.toFixed(2);
  if (createForm.sale_inv_neet_amount > createForm.sale_inv_paid_amount) {
    createForm.sale_inv_due_amount = createForm.sale_inv_neet_amount - createForm.sale_inv_paid_amount
  }
  else {
    createForm.sale_inv_due_amount = 0;
  }
};

const updatePercent = () => {
  createForm.sale_inv_gross_amount = createForm.items
    .reduce((sum, item) => sum + (item.purchase_prduct_quantity * item.purchase_price), 0)
    .toFixed(2);

  const gross = parseFloat(createForm.sale_inv_gross_amount);
  createForm.sale_inv_vat_amount = ((gross * (parseFloat(createForm.sale_inv_vat_percent) || 0)) / 100).toFixed(2);
  createForm.sale_inv_tax_amount = ((gross * (parseFloat(createForm.sale_inv_tax_percent) || 0)) / 100).toFixed(2);
  createForm.sale_inv_gst_amount = ((gross * (parseFloat(createForm.sale_inv_gst_percent) || 0)) / 100).toFixed(2);
  createForm.sale_inv_discount_amount = ((gross * (parseFloat(createForm.sale_inv_discount_percent) || 0)) / 100).toFixed(2);

  updateTotals();
};

const updatePaidAmount = () => {
  createForm.sale_inv_paid_amount = createForm.cash.amount + createForm.mfs.amount + createForm.bank.amount


  if (createForm.sale_inv_paid_amount > createForm.sale_inv_neet_amount) {
    createForm.sale_inv_return_amount = createForm.sale_inv_paid_amount - createForm.sale_inv_neet_amount
    createForm.sale_inv_due_amount = 0;

  } else {
    createForm.sale_inv_return_amount = 0
    createForm.sale_inv_due_amount = createForm.sale_inv_neet_amount - createForm.sale_inv_paid_amount
  }
}

const printPage = () => {
  window.print();
}

const submitCreateForm = () => {
  isSubmit.value = true;
  router.post(route('damage-create.store'), createForm, {
    onSuccess: () => {
      showCreateModal.value = false;
      isSubmit.value = false;
    },
    onError: (errs) => {
      isSubmit.value = false;
    },
  });
}


function deleteData(id) {
  router.delete(route('route.destroy', id));
}

const resetFilters = () => {
  Object.assign(filters, {
    branch_id: null,
    party_id: null,
    status: null,
    sale_inv_memo_no: '',
  });
  selectedBranchFilter.value = null;
  selectedSupplierFilter.value = null;
  selectedStatusFilter.value = null;
  applyFilters();
};

watch(selectedAccForBank, (val) => {
  createForm.bank.receiver_account_id = val?.id || null;
});

// Watchers for Multiselect
watch(selectedSupplier, (val) => {
  createForm.party_id = val?.id || null;
});
watch(selectedStatus, (val) => {
  createForm.status = val?.value || 1;
});
watch(selectedBranchFilter, (val) => {
  filters.branch_id = val?.id || null;
});
watch(selectedSupplierFilter, (val) => {
  filters.party_id = val?.id || null;
});
watch(selectedStatusFilter, (val) => {
  filters.status = val?.value || null;
});
const viewInvoice = (id) => {
  router.visit(route('damage-records.view', id));
};

const selectedAccForMfs = ref()
watch(selectedAccForMfs, (val) => {
  createForm.mfs.receiver_account_id = val?.id || null;
});

</script>

<template>

  <Head title="DamageRecord" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('damage') }}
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
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/damage">{{
            $t('damage') }}
          </a>
        </li>
      </ol>
    </div>
    <div class="box">
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('damageRecord') }}</div>
        <div class="prism-toggle flex gap-2">
          <button v-if="can('damage-add')"  @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <!--<button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>-->
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>
      <PrintLayout>
        <div class="box-body">
          <!-- Filter block with transition -->
          <transition name="slide-fade">
            <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4  no-print">
              <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
                <div>
                  <label class="form-label">Filter 2</label>
                  <input type="text" class="form-control" />
                </div>

              </div>

              <div class="flex justify-end mt-4 gap-2">

                <button class="ti-btn ti-btn-warning-full px-5 py-2 text-sm">
                  <i class="ti ti-refresh me-1"></i> Reset
                </button> <button class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                  <i class="ti ti-search me-1"></i> Search
                </button>
              </div>
            </div>
          </transition>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start">SN</th>
                  <th scope="col" class="text-start">ID</th>
                  <th scope="col" class="text-start">Party</th>
                  <th scope="col" class="text-start">Date</th>
                  <th scope="col" class="flex justify-end">Net Amount</th>
                  <th scope="col" class="">
                    <span class="flex justify-end w-full">Status</span>

                  </th>
                  <th scope="col" class="flex justify-end no-print">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(invoice, index) in props.data" :key="invoice.id" class="border-b border-defaultborder">
                  <th>{{ index + 1 }}</th>
                  <td>
                    <a @click="can('damage-view') && viewInvoice(invoice.id)"
                      class="text-primary hover:text-primary dark:text-primary truncate">
                      <div>
                        <div class="leading-none pb-1">
                          <span class="font-extrabold">D-{{ padToSixDigits(invoice.id) }}</span>
                        </div>
                      </div>
                    </a>
                  </td>
                  <td>{{ invoice.party?.party_name || 'N/A' }}</td>
                  <td>{{ format(new Date(invoice.damage_record_date), 'dd MMM yyyy') }}</td>
                  <td class="flex justify-end">{{ currencySymbol }} {{
                    invoice.damage_record_amount.toFixed(decimalPoints) }}</td>
                  <td>
                    <div class="flex justify-end w-full">
                      <span :class="{
                        'badge bg-outline-primary': invoice.status === 1,
                        'badge bg-outline-warning': invoice.status === 0,
                        'badge bg-outline-danger': invoice.status === 9,
                      }">
                        {{ invoice.status === 1 ? 'Active' : 'inactive' }}
                      </span>
                    </div>
                  </td>
                  <td class="flex justify-end gap-2 no-print">
                    <button  v-if="can('damage-view')"  @click="viewInvoice(invoice.id)" class="ti-btn ti-btn-sm ti-btn-info">
                      <i class="ri-eye-line"></i>
                    </button>
                    <!--<Alert  v-if="can('damage-delete')"  @confirm="deleteData(invoice.id)" title="Delete Invoice"
                      text="Are you sure you want to delete this invoice?" confirm-button-text="Delete">
                      <button class="ti-btn ti-btn-sm ti-btn-danger">
                        <i class="ri-delete-bin-line"></i>
                      </button>
                    </Alert>-->
                  </td>
                </tr>
                <tr v-if="props.data.length === 0">
                  <td colspan="7" class="text-center py-4">No invoices found.</td>
                </tr>
              </tbody>
              <tfoot v-if="props.data.length > 0">
                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                  <td colspan="4" class="text-right px-2">Total</td>
                  <td class="flex justify-end px-2">
                    {{ currencySymbol }}
                    {{
                      props.data.reduce((sum, inv) => sum + inv.damage_record_amount, 0).toFixed(decimalPoints)
                    }}
                  </td>
                  <td colspan="2"></td>
                </tr>
              </tfoot>
            </table>
          </div>
        </div>
      </PrintLayout>
      <div class="box-footer hidden border-t-0  no-print"></div>
    </div>

    <MyModal size="xl" v-model="showCreateModal" title="Add Damage Record" :submit="submitCreateForm" :submitBtn="true"
      :closeBtn="true" class="no-print">
      
      <div class="grid grid-cols-12 gap-4 bg-secondary/30 rounded-md p-2">
        <div class="md:col-span-8 col-span-12 mb-3">
          <label class="form-label">Party</label>
          <Multiselect required v-model="selectedSupplier" :options="props.party" label="name" track-by="id"
            placeholder="Select Party" />
          <span v-if="errors.party_id" class="text-red-500 text-sm">{{ errors.party_id }}</span>
        </div>
        <div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label">Date</label>
          <input v-model="createForm.sale_inv_date" type="datetime-local" class="form-control" />
          <span v-if="errors.sale_inv_date" class="text-red-500 text-sm">{{ errors.sale_inv_date }}</span>
        </div>
        <div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label">Product</label>
          <Multiselect v-model="selectedProduct" :options="products" label="product_name" track-by="id"
            placeholder="Select Product" @select="showQpFunction" />
          <span v-if="errors.product_id" class="text-red-500 text-sm">{{ errors.product_id }}</span>
        </div>
        <div v-if="showQP" class="md:col-span-3 col-span-12 mb-3">
          <label class="form-label">Quantity</label>
          <input v-model="quantity" type="number" class="form-control" />
        </div>
        <div v-if="showQP" class="md:col-span-3 col-span-12 mb-3">
          <label class="form-label">Price</label>
          <input v-model="price" type="number" class="form-control" />
        </div>
        <div v-if="showQP" class="md:col-span-2 col-span-12 mb-3 mt-5">
          <label class="form-label mt-5"></label>
          <button @click.prevent="addProduct(selectedProduct, price, quantity)"
            class="ti-btn ti-btn-primary mt-6 w-full focus:outline-none focus:ring-4 focus:ring-offset-4 focus:ring-primary/70 focus:ring-offset-white">Submit</button>
        </div>
      </div>
      <div class="grid grid-cols-12 gap-4">
        <div class="md:col-span-12 col-span-12 mb-3">
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full">
              <thead>
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start">SN</th>
                  <th scope="col" class="text-start">Product</th>
                  <th scope="col" class="text-start">Quantity</th>
                  <th scope="col" class="text-start">Purchase Price</th>
                  <th scope="col" class="text-start">Total Price</th>
                  <th scope="col" class="text-start">Stock</th>
                  <th scope="col" class="flex justify-end no-print">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-if="createForm.items.length < 1">
                  <td colspan="7" class="text-center">
                    <div class="text-center bg-danger/30 p-2 rounded-md">No Product Added</div>
                  </td>
                </tr>
                <tr v-for="(item, index) in createForm.items" :key="index" class="border-b border-defaultborder">
                  <td>{{ index + 1 }}</td>
                  <td>
                    <div>
                      <div class="leading-none pb-1">
                        <span class="font-extrabold">{{ item.product_name }}</span>
                      </div>
                      <div class="leading-none">
                        <span class="text-[0.6875rem] font-bold"></span> <span class="text-[0.6875rem] ">ID:{{
                          padToSixDigits(item.product_id) }}</span>
                      </div>
                    </div>

                  </td>
                  <td>
                    <input v-model.number="item.purchase_prduct_quantity" type="number" min="1"
                      :max="item.total_quantity" class="form-control w-20" @input="updateTotals" />
                  </td>
                  <td>
                    <input v-model.number="item.purchase_price" type="number" step="0.01" class="form-control w-24"
                      @input="updateTotals" />
                  </td>
                  <td>{{ (item.purchase_prduct_quantity * item.purchase_price).toFixed(2) }}</td>
                  <td>{{ item.total_quantity }}</td>
                  <td class="flex justify-end gap-2 no-print">
                    <button class="ti-btn ti-btn-sm ti-btn-danger" @click="removeProduct(index)">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </td>
                </tr>
                <tr>
                  <td colspan="7">
                    <div class="grid grid-cols-12">
                      <div class="md:col-span-6">
                        <div class="grid grid-cols-12 gap-4">





                        </div>
                      </div>
                      <div class="md:col-span-6 bg-success/30 rounded-md p-1">
                        <table
                          class="table table-sm whitespace-nowrap mb-0 table-borderless dark:border-defaultborder/10 w-full">
                          <tbody>
                            <tr>
                              <th scope="row">
                                <div class="font-semibold">Sub Total:</div>
                              </th>
                              <td>
                                <input type="number" disabled v-model.number="createForm.sale_inv_gross_amount"
                                  class="form-control w-full !rounded-md invoice-amount-input"
                                  placeholder="Enter Amount" />
                              </td>
                            </tr>

                            <tr>
                              <th scope="row">
                                <div class="font-semibold">Net Amount:</div>
                              </th>
                              <td>
                                <input type="number" disabled v-model.number="createForm.sale_inv_neet_amount"
                                  class="form-control w-full !rounded-md invoice-amount-input" />
                              </td>
                            </tr>

                          </tbody>

                        </table>
                      </div>
                    </div>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>



<style scoped>
/* Ensure non-printable elements are hidden during printing */
@media print {

  .no-print,
  .no-print * {
    display: none !important;
  }

  /* Ensure PrintLayout content is visible */
  #printArea {
    display: block !important;
    width: 100%;
    margin: 0;
    padding: 0.5in;
  }

  /* Adjust table styling for print */
  .table {
    width: 100%;
    border-collapse: collapse;
  }

  .table th,
  .table td {
    border: 1px solid #000;
    padding: 8px;
    text-align: left;
  }

  .table thead {
    display: table-header-group;
  }

  .table tbody {
    display: table-row-group;
  }
}
</style>
