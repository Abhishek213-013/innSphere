<template>

    <Head title="Internal Transfers" />
    <CustomLayout>
        <!-- Header -->
        <div class="block justify-between page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('internalTransfers') }}
                </h3>
            </div>
            <ol class="flex items-center whitespace-nowrap min-w-0">
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-dark hover:text-dark dark:text-dark truncate" href="/dashboard">
                        {{ $t('dashboard') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem]">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-dark hover:text-dark dark:text-dark truncate"
                        href="/internal-transfers">
                        {{ $t('internalTransfers') }}
                    </a>
                </li>
            </ol>
        </div>
        <!-- Main Box -->
        <div class="box">
            <div class="box-header justify-between items-center no-print">
                <div class="box-title text-lg font-semibold">{{ $t('internalTransfers') }}</div>
                <div class="prism-toggle flex gap-2">
                    <button @click.prevent="showFilter = !showFilter" type="button"
                        class="ti-btn py-2 px-3 ti-btn ti-btn-outline ti-btn-outline-dark font-medium text-sm">
                        <i class="ti ti-filter text-[0.8rem]"></i> Filter
                    </button>
                    <button @click.prevent="printPage" type="button"
                        class="py-2 px-3 ti-btn ti-btn-outline ti-btn-outline-dark font-medium text-sm">
                        <i class="ti ti-printer text-[0.8rem]"></i> Print
                    </button>
                    <button @click.prevent="openCreateModal" type="button"
                        class="ti-btn py-2 px-3 ti-btn-dark font-medium text-sm">
                        <i class="ti ti-plus text-[0.8rem]"></i> Add New
                    </button>
                </div>
            </div>
            <!-- {{ accounts }} -->
            <div class="box-body">
                <!-- Filter Section -->
                <transition name="slide-fade">
                    <div v-if="showFilter" class="bg-black/10 dark:bg-black/20 rounded-md w-full p-4 mb-4 no-print">
                        <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
                            <div>
                                <label class="form-label">From Account</label>
                                <Multiselect v-model="filter.from_acc_id" :options="accounts" label="account_title"
                                    track-by="id" placeholder="Select From Account" />
                            </div>
                            <div>
                                <label class="form-label">To Account</label>
                                <Multiselect v-model="filter.to_acc_id" :options="accounts" label="account_title"
                                    track-by="id" placeholder="Select To Account" />
                            </div>
                            <div>
                                <label class="form-label">Date From</label>
                                <input type="date" v-model="filter.date_from" class="form-control" />
                            </div>
                            <div>
                                <label class="form-label">Date To</label>
                                <input type="date" v-model="filter.date_to" class="form-control" />
                            </div>
                        </div>

                        <div class="flex justify-end mt-4 gap-2">
                            <button @click="resetFilter"
                                class="ti-btn ti-btn-outline ti-btn-outline-dark px-5 py-2 text-sm">
                                <i class="ti ti-refresh me-1"></i> Reset
                            </button>
                            <button @click="applyFilter" class="ti-btn ti-btn-dark px-5 py-2 text-sm">
                                <i class="ti ti-search me-1"></i> Search
                            </button>
                        </div>
                    </div>
                </transition>

                <!-- Table -->
                <PrintLayout ref="printArea">
                    <div class="table-responsive">
                        <table class="table whitespace-wrap min-w-full table-hover table-striped table-bordered">
                            <thead class="bg-black/10 dark:bg-black/20 dark:text-white">
                                <tr class="border-b text-sm dark:bg-gray-800">
                                    <th class="text-start w-10">SN</th>
                                    <th class="text-start w-32">Date</th>
                                    <th class="text-start w-32">Voucher</th>
                                    <th class="text-start w-32">From Account</th>
                                    <th class="text-start w-32">To Account</th>
                                    <th class="text-start ">Note</th>
                                    <th class="text-end w-20">Amount</th>
                                    <th class="w-10 text-end no-print">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(transfer, index) in transfers" :key="transfer.id"
                                    class="border-b border-defaultborder hover:bg-gray-200 dark:bg-white/10 dark:hover:bg-white/20">

                                    <td>{{ String(index + 1).padStart(3, '0') }}</td>
                                    <td>{{ formatDate(transfer.internal_trf_date) }}</td>
                                    <td><span class="font-bold">IT{{ padToSixDigits(transfer.id) }}</span></td>
                                    <td>{{ transfer.from_account.title }}</td>
                                    <td>{{ transfer.to_account.title }}</td>
                                    <td>
                                        <span class="text-wrap">
                                            {{ transfer.note }}
                                        </span>
                                    </td>
                                    <td class="text-end">{{ transfer.amount.toFixed(decimalPoint) }}</td>


                                    <td class="flex justify-end no-print">
                                        <button @click=" viewInvoice(transfer.id)"
                                            class="ti-btn ti-btn-sm ti-btn-info mx-2">
                                            <i class="ri-eye-line"></i>
                                        </button>
                                        <button @click.prevent="deleteTransfer(transfer.id)"
                                            class="ti-btn ti-btn-sm ti-btn-danger mx-1">
                                            <i class="ri-delete-bin-line"></i>
                                        </button>
                                    </td>
                                </tr>
                                <tr v-if="transfers?.length < 1">
                                    <td colspan="8" class="text-center">No Data Available</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </PrintLayout>
            </div>
        </div>

        <!-- Create Modal -->
        <MyModal size="xl" class="no-print" v-model="showCreateModal" title="Create Internal Transfer"
            :submit="submitCreateForm" :submitBtn="true" :closeBtn="true">
            <div class="grid grid-cols-12 gap-3 p-2">
                <!--{{ accounts }}-->
                <div class="col-span-12 md:col-span-3 mb-3">
                    <label class="form-label">Manual Voucher</label>
                    <input v-model="createForm.manual_voucher" type="text" class="form-control" />
                </div>

                <div class="col-span-12 md:col-span-3 mb-3">
                    <label class="form-label ">Manual Voucher Date</label>
                    <input v-model="createForm.manual_voucher_date" type="datetime-local" class="form-control" />
                </div>
                <div class="col-span-12 md:col-span-3 xs:hidden mb-3"></div>

                <div class="col-span-12 md:col-span-3 mb-3">
                    <label class="form-label required">Transfer Date</label>
                    <input v-model="createForm.internal_trf_date" type="datetime-local" class="form-control" required />
                </div>


                <div class="col-span-12 md:col-span-5 mb-3">
                    <label class="form-label required">From Account</label>
                    <Multiselect v-model="selectFrom" :options="accounts" label="account_title" track-by="id"
                        placeholder="Select From Account" required />

                    <!-- Account Info -->
                    <div v-if="selectFrom" class="mt-2 text-sm text-gray-600 dark:text-gray-300">
                        <p><strong>Type:</strong> {{ selectFrom.account_type }}</p>
                        <p v-if="selectFrom.bank_name"><strong>Bank:</strong> {{ selectFrom.bank_name }}</p>
                        <p v-if="selectFrom.branch_name"><strong>Branch:</strong> {{ selectFrom.branch_name }}</p>
                        <p v-if="selectFrom.account_number"><strong>Account Number:</strong> {{
                            selectFrom.account_number }}</p>
                        <p><strong>Balance:</strong> {{ selectFrom.total_balance.toFixed(decimalPoint) }}</p>
                    </div>
                </div>

                <div class="col-span-12 md:col-span-5 mb-3">
                    <label class="form-label required">To Account</label>
                    <Multiselect v-model="selectTo" :options="accounts" label="account_title" track-by="id"
                        placeholder="Select To Account" required />

                    <!-- Account Info -->
                    <div v-if="selectTo" class="mt-2 text-sm text-gray-600 dark:text-gray-300">
                        <p><strong>Type:</strong> {{ selectTo.account_type }}</p>
                        <p v-if="selectTo.bank_name"><strong>Bank:</strong> {{ selectTo.bank_name }}</p>
                        <p v-if="selectTo.branch_name"><strong>Branch:</strong> {{ selectTo.branch_name }}</p>
                        <p v-if="selectTo.account_number"><strong>Account Number:</strong> {{ selectTo.account_number }}
                        </p>
                        <p><strong>Balance:</strong> {{ selectTo.total_balance.toFixed(decimalPoint) }}</p>
                    </div>
                </div>


                <div class="col-span-12 md:col-span-2 mb-3">
                    <label class="form-label required">Amount</label>
                    <input @click="$event.target.select()" type="number" :disabled="!selectFrom"
                        v-model="createForm.amount" class="form-control text-right" min="1"
                        :max="selectFrom ? selectFrom.balance : 0" required />
                </div>

                <div class="col-span-12 mb-3">
                    <label class="form-label">
                        Note</label>
                    <textarea v-model="createForm.note" rows="4" class="form-control" />
                </div>

            </div>
        </MyModal>
    </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch, nextTick, computed } from "vue";
