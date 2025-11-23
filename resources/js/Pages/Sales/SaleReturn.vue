<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, watch } from 'vue'
import { router } from '@inertiajs/vue3'
import axios from 'axios'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import Alert from '@/Components/Alert.vue'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import PrintLayout from '../Print/PrintLayout.vue'
import Swal from 'sweetalert2'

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


const props = defineProps({
    saleReturns: Array,
    branches: Array,
    parties: Array,
    invoices: Array,
    filters: Object,
    bankAccount: Array,
    shade: Array,
    khamari: Array,

})

const showFilter = ref(false)
const showCreateModal = ref(false)
const isSubmit = ref(false)
const returnableQty = ref([])
const selectedShade = ref(null);

const selectedKhamari = ref(null);

const selectedBankTransfer = ref()
const selectedBankCheque = ref()
const totalPaidAmount = ref()


const printPage = () => window.print()

const filterForm = reactive({
    branch_id: props.filters.branch_id ?? null,
    party_id: props.filters.party_id ?? null,
    sale_inv_id: props.filters.sale_inv_id ?? null,
    from_date: props.filters.from_date ?? '',
    to_date: props.filters.to_date ?? '',
})

function applyFilters() {
    router.get(route('sale-returns.index'), filterForm, {
        preserveState: true,
        preserveScroll: true
    })
}

function resetFilters() {
    Object.assign(filterForm, {
        branch_id: null,
        party_id: null,
        party_id_only: null,
        sale_inv_id: null,
        from_date: '',
        to_date: '',

    })
    applyFilters()
}

const selectedParty = ref()

const createForm = reactive({
    branch_id: null,
    shade_id: null,
    party_id: null,
    party_id_only: null,
    sale_inv_id: 1,
    sale_return_amount: '',
    sale_return_date: '',
    sale_return_discount_amount: '',
    note_id: null,
    status: 1,
    items: [],
    sale_return_due_adj: '',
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
    isCash: false,
    isMfs: false,
    isBank: false
})

watch(createForm.party_id, (val) => {
    createForm.party_id_only = val?.id || null;
})

function getCurrentDateTimeLocal() {
    const now = new Date()
    const offset = now.getTimezoneOffset()
    const localTime = new Date(now.getTime() - offset * 60 * 1000)
    return localTime.toISOString().slice(0, 16)
}

function padToSixDigits(num) {
    return num.toString().padStart(6, '0');
}
const viewInvoice = (id) => {
    router.visit(route('sale-returns.view', id));
};

const openCreateModal = () => {
    resetModalData()
    showCreateModal.value = true
}

function resetModalData() {
    Object.assign(createForm, {
        branch_id: null,
        shade_id: null,
        party_id: null,
        party_id_only: null,
        sale_inv_id: 1,
        sale_return_amount: '',
        sale_return_date: getCurrentDateTimeLocal(),
        sale_return_discount_amount: '',
        note_id: null,
        status: 1,
        items: [],
        sale_return_due_adj: '',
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
        isCash: false,
        isMfs: false,
        isBank: false
    })
    filteredInvoices.value = []
    selectedPartyDetails.value = null
    selectedInvoiceDetails.value = null
    saleReturnsByParty.value = []
    selectedShade.value = null
    selectedKhamari.value = null
    selectedBankTransfer.value = null
    selectedBankCheque.value = null
    totalPaidAmount.value = 0

}

const filteredInvoices = ref([])
const selectedPartyDetails = ref(null)
const selectedInvoiceDetails = ref(null)
const saleReturnsByParty = ref([])
const mfsTypes = ['Bkash', 'Nagad', 'Rocket']
const bankMethods = ['Cheque', 'Online Transfer']

watch(() => createForm.party_id, async (newVal) => {
    if (!newVal) {
        saleReturnsByParty.value = []
        selectedPartyDetails.value = null
        return
    }

    const partyId = newVal?.party_id ?? newVal?.id ?? null
    if (!partyId) return

    createForm.party_id_only = partyId
    selectedPartyDetails.value = newVal

    filteredInvoices.value = props.invoices.filter(
        inv => inv.party_id == partyId
    )
})

