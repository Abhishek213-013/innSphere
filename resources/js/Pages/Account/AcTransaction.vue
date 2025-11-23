<template>

    <Head title="AccountTransactions" />
    <CustomLayout>
        <div class="block justify-between page-header md:flex">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('journal') }}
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
                        href="/ac-heads">
                        {{ $t('accountHead') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/transaction">
                        {{ $t('journal') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/ac-cash-book">
                        {{ $t('cashBook') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/bank-books">{{
                            $t('bankBook') }}
                    </a>
                </li>
            </ol>
        </div>

        <div class="box ">
            <div class="box-header justify-between items-center  no-print">
                <div class="box-title text-lg font-semibold">{{ $t('transactionList') }}</div>
                <!--<button v-if="can('journal-add')" @click.prevent="openCreateModal" type="button"
          class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
          <i class="ti ti-plus text-[0.8rem]"></i>
        </button>-->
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
                <transition name="slide-fade">
                    <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
                        <div class="grid grid-cols-1 sm:grid-cols-1 md:grid-cols-4 xl:grid-cols-4 gap-4">
                            <!--<div>
                <label class="form-label">Branch</label>
                <Multiselect v-model="selectedFilterBranch" :options="branches" label="branch_name" track-by="id"
                  placeholder="Select Branch" />
              </div>-->
                            <div>
                                <label class="form-label">Party</label>
                                <Multiselect v-model="selectedFilterParty" :options="parties" label="party_name"
                                    track-by="id" placeholder="Select Party" />
                            </div>
                            <div class="col-span-2">
                                <label class="form-label">Head</label>
                                <Multiselect v-model="selectedFilterHead" :options="heads" label="name" track-by="id"
                                    placeholder="Select Head" />
                            </div>
                            <div>
                                <label class="form-label">Start Date</label>
                                <input type="date" v-model="selectedStartDate" class="form-control" />
                                <!-- <flat-pickr class="ti-form-input !rounded-sm flatpickr-input"
                                    v-model="selectedStartDate" :config="{ dateFormat: 'Y-m-d' }" @click.stop /> -->
                            </div>
                            <div>
                                <label class="form-label">End Date</label>
                                <input type="date" v-model="selectedEndDate" class="form-control" />
                                <!-- <flat-pickr class="ti-form-input !rounded-sm flatpickr-input" v-model="selectedEndDate"
                                    :config="{ dateFormat: 'Y-m-d' }" @click.stop /> -->
                            </div>
                        </div>
                        <div class="flex justify-end mt-4 gap-2">

                            <button @click="resetFilters" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                                <i class="ti ti-refresh me-1"></i> Reset
                            </button> <button @click="applyFilters"
                                class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
                                <i class="ti ti-search me-1"></i> Search
                            </button>
                        </div>
                    </div>
                </transition>
                <!-- {{ summary }} -->

                <!-- Table -->
                <PrintLayout>
                    <div class="table-responsive">
                        <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th class="text-start">SN</th>
                                    <th class="text-start">Date</th>
                                    <th class="text-start">Branch</th>
                                    <th class="text-start">Party</th>
                                    <th class="text-start">Reference Invoice</th>
                                    <th class="text-start">Cash Book</th>
                                    <th class="text-start">Bank Book</th>
                                    <th class="text-start">Head</th>
                                    <th class="text-end">DR</th>
                                    <th class="text-end">CR</th>
                                    <th style="text-align: right !important;" class="text-end">BALANCE</th>
                                </tr>
                            </thead>
                            <tbody>

                                <!-- OPENING BALANCE ROW (first row inside table) -->
                                <tr class="border-b border-defaultborder font-bold bg-yellow-50">
                                    <th class="text-start">-</th>
                                    <td colspan="9" class="text-end">Opening Balance</td>
                                    <td style="text-align: right !important; font-weight: 800 !important;">
                                        {{ formattedOpeningBalance }}
                                    </td>
                                </tr>

                                <!-- TRANSACTION ROWS -->
                                <tr v-for="(item, index) in displayedTransactions" :key="item.transaction_id"
                                    class="border-b border-defaultborder">
                                    <th class="text-start">{{ index + 1 }}</th>
                                    <td>{{ format(new Date(item.transaction_date), 'dd MMM yyyy') }}
                                        <br><small class="text-blue-500">{{ format(new Date(item.transaction_date),
                                            'hh:mm a') }}</small>
                                    </td>
                                    <td>{{ item.branch?.branch_name || 'N/A' }}</td>
                                    <td>{{ item.party?.party_name || 'N/A' }}</td>
                                    <td>
                                        <p><strong></strong> {{ item.transaction_reference }}</p>
                                        <a target="_blank" :href="getReferenceUrl(item)"
                                            class="text-blue-600 hover:underline">
                                            <strong>ID:</strong> {{ padToSixDigits(item.transaction_reference_id) }}
                                        </a>
                                    </td>
                                    <td>{{ item.cash_book_id }}</td>
                                    <td>{{ item.bank_book_id }}</td>

                                    <td>
                                        <span class="font-bold"> {{ item.head?.name || 'N/A' }}</span>

                                        <div>
                                        </div>
                                    </td>
                                    <td class="text-bolder text-right">{{ (item.transaction_amount_dr > 0 ?
                                        item.transaction_amount_dr.toFixed(decimalPoint) : '') }}</td>
                                    <td class="text-bolder text-right">{{ (item.transaction_amount_cr > 0 ?
                                        item.transaction_amount_cr.toFixed(decimalPoint) : '') }}</td>
                                    <td style="text-align: right !important; font-weight: 800 !important;"
                                        :class="{ 'underline underline-offset-4 decoration-red-500': item._balance == 0 }">
                                        {{
                                            (item._balance ?? 0).toFixed(decimalPoint)
                                        }}</td>
                                </tr>
                            </tbody>
                            <!-- Footer totals -->
                            <tfoot v-if="displayedTransactions.length > 0 && isLastPage">
                                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                                    <td colspan="8" class="text-end px-2">Total</td>
                                    <td class="px-2 text-end">{{ summary.total_dr.toFixed(decimalPoint) }}</td>
                                    <td class="px-2 text-end">{{ summary.total_cr.toFixed(decimalPoint) }}</td>
                                    <td class="px-2 text-end">{{ summary.closing_balance.toFixed(decimalPoint) }}</td>
                                </tr>
                            </tfoot>
                            <!-- <tfoot v-if="displayedTransactions.length > 0">
                                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                                    <td colspan="8" class="text-end px-2">Total</td>
                                    <td class="px-2 text-end">
                                        {{displayedTransactions.reduce((sum, item) => sum + (item.transaction_amount_dr
                                            ?? 0),
                                            0).toFixed(decimalPoint)}}
                                    </td>
                                    <td class="px-2 text-end">
                                        {{displayedTransactions.reduce((sum, item) => sum + (item.transaction_amount_cr
                                            ?? 0),
                                            0).toFixed(decimalPoint)}}
                                    </td>
                                    <td class="px-2 text-end">
                                        {{
                                            (
                                                displayedTransactions.reduce((sum, item) => sum + (item.transaction_amount_dr ??
                                                    0), 0) -
                                                displayedTransactions.reduce((sum, item) => sum + (item.transaction_amount_cr ??
                                                    0), 0)
                                            ).toFixed(decimalPoint)
                                        }}
                                    </td>
                                </tr>
                            </tfoot> -->

                        </table>
                    </div>
                    <Pagination :links="props.data.links" :from="props.data.from" :to="props.data.to"
                        :total="props.data.total" :prev_page_url="props.data.prev_page_url"
                        :next_page_url="props.data.next_page_url" :perPage="perPage" @change-page="goToPage"
                        @change-per-page="changePerPage" />
                </PrintLayout>
            </div>
        </div>
        <MyModal size="lg" v-model="showJournalModal" title="Create Journal Voucher" :submit="submitJournal"
            :submitBtn="true" :closeBtn="true" :submit-disabled="!canSubmit">
            <div class="grid grid-cols-12 gap-3">
                <!-- Journal Type -->
                <div class="md:col-span-6 col-span-12">
                    <label class="form-label required">Journal Type</label>
                    <Multiselect v-model="form.journal_type" :options="journalTypes" placeholder="Select Type"
                        required />
                </div>

                <!-- Date -->
                <div class="md:col-span-6 col-span-12">
                    <label class="form-label required">Date</label>
                    <input type="date" v-model="form.journal_date" class="form-control" required />
                </div>

                <!-- Journal Table -->
                <div class="col-span-12 mt-4">
                    <div class="">
                        <table class="table table-bordered min-w-full">
                            <thead class="bg-gray-100">
                                <tr>
                                    <th class="px-2">Note</th>
                                    <th class="px-2">Head</th>
                                    <th class="px-2">Party</th>
                                    <th class="px-2">DR</th>
                                    <th class="px-2">CR</th>
                                    <th class="px-2">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(row, index) in form.items" :key="index">
                                    <td>
                                        <textarea v-model="row.note" class="form-control"></textarea>
                                    </td>
                                    <td>
                                        <Multiselect v-model="row.selectedHead" :options="heads" label="name"
                                            track-by="id" placeholder="Select Head" required
                                            @update:model-value="val => row.head_id = val?.id || null" />

                                    </td>
                                    <td>
                                        <Multiselect v-model="row.selectedParty" :options="parties" label="party_name"
                                            track-by="id" placeholder="Select Party" required
                                            @update:model-value="val => row.party_id = val?.id || null" />

                                    </td>
                                    <td>
                                        <input type="number" v-model.number="row.dr" class="form-control"
                                            step="0.0001" />
                                    </td>
                                    <td>
                                        <input type="number" v-model.number="row.cr" class="form-control"
                                            step="0.0001" />
                                    </td>
                                    <td>
                                        <button type="button" class="ti-btn ti-btn-danger ti-btn-sm"
                                            :disabled="form.items.length <= 2" @click="removeRow(index)">
                                            <i class="ri-delete-bin-line"></i>
                                        </button>
                                    </td>
                                </tr>
                            </tbody>

                            <tfoot>
                                <tr class="font-semibold bg-gray-100">
                                    <td colspan="3" class="text-end">Total:</td>
                                    <td class="text-right">
                                        {{form.items.reduce((sum, row) => sum + (row.dr || 0), 0).toFixed(2)}}
                                    </td>
                                    <td class="text-right">
                                        {{form.items.reduce((sum, row) => sum + (row.cr || 0), 0).toFixed(2)}}
                                    </td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td colspan="5" class="text-end">
                                        <button type="button" class="ti-btn ti-btn-primary" @click="addRow">
                                            + Add Row
                                        </button>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
        </MyModal>
    </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, watch, computed } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import Multiselect from 'vue-multiselect';
import { format } from 'date-fns';
import 'vue-multiselect/dist/vue-multiselect.css';
import PrintLayout from '../Print/PrintLayout.vue';
import { usePage } from '@inertiajs/vue3';
import MyModal from '@/Components/MyModal.vue';
import Swal from 'sweetalert2';
import Pagination from "@/Components/Pagination.vue";




const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const appSettings = page.props.appSettings
const currencySymbol = appSettings.currency_symbol
const decimalPoint = appSettings.point_length || 2

// props (keeps same names as your original file)
const props = defineProps({
    data: [Array, Object], // can be paginated object or plain array
    branches: Array,
    summary: Array,
    parties: Array,
    heads: Array,
    filters: Object,
    opening_balance: {
        type: Number,
        default: 0
    },
});
const summary = computed(() => props.summary || { total_dr: 0, total_cr: 0, closing_balance: 0 });
const showJournalModal = ref(false);
const isSubmit = ref(false)
const journalTypes = ref([
    'purchase_invoice',
    'sale_invoice',
    'purchase_return',
    'sale_return',
    'damage',
    'due_payment',
    'due_collction',
    'investment',
    'income_voucher',
    'batch_closing_profit',
    'batch_closing_loss',
    'expense_voucher',
    'expense_voucher_payment',
])
const paymentTypes = ref([
    'cash',
    'bank',
])

const openCreateModal = () => {
    showJournalModal.value = true
}

const printPage = () => {
    window.print();
};

const form = ref({
    journal_type: null,
    journal_date: '',
    payment_type: '',
    party: null,
    amount: 0,
    purpose: '',
    items: [
        { note: '', selectedFilterHead: null, dr: 0, cr: 0 },
        { note: '', selectedFilterHead: null, dr: 0, cr: 0 },
    ],
});

const addRow = () => {
    form.value.items.push({ note: '', selectedFilterHead: null, dr: 0, cr: 0 });
};

const removeRow = (index) => {
    if (form.value.items.length > 2) {
        form.value.items.splice(index, 1);
    }
};

// Computed to check DR = CR and sum > 0
const canSubmit = computed(() => {
    const totalDr = form.value.items.reduce((sum, row) => sum + (row.dr || 0), 0);
    const totalCr = form.value.items.reduce((sum, row) => sum + (row.cr || 0), 0);
    return totalDr === totalCr && totalDr > 0;
});

const showFilter = ref(false);
const selectedFilterBranch = ref(props.filters?.branch_id ? props.branches.find(b => b.id == +props.filters.branch_id) : null);
const selectedFilterParty = ref(props.filters?.transaction_for_id ? props.parties.find(p => p.id == +props.filters.transaction_for_id) : null);
const selectedFilterHead = ref(props.filters?.head_id ? props.heads.find(h => h.id == +props.filters.head_id) : null);
const selectedStartDate = ref(props.filters?.start_date || '');
const selectedEndDate = ref(props.filters?.end_date || '');
const perPage = ref(props.filters?.per_page || 20);

// Helper: normalize incoming transactions (supports paginated response)
const transactionsSource = computed(() => {
    if (!props.data) return [];
    // If Inertia paginated object (has data property), use that
    if (Array.isArray(props.data)) return props.data;
    if (props.data.data && Array.isArray(props.data.data)) return props.data.data;
    return [];
});

// running balance calculation: fill _balance on each item
const buildRunningBalances = () => {
    const list = transactionsSource.value.map(item => ({ ...item })); // shallow copy
    let running = Number(props.opening_balance ?? 0);

    for (let i = 0; i < list.length; i++) {
        const item = list[i];
        const dr = Number(item.transaction_amount_dr ?? 0);
        const cr = Number(item.transaction_amount_cr ?? 0);
        running += (dr - cr);
        item._balance = running;
    }
    return list;
};



// Rebuild whenever props.data or opening_balance change


// user-facing formatted opening balance (string)
const formattedOpeningBalance = computed(() => {
    const n = Number(props.opening_balance ?? 0);
    return n.toFixed(decimalPoint);
});

const applyFilters = () => {
    router.get(route('transactions.index'), {
        branch_id: selectedFilterBranch.value?.id || null,
        transaction_for_id: selectedFilterParty.value?.id || null,
        head_id: selectedFilterHead.value?.id || null,
        start_date: selectedStartDate.value || null,
        end_date: selectedEndDate.value || null,
        per_page: perPage.value || null,
    }, {
        preserveState: true,
        replace: true
    });
};

const resetFilters = () => {
    selectedFilterBranch.value = null;
    selectedFilterParty.value = null;
    selectedFilterHead.value = null;
    selectedStartDate.value = '';
    selectedEndDate.value = '';
    applyFilters();
};

const formatDate = (date) => {
    if (!date) return 'N/A';
    const d = new Date(date);
    return `${d.getDate()}-${d.getMonth() + 1}-${d.getFullYear()} ${d.getHours()}:${d.getMinutes()}`;
};

// Function to pad ID to six digits
function padToSixDigits(num) {
    if (num == null || num == undefined) return ''; // or '000000' if you want default
    return num.toString().padStart(6, '0');
}

const getReferenceUrl = (item) => {
    switch (item.transaction_reference) {
        case 'purchase_invoice':
            return `/purchase_invoices/${item.transaction_reference_id}`;
        case 'sale_invoice':
            return `/sale_invoices/${item.transaction_reference_id}`;
        case 'purchase_return':
            return `/purchase-returns/${item.transaction_reference_id}`;
        case 'sale_return':
            return `/sale-returns/${item.transaction_reference_id}`;
        case 'damage':
            return `/damages/${item.transaction_reference_id}`;
        case 'due_payment':
            return `/due-payment/${item.transaction_reference_id}`;
        case 'due_collction':
            return `/due-collection/${item.transaction_reference_id}`;
        case 'investment':
            return `/investments/${item.transaction_reference_id}`;
        case 'income_voucher':
            return `/income-vouchers/${item.transaction_reference_id}`;
        case 'batch_closing_profit':
            return `/income-vouchers/${item.transaction_reference_id}`;
        case 'batch_closing_loss':
            return `/expense-voucher/${item.transaction_reference_id}`;

        default:
            return '#'; // fallback
    }
};

watch(
    () => form.value.items.map(row => row.selectedHead),
    (newVals) => {
        newVals.forEach((head, index) => {
            form.value.items[index].head_id = head?.id || null
        })
    },
    { deep: true }
)

watch(
    () => form.value.items.map(row => row.selectedParty),
    (newVals) => {
        newVals.forEach((p, index) => {
            form.value.items[index].party_id = p?.id || null
        })
    },
    { deep: true }
)


const submitJournal = () => {
    const totalDr = form.value.items.reduce((sum, row) => sum + (row.dr || 0), 0)
    const totalCr = form.value.items.reduce((sum, row) => sum + (row.cr || 0), 0)

    if (totalDr === 0 || totalCr === 0) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid Entry',
            text: 'Debit and Credit amounts cannot be 0!',
        })
        return
    }

    if (totalDr !== totalCr) {
        Swal.fire({
            icon: 'error',
            title: 'Unbalanced Voucher',
            text: 'Total Debit and Credit must be equal!',
        })
        return
    }
    isSubmit.value = true
    const payload = {
        journal_date: form.value.journal_date,
        journal_type: form.value.journal_type,
        payment_type: form.value.payment_type,
        party_id: form.value.party,
        amount: form.value.amount,
        purpose: form.value.purpose,
        items: form.value.items.map(row => ({
            head_id: row.head_id || null,
            party_id: row.party_id || null,
            dr: row.dr || 0,
            cr: row.cr || 0,
            note: row.note || null,
        })),
    }

    router.post(route('transactions.store'), payload, {
        onSuccess: () => {
            isSubmit.value = false
            showJournalModal.value = false
        },
        onError: () => {
            isSubmit.value = false
        },
    })
}

const goToPage = (url) => {
    if (!url) return;
    router.get(url, {
        branch_id: selectedFilterBranch.value?.id || null,
        transaction_for_id: selectedFilterParty.value?.id || null,
        head_id: selectedFilterHead.value?.id || null,
        start_date: selectedStartDate.value || null,
        end_date: selectedEndDate.value || null,
        per_page: perPage.value,
    }, { preserveState: true });
};

const changePerPage = (val) => {
    perPage.value = val;
    goToPage(route('transactions.index'));
};

// Detect if last page for paginated transactions
const isLastPage = computed(() => {
    if (!props.data || !props.data.last_page) return false;
    // data could be paginated object
    return props.data.current_page === props.data.last_page;
});

// For iteration
const displayedTransactions = computed(() => {
    if (!props.data) return [];
    if (Array.isArray(props.data)) return props.data;
    if (props.data.data) return props.data.data;
    return [];
});
watch([transactionsSource, () => props.opening_balance], () => {
    displayedTransactions.value = buildRunningBalances();
}, { immediate: true, deep: true });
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
