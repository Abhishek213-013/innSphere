<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, computed, watch } from 'vue'
import { useForm, Link, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import PrintLayout from '../Print/PrintLayout.vue';
import { format } from 'date-fns'
import Swal from 'sweetalert2';


import { usePage } from '@inertiajs/vue3'

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)





const appSettings = page.props.appSettings



const currencySymbol = appSettings.currency_symbol
const decimalPoint = appSettings.point_length
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'
const bkash = appSettings.bkash_acc_info?.id || null
const nagad = appSettings.nagad_acc || null
const rocket = appSettings.rocket_acc || null
const tap = appSettings.tap_acc_info?.id || null

const bkashInfo = appSettings.bkash_acc_info || null;
const nagadInfo = appSettings.nagad_acc_info || null;
const rocketInfo = appSettings.rocket_acc_info || null;
const tapInfo = appSettings.tap_acc_info || null;



function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}

const props = defineProps({
  data: Array,
  branches: Array,
  suppliers: Array,
  filters: Object,
  products: Array,
  bankAccount: Array
});


const selectedBankTransfer = ref()
const selectedBankCheque = ref()

const printOp = () => {
  window.print();
}

function padToSixDigits(num) {
  return num.toString().padStart(6, '0');
}

const viewInvoice = (id) => {
  router.visit(route('purchase_invoices.show', id));
};

function getCurrentDateTimeLocal() {
  const now = new Date();
  const offset = now.getTimezoneOffset();
  const localTime = new Date(now.getTime() - offset * 60 * 1000);
  return localTime.toISOString().slice(0, 16); // YYYY-MM-DDTHH:MM
}

const productMultiselect = ref(null);
const showQP = ref(false)
const quantity = ref(1);
const price = ref(0);
const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);
const errors = reactive({});
const selectedProduct = ref(null);
const selectedSupplier = ref(null);
const selectedStatus = ref(null);
const selectedBranchFilter = ref(null);
const selectedSupplierFilter = ref(null);
const selectedStatusFilter = ref(null);
const isBonus = ref(false);

const statusOptions = [
  { value: 1, label: 'Active' },
  { value: 0, label: 'Inactive' },
  { value: 9, label: 'Deleted' },
];

const createForm = reactive({
  isBank: false,
  isMfs: false,
  isCash: true,
  supplier_id: null,
  purchase_chalan_number: '',
  purchase_chalan_date: getCurrentDateTimeLocal(),
  purchase_inv_date: getCurrentDateTimeLocal(),
  transportation_cost: '',
  purchase_inv_gross_amount: 0,
  purchase_inv_due_amount: 0,
  purchase_inv_return_amount: 0,
  purchase_inv_paid_amount: 0,
  purchase_inv_vat_percent: 0,
  purchase_inv_vat_amount: 0,
  purchase_inv_tax_percent: 0,
  purchase_inv_tax_amount: 0,
  purchase_inv_gst_percent: 0,
  purchase_inv_gst_amount: 0,
  purchase_inv_adjustment_up_amount: 0,
  purchase_inv_adjustment_down_amount: 0,
  purchase_inv_discount_percent: 0,
  purchase_inv_discount_amount: 0,
  purchase_inv_neet_amount: 0,
  status: 1,
  items: [],
  cash: {
    amount: 0,
  },
  mfs: {
    bkash: {
      amount: 0,
      transaction_number: '',
      receiver_account_id: null,
    },
    nagad: {
      amount: 0,
      transaction_number: '',
      receiver_account_id: null,
    },
    rocket: {
      amount: 0,
      transaction_number: '',
      receiver_account_id: null,
    },
    tap: {
      amount: 0,
      transaction_number: '',
      receiver_account_id: null,
    },
  },
  bank: {
    transfer: {
      receiver_account_id: null,
      amount: 0,
      transaction_number: '',
    },
    cheque: {
      receiver_account_id: null,
      amount: 0,
      client_bank_name: '',
      client_bank_account: '',
      cheque_number: '',
    },
  },
});

const filters = reactive({
  supplier_id: props.filters?.supplier_id || null,
  purchase_chalan_number: props.filters?.purchase_chalan_number || '',
  start_date: props.filters?.start_date || null,
  end_date: props.filters?.start_date || null,
});

// Watchers for Multiselect
watch(selectedSupplier, (val) => {
  createForm.supplier_id = val?.id || null;
});
watch(selectedStatus, (val) => {
  createForm.status = val?.value || 1;
});
watch(selectedBranchFilter, (val) => {
  filters.branch_id = val?.id || null;
});
watch(selectedSupplierFilter, (val) => {
  filters.supplier_id = val?.id || null;
});
watch(selectedStatusFilter, (val) => {
  filters.status = val?.value || null;
});
watch(selectedBankTransfer, (val) => {
  createForm.bank.transfer.receiver_account_id = val?.id || null;
});
watch(selectedBankCheque, (val) => {
  createForm.bank.cheque.receiver_account_id = val?.id || null;
});