const invoice_id = ref(null)

watch(() => createForm.sale_inv_id, async (newVal) => {
    //alert('k')
    const partyId = createForm.party_id?.id
    invoice_id.value = newVal?.id

    if (partyId && newVal) {
        const res = await axios.get(route('sale-returns.by-party', partyId), {
            params: {
                sale_inv_id: newVal.id,
            },
        })
        saleReturnsByParty.value = res.data.returns
        returnableQty.value = res.data.productQuantities;
    }

    if (newVal) {
        const res = await axios.get(route('sale-returns.show', newVal.id))
        selectedInvoiceDetails.value = res.data
        createForm.items = selectedInvoiceDetails.value?.items.map(item => ({
            product_id: item.product_id,
            sale_return_product_quantity: 0,
            sale_return_product_price: item.sale_inv_item_price,
            sale_return_item_discount: 0
        })) || []
    } else {
        selectedInvoiceDetails.value = null
        createForm.items = []
    }
})



function updateReturnItem(index, quantity) {


    const invoiceItem = selectedInvoiceDetails.value?.items?.[index];
    const formItem = createForm.items?.[index];

    //if (!invoiceItem || !formItem) {
    //  console.warn('Invoice item or form item is missing');
    //  return;
    //}

    //sale_return_discount_amount

    const maxQty = invoiceItem?.product_quantity;


    createForm.sale_return_amount = createForm.items.reduce((total, item) => {
        const qty = parseFloat(item.sale_return_product_quantity) || 0;
        const price = parseFloat(item.sale_return_product_price) || 0;
        const discount = parseFloat(item.sale_return_item_discount) || 0;
        return total + (qty * price - discount);
    }, 0).toFixed(2) - createForm.sale_return_discount_amount;

    if (quantity >= 0 && quantity <= maxQty) {
        formItem.sale_return_product_quantity = parseFloat(quantity) || 0;

        // Debugging
        console.log('Updated quantity:', formItem.sale_return_product_quantity);

        // Recalculate total return amount
        createForm.sale_return_amount = createForm.items.reduce((total, item) => {
            const qty = parseFloat(item.sale_return_product_quantity) || 0;
            const price = parseFloat(item.sale_return_product_price) || 0;
            const discount = parseFloat(item.sale_return_item_discount) || 0;
            return total + (qty * price - discount);
        }, 0).toFixed(2) - createForm.sale_return_discount_amount;

        //console.log('Updated return amount:', createForm.sale_return_amount);
    }
}

const updatePaidAmount = () => {
    totalPaidAmount.value = (parseFloat(createForm.purchase_return_due_adj) || 0) +
        (parseFloat(createForm.cash?.amount) || 0) +
        (parseFloat(createForm.mfs?.bkash?.amount) || 0) +
        (parseFloat(createForm.mfs?.nagad?.amount) || 0) +
        (parseFloat(createForm.mfs?.rocket?.amount) || 0) +
        (parseFloat(createForm.mfs?.tap?.amount) || 0) +
        (parseFloat(createForm.bank?.transfer?.amount) || 0) +
        (parseFloat(createForm.bank?.cheque?.amount) || 0);
}