import { router, usePage, Head } from "@inertiajs/vue3";
import CustomLayout from "@/Layouts/CustomLayout.vue";
import MyModal from "@/Components/MyModal.vue";
import Multiselect from "vue-multiselect";
import "vue-multiselect/dist/vue-multiselect.css";
import PrintLayout from "@/Pages/Print/PrintLayout.vue";
import Swal from "sweetalert2";
import { format } from "date-fns";

const page = usePage();
const appSettings = page.props.appSettings;
const decimalPoint = appSettings.point_length;
const dateFormat = appSettings.date_format_string || "MMM dd yyyy";

const props = defineProps({
    accounts: Array,
    transfers: Array,
    head: Object, // ✅ single object, not array
})

function flattenHeads(head, list = []) {
    if (!head) return list

    // Determine balance: Dr = positive, Cr = negative
    let balance = head.balance?.raw || 0
    list.push({
        id: head.id,
        name: head.name,
        balance: balance // raw already Dr=positive, Cr=negative in your data
    })

    // Process children recursively
    if (head.children?.length) {
        head.children.forEach(child => flattenHeads(child, list))
    }

    return list
}

// Usage:
const flatList = flattenHeads(props.head)


const showFilter = ref(false);
const showCreateModal = ref(false);
const isSubmit = ref(false);

