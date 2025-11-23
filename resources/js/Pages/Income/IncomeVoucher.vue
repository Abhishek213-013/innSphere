<template>

    <Head title="IncomeInvoice" />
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
                        href="/income-vouchers">{{ $t('incomeVoucher') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/income-collection">{{ $t('incomeVoucherCollection') }}
                    </a>
                </li>
            </ol>
        </div>
        <div class="box">
            <div class="items-center justify-between box-header no-print">
                <div class="text-lg font-semibold box-title">{{ $t('incomeVoucherList') }}</div>
                <div class="flex gap-2 prism-toggle">
                    <button v-if="can('income-add')" @click.prevent="openCreateModal" type="button"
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
                <!-- Filter block with transition -->
                <transition name="slide-fade">
                    <div v-if="showFilter" class="w-full p-4 mb-4 rounded-md bg-secondary/10 no-print">
                        <div class="grid grid-cols-1 gap-4 sm:grid-cols-2 md:grid-cols-3">
                            <div>
                                <label class="form-label">Party Name</label>
                                <input type="text" v-model="filter.party_name" class="form-control"
                                    placeholder="Enter party name" />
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
                    <!-- Table always visible -->
                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th scope="col" class="text-start">SN</th>
                                    <th scope="col" class="text-start">ID</th>
                                    <th scope="col" class="text-start">Date</th>
                                    <th scope="col" class="text-end">Amount</th>
                                    <th scope="col" class="text-end">Status</th>
                                    <th scope="col" class="flex justify-end no-print">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(voucher, index) in filteredVouchers" :key="voucher.id"
                                    class="border-b border-defaultborder">
                                    <th scope="row" class="text-start">{{ index + 1 }}</th>
                                    <th scope="row" class="text-start">
                                        <a @click="can('income-view') && viewInvoice(voucher.id)" target="_blank"
                                            class="truncate text-primary hover:text-primary dark:text-primary">
                                            <div>
                                                <div class="pb-1 leading-none">
                                                    <span class="font-extrabold">IV-INV-{{ padToSixDigits(voucher.id)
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
                                    <td>{{ formatDate(voucher.created_at) }}</td>
                                    <td class="text-end">{{ voucher.inc_voucerh_amount.toFixed(decimalPoints) }}</td>
                                    <td class="text-center">
                                        <span :class="{
                                            'badge bg-outline-primary': voucher.status == 1,
                                            'badge bg-outline-warning': voucher.status == 0,
                                            'badge bg-outline-danger': voucher.status == 9
                                        }">
                                            {{ statusLabel(voucher.status) }}
                                        </span>
                                    </td>
                                    <td class="flex justify-end no-print">
                                        <Link v-if="can('income-edit')"
                                            :href="route('income-vouchers.show', voucher.id)"
                                            class="ti-btn ti-btn-sm ti-btn-primary me-1">
                                        <i class="ri-eye-line"></i>
                                        </Link>
                                        <!--<Alert v-if="can('income-delete')" @confirm="deleteData(voucher.id)" title="Delete Voucher"
                      text="Are you sure you want to delete this voucher?" confirm-button-text="Delete">
                      <button class="ti-btn ti-btn-sm ti-btn-danger">
                        <i class="ri-delete-bin-line"></i>
                      </button>
                    </Alert>-->
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot v-if="filteredVouchers?.length">
                                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                                    <td colspan="3" class="pr-2 text-end">Total:</td>
                                    <td class="text-end">
                                        {{
                                            filteredVouchers.reduce((sum, v) => sum + (parseFloat(v.inc_voucerh_amount) ||
                                                0),
                                                0).toFixed(decimalPoint)
                                        }} {{ currencySymbol }}
                                    </td>
                                    <td colspan="2"></td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </PrintLayout>
            </div>

            <div class="hidden border-t-0 box-footer no-print"></div>
        </div>

        <MyModal size="lg" class="no-print" v-model="showCreateModal" title="Add New Income Voucher"
            :submit="submitCreateForm" :submitBtn="true" :closeBtn="true">
            <div class="grid grid-cols-12 gap-2 p-2 mb-3 rounded-md">
                <div v-if="errors.payment" class="col-span-12 mb-3 text-sm text-red-500">{{ errors.payment }}</div>
                <!-- <div class="col-span-12 mb-3 md:col-span-6">
                    <label class="form-label required">Party</label>
                    <Multiselect required v-model="selectedParty" :options="props.parties"
                        :custom-label="p => `${p.party_name} (Mobile: ${p.party_mobile})  `" track-by="id"
                        placeholder="Select Party" />
                    <span v-if="errors.party_id" class="text-sm text-red-500">{{ errors.party_id }}</span>
                </div> -->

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
                    <input required v-model="createForm.inc_voucher_date" type="datetime-local" class="form-control" />
                    <span v-if="errors.inc_voucher_date" class="text-sm text-red-500">{{ errors.inc_voucher_date
                        }}</span>
                </div>
                <div class="col-span-12 mb-3 md:col-span-4">
                    <label class="form-label required">Amount</label>
                    <input type="number" required v-model.number="createForm.inc_voucerh_amount" class="form-control"
                        min="0" step="0.01" />
                    <span v-if="errors.inc_voucerh_amount" class="text-sm text-red-500">{{ errors.inc_voucerh_amount
                        }}</span>
                </div>
                <div class="col-span-12 mb-3 md:col-span-12">
                    <label class="form-label required">Note</label>
                    <textarea required v-model="createForm.inc_voucehr_note" class="form-control"
                        placeholder="Enter note" />
                    <span v-if="errors.inc_voucehr_note" class="text-sm text-red-500">{{ errors.inc_voucehr_note
                        }}</span>
                </div>
                <div class="col-span-12 p-4 border rounded-md shadow bg-gray/100">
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
                            <div class="md:col-span-6">
                                <span class="my-2 font-bold text-gray-600">BKASH</span> <br />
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
                    <div class="p-2 mt-3 border rounded-md shadow-inner border-grey-600 bg-warning/20"
                        v-if="nagad != null">

                        <div class="grid grid-cols-12 gap-4">
                            <div class="md:col-span-6">
                                <span class="my-2 font-bold text-gray-600">NAGAD</span> <br />
                                <span>Title: {{ nagadInfo?.bank_account_title }}</span><br />
                                <span>A/C: {{ nagadInfo?.bank_account_number }}</span>
                            </div>
                            <div class="md:col-span-6">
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
                            <div class="md:col-span-6">
                                <span class="my-2 font-bold text-gray-600">ROCKET</span> <br />
                                <span>Title: {{ rocketInfo?.bank_account_title }}</span><br />
                                <span>A/C: {{ rocketInfo?.bank_account_number }}</span>
                            </div>
                            <div class="md:col-span-6">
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
                            <div class="md:col-span-6">
                                <span class="my-2 font-bold text-gray-600">TAP</span> <br />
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
                <div v-if="createForm.isBank" class="col-span-12 p-4 border rounded-md shadow bg-info/10">
                    <h6 class="mb-2 font-bold">BANK PAYMENT</h6>

                    <div class="p-2 border rounded-md shadow-inner border-grey-600 bg-info/20">
                        <h6 class="mb-2 text-sm font-bold text-gray-600">BANK TRANSFER</h6>
                        <div class="grid grid-cols-12 gap-4">
                            <div class="col-span-12 md:col-span-5">
                                <label class="block form-label ">Account</label>
                                <Multiselect v-model="selectedBankTransfer"
                                    :options="props.bankAccount.filter(i => i.bank_account_type != 6)"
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
                                <Multiselect v-model="selectedBankCheque" :options="props.bankAccount"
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
import { ref, reactive, computed, watch, onMounted } from 'vue';
import { useForm, Link, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import PrintLayout from '../Print/PrintLayout.vue';
import Swal from 'sweetalert2'
import { Head, usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'

const page = usePage()
const appSettings = page.props.appSettings

const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const currencySymbol = appSettings.currency_symbol
const decimalPoints = appSettings.point_length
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

const padToSixDigits = (num) => {
    return num ? num.toString().padStart(6, '0') : 'N/A';
};

const props = defineProps({
    parties: {
        type: Array,
        default: () => [],
    },
    bankAccount: {
        type: Array,
        default: () => [],
    },
    heads: {
        type: Array,
        default: () => [],
    },
    incomeVouchers: {
        type: Array,
        default: () => [],
    },
});

const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);
const errors = reactive({});
const selectedParty = ref(null);
const selectedHead = ref(null);
const selectedBankTransfer = ref()
const selectedBankCheque = ref()
const filter = reactive({
    party_name: '',
});

function getCurrentDateTimeLocal() {
    const now = new Date();
    const offset = now.getTimezoneOffset();
    const localTime = new Date(now.getTime() - offset * 60 * 1000);
    return localTime.toISOString().slice(0, 16); // YYYY-MM-DDTHH:MM
}



const viewInvoice = (id) => {
    router.visit(route('income-vouchers.show', id));
};



const createForm = reactive({
    isBank: false,
    isMfs: false,
    isCash: true,
    party_id: null,
    head_id: null,
    shade_id: null,
    batch_id: null,
    inc_voucher_date: getCurrentDateTimeLocal(),
    inc_voucehr_note: '',
    inc_voucerh_amount: 0,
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

const filteredVouchers = computed(() => {
    if (!filter.party_name) return props.incomeVouchers;
    return props.incomeVouchers.filter(voucher =>
        voucher.party.party_name.toLowerCase().includes(filter.party_name.toLowerCase())
    );
});

const statusLabel = (status) => {
    switch (status) {
        case 0: return 'Created';
        case 1: return 'Approved';
        case 9: return 'Deleted';
        default: return 'Unknown';
    }
};


const formatCurrency = (amount) => {
    return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(amount);
};

const openCreateModal = () => {
    Object.assign(createForm, {
        isBank: false,
        isMfs: false,
        isCash: true,
        party_id: null,
        head_id: null,
        shade_id: null,
        batch_id: null,
        inc_voucher_date: getCurrentDateTimeLocal(),
        inc_voucehr_note: '',
        inc_voucerh_amount: 0,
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
    selectedParty.value = null;
    selectedHead.value = null;
    selectedBankTransfer.value = null
    selectedBankCheque.value = null
    Object.assign(errors, {});
    showCreateModal.value = true;
};

const applyFilter = () => {
    // Filter is handled client-side via computed property
};

const resetFilter = () => {
    filter.party_name = '';
};

const printPage = () => {
    window.print();
};

const submitCreateForm = () => {
    isSubmit.value = true;
    const totalAmount = (parseFloat(createForm.inc_voucerh_amount) || 0);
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

    router.post(route('income-vouchers.store'), createForm, {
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

const deleteData = (id) => {
    router.delete(route('income-vouchers.destroy', id), {
        onSuccess: () => {
            // Optionally refresh data or show success message
        },
    });
};
watch(selectedBatch, (val) => {
    createForm.batch_id = val?.id || null
})

watch(selectedParty, (val) => {
    createForm.party_id = val?.id || null;
});

watch(selectedHead, (val) => {
    createForm.head_id = val?.id || null;
});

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