const showQpFunction = (product) => {
  const existingItem = createForm.items.find(item => item.product_id === product.id);
  if (existingItem) {
    price.value = existingItem.purchase_price;
  } else {
    price.value = product.last_sale_price;
  }
  showQP.value = true;
}

const addProduct = (product, p, q) => {
  if (!product) return;

  const existingItemIndex = createForm.items.findIndex(item => item.product_id === product.id);

  if (existingItemIndex !== -1) {
    createForm.items[existingItemIndex].purchase_prduct_quantity += q;
    createForm.items[existingItemIndex].purchase_price = p || 0;
  } else {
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

  if (productMultiselect.value) {
    const input = productMultiselect.value.$el.querySelector('input');
    if (input) {
      input.focus();
    }
  }
};

const removeProduct = (index) => {
  createForm.items.splice(index, 1);
  updateTotals();
};

const openCreateModal = () => {
  isBonus.value = false;

  Object.assign(createForm, {
    isBank: false,
    isMfs: false,
    isCash: true,
    supplier_id: null,
    purchase_chalan_number: '',
    purchase_chalan_date: getCurrentDateTimeLocal(),
    purchase_inv_date: getCurrentDateTimeLocal(),
    transportation_cost: '',
    purchase_inv_gross_amount: 0,
    purchase_inv_due_amount: 0,
    purchase_inv_return_amount: 0,
    purchase_inv_paid_amount: 0,
    purchase_inv_vat_percent: 0,
    purchase_inv_vat_amount: 0,
    purchase_inv_tax_percent: 0,
    purchase_inv_tax_amount: 0,
    purchase_inv_gst_percent: 0,
    purchase_inv_gst_amount: 0,
    purchase_inv_adjustment_up_amount: 0,
    purchase_inv_adjustment_down_amount: 0,
    purchase_inv_discount_percent: 0,
    purchase_inv_discount_amount: 0,
    purchase_inv_neet_amount: 0,
    status: 1,
    items: [],
    cash: {
      amount: 0,
    },
    mfs: {
      bkash: {
        amount: null,
        transaction_number: '',
        receiver_account_id: appSettings.bkash_acc || null,
      },
      nagad: {
        amount: null,
        transaction_number: '',
        receiver_account_id: appSettings.nagad_acc || null,
      },
      rocket: {
        amount: null,
        transaction_number: '',
        receiver_account_id: appSettings.rocket_acc || null,
      },
      tap: {
        amount: null,
        transaction_number: '',
        receiver_account_id: appSettings.tap_acc || null,
      },
    },
    bank: {
      transfer: {
        receiver_account_id: null,
        amount: null,
        transaction_number: '',
      },
      cheque: {
        receiver_account_id: null,
        amount: null,
        client_bank_name: '',
        client_bank_account: '',
        cheque_number: '',
      },
    },
  });

  selectedSupplier.value = null;
  selectedStatus.value = statusOptions[0];
  errors.value = {};
  showCreateModal.value = true;
};

const updateTotals = () => {
  createForm.purchase_inv_gross_amount = createForm.items
    .reduce((sum, item) => sum + item.purchase_prduct_quantity * item.purchase_price, 0)
    .toFixed(2);

  const gross = parseFloat(createForm.purchase_inv_gross_amount);
  const vat = parseFloat(createForm.purchase_inv_vat_amount || 0);
  const tax = parseFloat(createForm.purchase_inv_tax_amount || 0);
  const gst = parseFloat(createForm.purchase_inv_gst_amount || 0);
  const adjUp = parseFloat(createForm.purchase_inv_adjustment_up_amount || 0);
  const adjDown = parseFloat(createForm.purchase_inv_adjustment_down_amount || 0);
  const discount = parseFloat(createForm.purchase_inv_discount_amount || 0);

  let net = gross + vat + tax + gst + adjUp - adjDown - discount;
  const roundedNet = Math.round(net);

  const roundingDiff = roundedNet - net;
  if (roundingDiff > 0) {
    createForm.purchase_inv_adjustment_up_amount = roundingDiff.toFixed(2);
    createForm.purchase_inv_adjustment_down_amount = 0;
  } else if (roundingDiff < 0) {
    createForm.purchase_inv_adjustment_down_amount = Math.abs(roundingDiff).toFixed(2);
    createForm.purchase_inv_adjustment_up_amount = 0;
  } else {
    createForm.purchase_inv_adjustment_up_amount = 0;
    createForm.purchase_inv_adjustment_down_amount = 0;
  }

  createForm.purchase_inv_neet_amount = roundedNet.toFixed(2);
  updatePaidAmount();
};

const updatePercent = () => {
  createForm.purchase_inv_gross_amount = createForm.items
    .reduce((sum, item) => sum + (item.purchase_prduct_quantity * item.purchase_price), 0)
    .toFixed(2);

  const gross = parseFloat(createForm.purchase_inv_gross_amount);
  createForm.purchase_inv_vat_amount = ((gross * (parseFloat(createForm.purchase_inv_vat_percent) || 0)) / 100).toFixed(2);
  createForm.purchase_inv_tax_amount = ((gross * (parseFloat(createForm.purchase_inv_tax_percent) || 0)) / 100).toFixed(2);
  createForm.purchase_inv_gst_amount = ((gross * (parseFloat(createForm.purchase_inv_gst_percent) || 0)) / 100).toFixed(2);
  createForm.purchase_inv_discount_amount = ((gross * (parseFloat(createForm.purchase_inv_discount_percent) || 0)) / 100).toFixed(2);

  updateTotals();
};

const updatePaidAmount = () => {


  const mfsTotal = (
    (parseFloat(createForm.mfs.bkash.amount) || 0) +
    (parseFloat(createForm.mfs.nagad.amount) || 0) +
    (parseFloat(createForm.mfs.rocket.amount) || 0) +
    (parseFloat(createForm.mfs.tap.amount) || 0)

  );
  const bankTotal = (
    (parseFloat(createForm.bank.transfer.amount) || 0) +
    (parseFloat(createForm.bank.cheque.amount) || 0)
  );
  createForm.purchase_inv_paid_amount = (
    (parseFloat(createForm.cash.amount) || 0) +
    mfsTotal +
    bankTotal
  ).toFixed(2);

  if (parseFloat(createForm.purchase_inv_paid_amount) > parseFloat(createForm.purchase_inv_neet_amount)) {

    createForm.purchase_inv_return_amount = (
      createForm.purchase_inv_paid_amount - createForm.purchase_inv_neet_amount
    ).toFixed(2);
    createForm.purchase_inv_due_amount = 0;
  } else {
    createForm.purchase_inv_return_amount = 0;
    createForm.purchase_inv_due_amount = (
      createForm.purchase_inv_neet_amount - createForm.purchase_inv_paid_amount
    ).toFixed(2);
  }
};

const submitCreateForm = () => {

  if (!isBonus.value && createForm.purchase_inv_gross_amount <= 0) {
    Swal.fire({
      icon: 'error',
      title: 'Invalid Amount',
      text: 'Gross amount cannot be 0 or less when Bonus is OFF.',
    });
    return; // Stop submission
  }
  isSubmit.value = true;
  router.post(route('purchase_invoices.store'), createForm, {
    onSuccess: () => {
      showCreateModal.value = false;
      isSubmit.value = false;
    },
    onError: (errs) => {
      Object.assign(errors, errs);
      isSubmit.value = false;
    },
  });
};

const applyFilters = () => {
  router.get(route('purchase_invoices.index'), filters, { preserveState: true });
};

const resetFilters = () => {
  Object.assign(filters, {
    branch_id: null,
    supplier_id: null,
    status: null,
    purchase_chalan_number: '',
    start_date: null,
    end_date:  null,
  });
  selectedBranchFilter.value = null;
  selectedSupplierFilter.value = null;
  selectedStatusFilter.value = null;
  applyFilters();
};

const deleteData = (id) => {
  router.delete(route('purchase_invoices.destroy', id));
};

//------ make total of net amount -------------
const totalPurchaseInvNeetAmount = computed(() => {
  return props.data.reduce((acc, invoice) => acc + Number(invoice.purchase_inv_neet_amount), 0);
});
</script>

<template>

  <Head title="PurchaseInvoice" />
  <CustomLayout>
    <!--{{permissions}}-->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('purchaseInvoice') }}
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/purchase-returns">{{ $t('purchaseReturn') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/due-payment">{{
            $t('duePayment') }}
          </a>
        </li>
      </ol>
    </div>

    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">{{ $t('purchaseInvoiceList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button v-if="can('purchase-invoice-add')" @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
          <button @click.prevent="printOp" type="button" class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Supplier</label>
                <Multiselect v-model="selectedSupplierFilter" :options="props.suppliers" label="name" track-by="id"
                  placeholder="Select Supplier" />
              </div>
              <div>
                <label class="form-label">Start Date</label>
                <input type="date" v-model="filters.start_date" class="form-control" />
              </div>
              <div>
                <label class="form-label">End Date</label>
                <input type="date" v-model="filters.end_date" class="form-control" />
              </div>
              <!--<div>
                <label class="form-label">Chalan Number</label>
                <input v-model="filters.purchase_chalan_number" type="text" class="form-control"
                  placeholder="Enter Chalan Number" />
              </div>-->
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click="resetFilters" class="ti-btn ti-btn-warning-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click="applyFilters" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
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
                  <th scope="col" class="text-start">SN</th>
                  <th scope="col" class="text-start">ID</th>
                  <th scope="col" class="text-start">Branch</th>
                  <th scope="col" class="text-start">Supplier</th>
                  <th scope="col" class="text-start">Invoice Date</th>
                  <th scope="col" class="text-right">Net Amount</th>
                  <th scope="col" class="text-right">Paid Amount</th>
                  <th scope="col" class="text-right">Due Amount</th>
                  <th scope="col" class="flex justify-end no-print">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="(invoice, index) in props.data" :key="invoice.id" class="border-b border-defaultborder">
                  <th>{{ index + 1 }}</th>
                  <td>
                    <a @click="can('purchase-invoice-view') && viewInvoice(invoice.id)" target="_blank"
                      class="truncate">
                      <div>
                        <div class="leading-none pb-1 text-primary hover:text-primary dark:text-primary ">
                          <span class="font-extrabold">P-INV-{{ padToSixDigits(invoice.id) }}</span>
                        </div>
                        <div class="leading-none">
                          <span class="text-[0.6875rem] font-bold">Chalan No: </span>
                          <span class="text-[0.6875rem]">{{ invoice.purchase_chalan_number }}</span>
                        </div>
                      </div>
                    </a>
                  </td>
                  <td>{{ invoice.branch?.branch_name || 'N/A' }}</td>
                  <td>{{ invoice.supplier?.name || 'N/A' }}</td>
                  <td>{{ formatDate(invoice?.purchase_inv_date) }}</td>
                  <td class="text-right"> {{ invoice.purchase_inv_neet_amount.toFixed(decimalPoint) }} </td>
                  <td class="text-right"> {{ invoice.total_paid_amount.toFixed(decimalPoint) || '0.00' }} </td>
                  <td class="text-right"> {{ (invoice.total_paid_amount > invoice.purchase_inv_neet_amount ? 0 :
                    (invoice.purchase_inv_neet_amount - invoice.total_paid_amount)).toFixed(decimalPoint) || '0.00' }}
                  </td>

                  <td class="flex justify-end gap-2 no-print">
                    <button v-if="can('purchase-invoice-view')" @click="viewInvoice(invoice.id)"
                      class="ti-btn ti-btn-sm ti-btn-info">
                      <i class="ri-eye-line"></i>
                    </button>
                    <!--<Alert v-if="can('purchase-invoice-delete')" @confirm="deleteData(invoice.id)"
                      title="Delete Invoice" text="Are you sure you want to delete this invoice?"
                      confirm-button-text="Delete">
                      <button class="ti-btn ti-btn-sm ti-btn-danger">
                        <i class="ri-delete-bin-line"></i>
                      </button>
                    </Alert>-->
                  </td>
                </tr>
                <tr v-if="props.data.length === 0">
                  <td colspan="10" class="text-center py-4">No invoices found.</td>
                </tr>
              </tbody>
              <tfoot v-if="props.data.length">
                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                  <!-- First 5 columns merged -->
                  <td colspan="5" class="text-right pr-2">Total:</td>

                  <!-- Net Amount -->
                  <td class="text-right">
                    {{
                      props.data.reduce((sum, i) => sum + (parseFloat(i.purchase_inv_neet_amount) || 0),
                        0).toFixed(decimalPoint)
                    }} {{ currencySymbol }}
                  </td>

                  <!-- Paid Amount -->
                  <td class="text-right">
                    {{
                      props.data.reduce((sum, i) => sum + (parseFloat(i.total_paid_amount) || 0), 0).toFixed(decimalPoint)
                    }} {{ currencySymbol }}
                  </td>

                  <!-- Due Amount -->
                  <td class="text-right">
                    {{
                      props.data.reduce((sum, i) => sum + (parseFloat(i.due_amount) || 0), 0).toFixed(decimalPoint)
                    }} {{ currencySymbol }}
                  </td>

                  <!-- Empty for Status & Action -->
                  <td colspan="2"></td>
                </tr>
              </tfoot>
            </table>
          </div>
        </PrintLayout>
      </div>
      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>

    <MyModal size="xl" v-model="showCreateModal" title="Add Purchase Invoice" :submit="submitCreateForm"
      :submitBtn="true" :closeBtn="true" class="no-print" :loading="isSubmit">
      <div class="grid grid-cols-12 gap-2 bg-secondary/30 rounded-md p-2">
        <div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label required">Supplier</label>
          <Multiselect v-model="selectedSupplier" required :options="props.suppliers" label="name" track-by="id"
            placeholder="Select Supplier" />
          <span v-if="errors.supplier_id" class="text-red-500 text-sm">{{ errors.supplier_id }}</span>
        </div>
        <div class="md:col-span-2 col-span-12 mb-3">
          <label class="form-label">Chalan Number</label>
          <input style="padding:5px 8px" v-model="createForm.purchase_chalan_number" type="text" class="form-control"
            placeholder="Enter Chalan Number" />
          <span v-if="errors.purchase_chalan_number" class="text-red-500 text-sm">{{ errors.purchase_chalan_number
            }}</span>
        </div>
        <div class="md:col-span-2 col-span-12 mb-3">
          <label class="form-label">Chalan Date</label>
          <input style="padding:5px 8px" v-model="createForm.purchase_chalan_date" type="datetime-local"
            class="form-control" />
          <span v-if="errors.purchase_chalan_date" class="text-red-500 text-sm">{{ errors.purchase_chalan_date }}</span>
        </div>
        <div class="md:col-span-2 col-span-12 mb-3">
          <label class="form-label required">Invoice Date</label>
          <input style="padding:5px 8px" required v-model="createForm.purchase_inv_date" type="datetime-local"
            class="form-control" />
          <span v-if="errors.purchase_inv_date" class="text-red-500 text-sm">{{ errors.purchase_inv_date }}</span>
        </div>
        <div class="md:col-span-2 col-span-12 mb-3">
          <label class="form-label">Transportation Cost</label>
          <input style="padding:5px 8px" v-model="createForm.transportation_cost" type="number" step="0.01"
            class="form-control" />
        </div>
        <div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label">Product</label>
          <Multiselect ref="productMultiselect" v-model="selectedProduct" :options="props.products" label="product_name"
            track-by="id" placeholder="Select Product" @select="showQpFunction" />
          <span v-if="errors['items.0.product_id']" class="text-red-500 text-sm">{{ errors['items.0.product_id']
            }}</span>
        </div>



        <div class="md:col-span-2 col-span-12 mb-3">

          <input type="checkbox" v-model="isBonus" id="isBonus" class="cursor-pointer" />
          <label for="isBonus" class="cursor-pointer  mt-9 ms-2">Bonus</label>

        </div>




        <div v-if="showQP" class="md:col-span-2 col-span-12 mb-3">
          <label class="form-label">Quantity</label>
          <input v-model="quantity" type="number" class="form-control" style="padding:5px 8px" min="1" />
        </div>
        <div v-if="showQP" class="md:col-span-2 col-span-12 mb-3">
          <label class="form-label">Price</label>
          <input v-model="price" type="number" class="form-control " style="padding:5px 8px" min="0" step="0.01" />
        </div>
        <div v-if="showQP" class="md:col-span-2 col-span-12 mb-3 mt-5">
          <label class="form-label mt-5"></label>
          <button @click.prevent="addProduct(selectedProduct, price, quantity)" style="padding:6px 8px"
            class="py-3 ti-btn ti-btn-primary mt-6 w-full focus:outline-none focus:ring-4 focus:ring-offset-4 focus:ring-primary/70 focus:ring-offset-white">
            Submit
          </button>
        </div>
      </div>
      <div class="grid grid-cols-12 gap-4">
        <div class="md:col-span-12 col-span-12 mb-3">
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start">SN</th>
                  <th scope="col" class="text-start">Product</th>
                  <th scope="col" class="text-start required">Quantity</th>
                  <th scope="col" class="text-start required">Purchase Price</th>
                  <th scope="col" class="text-start">Total Price</th>
                  <th scope="col" class="flex justify-end no-print">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-if="createForm.items.length < 1">
                  <td colspan="6" class="text-center">
                    <div class="text-center bg-danger/10 p-2 rounded-md">No Product Added</div>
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
                        <span class="text-[0.6875rem] font-bold"></span>
                        <span class="text-[0.6875rem]">ID: {{ padToSixDigits(item.product_id) }}</span>
                      </div>
                    </div>
                  </td>
                  <td>
                    <input required v-model.number="item.purchase_prduct_quantity" type="number" step="0.01" min="1"
                      class="form-control w-20" @input="updateTotals" />
                    <span v-if="errors[`items.${index}.purchase_prduct_quantity`]" class="text-red-500 text-sm">{{
                      errors[`items.${index}.purchase_prduct_quantity`] }}</span>
                  </td>
                  <td>
                    <input required v-model.number="item.purchase_price" type="number" step="0.01"
                      class="form-control w-24" min="0" @input="updateTotals" />
                    <span v-if="errors[`items.${index}.purchase_price`]" class="text-red-500 text-sm">{{
                      errors[`items.${index}.purchase_price`] }}</span>
                  </td>
                  <td>{{ (item.purchase_prduct_quantity * item.purchase_price).toFixed(2) }}</td>
                  <td class="flex justify-end gap-2 no-print">
                    <button class="ti-btn ti-btn-sm ti-btn-danger" @click="removeProduct(index)">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </td>
                </tr>
                <tr>
                  <td colspan="6">
                    <div class="grid grid-cols-12">
                      <div class="md:col-span-6">
                        <div class="grid grid-cols-12 gap-4">
                          <div class="md:col-span-11 border p-4 rounded-md shadow bg-gray-100">
                            <h6 class="font-bold mb-2">Select Payment Methods</h6>
                            <div class="flex gap-4">
                              <label class="flex items-center">
                                <input type="checkbox" v-model="createForm.isCash" class="mr-2" />
                                Cash Payment
                              </label>
                              <label v-if="bkash != null || nagad != null || rocket != null" class="flex items-center">
                                <input type="checkbox" v-model="createForm.isMfs" class="mr-2" />
                                MFS Payment
                              </label>
                              <label class="flex items-center">
                                <input type="checkbox" v-model="createForm.isBank" class="mr-2" />
                                Bank Payment
                              </label>
                            </div>
                          </div>
                          <!-- Cash Box -->
                          <div v-if="createForm.isCash"
                            class="md:col-span-11 border p-4 rounded-md shadow bg-primary/10">
                            <h6 class="font-bold mb-2">Cash Payment</h6>
                            <div class="grid grid-cols-12 gap-4">
                              <div class="col-span-12">
                                <label class="form-label block">Amount</label>
                                <input type="number" step="0.01" v-model.number="createForm.cash.amount"
                                  @input="updatePaidAmount()" class="form-control w-full" min="0" />
                                <span v-if="errors['cash.amount']" class="text-red-500 text-sm">{{ errors['cash.amount']
                                  }}</span>
                              </div>
                            </div>
                          </div>
                          <!-- MFS Box -->
                          <div v-if="createForm.isMfs"
                            class="md:col-span-11 border p-4 rounded-md shadow bg-warning/10">
                            <h6 class="font-bold mb-2">MFS Payment</h6>
                            <div class=" p-2 rounded-md shadow-inner  border border-grey-600  bg-warning/20"
                              v-if="bkash != null">
                              <div class="grid grid-cols-12 gap-4">
                                <div class="md:col-span-6">
                                  <span class="font-bold text-gray-600 my-2">BKASH</span> <br />
                                  <span>Title: {{ bkashInfo?.bank_account_title }}</span><br />
                                  <span>A/C: {{ bkashInfo?.bank_account_number }}</span>
                                </div>
                                <div class="md:col-span-6">
                                  <div class="mb-1">
                                    <input type="text" placeholder="Transaction No"
                                      v-model="createForm.mfs.bkash.transaction_number"
                                      class="form-control w-full !p-1" />
                                  </div>
                                  <div>
                                    <input placeholder="Amount" type="number" step="0.01" required
                                      :disabled="!createForm.mfs.bkash.transaction_number"
                                      v-model.number="createForm.mfs.bkash.amount" @input="updatePaidAmount()"
                                      class="form-control w-full !p-1" />
                                  </div>
                                </div>
                              </div>

                            </div>
                            <div class="mt-3 p-2 rounded-md   shadow-inner  border border-grey-600  bg-warning/20"
                              v-if="nagad != null">

                              <div class="grid grid-cols-12 gap-4">
                                <div class="md:col-span-6">
                                  <span class="font-bold text-gray-600 my-2">NAGAD</span> <br />
                                  <span>Title: {{ nagadInfo?.bank_account_title }}</span><br />
                                  <span>A/C: {{ nagadInfo?.bank_account_number }}</span>
                                </div>
                                <div class="md:col-span-6">
                                  <input type="text" placeholder="Transaction No"
                                    v-model="createForm.mfs.nagad.transaction_number"
                                    class="form-control w-full !p-1 mb-1" /> <br />
                                  <input type="number" step="0.01" placeholder="Amount"
                                    v-model.number="createForm.mfs.nagad.amount"
                                    :disabled="!createForm.mfs.nagad.transaction_number" required
                                    @input="updatePaidAmount()" class="form-control w-full !p-1" min="0" />
                                </div>
                              </div>
                            </div>
                            <div class="mt-3 p-2 rounded-md   shadow-inner  border border-grey-600  bg-warning/20"
                              v-if="rocket != null">

                              <div class="grid grid-cols-12 gap-4">
                                <div class="md:col-span-6">
                                  <span class="font-bold text-gray-600 my-2">ROCKET</span> <br />
                                  <span>Title: {{ rocketInfo?.bank_account_title }}</span><br />
                                  <span>A/C: {{ rocketInfo?.bank_account_number }}</span>
                                </div>
                                <div class="md:col-span-6">
                                  <input type="text" placeholder="Transaction No"
                                    v-model="createForm.mfs.rocket.transaction_number"
                                    class="form-control w-full !p-1 mb-1" /> <br />
                                  <input placeholder="Amount" type="number" step="0.01"
                                    :disabled="!createForm.mfs.rocket.transaction_number" required
                                    v-model.number="createForm.mfs.rocket.amount" @input="updatePaidAmount()"
                                    class="form-control w-full !p-1" min="0" />
                                </div>
                              </div>
                            </div>
                            <div class="mt-3 p-2 rounded-md   shadow-inner  border border-grey-600  bg-warning/20"
                              v-if="tap != null">
                              <div class="grid grid-cols-12 gap-4">
                                <div class="md:col-span-6">
                                  <span class="font-bold text-gray-600 my-2">TAP</span> <br />
                                  <span>Title: {{ tapInfo?.bank_account_title }}</span><br />
                                  <span>A/C: {{ tapInfo?.bank_account_number }}</span>
                                </div>
                                <div class="md:col-span-6">
                                  <input placeholder="Transaction No" type="text"
                                    v-model="createForm.mfs.tap.transaction_number"
                                    class="form-control w-full !p-1 mb-1" /> <br />
                                  <input placeholder="Amount" type="number" step="0.01"
                                    :disabled="!createForm.mfs.tap.transaction_number" required
                                    v-model.number="createForm.mfs.tap.amount" @input="updatePaidAmount()"
                                    class="form-control w-full !p-1" min="0" />
                                </div>
                              </div>
                            </div>
                          </div>
                          <!-- Bank Box -->
                          <div v-if="createForm.isBank" class="md:col-span-11 border p-4 rounded-md shadow bg-info/10">
                            <h6 class="font-bold mb-2">BANK PAYMENT</h6>

                            <div class=" p-2 rounded-md shadow-inner  border border-grey-600  bg-info/20">
                              <h6 class="font-bold text-sm text-gray-600 mb-2">BANK TRANSFER</h6>
                              <div class="grid grid-cols-12 gap-4">
                                <div class="md:col-span-5 col-span-12">
                                  <label class="form-label block ">Account</label>
                                  <Multiselect v-model="selectedBankTransfer"
                                    :options="props.bankAccount.filter(i => i.bank_account_type != 6)"
                                    label="bank_account_title" track-by="id" placeholder="Select Account" />
                                  <span v-if="errors['bank.transfer.receiver_account_id']"
                                    class="text-red-500 text-sm">{{
                                      errors['bank.transfer.receiver_account_id'] }}</span>
                                </div>

                                <div class="md:col-span-4 col-span-12">
                                  <label class="form-label block "
                                    :class="{ 'required': createForm.bank.transfer.receiver_account_id != null }">Transaction
                                    Number</label>
                                  <input :disabled="!createForm.bank.transfer.receiver_account_id"
                                    style="padding:6px 8px" type="text" required
                                    v-model="createForm.bank.transfer.transaction_number" class="form-control" />
                                </div>

                                <div class="md:col-span-3 col-span-12">
                                  <label class="form-label block"
                                    :class="{ 'required': createForm.bank.transfer.receiver_account_id != null }">Amount</label>
                                  <input :disabled="!createForm.bank.transfer.receiver_account_id" required
                                    style="padding:6px 8px" type="number" step="0.01"
                                    v-model.number="createForm.bank.transfer.amount" @input="updatePaidAmount()"
                                    class="form-control" min="0" />
                                  <span v-if="errors['bank.transfer.amount']" class="text-red-500 text-sm">{{
                                    errors['bank.transfer.amount'] }}</span>
                                </div>
                              </div>
                            </div>
                            <div class="p-2 rounded-md shadow-inner  border border-grey-600  bg-info/20 mt-3">
                              <h6 class="font-bold text-sm text-gray-600 my-2">BANK CHEQUE</h6>
                              <div class="grid grid-cols-12 gap-4">
                                <div class="md:col-span-5 col-span-12">
                                  <label class="form-label block ">Account</label>
                                  <Multiselect v-model="selectedBankCheque" :options="props.bankAccount"
                                    label="bank_account_title" track-by="id" placeholder="Select Account" />
                                </div>
                                <div class="md:col-span-7 col-span-12">
                                  <label class="form-label block"
                                    :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Client
                                    Bank Name</label>
                                  <input type="text" :disabled="!createForm.bank.cheque.receiver_account_id" required
                                    v-model="createForm.bank.cheque.client_bank_name" class="form-control" />
                                </div>
                                <div class="md:col-span-5 col-span-12">
                                  <label class="form-label block"
                                    :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Client
                                    Bank Account</label>
                                  <input type="text" :disabled="!createForm.bank.cheque.receiver_account_id" required
                                    v-model="createForm.bank.cheque.client_bank_account" class="form-control" />
                                </div>
                                <div class="md:col-span-4 col-span-12">
                                  <label class="form-label block"
                                    :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Cheque
                                    Number</label>
                                  <input type="text" :disabled="!createForm.bank.cheque.receiver_account_id" required
                                    v-model="createForm.bank.cheque.cheque_number" class="form-control" />
                                </div>
                                <div class="md:col-span-3 col-span-12">
                                  <label class="form-label block"
                                    :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Amount</label>
                                  <input :disabled="!createForm.bank.cheque.receiver_account_id" type="number"
                                    step="0.01" required v-model.number="createForm.bank.cheque.amount"
                                    @input="updatePaidAmount()" class="form-control" min="0" />
                                </div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="md:col-span-6 bg-success/10 rounded-md p-1">
                        <table
                          class="table table-sm whitespace-nowrap mb-0 table-borderless dark:border-defaultborder/10 w-full">
                          <tbody>
                            <tr>
                              <th scope="row">
                                <div class="font-semibold">Sub Total:</div>
                              </th>
                              <td>
                                <input type="number" step="0.01" disabled
                                  v-model.number="createForm.purchase_inv_gross_amount"
                                  class="form-control w-full !rounded-md invoice-amount-input"
                                  placeholder="Enter Amount" />
                              </td>
                            </tr>
                            <tr>
                              <th scope="row">
                                <div class="font-semibold">Vat <span class="text-danger">(+)</span>:</div>
                              </th>
                              <td>
                                <div class="flex items-center gap-2">
                                  <div class="input-group flex-nowrap">
                                    <input type="number" step="0.01"
                                      v-model.number="createForm.purchase_inv_vat_percent"
                                      class="form-control w-full !rounded-md invoice-amount-input"
                                      @input="updatePercent" placeholder="Percentage" />
                                    <span class="input-group-text !rounded-md text-gray-500 px-2">%</span>
                                  </div>
                                  <input type="number" @input="updateTotals" step="0.01"
                                    :disabled="createForm.purchase_inv_vat_percent > 0"
                                    v-model.number="createForm.purchase_inv_vat_amount"
                                    class="form-control w-full !rounded-md invoice-amount-input" placeholder="Amount" />
                                </div>
                              </td>
                            </tr>
                            <tr>
                              <th scope="row">
                                <div class="font-semibold">GST <span class="text-danger">(+)</span>:</div>
                              </th>
                              <td>
                                <div class="flex items-center gap-2">
                                  <div class="input-group flex-nowrap">
                                    <input type="number" step="0.01"
                                      v-model.number="createForm.purchase_inv_gst_percent"
                                      class="form-control w-full !rounded-md invoice-amount-input"
                                      @input="updatePercent" placeholder="Percentage" />
                                    <span class="input-group-text !rounded-md text-gray-500 px-2">%</span>
                                  </div>
                                  <input type="number" @input="updateTotals" step="0.01"
                                    :disabled="createForm.purchase_inv_gst_percent > 0"
                                    v-model.number="createForm.purchase_inv_gst_amount"
                                    class="form-control w-full !rounded-md invoice-amount-input" placeholder="Amount" />
                                </div>
                              </td>
                            </tr>
                            <tr>
                              <th scope="row">
                                <div class="font-semibold">Discount <span class="text-success">(-)</span>:</div>
                              </th>
                              <td>
                                <div class="flex items-center gap-2">
                                  <div class="input-group flex-nowrap">
                                    <input type="number" step="0.01"
                                      v-model.number="createForm.purchase_inv_discount_percent" @input="updatePercent"
                                      class="form-control w-full !rounded-md invoice-amount-input min-w-[200px]"
                                      placeholder="Percentage" />
                                    <span class="input-group-text !rounded-md text-gray-500 px-2">%</span>
                                  </div>
                                  <input type="number" @input="updateTotals" step="0.01"
                                    :disabled="createForm.purchase_inv_discount_percent > 0"
                                    v-model.number="createForm.purchase_inv_discount_amount"
                                    class="form-control w-full !rounded-md invoice-amount-input" placeholder="Amount" />
                                </div>
                              </td>
                            </tr>
                            <tr>
                              <th scope="row">
                                <div class="font-semibold required">Net Amount:</div>
                              </th>
                              <td>
                                <input required type="number" step="0.01" readonly
                                  v-model.number="createForm.purchase_inv_neet_amount" min="1"
                                  class="form-control w-full !rounded-md invoice-amount-input" />
                                <span v-if="errors.purchase_inv_neet_amount" class="text-red-500 text-sm">{{
                                  errors.purchase_inv_neet_amount }}</span>
                              </td>
                            </tr>
                            <tr>
                              <th scope="row">
                                <div class="font-semibold">Paid Amount:</div>
                              </th>
                              <td>
                                <input type="number" step="0.01" disabled
                                  v-model.number="createForm.purchase_inv_paid_amount"
                                  class="form-control w-full !rounded-md invoice-amount-input" />
                              </td>
                            </tr>
                            <tr>
                              <th scope="row">
                                <div class="font-semibold">Due Amount:</div>
                              </th>
                              <td>
                                <input type="number" step="0.01" disabled
                                  v-model.number="createForm.purchase_inv_due_amount"
                                  class="form-control w-full !rounded-md invoice-amount-input" />
                              </td>
                            </tr>
                            <tr>
                              <th scope="row">
                                <div class="font-semibold">Return Amount:</div>
                              </th>
                              <td>
                                <input type="number" step="0.01" disabled
                                  v-model.number="createForm.purchase_inv_return_amount"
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