// ---- Filter ----
const filter = reactive({
    from_acc_id: null,
    to_acc_id: null,
    date_from: "",
    date_to: "",
});

const applyFilter = () => {
    router.get(route("internal-transfers.index"), filter, {
        preserveScroll: true,
        preserveState: true,
    });
};
const resetFilter = () => {
    Object.assign(filter, { from_acc_id: null, to_acc_id: null, date_from: "", date_to: "" });
    applyFilter();
};

// ---- Formatting ----
const formatDate = (val) => (val ? format(new Date(val), dateFormat) : "N/A");
const padToSixDigits = (num) => num.toString().padStart(6, "0");

// ---- Print ----
const printPage = () => window.print();

// ---- Create ----
const createForm = reactive({
    manual_voucher: "",
    manual_voucher_date: new Date().toISOString().slice(0, 16),
    internal_trf_date: new Date().toISOString().slice(0, 16),
    from_acc_id: null,
    to_acc_id: null,
    selectFromType: null,
    selectToType: null,
    amount: 0,
    note: "",
});

const selectFrom = ref(null);
const selectTo = ref(null);

watch(selectFrom, (val) => {
    createForm.from_acc_id = val?.id || null;
    createForm.selectFromType = val?.account_type || null;
});
watch(selectTo, (val) => {
    createForm.to_acc_id = val?.id || null;
    createForm.selectToType = val?.account_type || null
});

//watch(selectFrom, (val) => {
//  createForm.from_acc_id = val?.id || null;
//});

//watch(selectTo, (val) => {
//  createForm.to_acc_id = val?.id || null;
//});

const openCreateModal = () => {
    Object.assign(createForm, {
        manual_voucher: "",
        manual_voucher_date: new Date().toISOString().slice(0, 16),
        internal_trf_date: new Date().toISOString().slice(0, 16),
        from_acc_id: null,
        to_acc_id: null,
        selectFromType: null,
        selectToType: null,
        amount: 0,
        note: "",
    });
    selectFrom.value = null;
    selectTo.value = null;
    showCreateModal.value = true;
};

const submitCreateForm = () => {
    isSubmit.value = true;
    router.post(route("internal-transfers.store"), createForm, {
        preserveScroll: true,
        onSuccess: () => {
            Swal.fire({
                icon: "success",
                title: "Success",
                text: "Internal transfer created successfully",
                timer: 1500,
            });
            showCreateModal.value = false;
            isSubmit.value = false;
        },
        onError: () => {
            isSubmit.value = false;
            Swal.fire({ icon: "error", title: "Validation Failed", text: "Please check your inputs" });
        },
    });
};

const deleteTransfer = (id) => {
    Swal.fire({
        title: "Are you sure?",
        text: "This will delete the record permanently.",
        icon: "warning",
        showCancelButton: true,
        confirmButtonColor: "#d33",
        cancelButtonColor: "#3085d6",
        confirmButtonText: "Yes, delete it!",
    }).then((result) => {
        if (!result.isConfirmed) return;
        router.delete(route("internal-transfers.destroy", id), {
            preserveScroll: true,
            onSuccess: () =>
                Swal.fire({ icon: "success", title: "Deleted", text: "Transfer deleted successfully", timer: 1200 }),
            onError: () =>
                Swal.fire({ icon: "error", title: "Error", text: "Failed to delete internal transfer" }),
        });
    });
};


const viewInvoice = (id) => {
    window.open(`/internal-transfers/${id}`, '_blank')
};
</script>

<style scoped>
.slide-fade-enter-active,
.slide-fade-leave-active {
    transition: all 0.3s ease;
}

.slide-fade-enter-from,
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

    table {
        width: 100% !important;
        table-layout: fixed;
        word-wrap: break-word;
    }

    th,
    td {
        white-space: normal !important;
        overflow-wrap: break-word;
    }

    .table-responsive {
        overflow: visible !important;
    }
}
</style>