async function submitCreateForm() {
    //alert(parseFloat(createForm.sale_return_amount))
    const paidAmount = (parseFloat(createForm.sale_return_due_adj) || 0) +
        (parseFloat(createForm.cash?.amount) || 0) +
        (parseFloat(createForm.mfs?.bkash?.amount) || 0) +
        (parseFloat(createForm.mfs?.nagad?.amount) || 0) +
        (parseFloat(createForm.mfs?.rocket?.amount) || 0) +
        (parseFloat(createForm.mfs?.tap?.amount) || 0) +
        (parseFloat(createForm.bank?.transfer?.amount) || 0) +
        (parseFloat(createForm.bank?.cheque?.amount) || 0)
        ;

    const totalAmount = parseFloat(createForm.sale_return_amount)


    if (totalAmount != paidAmount) {
        isSubmit.value = false;
        Swal.fire({
            icon: 'error',
            title: 'Amount Mismatch',
            text: totalAmount > paidAmount
                ? 'Total amount is less than the  amount.'
                : 'Total amount is more than the  amount.',
            confirmButtonText: 'OK',
        });
        return;
    }

    isSubmit.value = true
    try {
        const payload = {
            branch_id: createForm.branch_id?.branch_id ?? createForm.branch_id,
            shade_id: createForm.shade_id?.shade_id ?? createForm.shade_id,
            party_id: createForm.party_id?.party_id ?? createForm.party_id,
            party_id_only: createForm.party_id_only,
            sale_inv_id: invoice_id.value,
            sale_return_amount: createForm.sale_return_amount,
            sale_return_date: createForm.sale_return_date,
            sale_return_discount_amount: createForm.sale_return_discount_amount,
            sale_return_due_adj: createForm.sale_return_due_adj,
            note_id: createForm.note_id,
            status: createForm.status,
            items: createForm.items.filter(item => item.sale_return_product_quantity > 0),
            cash: createForm.isCash ? createForm.cash : null,
            mfs: createForm.isMfs ? createForm.mfs : null,
            bank: createForm.isBank ? createForm.bank : null
        }

        await router.post(route('sale-returns.store'), payload, {
            onSuccess() {
                isSubmit.value = false
                showCreateModal.value = false
                resetModalData()
                router.reload()
            },
            onError() {
                isSubmit.value = false
            }
        })
    } catch (error) {
        isSubmit.value = false
    }
}
watch(selectedBankTransfer, (val) => {
    createForm.bank.transfer.receiver_account_id = val?.id || null;
});

watch(selectedBankCheque, (val) => {
    createForm.bank.cheque.receiver_account_id = val?.id || null;
});

function deleteData(id) {
    router.delete(route('sale-returns.destroy', id))
}
</script>

