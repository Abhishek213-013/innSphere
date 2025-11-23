<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, computed, watch, onMounted } from 'vue'
import { useForm, Link, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import axios from 'axios'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import PrintLayout from '../Print/PrintLayout.vue';
import PartyModal from '@/Components/PartyModal.vue'




import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'

const page = usePage()
const appSettings = page.props.appSettings
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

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
    data: Object,
    branches: Array,
    bankAccount: Array,
    party: Array,
    khamari: Array,
    shade: Array,
    products: Array,
    filters: Array,
});

const printOp = () => {
    window.print();
}


const viewInvoice = (id) => {
    router.visit(route('sale_invoices.show', id));
};


const productMultiselect = ref(null);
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
const selectedShade = ref(null);
const selectedKhamari = ref(null);
const selectedStatus = ref(null);
const selectedBranchFilter = ref(null);
const selectedSupplierFilter = ref(null);
const selectedStatusFilter = ref(null);

const selectedBatch = ref(null);
const batches = ref([]);

const errors = reactive({});
const selectedBankTransfer = ref()
const selectedBankCheque = ref()
const saleType = ref(['General', 'CBF']);
const parties = ref([])
const selectedParty = ref(null);

const filters = reactive({
    sale_type: props.filters?.sale_type,
    party_id: props.filters?.party_id || null,
    start_date: props.filters?.start_date || null,
    end_date: props.filters?.start_date || null,
});

const resetFilters = () => {
    Object.assign(filters, {
        sale_type: null,
        party_id: null,
        start_date: null,
        end_date: null,
    });
    selectedParty.value = null
    applyFilters();
};

onMounted(async () => {
    const partyRes = await axios.get('/all-parties')
    parties.value = partyRes.data.parties
})







const partyModal = ref(null)

const onPartyCreated = (party) => {
    console.log(party)
    props.party.push(party.party)
    selectedSupplier.value = party.party
}

const applyFilters = () => {
    router.get(route('sale_invoices.index'), filters, { preserveState: true });
};

