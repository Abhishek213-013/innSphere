<template>

    <Head title="DuePayment" />
    <CustomLayout>
        <div class="block justify-between page-header md:flex  no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('duePayment') }}</h3>

            </div>
            <ol class="flex items-center whitespace-nowrap min-w-0">
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="dashboard">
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
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/purchase_invoices">{{ $t('purchaseInvoice') }}
                    </a>
                </li>
            </ol>
        </div>
        <!--{{ props.invoices[0] }}-->
        <div class="box">
            <div class="box-header justify-between items-center no-print">
                <div class="box-title text-lg font-semibold">{{ $t('duePayment') }}</div>
                <div class="prism-toggle flex gap-2">
                    <button v-if="can('due-payment-add')" @click.prevent="openCreateModal" type="button"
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
                    <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4  no-print">
                        <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
                            <div>
                                <label class="form-label">Party</label>
                                <Multiselect v-model="selectedFilterParty" :options="allParty" label="party_name"
                                    track-by="id" placeholder="Select Party" :clear-on-select="true" />
                            </div>

                            <!-- Start Date -->
                            <div>
                                <label class="form-label">Start Date</label>
                                <input type="date" v-model="filter.start_date" class="form-control" />
                            </div>

                            <!-- End Date -->
                            <div>
                                <label class="form-label">End Date</label>
                                <input type="date" v-model="filter.end_date" class="form-control" />
                            </div>

                        </div>

                        <div class="flex justify-end mt-4 gap-2">

                            <button @click.prevent="resetFilter" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                                <i class="ti ti-refresh me-1"></i> Reset
                            </button>
                            <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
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
                                    <th scope="col" class="text-start">SN</th>
                                    <th scope="col" class="text-start">Date</th>
                                    <th scope="col" class="text">ID</th>

                                    <th scope="col" class="text-start">Party Name</th>
                                    <th scope="col" class="text-start">Method</th>
                                    <th scope="col" class="text-right">Paid</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(item, index) in invoices" :key="index"
                                    class="border-b border-defaultborder">
                                    <th scope="col" class="text">{{ index + 1 }}</th>
                                    <td>{{ formatDate(item.purchase_inv_payment_date) }} <small>{{
                                        formatTime(item.purchase_inv_payment_date) }}</small></td>
                                    <th scope="row" class="text">
                                        <a @click="can('due-payment-view') && viewInvoice(item.id)" target="_blank"
                                            class="text-primary hover:text-primary dark:text-primary truncate">
                                            <div>
                                                <div class="leading-none pb-1">
                                                    <span class="font-extrabold ">PPR-{{ padToSixDigits(item.id)
                                                        }}</span>
                                                </div>
                                            </div>
                                        </a>
                                    </th>

                                    <td>{{ item?.party?.party_name }}</td>
                                    <td>{{ getCollectionMethodLabel(item.collection_method) }}</td>
                                    <td class="text-end"><span>{{
                                        item?.purchase_inv_payment_amount.toFixed(decimalPoint) }} </span></td>
                                </tr>
                            </tbody>
                            <tfoot v-if="invoices?.length">
                                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                                    <td colspan="5" class="text-right pr-2">Total:</td>
                                    <td class="text-end">
                                        {{
                                            invoices.reduce(
                                                (sum, i) => sum + (parseFloat(i.purchase_inv_payment_amount) || 0),
                                                0
                                            ).toFixed(decimalPoint)
                                        }} {{ currencySymbol }}
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </PrintLayout>
            </div>

            <div class="box-footer hidden border-t-0  no-print"></div>
        </div>

        <MyModal size="lg" class="no-print" v-model="showCreateModal" title="Due Payment" :submit="submitCreateForm"
            :submitBtn="true" :closeBtn="true" :loading="isSubmit">
            <div class="grid grid-cols-12 gap-2 bg-secondary/30 rounded-md p-2 mb-3">
                <div class="md:col-span-4 col-span-12 mb-3">
                    <label class="form-label required">Party</label>
                    <Multiselect required v-model="selectedParty" :options="props.parties" label="party_name"
                        track-by="id" placeholder="Select Party" />
                    <span v-if="errors.party_id" class="text-red-500 text-sm">{{ errors.party_id }}</span>
                    <!--{{ selectedParty }}-->
                </div>
                <div class="md:col-span-2 col-span-12 mb-3">
                    <label class="form-label required">Total Due</label>
                    <input type="number" v-model="createForm.total_due" class="form-control" readonly />
                </div>
                <div class="md:col-span-2 col-span-12 mb-3">
                    <label class="form-label required">Paying Amount</label>
                    <input type="number" v-model="createForm.paying_amount" class="form-control" min="0" />
                    <span v-if="errors.paying_amount" class="text-red-500 text-sm">{{ errors.paying_amount }}</span>
                </div>
                <div class="md:col-span-2 col-span-12 mb-3">
                    <label class="form-label required ">New Total Due</label>
                    <input type="number" :value="newTotalDue" class="form-control" readonly />
                </div>
                <div class="md:col-span-2 col-span-12 mb-3">
                    <label class="form-label required">Payment Date</label>
                    <input v-model="createForm.due_payment_date" type="datetime-local" class="form-control" />
                    <span v-if="errors.due_payment_date" class="text-red-500 text-sm">{{ errors.due_payment_date
                        }}</span>
                </div>
            </div>

            <div class="grid grid-cols-12 gap-4">
                <div class="col-span-12 border p-4 rounded-md shadow bg-gray/100">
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
                <div v-if="createForm.isCash" class="col-span-12 border p-4 rounded-md shadow bg-primary/10">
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
                <div v-if="createForm.isMfs" class="col-span-12 border p-4 rounded-md shadow bg-warning/10">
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
                                    class="form-control w-full !p-1 mb-1" /> <br />
                                <input type="number" placeholder="Amount" v-model.number="createForm.mfs.nagad.amount"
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
                <div v-if="createForm.isBank" class="col-span-12 border p-4 rounded-md shadow bg-info/10">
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
import { Head } from '@inertiajs/vue3';
import { ref, reactive, computed, watch, onMounted } from 'vue';
import { useForm, Link, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import PrintLayout from '../Print/PrintLayout.vue';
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

const allParty = ref([])
const selectedFilterParty = ref([])

function formatDateTime(val) {
    if (!val || isNaN(new Date(val))) return 'N/A'
    return format(new Date(val), `${dateFormat} HH:mmaa`)
}
function formatDate(val) {
    if (!val || isNaN(new Date(val))) return 'N/A'
    return format(new Date(val), `${dateFormat}`)
}
function formatTime(val) {
    if (!val || isNaN(new Date(val))) return 'N/A'
    return format(new Date(val), `HH:mm aa`)
}

const padToSixDigits = (num) => {
    return num ? num.toString().padStart(6, '0') : 'N/A';
};

const props = defineProps({
    invoices: {
        type: Array,
        default: () => [],
    },
    parties: {
        type: Array,
        default: () => [],
    },
    bankAccount: {
        type: Array,
        default: () => [],
    },
    filter: Array,
});
const getCollectionMethodLabel = (method) => {
    switch (method) {
        case 1:
            return 'Cash';
        case 2:
            return 'Bank';
        case 3:
            return 'MFS';
        default:
            return 'Unknown';
    }
};
const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);
const errors = reactive({});
const selectedParty = ref();
const selectedBankTransfer = ref()
const selectedBankCheque = ref()
const filter = reactive({
    party_id: '',
    start_date: props.filter?.start_date || null,
    end_date: props.filter?.end_date || null,
});