<template>

    <Head title="SaleReturn" />
    <CustomLayout>
        <div class="block justify-between page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('saleReturn') }}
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
            <div class="box-header justify-between items-center no-print">
                <div class="box-title text-lg font-semibold">{{ $t('saleReturnList') }}</div>
                <div class="prism-toggle flex gap-2">
                    <button v-if="can('sale-return-add')" @click.prevent="openCreateModal"
                        class="ti-btn py-2 px-3 ti-btn-primary-full text-sm">
                        <i class="ti ti-plus text-[0.8rem]"></i>
                    </button>
                    <button @click.prevent="showFilter = !showFilter" class="ti-btn py-2 px-3 ti-btn-info-full text-sm">
                        <i class="ti ti-filter text-[0.8rem]"></i>
                    </button>
                    <button @click.prevent="printPage" class="ti-btn py-2 px-3 ti-btn-teal-full text-sm">
                        <i class="ti ti-printer text-[0.8rem]"></i>
                    </button>
                </div>
            </div>

            <div class="box-body">
                <transition name="slide-fade">
                    <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
                        <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
                            <!-- <div>
                <label class="form-label">Branch</label>
                <Multiselect v-model="filterForm.branch_id" :options="props.branches" label="branch_name"
                  track-by="branch_id" placeholder="Select Branch" />
              </div> -->
                            <div>
                                <label class="form-label">Party</label>
                                <Multiselect v-model="filterForm.party_id" :options="props.parties" label="party_name"
                                    track-by="party_id" placeholder="Select Party" />
                            </div>
                            <!-- <div>
                <label class="form-label">Invoice</label>
                <Multiselect v-model="filterForm.sale_inv_id" :options="props.invoices" label="sale_inv_no"
                  track-by="sale_inv_id" placeholder="Select Invoice" />
              </div> -->
                            <div>
                                <label class="form-label">From Date</label>
                                <input type="date" v-model="filterForm.from_date" class="form-control" />
                            </div>
                            <div>
                                <label class="form-label">To Date</label>
                                <input type="date" v-model="filterForm.to_date" class="form-control" />
                            </div>
                        </div>

                        <div class="flex justify-end mt-4 gap-2">

                            <button class="ti-btn ti-btn-warning px-5 py-2 text-sm" @click="resetFilters">
                                <i class="ti ti-refresh me-1"></i> Reset
                            </button>

                            <button class="ti-btn ti-btn-primary-full px-5 py-2 text-sm" @click="applyFilters">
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
                                    <th class="text-start">SN</th>
                                    <th class="text-start">Invoice</th>
                                    <th class="text-start">Party</th>
                                    <th class="text-start">Date</th>
                                    <th class="text-end">Amount</th>
                                    <th class="text-center">Status</th>
                                    <th class="flex justify-end">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(item, index) in props.saleReturns" :key="item.id"
                                    class="border-b border-defaultborder">
                                    <td class="text-start">{{ index + 1 }}</td>
                                    <td>
                                        <a @click="can('sale-return-edit') && viewInvoice(item.id)" target="_blank"
                                            class="text-primary hover:text-primary dark:text-primary truncate">
                                            <div>
                                                <div class="leading-none pb-1">
                                                    <span class="font-extrabold">S-R-INV-{{ padToSixDigits(item.id)
                                                        }}</span>
                                                </div>
                                                <!--<div class="leading-none">
                          <span class="text-[0.6875rem] font-bold">Chalan No: </span> <span class="text-[0.6875rem] ">{{
                            invoice.purchase_chalan_number }}</span>
                        </div>-->
                                            </div>
                                        </a>
                                    </td>
                                    <!--<td class="text-start">{{ item.sale_invoice?.id }}</td>-->
                                    <td class="text-start">{{ item.party?.party_name }}</td>
                                    <td class="text-start">{{ item.sale_return_date }}</td>
                                    <td class="text-end">{{ item.sale_return_amount.toFixed(decimalPoint) }}</td>
                                    <td class="text-center">
                                        <span class="badge bg-outline-primary">
                                            {{ item.status == 1 ? 'Completed' : 'Pending' }}
                                        </span>
                                    </td>
                                    <td class="flex justify-end">
                                        <Alert v-if="can('sale-return-delete')" @confirm="() => deleteData(item.id)"
                                            title="Delete" text="Are you sure?" confirm-button-text="Delete">
                                            <button class="ti-btn ti-btn-sm ti-btn-danger">
                                                <i class="ri-delete-bin-line"></i>
                                            </button>
                                        </Alert>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot v-if="props.saleReturns?.length">
                                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                                    <td colspan="4" class="text-right pr-2">Total:</td>
                                    <td class="text-end">
                                        {{
                                            props.saleReturns.reduce(
                                                (sum, i) => sum + (parseFloat(i.sale_return_amount) || 0),
                                                0
                                        ).toFixed(decimalPoint)
                                        }} {{ currencySymbol }}
                                    </td>
                                    <td colspan="2"></td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </PrintLayout>
            </div>
        </div>

        <MyModal size="xl" v-model="showCreateModal" title="Add Sale Return" :submitBtn="true" :closeBtn="true"
            @submit="submitCreateForm">
            <!--{{ createForm.party_id }}-->
            <div class="grid grid-cols-12 gap-2">
                <!--<div class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label ">Shade</label>
          <Multiselect v-model="selectedShade" :options="props.shade" label="shade_name" track-by="id"
            placeholder="Select Shade" />
        </div>-->
                <!--<div v-if="selectedShade" class="md:col-span-4 col-span-12 mb-3">
          <label class="form-label required">Khamari</label>
          <Multiselect disabled required v-model="selectedKhamari" :options="props.parties" label="party_name"
            track-by="id" placeholder="Select Party" />
        </div>-->
                <div v-if="!selectedShade" class="md:col-span-4">
                    <label class="form-label required ">Select Party</label>
                    <Multiselect required v-model="createForm.party_id" :options="props.parties" label="party_name"
                        track-by="id" placeholder="Choose Party" />
                </div>

                <div class="md:col-span-4 ps-10">
                    <label class="form-label">Customer Details</label>
                    <p><strong>Name:</strong> {{ selectedPartyDetails?.party_name }}</p>
                    <p><strong>Contact:</strong> {{ selectedPartyDetails?.party_mobile }}</p>
                    <p><strong>Address:</strong> {{ selectedPartyDetails?.party_present_address }}</p>
                    <p class="text-danger">Due Amount: <strong>{{ selectedPartyDetails?.due_amount || '00' }} {{
                            currencySymbol
                            }}</strong></p>
                </div>

                <div class="md:col-span-2">
                    <label class="form-label">Return Date</label>
                    <input type="datetime-local" v-model="createForm.sale_return_date" class="form-control" />
                </div>

                <!--<div class="md:col-span-2">
          <label class="form-label">Due Amount</label>
        </div>-->
                <div class="md:col-span-4">
                    <label class="form-label required ">Select Sale Invoice</label>
                    <Multiselect required v-model="createForm.sale_inv_id" :options="filteredInvoices" label="id"
                        track-by="id" :reduce="invoice => invoice.id" placeholder="Choose Invoice" />
                </div>


                <div class="md:col-span-4 ps-10">
                    <label class="form-label">Invoice Details</label>
                    <p><strong>Date:</strong> {{ formatDate(selectedInvoiceDetails?.invoice?.sale_inv_date) }}</p>
                    <p><strong>Paid Amount:</strong> {{ selectedInvoiceDetails?.invoice?.sale_inv_paid_amount || '00' }}
                        {{
                        currencySymbol }}</p>
                </div>
            </div>
            <!--{{ invoice_id }}-->
            <div class="md:col-span-12 mt-4">
                <div class="grid grid-cols-12 gap-2">
                    <div class="md:col-span-7">
                        <div class="border border-defaultborder rounded-md pt-2">

                            <div class="table-responsive">
                                <table
                                    class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                                    <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                        <tr class="border-b border-defaultborder">
                                            <th scope="col" class="text-start">SN</th>
                                            <th scope="col" class="text-start">Item</th>
                                            <th scope="col" class="text-start">Inv Qty</th>
                                            <th scope="col" class="text-start">Stock</th>
                                            <th scope="col" class="text-start">Price</th>
                                            <th scope="col" class="text-start">Returnable</th>
                                            <th scope="col" class="text-start required">Return</th>
                                            <th scope="col" class="flex justify-end no-print">Total</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr v-for="(item, index) in selectedInvoiceDetails?.items" :key="item.id"
                                            class="border-b border-defaultborder">
                                            <td>{{ index + 1 }}</td>
                                            <td>{{ item.product?.product_name }}</td>
                                            <td>{{ item.product_quantity }}</td>
                                            <th scope="col" class="text-start">{{ item.store_qty }}</th>
                                            <td>{{ item.sale_inv_item_price }}</td>
                                            <td>{{(item.product_quantity - (returnableQty.find(r => r.product_id ==
                                                item.product_id)?.total_quantity || 0)) }} </td>
                                            <td>
                                                <input required class="form-control" type="number"
                                                    :max="(item.product_quantity - (returnableQty.find(r => r.product_id == item.product_id)?.total_quantity || 0)) > item.store_qty ? item.store_qty : (item.product_quantity - (returnableQty.find(r => r.product_id == item.product_id)?.total_quantity || 0))"
                                                    v-model.number="createForm.items[index].sale_return_product_quantity"
                                                    @input="updateReturnItem(index, $event.target.value)" />
                                            </td>
                                            <td>{{ item.product_quantity * item.sale_inv_item_price }} {{ currencySymbol
                                                }}</td>
                                        </tr>
                                        <tr>
                                            <td></td>
                                            <td></td>
                                            <td></td>
                                            <td></td>
                                            <td></td>
                                            <td>
                                                <div class="text-end">Total: </div>
                                            </td>
                                            <td>
                                                {{ (createForm.sale_return_amount +
                                                createForm.sale_return_discount_amount) || '00' }} {{
                                                currencySymbol }}
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        <table v-if="!selectedKhamari"
                            class="table table-sm whitespace-nowrap mb-0 table-borderless dark:border-defaultborder/10 w-full">
                            <tbody>
                                <tr>
                                    <th scope="">
                                        <div class="font-semibold" hidden>Deduction Amount:</div>
                                    </th>
                                    <td>
                                        <input type="number" hidden v-model="createForm.sale_return_discount_amount"
                                            @input="updateReturnItem"
                                            class="form-control w-full !rounded-md invoice-amount-input"
                                            placeholder="Enter Amount" />
                                    </td>
                                </tr>
                                <tr>
                                    <th scope="">
                                        <div class="font-semibold required">Total Return Amount: </div>
                                    </th>
                                    <td>
                                        <input type="number" required v-model="createForm.sale_return_amount"
                                            class="form-control w-full !rounded-md invoice-amount-input"
                                            placeholder="Enter Amount" readonly />
                                    </td>
                                </tr>
                                <tr>
                                    <th scope="">
                                        <div class="font-semibold">Due Adjustment:</div>
                                    </th>
                                    <td>
                                        <input type="number" v-model="createForm.sale_return_due_adj"
                                            :max="createForm.party_id?.due_amount"
                                            class="form-control w-full !rounded-md invoice-amount-input"
                                            placeholder="Enter Amount" />
                                    </td>
                                </tr>
                                <tr>
                                    <th scope="">
                                        <div class="font-semibold">Total Paid:</div>
                                    </th>
                                    <td>
                                        <input readonly type="number" v-model="totalPaidAmount"
                                            :max="createForm.party_id?.due_amount"
                                            class="form-control w-full !rounded-md invoice-amount-input"
                                            placeholder="Enter Amount" />
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div class="md:col-span-5">
                        <div class="table-responsive">
                            <table class="table whitespace-nowrap min-w-full">
                                <thead class="bg-gray-100">
                                    <tr>
                                        <th class="border px-4 py-2 text-left">Return ID</th>
                                        <th class="border px-4 py-2 text-left">Invoice ID</th>
                                        <th class="border px-4 py-2 text-left">Product</th>
                                        <th class="border px-4 py-2 text-left">Quantity</th>
                                        <th class="border px-4 py-2 text-left">Price</th>
                                        <th class="border px-4 py-2 text-left">Total Price</th>
                                    </tr>
                                </thead>
                                <tbody>

                                    <!--{{ saleReturnsByParty }} ..-->
                                    <template v-for="returnItem in saleReturnsByParty" :key="returnItem.id">
                                        <tr v-for="item in returnItem.sale_return_items" :key="item.id"
                                            class="hover:bg-gray-50">
                                            <td class="border px-4 py-2">{{ returnItem.id }}</td>
                                            <td class="border px-4 py-2">{{ returnItem.sale_inv_id }}</td>
                                            <td class="border px-4 py-2">{{ item.product?.product_name }}</td>
                                            <td class="border px-4 py-2">{{ item.sale_return_product_quantity }}</td>
                                            <td class="border px-4 py-2">{{ item.sale_return_product_price || '00' }} {{
                                                currencySymbol }}
                                            </td>
                                            <td class="border px-4 py-2">
                                                {{
                                                    (
                                                        item.sale_return_product_quantity * item.sale_return_product_price
                                                ).toFixed(2)
                                                }} {{ currencySymbol }}
                                            </td>
                                        </tr>
                                    </template>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="grid grid-cols-12 gap-4 mt-4">
                <div class="md:col-span-6 col-span-12 mb-3">
                    <div class=" col-span-12 border p-4 rounded-md shadow bg-gray-100">
                        <h3 class="font-bold text-lg mb-2">Select Payment Methods</h3>
                        <div class="flex gap-4">
                            <label class="flex items-center">
                                <input type="checkbox" v-model="createForm.isCash" class="mr-2" />
                                Cash Payment
                            </label>
                            <label class="flex items-center">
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
                    <div v-if="createForm.isCash" class=" col-span-12 border p-4 rounded-md shadow bg-primary/10 mb-3">
                        <h6 class="font-bold mb-2">Cash Payment</h6>
                        <div class="grid grid-cols-12 gap-4">
                            <div class="col-span-12">
                                <label class="form-label block">Amount</label>
                                <input type="number" v-model.number="createForm.cash.amount" @input="updatePaidAmount()"
                                    class="form-control w-full" min="0" />
                            </div>
                        </div>
                    </div>
                    <!-- MFS Box -->
                    <div v-if="createForm.isMfs" class="col-span-12 border p-4 rounded-md shadow bg-warning/10 mb-3">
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
                                        <input placeholder="Amount" type="number" required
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
                                        class="form-control w-full !p-1 mb-1" />
                                    <br />
                                    <input type="number" placeholder="Amount"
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
                                        class="form-control w-full !p-1 mb-1" />
                                    <br />
                                    <input placeholder="Amount" type="number"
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
                                    <input placeholder="Amount" type="number"
                                        :disabled="!createForm.mfs.tap.transaction_number" required
                                        v-model.number="createForm.mfs.tap.amount" @input="updatePaidAmount()"
                                        class="form-control w-full !p-1" min="0" />
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- Bank Box -->
                    <div v-if="createForm.isBank" class=" col-span-12 border p-4 rounded-md shadow bg-info/10 mb-3">
                        <h6 class="font-bold mb-2">BANK PAYMENT</h6>

                        <div class=" p-2 rounded-md shadow-inner  border border-grey-600  bg-info/20">
                            <h6 class="font-bold text-sm text-gray-600 mb-2">BANK TRANSFER</h6>
                            <div class="grid grid-cols-12 gap-4">
                                <div class="md:col-span-5 col-span-12">
                                    <label class="form-label block ">Account</label>
                                    <Multiselect v-model="selectedBankTransfer"
                                        :options="props.bankAccount.filter(i => i.bank_account_type != 6)"
                                        label="bank_account_title" track-by="id" placeholder="Select Account" />
                                </div>

                                <div class="md:col-span-4 col-span-12">
                                    <label class="form-label block "
                                        :class="{ 'required': createForm.bank.transfer?.receiver_account_id != null }">Transaction
                                        Number</label>
                                    <input :disabled="!createForm.bank.transfer?.receiver_account_id"
                                        style="padding:6px 8px" type="text" required
                                        v-model="createForm.bank.transfer.transaction_number" class="form-control" />
                                </div>

                                <div class="md:col-span-3 col-span-12">
                                    <label class="form-label block"
                                        :class="{ 'required': createForm.bank.transfer.receiver_account_id != null }">Amount</label>
                                    <input :disabled="!createForm.bank.transfer.receiver_account_id" required
                                        style="padding:6px 8px" type="number"
                                        v-model.number="createForm.bank.transfer.amount" @input="updatePaidAmount()"
                                        class="form-control" min="0" />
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
                                        Bank
                                        Name</label>
                                    <input type="text" :disabled="!createForm.bank.cheque.receiver_account_id" required
                                        v-model="createForm.bank.cheque.client_bank_name" class="form-control" />
                                </div>
                                <div class="md:col-span-5 col-span-12">
                                    <label class="form-label block"
                                        :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Client
                                        Bank
                                        Account</label>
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
                                        required v-model.number="createForm.bank.cheque.amount"
                                        @input="updatePaidAmount()" class="form-control" min="0" />
                                </div>
                            </div>
                        </div>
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

    #printArea {
        display: block !important;
        width: 100%;
        margin: 0;
        padding: 0.5in;
    }
}
</style>