const createForm = reactive({
    isBank: false,
    isMfs: false,
    isCash: true,
    party_id: null,
    shade_id: '',
    batch_id: '',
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


const showQpFunction = (product) => {
    const existingItem = createForm.items.find(item => item.product_id === product.id);

    if (existingItem) {
        price.value = existingItem.last_sale_price;
    } else {
        price.value = product.purchase_price;
        //price.value = product.last_sale_price;
    }

    showQP.value = true;
};

const addProduct = (product, p, q) => {
    if (!product) return;

    const existingItemIndex = createForm.items.findIndex(item => item.product_id === product.id);

    if (existingItemIndex !== -1) {
        // Add new quantity to existing quantity
        createForm.items[existingItemIndex].purchase_prduct_quantity += q;
        // Update the price to the new price
        createForm.items[existingItemIndex].last_sale_price = p || 0;
    } else {
        // Add new item
        createForm.items.push({
            product_id: product.id,
            product_name: product.product_name,
            purchase_prduct_quantity: q,
            total_quantity: product.stock_quantity || 0,
            last_sale_price: p || 0,
            product_sale_price: product.sale_price || 0,
        });
    }

    updateTotals();

    selectedProduct.value = null;
    price.value = 0;
    quantity.value = 1;
    showQP.value = false;
    if (productMultiselect.value) {
        // Access the input element inside Multiselect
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
    Object.assign(createForm, {
        party_id: null,
        sale_inv_memo_no: '',
        shade_id: '',
        batch_id: '',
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
    selectedShade.value = null
    selectedKhamari.value = null
    selectedBankTransfer.value = null
    selectedBankCheque.value = null
    showCreateModal.value = true;
};

const updateTotals = () => {
    createForm.sale_inv_gross_amount = createForm.items
        .reduce((sum, item) => sum + item.purchase_prduct_quantity * item.last_sale_price, 0)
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
    updatePaidAmount()
};

const updatePercent = () => {
    createForm.sale_inv_gross_amount = createForm.items
        .reduce((sum, item) => sum + (item.purchase_prduct_quantity * item.last_sale_price), 0)
        .toFixed(2);

    const gross = parseFloat(createForm.sale_inv_gross_amount);
    createForm.sale_inv_vat_amount = ((gross * (parseFloat(createForm.sale_inv_vat_percent) || 0)) / 100).toFixed(2);
    createForm.sale_inv_tax_amount = ((gross * (parseFloat(createForm.sale_inv_tax_percent) || 0)) / 100).toFixed(2);
    createForm.sale_inv_gst_amount = ((gross * (parseFloat(createForm.sale_inv_gst_percent) || 0)) / 100).toFixed(2);
    createForm.sale_inv_discount_amount = ((gross * (parseFloat(createForm.sale_inv_discount_percent) || 0)) / 100).toFixed(2);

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

    createForm.sale_inv_paid_amount = ((parseFloat(createForm.cash.amount) || 0) +
        mfsTotal +
        bankTotal
    ).toFixed(2);


    if (parseFloat(createForm.sale_inv_paid_amount) > parseFloat(createForm.sale_inv_neet_amount)) {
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
    router.post(route('sale_invoices.store'), { ...createForm }, {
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
    router.delete(route('sale_invoices.destroy', id));
}







// Watchers for Multiselect
watch(selectedSupplier, (val) => {
    createForm.party_id = val?.id;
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
watch(selectedParty, (val) => {
    filters.party_id = val?.id || null;
});
watch(selectedBankTransfer, (val) => {
    createForm.bank.transfer.receiver_account_id = val?.id || null;
});
watch(selectedBankCheque, (val) => {
    createForm.bank.cheque.receiver_account_id = val?.id || null;
});
watch(selectedBatch, (val) => {
    createForm.batch_id = val?.id || null;
});


watch(selectedShade, async (val) => {
    batches.value = [];
    createForm.batch_id = null;
    selectedBatch.value = null;
    createForm.shade_id = val?.id || null;

    // set khamari from selected shade
    selectedKhamari.value = props.khamari.find((i) => i.id == val?.khamari_id) || null;
    if (selectedKhamari.value) {
        createForm.party_id = selectedKhamari.value.id
    }

    // fetch batches for this shade
    if (val?.id) {
        try {
            let res = await axios.get(`/get-all-batch?shade_id=${val.id}`);
            batches.value = res.data.batches;
        } catch (e) {
            console.error("Error fetching batches:", e);
            batches.value = [];
        }
    } else {
        batches.value = [];
    }
});




</script>

<template>

    <Head title="SaleInvoices" />
    <CustomLayout>
        <div class="block justify-between page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('saleInvoice') }}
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
                        href="/sale-returns">{{ $t('saleReturn') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/due-collection">{{ $t('saleDueCollection') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/sale_invoices">{{ $t('saleInvoice') }}
                    </a>
                </li>
            </ol>
        </div>


        <div class="box">
            <div class="box-header justify-between items-center">
                <div class="box-title text-lg font-semibold">{{ $t('saleInvoiceList') }}</div>
                <div class="prism-toggle flex gap-2">
                    <button v-if="can('sale-invoice-add')" @click.prevent="openCreateModal" type="button"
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
            <PrintLayout>
                <div class="box-body">
                    <!-- Filter block with transition -->
                    <transition name="slide-fade">
                        <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4  no-print">
                            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
                                <div>
                                    <label class="form-label">Sale Type</label>
                                    <Multiselect v-model="filters.sale_type" :options="saleType"
                                        placeholder="Select Type" />
                                </div>
                                <div>
                                    <label class="form-label required">Party</label>
                                    <Multiselect required v-model="selectedParty" :options="parties" label="party_name"
                                        track-by="id" placeholder="Select Party" />
                                </div>
                                <div>
                                    <label class="form-label">Start Date</label>
                                    <input type="date" v-model="filters.start_date" class="form-control" />
                                </div>
                                <div>
                                    <label class="form-label">End Date</label>
                                    <input type="date" v-model="filters.end_date" class="form-control" />
                                </div>

                            </div>

                            <div class="flex justify-end mt-4 gap-2">

                                <button @click.prevent="resetFilters()"
                                    class="ti-btn ti-btn-warning-full px-5 py-2 text-sm">
                                    <i class="ti ti-refresh me-1"></i> Reset
                                </button> <button @click.prevent="applyFilters()"
                                    class="ti-btn ti-btn-primary px-5 py-2 text-sm">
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
                                    <th scope="col" class="text-start">Branch</th>
                                    <th scope="col" class="text-start">Customer</th>
                                    <th scope="col" class="text-start">Invoice Date</th>
                                    <th scope="col" class="text-end">Net Amount</th>
                                    <th scope="col" class="text-end">Paid Amount</th>
                                    <th scope="col" class="text-end">Due Amount</th>
                                    <th scope="col" class="text-center">
                                        <span class=" w-full">Status</span>

                                    </th>
                                    <th scope="col" class="flex justify-end no-print">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(invoice, index) in props.data.data" :key="invoice.id"
                                    class="border-b border-defaultborder">
                                    <th>{{ index + 1 }}</th>
                                    <td>
                                        <a @click="can('sale-invoice-edit') && viewInvoice(invoice.id)"
                                            class="text-primary hover:text-primary dark:text-primary truncate">
                                            <div>
                                                <div class="leading-none pb-1">
                                                    <span class="font-extrabold">S-INV-{{ padToSixDigits(invoice.id)
                                                        }}</span>
                                                </div>
                                                <div class="leading-none">
                                                    <span class="text-[0.6875rem] font-bold">Memo No: </span> <span
                                                        class="text-[0.6875rem] ">{{
                                                            invoice.sale_inv_memo_no || 'N/A' }}</span>
                                                </div>
                                            </div>
                                        </a>
                                    </td>
                                    <th>{{ invoice.branch?.branch_name || 'N/A' }}</th>
                                    <td>{{ invoice.party?.party_name || 'N/A' }}</td>
                                    <td>{{ formatDate(invoice.sale_inv_date) }}</td>
                                    <td class="text-end">{{ currencySymbol }} {{
                                        invoice.sale_inv_neet_amount.toFixed(decimalPoint) ||
                                        '00' }} </td>
                                    <td class="text-end">{{ currencySymbol }} {{
                                        invoice.sale_inv_paid_amount.toFixed(decimalPoint) ||
                                        '00' }}</td>
                                    <td class="text-end">{{ currencySymbol }} {{ (invoice.sale_inv_neet_amount -
                                        (invoice.sale_inv_paid_amount -
                                            invoice.sale_inv_return_amount).toFixed(decimalPoint))
                                        || '00' }}</td>
                                    <td class="text-center">
                                        <div class="flex justify-center w-full">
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
                                        <button v-if="can('sale-invoice-edit')" @click="viewInvoice(invoice.id)"
                                            class="ti-btn ti-btn-sm ti-btn-info">
                                            <i class="ri-eye-line"></i>
                                        </button>
                                        <!--<Alert @confirm="deleteData(invoice.id)" title="Delete Invoice"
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
                            <!-- Totals -->
                            <tfoot v-if="props.data.data.length">
                                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                                    <td colspan="5" class="text-right pr-2">Total:</td>

                                    <!-- Net -->
                                    <td class="text-end">
                                        {{
                                            props.data.data.reduce(
                                                (sum, i) => sum + (parseFloat(i.sale_inv_neet_amount) || 0),
                                                0
                                        ).toFixed(decimalPoint)
                                        }} {{ currencySymbol }}
                                    </td>

                                    <!-- Paid -->
                                    <td class="text-end">
                                        {{
                                            props.data.data.reduce(
                                                (sum, i) => sum + (parseFloat(i.sale_inv_paid_amount) || 0),
                                                0
                                        ).toFixed(decimalPoint)
                                        }} {{ currencySymbol }}
                                    </td>

                                    <!-- Due -->
                                    <td class="text-end">
                                        {{
                                            props.data.data.reduce(
                                                (sum, i) =>
                                                    sum +
                                                    (parseFloat(i.sale_inv_neet_amount) || 0) -
                                                    (((parseFloat(i.sale_inv_paid_amount) || 0) -
                                                        (parseFloat(i.sale_inv_return_amount) || 0)) || 0),
                                        0
                                        ).toFixed(decimalPoint)
                                        }} {{ currencySymbol }}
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

        <MyModal size="xl" v-model="showCreateModal" title="Add Sale Invoice" :submit="submitCreateForm"
            :submitBtn="true" :closeBtn="true" class="no-print">
            <div class="grid grid-cols-12 gap-4 bg-secondary/10 rounded-md p-2">

                <div class="md:col-span-3 col-span-12 mb-3">
                    <label class="form-label ">Shade</label>
                    <Multiselect v-model="selectedShade" :options="props.shade" label="shade_name" track-by="id"
                        placeholder="Select Shade" />
                </div>
                <div class="md:col-span-2 col-span-12 mb-3" v-if="selectedShade">
                    <label class="form-label required">Batch</label>
                    <Multiselect :disabled="!batches?.length" required v-model="selectedBatch" :options="batches"
                        label="batch_title" track-by="id" placeholder="Select Batch"
                        @input="createForm.batch_id = $event?.id || null" />
                </div>
                <div v-if="selectedShade" class="md:col-span-3 col-span-12 mb-3">
                    <label class="form-label required">Khamari</label>
                    <Multiselect disabled required v-model="selectedKhamari" :options="props.khamari" label="party_name"
                        track-by="id" placeholder="Select Party" />
                    <span v-if="errors.party_id" class="text-red-500 text-sm">{{ errors.party_id }}</span>
                </div>
                <div v-if="selectedShade == null" class="md:col-span-5 col-span-12 mb-3">
                    <label class="form-label required">Party</label>
                    <div class="flex gap-2">
                        <Multiselect required v-model="selectedSupplier" :options="props.party" label="party_name"
                            track-by="id" placeholder="Select Party" />
                        <button @click.prevent="partyModal.openModal()" class="ti-btn ti-btn-dark !py-1">+</button>
                        <PartyModal ref="partyModal" :party-types="partyTypes" @party-created="onPartyCreated" />
                    </div>
                </div>
                <div class="md:col-span-2 col-span-12 mb-3">
                    <label class="form-label">Invoice Memo No</label>
                    <input v-model="createForm.sale_inv_memo_no" type="text" class="form-control"
                        placeholder="Enter Memo No" />
                    <span v-if="errors.sale_inv_memo_no" class="text-red-500 text-sm">{{ errors.sale_inv_memo_no
                        }}</span>
                </div>
                <div class="md:col-span-2 col-span-12 mb-3">
                    <label class="form-label">Invoice Date</label>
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
                    <input style="padding:6px 8px" v-model="quantity" type="number" class="form-control" />
                </div>
                <div v-if="showQP" class="md:col-span-3 col-span-12 mb-3">
                    <label class="form-label">Price</label>
                    <input style="padding:6px 8px" v-model="price" type="number" step="0.01" class="form-control" />
                </div>
                <div v-if="showQP" class="md:col-span-2 col-span-12 mb-3 mt-5">
                    <label class="form-label mt-5"></label>
                    <button style="padding:7px 8px" ref="productMultiselect"
                        @click.prevent="addProduct(selectedProduct, price, quantity)"
                        class="ti-btn ti-btn-primary mt-6 w-full focus:outline-none focus:ring-4 focus:ring-offset-4 focus:ring-primary/70 focus:ring-offset-white">Submit</button>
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
                                    <th scope="col" class="text-start">Stock</th>
                                    <th scope="col" class="text-start">Quantity</th>
                                    <th scope="col" class="text-start">Price</th>
                                    <!--<th scope="col" class="text-start">Purchase Price</th>-->
                                    <th scope="col" class="text-start" style="text-align: right !important;">Total Price
                                    </th>
                                    <th scope="col" class="flex justify-end no-print">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-if="createForm.items.length < 1">
                                    <td colspan="7" class="text-center">
                                        <div class="text-center bg-danger/10 p-2 rounded-md">No Product Added</div>
                                    </td>
                                </tr>
                                <tr v-for="(item, index) in createForm.items" :key="index"
                                    class="border-b border-defaultborder">
                                    <td>{{ index + 1 }}</td>
                                    <td>
                                        <div>
                                            <div class="leading-none pb-1">
                                                <span class="font-extrabold">{{ item.product_name }}</span>
                                            </div>
                                            <div class="leading-none">
                                                <span class="text-[0.6875rem] font-bold"></span> <span
                                                    class="text-[0.6875rem] ">ID:{{
                                                    padToSixDigits(item.product_id) }}</span>
                                            </div>
                                        </div>

                                    </td>
                                    <td>{{ item.total_quantity }}</td>
                                    <td>
                                        <input v-model.number="item.purchase_prduct_quantity" type="number" min="0"
                                            step="0.01" :max="item.total_quantity" class="form-control w-20"
                                            @input="updateTotals" />
                                    </td>
                                    <td>
                                        <input v-model.number="item.last_sale_price" type="number" step="0.01"
                                            class="form-control w-24" @input="updateTotals" />
                                    </td>
                                    <!--<td>
                    {{ item }}
                  </td>-->
                                    <td style="text-align: right !important;">{{ (item.purchase_prduct_quantity *
                                        item.last_sale_price).toFixed(2) }}</td>

                                    <td class="flex justify-end gap-2 no-print">
                                        <button class="ti-btn ti-btn-sm ti-btn-danger"
                                            @click.prevent="removeProduct(index)">
                                            <i class="ri-delete-bin-line"></i>
                                        </button>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="7">
                                        <div class="grid grid-cols-12">
                                            <div class="md:col-span-6">
                                                <div class="grid grid-cols-12 gap-4">

                                                    <div
                                                        class="md:col-span-11 border p-4 rounded-md shadow bg-gray-100">
                                                        <h3 class="font-bold text-lg mb-2">Select Payment Methods</h3>
                                                        <div class="flex gap-4">
                                                            <label class="flex items-center">
                                                                <input type="checkbox" v-model="createForm.isCash"
                                                                    class="mr-2" />
                                                                Cash Payment
                                                            </label>
                                                            <label class="flex items-center">
                                                                <input type="checkbox" v-model="createForm.isMfs"
                                                                    class="mr-2" />
                                                                MFS Payment
                                                            </label>
                                                            <label class="flex items-center">
                                                                <input type="checkbox" v-model="createForm.isBank"
                                                                    class="mr-2" />
                                                                Bank Payment
                                                            </label>
                                                        </div>
                                                    </div>


                                                    <!-- Cash Box -->
                                                    <div v-if="createForm.isCash"
                                                        class="col-span-11 border p-4 rounded-md shadow bg-primary/10">
                                                        <h6 class="font-bold mb-2">Cash Payment</h6>
                                                        <div class="grid grid-cols-12 gap-4">
                                                            <div class="col-span-12">
                                                                <label class="form-label block">Amount</label>
                                                                <input type="number"
                                                                    v-model.number="createForm.cash.amount"
                                                                    @input="updatePaidAmount()"
                                                                    class="form-control w-full" min="0" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- MFS Box -->
                                                    <div v-if="createForm.isMfs"
                                                        class="col-span-11 border p-4 rounded-md shadow bg-warning/10">
                                                        <h6 class="font-bold mb-2">MFS Payment</h6>
                                                        <div class=" p-2 rounded-md shadow-inner  border border-grey-600  bg-warning/20"
                                                            v-if="bkash != null">
                                                            <div class="grid grid-cols-12 gap-4">
                                                                <div class="md:col-span-6">
                                                                    <span
                                                                        class="font-bold text-gray-600 my-2">BKASH</span>
                                                                    <br />
                                                                    <span>Title: {{ bkashInfo?.bank_account_title
                                                                        }}</span><br />
                                                                    <span>A/C: {{ bkashInfo?.bank_account_number
                                                                        }}</span>
                                                                </div>
                                                                <div class="md:col-span-6">
                                                                    <div class="mb-1">
                                                                        <input type="text" placeholder="Transaction No"
                                                                            v-model="createForm.mfs.bkash.transaction_number"
                                                                            class="form-control w-full !p-1" />
                                                                    </div>
                                                                    <div>
                                                                        <input placeholder="Amount" type="number"
                                                                            required
                                                                            :disabled="!createForm.mfs.bkash.transaction_number"
                                                                            v-model.number="createForm.mfs.bkash.amount"
                                                                            @input="updatePaidAmount()"
                                                                            class="form-control w-full !p-1" />
                                                                    </div>
                                                                </div>
                                                            </div>

                                                        </div>
                                                        <div class="mt-3 p-2 rounded-md   shadow-inner  border border-grey-600  bg-warning/20"
                                                            v-if="nagad != null">

                                                            <div class="grid grid-cols-12 gap-4">
                                                                <div class="md:col-span-6">
                                                                    <span
                                                                        class="font-bold text-gray-600 my-2">NAGAD</span>
                                                                    <br />
                                                                    <span>Title: {{ nagadInfo?.bank_account_title
                                                                        }}</span><br />
                                                                    <span>A/C: {{ nagadInfo?.bank_account_number
                                                                        }}</span>
                                                                </div>
                                                                <div class="md:col-span-6">
                                                                    <input type="text" placeholder="Transaction No"
                                                                        v-model="createForm.mfs.nagad.transaction_number"
                                                                        class="form-control w-full !p-1 mb-1" /> <br />
                                                                    <input type="number" placeholder="Amount"
                                                                        v-model.number="createForm.mfs.nagad.amount"
                                                                        :disabled="!createForm.mfs.nagad.transaction_number"
                                                                        required @input="updatePaidAmount()"
                                                                        class="form-control w-full !p-1" min="0" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="mt-3 p-2 rounded-md   shadow-inner  border border-grey-600  bg-warning/20"
                                                            v-if="rocket != null">

                                                            <div class="grid grid-cols-12 gap-4">
                                                                <div class="md:col-span-6">
                                                                    <span
                                                                        class="font-bold text-gray-600 my-2">ROCKET</span>
                                                                    <br />
                                                                    <span>Title: {{ rocketInfo?.bank_account_title
                                                                        }}</span><br />
                                                                    <span>A/C: {{ rocketInfo?.bank_account_number
                                                                        }}</span>
                                                                </div>
                                                                <div class="md:col-span-6">
                                                                    <input type="text" placeholder="Transaction No"
                                                                        v-model="createForm.mfs.rocket.transaction_number"
                                                                        class="form-control w-full !p-1 mb-1" /> <br />
                                                                    <input placeholder="Amount" type="number"
                                                                        :disabled="!createForm.mfs.rocket.transaction_number"
                                                                        required
                                                                        v-model.number="createForm.mfs.rocket.amount"
                                                                        @input="updatePaidAmount()"
                                                                        class="form-control w-full !p-1" min="0" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="mt-3 p-2 rounded-md   shadow-inner  border border-grey-600  bg-warning/20"
                                                            v-if="tap != null">
                                                            <div class="grid grid-cols-12 gap-4">
                                                                <div class="md:col-span-6">
                                                                    <span
                                                                        class="font-bold text-gray-600 my-2">TAP</span>
                                                                    <br />
                                                                    <span>Title: {{ tapInfo?.bank_account_title
                                                                        }}</span><br />
                                                                    <span>A/C: {{ tapInfo?.bank_account_number }}</span>
                                                                </div>
                                                                <div class="md:col-span-6">
                                                                    <input placeholder="Transaction No" type="text"
                                                                        v-model="createForm.mfs.tap.transaction_number"
                                                                        class="form-control w-full !p-1 mb-1" /> <br />
                                                                    <input placeholder="Amount" type="number"
                                                                        :disabled="!createForm.mfs.tap.transaction_number"
                                                                        required
                                                                        v-model.number="createForm.mfs.tap.amount"
                                                                        @input="updatePaidAmount()"
                                                                        class="form-control w-full !p-1" min="0" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!-- Bank Box -->
                                                    <div v-if="createForm.isBank"
                                                        class="col-span-11 border p-4 rounded-md shadow bg-info/10">
                                                        <h6 class="font-bold mb-2">BANK PAYMENT</h6>

                                                        <div
                                                            class=" p-2 rounded-md shadow-inner  border border-grey-600  bg-info/20">
                                                            <h6 class="font-bold text-sm text-gray-600 mb-2">BANK
                                                                TRANSFER</h6>
                                                            <div class="grid grid-cols-12 gap-4">
                                                                <div class="md:col-span-5 col-span-12">
                                                                    <label class="form-label block ">Account</label>
                                                                    <Multiselect v-model="selectedBankTransfer"
                                                                        :options="props.bankAccount.filter(i => i.bank_account_type != 6)"
                                                                        label="bank_account_title" track-by="id"
                                                                        placeholder="Select Account" />
                                                                </div>

                                                                <div class="md:col-span-4 col-span-12">
                                                                    <label class="form-label block "
                                                                        :class="{ 'required': createForm.bank.transfer?.receiver_account_id != null }">Transaction
                                                                        Number</label>
                                                                    <input
                                                                        :disabled="!createForm.bank.transfer?.receiver_account_id"
                                                                        style="padding:6px 8px" type="text" required
                                                                        v-model="createForm.bank.transfer.transaction_number"
                                                                        class="form-control" />
                                                                </div>

                                                                <div class="md:col-span-3 col-span-12">
                                                                    <label class="form-label block"
                                                                        :class="{ 'required': createForm.bank.transfer.receiver_account_id != null }">Amount</label>
                                                                    <input
                                                                        :disabled="!createForm.bank.transfer.receiver_account_id"
                                                                        required style="padding:6px 8px" type="number"
                                                                        v-model.number="createForm.bank.transfer.amount"
                                                                        @input="updatePaidAmount()" class="form-control"
                                                                        min="0" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div
                                                            class="p-2 rounded-md shadow-inner  border border-grey-600  bg-info/20 mt-3">
                                                            <h6 class="font-bold text-sm text-gray-600 my-2">BANK CHEQUE
                                                            </h6>
                                                            <div class="grid grid-cols-12 gap-4">
                                                                <div class="md:col-span-5 col-span-12">
                                                                    <label class="form-label block ">Account</label>
                                                                    <Multiselect v-model="selectedBankCheque"
                                                                        :options="props.bankAccount"
                                                                        label="bank_account_title" track-by="id"
                                                                        placeholder="Select Account" />
                                                                </div>
                                                                <div class="md:col-span-7 col-span-12">
                                                                    <label class="form-label block"
                                                                        :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Client
                                                                        Bank
                                                                        Name</label>
                                                                    <input type="text"
                                                                        :disabled="!createForm.bank.cheque.receiver_account_id"
                                                                        required
                                                                        v-model="createForm.bank.cheque.client_bank_name"
                                                                        class="form-control" />
                                                                </div>
                                                                <div class="md:col-span-5 col-span-12">
                                                                    <label class="form-label block"
                                                                        :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Client
                                                                        Bank
                                                                        Account</label>
                                                                    <input type="text"
                                                                        :disabled="!createForm.bank.cheque.receiver_account_id"
                                                                        required
                                                                        v-model="createForm.bank.cheque.client_bank_account"
                                                                        class="form-control" />
                                                                </div>
                                                                <div class="md:col-span-4 col-span-12">
                                                                    <label class="form-label block"
                                                                        :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Cheque
                                                                        Number</label>
                                                                    <input type="text"
                                                                        :disabled="!createForm.bank.cheque.receiver_account_id"
                                                                        required
                                                                        v-model="createForm.bank.cheque.cheque_number"
                                                                        class="form-control" />
                                                                </div>
                                                                <div class="md:col-span-3 col-span-12">
                                                                    <label class="form-label block"
                                                                        :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Amount</label>
                                                                    <input
                                                                        :disabled="!createForm.bank.cheque.receiver_account_id"
                                                                        type="number" required
                                                                        v-model.number="createForm.bank.cheque.amount"
                                                                        @input="updatePaidAmount()" class="form-control"
                                                                        min="0" />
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
                                                                <input type="number" disabled
                                                                    v-model.number="createForm.sale_inv_gross_amount"
                                                                    class="form-control w-full !rounded-md invoice-amount-input"
                                                                    placeholder="Enter Amount" />
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <th scope="row">
                                                                <div class="font-semibold">Vat <span
                                                                        class="text-danger">(+)</span>:</div>
                                                            </th>
                                                            <td>
                                                                <div class="flex items-center gap-2">
                                                                    <div class="input-group flex-nowrap">
                                                                        <input type="number"
                                                                            v-model.number="createForm.sale_inv_vat_percent"
                                                                            class="form-control w-full !rounded-md invoice-amount-input"
                                                                            @input="updatePercent"
                                                                            placeholder="Percentage" />
                                                                        <span
                                                                            class="input-group-text !rounded-md text-gray-500 px-2">%</span>
                                                                    </div>
                                                                    <input type="number" @input="updateTotals"
                                                                        :disabled="createForm.sale_inv_vat_percent > 0"
                                                                        v-model.number="createForm.sale_inv_vat_amount"
                                                                        class="form-control w-full !rounded-md invoice-amount-input"
                                                                        placeholder="Amount" />
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <th scope="row">
                                                                <div class="font-semibold">GST <span
                                                                        class="text-danger">(+)</span>:</div>
                                                            </th>
                                                            <td>
                                                                <div class="flex items-center gap-2">
                                                                    <div class="input-group flex-nowrap">
                                                                        <input type="number"
                                                                            v-model.number="createForm.sale_inv_gst_percent"
                                                                            class="form-control w-full !rounded-md invoice-amount-input"
                                                                            @input="updatePercent"
                                                                            placeholder="Percentage" />
                                                                        <span
                                                                            class="input-group-text !rounded-md text-gray-500 px-2">%</span>
                                                                    </div>
                                                                    <input type="number" @input="updateTotals"
                                                                        :disabled="createForm.sale_inv_gst_percent > 0"
                                                                        v-model.number="createForm.sale_inv_gst_amount"
                                                                        class="form-control w-full !rounded-md invoice-amount-input"
                                                                        placeholder="Amount" />
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <th scope="row">
                                                                <div class="font-semibold">Discount <span
                                                                        class="text-success">(-)</span>:</div>
                                                            </th>
                                                            <td>
                                                                <div class="flex items-center gap-2">
                                                                    <div class="input-group flex-nowrap">
                                                                        <input type="number"
                                                                            v-model.number="createForm.sale_inv_discount_percent"
                                                                            @input="updatePercent"
                                                                            class="form-control w-full !rounded-md invoice-amount-input min-w-[200px]"
                                                                            placeholder="Percentage" />
                                                                        <span
                                                                            class="input-group-text !rounded-md text-gray-500 px-2">%</span>
                                                                    </div>
                                                                    <input type="number" @input="updateTotals"
                                                                        :disabled="createForm.sale_inv_discount_percent > 0"
                                                                        v-model.number="createForm.sale_inv_discount_amount"
                                                                        class="form-control w-full !rounded-md invoice-amount-input"
                                                                        placeholder="Amount" />
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <th scope="row">
                                                                <div class="font-semibold required">Net Amount:</div>
                                                            </th>
                                                            <td>
                                                                <input type="number" required disabled
                                                                    v-model.number="createForm.sale_inv_neet_amount"
                                                                    class="form-control w-full !rounded-md invoice-amount-input" />
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <th scope="row">
                                                                <div class="font-semibold">Paid Amount:</div>
                                                            </th>
                                                            <td>
                                                                <input type="number" disabled
                                                                    v-model.number="createForm.sale_inv_paid_amount"
                                                                    class="form-control w-full !rounded-md invoice-amount-input" />
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <th scope="row">
                                                                <div class="font-semibold">Due Amount:</div>
                                                            </th>
                                                            <td>
                                                                <input type="number" disabled
                                                                    v-model.number="createForm.sale_inv_due_amount"
                                                                    class="form-control w-full !rounded-md invoice-amount-input" />
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <th scope="row">
                                                                <div class="font-semibold">Return Amount:</div>
                                                            </th>
                                                            <td>
                                                                <input type="number" disabled
                                                                    v-model.number="createForm.sale_inv_return_amount"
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

    .multiselect__placeholder {
        margin-bottom: 2px !important;
    }
}
</style>