const viewInvoice = (id) => {
    //router.visit(route('due-payment.show', id));
    window.open(`/due-payment/${id}`, '_blank')
};

function getCurrentDateTimeLocal() {
    const now = new Date();
    const offset = now.getTimezoneOffset();
    const localTime = new Date(now.getTime() - offset * 60 * 1000);
    return localTime.toISOString().slice(0, 16); // YYYY-MM-DDTHH:MM
}

const createForm = reactive({
    isBank: false,
    isMfs: false,
    isCash: true,
    party_id: null,
    total_due: 0,
    paying_amount: 0,
    due_payment_date: getCurrentDateTimeLocal(),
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

const filteredParties = computed(() => {
    let parties = props.parties;
    if (filter.party_name) {
        parties = parties.filter(party =>
            party.party_name.toLowerCase().includes(filter.party_name.toLowerCase())
        );
    }
    return parties;
});

const newTotalDue = computed(() => {
    return (createForm.total_due - createForm.paying_amount).toFixed(2);
});


const openCreateModal = () => {
    Object.assign(createForm, {
        isBank: false,
        isMfs: false,
        isCash: true,
        party_id: null,
        total_due: 0,
        paying_amount: 0,
        due_payment_date: getCurrentDateTimeLocal(),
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
    selectedBankTransfer.value = null
    selectedBankCheque.value = null
    showCreateModal.value = true;
    Object.assign(errors, {});
};

const printPage = () => {
    window.print();
};

const applyFilter = () => {
    router.get(route('due-payment.index'), {
        party_id: filter.party_id || null,
        start_date: filter.start_date || null,
        end_date: filter.end_date || null,
    }, { preserveState: true, replace: true });
};

const resetFilter = () => {
    filter.party_id = null;
    filter.start_date = null;
    filter.end_date = null;
    selectedFilterParty.value = null;
    applyFilter(); // reload without filters
};

const submitCreateForm = () => {
    const totalAmount = (parseFloat(createForm.paying_amount) || 0);

    const totalPaidAmount = (parseFloat(createForm.purchase_return_due_adj) || 0) +
        (parseFloat(createForm.cash?.amount) || 0) +
        (parseFloat(createForm.mfs?.bkash?.amount) || 0) +
        (parseFloat(createForm.mfs?.nagad?.amount) || 0) +
        (parseFloat(createForm.mfs?.rocket?.amount) || 0) +
        (parseFloat(createForm.mfs?.tap?.amount) || 0) +
        (parseFloat(createForm.bank?.transfer?.amount) || 0) +
        (parseFloat(createForm.bank?.cheque?.amount) || 0);


    if (totalPaidAmount != totalAmount) {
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
    if (totalPaidAmount == 0 && totalAmount == 0) {
        isSubmit.value = false;
        Swal.fire({
            icon: 'error',
            title: 'No due',
            text: 'No due',
            confirmButtonText: 'OK',
        });
        return;
    }


    isSubmit.value = true;
    router.post(route('due-payment.store'), createForm, {
        onSuccess: () => {
            showCreateModal.value = false;
            isSubmit.value = false;
            Object.assign(errors, {});
        },
        onError: (errs) => {
            Object.assign(errors, errs);
            isSubmit.value = false;
        },
    });
};

const updatePaidAmount = () => {
    //createForm.paying_amount = createForm.bank.amount + createForm.cash.amount + createForm.mfs.amount;
}

function deleteData(id) {
    router.delete(route('supplier.due-payments.destroy', id), {
        onSuccess: () => {
            // Refresh the page or update parties list
            router.reload({ only: ['parties'] });
        },
    });
}

watch(selectedParty, (val) => {
    createForm.party_id = val?.id || null;
    createForm.total_due = val?.due_amount || 0;
});

watch(selectedFilterParty, (val) => {
    filter.party_id = val?.id || null;
});


watch(() => createForm.paying_amount, () => {
    // Ensure paying amount doesn't exceed total due
    if (createForm.paying_amount > createForm.total_due) {
        createForm.paying_amount = createForm.total_due;
    }
});

watch(selectedBankTransfer, (val) => {
    createForm.bank.transfer.receiver_account_id = val?.id || null;
});

watch(selectedBankCheque, (val) => {
    createForm.bank.cheque.receiver_account_id = val?.id || null;
});


onMounted(async () => {
    try {
        const res = await axios.get('/all-parties')
        if (res.data) {
            allParty.value = res.data.parties
        }
    } catch (error) {
        console.log(error)
    }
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
