<template>

    <Head title="Branch" />
    <CustomLayout>
        <div class="justify-between block page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('incomeVoucher') }}
                </h3>
            </div>
            <ol class="flex items-center min-w-0 whitespace-nowrap">
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/dashboard">
                        {{ $t('dashboard') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/expense-voucher">{{ $t('expenseVoucher') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/expense-payment">{{ $t('expenseVoucherPayment') }}
                    </a>
                </li>
            </ol>
        </div>
        <!--{{ props.vouchers }}-->
        <div class="box">
            <div class="items-center justify-between box-header no-print">
                <div class="text-lg font-semibold box-title">{{ $t('expenseVoucherList') }}</div>
                <div class="flex gap-2 prism-toggle">
                    <button v-if="can('expense-add')" @click.prevent="openCreateModal" type="button"
                        class="px-3 py-2 text-sm font-medium ti-btn ti-btn-primary-full">
                        <i class="ti ti-plus text-[0.8rem]"></i> Add New
                    </button>
                    <button @click.prevent="showFilter = !showFilter" type="button"
                        class="px-3 py-2 text-sm font-medium ti-btn ti-btn-info-full">
                        <i class="ti ti-filter text-[0.8rem]"></i> Filter
                    </button>
                    <button @click.prevent="printPage" type="button"
                        class="px-3 py-2 text-sm font-medium ti-btn ti-btn-teal-full">
                        <i class="ti ti-printer text-[0.8rem]"></i> Print
                    </button>
                </div>
            </div>

            <div class="box-body">
                <transition name="slide-fade">
                    <div v-if="showFilter" class="w-full p-4 mb-4 rounded-md bg-secondary/10 no-print">
                        <div class="grid grid-cols-1 gap-4 sm:grid-cols-2 md:grid-cols-3">
                            <div>
                                <label class="form-label required ">Party</label>

                            </div>
                            <div>
                                <label class="form-label">Status</label>

                            </div>
                        </div>
                        <div class="flex justify-end gap-2 mt-4">
                            <button @click="applyFilter" class="px-5 py-2 text-sm ti-btn ti-btn-primary">
                                <i class="ti ti-search me-1"></i> Search
                            </button>
                            <button @click="resetFilter" class="px-5 py-2 text-sm ti-btn ti-btn-success-full">
                                <i class="ti ti-refresh me-1"></i> Reset
                            </button>
                        </div>
                    </div>
                </transition>

                <PrintLayout>
                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th scope="col" class="text-start">SN</th>
                                    <th scope="col" class="text-start">Name</th>
                                    <th scope="col" class="text-start">Created On</th>
                                    <th scope="col" class="text-end">Amount</th>
                                    <!--<th scope="col" class="flex justify-end no-print">Action</th>-->
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(voucher, index) in filteredVouchers" :key="voucher.id"
                                    class="border-b border-defaultborder">
                                    <td>{{ index + 1 }}</td>
                                    <th scope="row" class="text-start">
                                        <a @click="can('expense-edit') && viewInvoice(voucher.id)" target="_blank"
                                            class="truncate text-primary hover:text-primary dark:text-primary">
                                            <div>
                                                <div class="pb-1 leading-none">
                                                    <span class="font-extrabold">EV-INV-{{ padToSixDigits(voucher.id)
                                                        }}</span>
                                                </div>
                                                <div class="leading-none">
                                                    <span class="text-[0.6875rem] font-bold">Party Name: </span> <span
                                                        class="text-[0.6875rem] ">{{
                                                            voucher.party?.party_name }}</span>
                                                </div>
                                            </div>
                                        </a>
                                    </th>

                                    <td>{{ formatDate(voucher.exp_voucher_date) }}</td>
                                    <!--<td>{{ voucher.id }}</td>-->
                                    <td class="text-end">{{ voucher.exp_voucerh_amount }}</td>
                                    <!--<td class="flex justify-end no-print">
                    <Alert @confirm="deleteData(voucher.id)" title="Delete Voucher"
                      text="Are you sure you want to delete this voucher?" confirm-button-text="Delete">
                      <button class="ti-btn ti-btn-sm ti-btn-danger">
                        <i class="ri-delete-bin-line"></i>
                      </button>
                    </Alert>
                  </td>-->
                                </tr>
                            </tbody>
                            <tfoot v-if="filteredVouchers?.length">
                                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                                    <td colspan="3" class="pr-2 text-end">Total:</td>
                                    <td class="text-end">
                                        {{
                                            filteredVouchers.reduce((sum, v) => sum + (parseFloat(v.exp_voucerh_amount) ||
                                                0), 0).toFixed(decimalPoint)
                                        }} {{ currencySymbol }}
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </PrintLayout>
            </div>
        </div>

        <MyModal size="lg" class="no-print" v-model="showCreateModal" title="Add New Expense Voucher"
            :submit="submitCreateForm" :submitBtn="true" :closeBtn="true">
            <div class="grid grid-cols-12 gap-2 p-2 mb-3 rounded-md">

                <div :class="selectedShade ? 'md:col-span-4 col-span-12' : 'md:col-span-6 col-span-12'" class="mb-3">
                    <label class="form-label ">Shade</label>
                    <Multiselect v-model="selectedShade" :options="shades" label="shade_name" track-by="id"
                        placeholder="Select Shade" />
                </div>

                <div v-if="selectedShade" class="col-span-12 mb-3 md:col-span-4">
                    <label class="form-label required">Batch</label>
                    <Multiselect required v-model="selectedBatch" :options="batches" label="batch_title" track-by="id"
                        placeholder="Select Batch" />
                </div>

                <div :class="selectedShade ? 'md:col-span-4 col-span-12' : 'md:col-span-6 col-span-12'" class="mb-3">
                    <label class="form-label required">Party</label>
                    <Multiselect required v-model="selectedParty" :options="filteredParties" label="party_name"
                        track-by="id" placeholder="Select Party" />
                </div>

                <div class="col-span-12 mb-3 md:col-span-4">
                    <label class="form-label required">Head</label>
                    <Multiselect required v-model="selectedHead" :options="props.heads" label="name" track-by="id"
                        placeholder="Select Head" />
                    <span v-if="errors.head_id" class="text-sm text-red-500">{{ errors.head_id }}</span>
                </div>
                <div class="col-span-12 mb-3 md:col-span-4">
                    <label class="form-label required">Date</label>
                    <input v-model="createForm.exp_voucher_date" type="datetime-local" class="form-control" />
                    <span v-if="errors.exp_voucher_date" class="text-sm text-red-500">{{ errors.exp_voucher_date
                        }}</span>
                </div>
                <div class="col-span-12 mb-3 md:col-span-4">
                    <label class="form-label required">Paying Amount</label>
                    <input required type="number" v-model="createForm.paying_amount" class="form-control" min="1" />
                    <span v-if="errors.paying_amount" class="text-sm text-red-500">{{ errors.paying_amount }}</span>
                </div>
                <div class="col-span-12 mb-3 md:col-span-12">
                    <label class="form-label required">Note</label>
                    <textarea required v-model="createForm.note" class="form-control" />
                    <span v-if="errors.note" class="text-sm text-red-500">{{ errors.note }}</span>
                </div>
                <div class="p-4 border rounded-md shadow md:col-span-12 bg-gray/100">
                    <h3 class="mb-2 text-lg font-bold">Select Payment Methods</h3>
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
                <div v-if="createForm.isCash" class="col-span-12 p-4 border rounded-md shadow bg-primary/10">
                    <h6 class="mb-2 font-bold">Cash Payment</h6>
                    <div class="grid grid-cols-12 gap-4">
                        <div class="col-span-12">
                            <label class="block form-label">Amount</label>
                            <input type="number" v-model.number="createForm.cash.amount" @input="updatePaidAmount()"
                                class="w-full form-control" min="0" />
                        </div>
                    </div>
                </div>
                <!-- MFS Box -->
                <div v-if="createForm.isMfs" class="col-span-12 p-4 border rounded-md shadow bg-warning/10">
                    <h6 class="mb-2 font-bold">MFS Payment</h6>
                    <div class="p-2 border rounded-md shadow-inner border-grey-600 bg-warning/20" v-if="bkash != null">
                        <div class="grid grid-cols-12 gap-4">
                            <div class="col-span-12 md:col-span-6">
                                <span class="my-2 font-bold text-gray-600">BKASH</span> <br />
                                <span>Title: {{ bkashInfo?.bank_account_title }}</span><br />
                                <span>A/C: {{ bkashInfo?.bank_account_number }}</span>
                            </div>
                            <div class="col-span-12 md:col-span-6">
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
                    <div class="p-2 mt-3 border rounded-md shadow-inner border-grey-600 bg-warning/20"
                        v-if="nagad != null">

                        <div class="grid grid-cols-12 gap-4">
                            <div class="col-span-12 md:col-span-6">
                                <span class="my-2 font-bold text-gray-600">NAGAD</span> <br />
                                <span>Title: {{ nagadInfo?.bank_account_title }}</span><br />
                                <span>A/C: {{ nagadInfo?.bank_account_number }}</span>
                            </div>
                            <div class="col-span-12 md:col-span-6">
                                <input type="text" placeholder="Transaction No"
                                    v-model="createForm.mfs.nagad.transaction_number"
                                    class="form-control w-full !p-1 mb-1" /> <br />
                                <input type="number" placeholder="Amount" v-model.number="createForm.mfs.nagad.amount"
                                    :disabled="!createForm.mfs.nagad.transaction_number" required
                                    @input="updatePaidAmount()" class="form-control w-full !p-1" min="0" />
                            </div>
                        </div>
                    </div>
                    <div class="p-2 mt-3 border rounded-md shadow-inner border-grey-600 bg-warning/20"
                        v-if="rocket != null">

                        <div class="grid grid-cols-12 gap-4">
                            <div class="col-span-12 md:col-span-6">
                                <span class="my-2 font-bold text-gray-600">ROCKET</span> <br />
                                <span>Title: {{ rocketInfo?.bank_account_title }}</span><br />
                                <span>A/C: {{ rocketInfo?.bank_account_number }}</span>
                            </div>
                            <div class="col-span-12 md:col-span-6">
                                <input type="text" placeholder="Transaction No"
                                    v-model="createForm.mfs.rocket.transaction_number"
                                    class="form-control w-full !p-1 mb-1" /> <br />
                                <input placeholder="Amount" type="number"
                                    :disabled="!createForm.mfs.rocket.transaction_number" required
                                    v-model.number="createForm.mfs.rocket.amount" @input="updatePaidAmount()"
                                    class="form-control w-full !p-1" min="0" />
                            </div>
                        </div>
                    </div>
                    <div class="p-2 mt-3 border rounded-md shadow-inner border-grey-600 bg-warning/20"
                        v-if="tap != null">
                        <div class="grid grid-cols-12 gap-4">
                            <div class="col-span-12 md:col-span-6">
                                <span class="my-2 font-bold text-gray-600">TAP</span> <br />
                                <span>Title: {{ tapInfo?.bank_account_title }}</span><br />
                                <span>A/C: {{ tapInfo?.bank_account_number }}</span>
                            </div>
                            <div class="col-span-12 md:col-span-6">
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
                <div v-if="createForm.isBank" class="col-span-12 p-4 border rounded-md shadow bg-info/10">
                    <h6 class="mb-2 font-bold">BANK PAYMENT</h6>

                    <div class="p-2 border rounded-md shadow-inner border-grey-600 bg-info/20">
                        <h6 class="mb-2 text-sm font-bold text-gray-600">BANK TRANSFER</h6>
                        <div class="grid grid-cols-12 gap-4">
                            <div class="col-span-12 md:col-span-5">
                                <label class="block form-label ">Account</label>
                                <Multiselect v-model="selectedBankTransfer"
                                    :options="bankAccounts.filter(i => i.bank_account_type != 6)"
                                    label="bank_account_title" track-by="id" placeholder="Select Account" />
                            </div>

                            <div class="col-span-12 md:col-span-4">
                                <label class="block form-label "
                                    :class="{ 'required': createForm.bank.transfer?.receiver_account_id != null }">Transaction
                                    Number</label>
                                <input :disabled="!createForm.bank.transfer?.receiver_account_id"
                                    style="padding:6px 8px" type="text" required
                                    v-model="createForm.bank.transfer.transaction_number" class="form-control" />
                            </div>

                            <div class="col-span-12 md:col-span-3">
                                <label class="block form-label"
                                    :class="{ 'required': createForm.bank.transfer.receiver_account_id != null }">Amount</label>
                                <input :disabled="!createForm.bank.transfer.receiver_account_id" required
                                    style="padding:6px 8px" type="number"
                                    v-model.number="createForm.bank.transfer.amount" @input="updatePaidAmount()"
                                    class="form-control" min="0" />
                            </div>
                        </div>
                    </div>
                    <div class="p-2 mt-3 border rounded-md shadow-inner border-grey-600 bg-info/20">
                        <h6 class="my-2 text-sm font-bold text-gray-600">BANK CHEQUE</h6>
                        <div class="grid grid-cols-12 gap-4">
                            <div class="col-span-12 md:col-span-5">
                                <label class="block form-label ">Account</label>
                                <Multiselect v-model="selectedBankCheque" :options="bankAccounts"
                                    label="bank_account_title" track-by="id" placeholder="Select Account" />
                            </div>
                            <div class="col-span-12 md:col-span-7">
                                <label class="block form-label"
                                    :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Client
                                    Bank
                                    Name</label>
                                <input type="text" :disabled="!createForm.bank.cheque.receiver_account_id" required
                                    v-model="createForm.bank.cheque.client_bank_name" class="form-control" />
                            </div>
                            <div class="col-span-12 md:col-span-5">
                                <label class="block form-label"
                                    :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Client
                                    Bank
                                    Account</label>
                                <input type="text" :disabled="!createForm.bank.cheque.receiver_account_id" required
                                    v-model="createForm.bank.cheque.client_bank_account" class="form-control" />
                            </div>
                            <div class="col-span-12 md:col-span-4">
                                <label class="block form-label"
                                    :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Cheque
                                    Number</label>
                                <input type="text" :disabled="!createForm.bank.cheque.receiver_account_id" required
                                    v-model="createForm.bank.cheque.cheque_number" class="form-control" />
                            </div>
                            <div class="col-span-12 md:col-span-3">
                                <label class="block form-label"
                                    :class="{ 'required': createForm.bank.cheque.receiver_account_id != null }">Amount</label>
                                <input :disabled="!createForm.bank.cheque.receiver_account_id" type="number" required
                                    v-model.number="createForm.bank.cheque.amount" @input="updatePaidAmount()"
                                    class="form-control" min="0" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </MyModal>
    </CustomLayout>
</template>

<script setup>
import { ref, reactive, computed, watch, onMounted } from 'vue'
import { useForm, Link, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import Alert from '@/Components/Alert.vue'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import PrintLayout from '../Print/PrintLayout.vue'
import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
import Swal from 'sweetalert2'
import { Head } from '@inertiajs/vue3';


const page = usePage()
const appSettings = page.props.appSettings

const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'
const decimalPoint = Number(appSettings.point_length) || 2;
const bkash = appSettings.bkash_acc_info?.id || null
const nagad = appSettings.nagad_acc || null
const rocket = appSettings.rocket_acc || null
const tap = appSettings.tap_acc_info?.id || null

const bkashInfo = appSettings.bkash_acc_info || null;
const nagadInfo = appSettings.nagad_acc_info || null;
const rocketInfo = appSettings.rocket_acc_info || null;
const tapInfo = appSettings.tap_acc_info || null;

function formatNumber(value) {
    if (value === null || value === undefined || isNaN(value)) {
        return (0).toFixed(pointLengthFormat);
    }
    return Number(value).toFixed(pointLengthFormat);
}

function formatDate(val) {
    if (!val || isNaN(new Date(val))) return 'N/A'
    return format(new Date(val), `${dateFormat} HH:mm`)
}


const props = defineProps({
    heads: {
        type: Array,
        default: () => [],
    },
    vouchers: {
        type: Array,
        default: () => [],
    },
})

const viewInvoice = (id) => {
    router.visit(route('expense-voucher.show', id));
};

const showFilter = ref(false)
const isSubmit = ref(false)
const showCreateModal = ref(false)
const errors = reactive({})
const selectedParty = ref(null)
const selectedHead = ref(null)
const selectedBankTransfer = ref()
const selectedBankCheque = ref()
const filter = reactive({
    party_name: '',
    status: '',
})

const shades = ref([])
const parties = ref([])
const bankAccounts = ref([])
const batches = ref([])

onMounted(async () => {
    const [shadeRes, partyRes, bankRes] = await Promise.all([
        axios.get('/all-shades'),
        axios.get('/all-parties'),
        axios.get('/all-bank-accounts'),
    ])

    shades.value = shadeRes.data
    parties.value = partyRes.data.parties
    bankAccounts.value = bankRes.data
})
const selectedShade = ref(null)
const selectedBatch = ref(null)

const filteredParties = computed(() => {
    if (!selectedShade.value) return parties.value
    return parties.value.filter(p => p.id === selectedShade.value.khamari_id)
})

watch(selectedShade, async (val) => {
    selectedParty.value = null
    selectedBatch.value = null
    createForm.shade_id = val?.id || null
    createForm.batch_id = null

    if (!val) {
        batches.value = []
        return
    }

    const res = await axios.get('/all-batches', {
        params: {
            shade_id: val.id
        }
    })

    batches.value = res.data
})
watch(selectedBatch, (val) => {
    createForm.batch_id = val?.id || null
})
const createForm = reactive({
    isBank: false,
    isMfs: false,
    isCash: true,
    party_id: null,
    shade_id: null,
    batch_id: null,
    head_id: null,
    note: '',
    paying_amount: 0,
    exp_voucher_date: getCurrentDateTimeLocal(),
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
})

function padToSixDigits(num) {
    return num.toString().padStart(6, '0');
}

function getCurrentDateTimeLocal() {
    const now = new Date()
    const offset = now.getTimezoneOffset()
    const localTime = new Date(now.getTime() - offset * 60 * 1000)
    return localTime.toISOString().slice(0, 16)
}

const filteredVouchers = computed(() => {
    return props.vouchers.filter(voucher => {
        const matchesParty = filter.party_name
            ? voucher.party.party_name.toLowerCase().includes(filter.party_name.toLowerCase())
            : true
        const matchesStatus = filter.status
            ? voucher.status === filter.status
            : true
        return matchesParty && matchesStatus
    })
})

const openCreateModal = () => {
    Object.assign(createForm, {
        isBank: false,
        isMfs: false,
        isCash: true,
        party_id: null,
        head_id: null,
        note: '',
        paying_amount: 0,
        exp_voucher_date: getCurrentDateTimeLocal(),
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
    })
    selectedParty.value = null
    selectedHead.value = null
    selectedBankTransfer.value = null
    selectedBankCheque.value = null
    showCreateModal.value = true
    Object.assign(errors, {})
}

const updatePaidAmount = () => {
}

const submitCreateForm = () => {
    isSubmit.value = true

    const totalAmount = (parseFloat(createForm.paying_amount) || 0);
    const totalPaidAmount = (parseFloat(createForm.cash?.amount) || 0) +
        (parseFloat(createForm.mfs?.bkash?.amount) || 0) +
        (parseFloat(createForm.mfs?.nagad?.amount) || 0) +
        (parseFloat(createForm.mfs?.rocket?.amount) || 0) +
        (parseFloat(createForm.mfs?.tap?.amount) || 0) +
        (parseFloat(createForm.bank?.transfer?.amount) || 0) +
        (parseFloat(createForm.bank?.cheque?.amount) || 0);

    if (totalPaidAmount > totalAmount) {
        isSubmit.value = false;
        Swal.fire({
            icon: 'error',
            title: 'Amount Mismatch',
            text: totalPaidAmount < totalAmount
                ? 'Paid amount is less than the total amount.'
                : 'Paid amount is more than the total amount.',
            confirmButtonText: 'OK',
        });
        return;
    }

    router.post(route('expense-voucher.store'), createForm, {
        onSuccess: () => {
            showCreateModal.value = false
            isSubmit.value = false
        },
        onError: (errs) => {
            Object.assign(errors, errs)
            isSubmit.value = false
        },
    })
}

const applyFilter = () => {
    router.get(route('expense-voucher.index'), filter, {
        preserveState: true,
        preserveScroll: true,
    })
}

const resetFilter = () => {
    Object.assign(filter, { party_name: '', status: '' })
    applyFilter()
}

const printPage = () => {
    window.print()
}

const deleteData = (id) => {
    router.delete(route('expense-voucher.destroy', id), {
        onSuccess: () => {
            // Refresh the vouchers list
            router.get(route('expense-voucher.index'))
        },
    })
}

watch(selectedParty, (val) => {
    createForm.party_id = val?.id || null
})

watch(selectedHead, (val) => {
    createForm.head_id = val?.id || null
})


watch(selectedBankTransfer, (val) => {
    createForm.bank.transfer.receiver_account_id = val?.id || null;
});

watch(selectedBankCheque, (val) => {
    createForm.bank.cheque.receiver_account_id = val?.id || null;
});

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
