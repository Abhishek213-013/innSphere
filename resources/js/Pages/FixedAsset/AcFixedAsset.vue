<template>

    <Head title="FixedAssetsInvoice" />
    <CustomLayout>
        <div class="justify-between block page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('fixedAsset') }}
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
                        href="/ac-cash-book">
                        {{ $t('cashBook') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/bank-books">
                        {{ $t('bankBook') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>

                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/transaction">
                        {{ $t('sale') }}
                    </a>
                </li>
            </ol>
        </div>
        <div class="box">
            <div class="items-center justify-between box-header no-print">
                <div class="text-lg font-semibold box-title">{{ $t('fixedAssetList') }}</div>
                <div class="flex gap-2 prism-toggle">
                    <button @click.prevent="openCreateModal" type="button"
                        class="px-3 py-2 text-sm font-medium ti-btn ti-btn-primary-full">
                        <i class="ti ti-plus text-[0.8rem]"></i> Add Fixed Asset
                    </button>
                    <!--<button @click.prevent="showFilter = !showFilter" type="button"
            class="px-3 py-2 text-sm font-medium ti-btn ti-btn-info-full">
            <i class="ti ti-filter text-[0.8rem]"></i> Filter
          </button>-->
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
                                <label class="form-label">Asset Type</label>
                                <select v-model="filterForm.fixed_asset_type" class="form-control">
                                    <option value="">All Types</option>
                                    <option v-for="type in props.assetType" :key="type.id" :value="type.id">
                                        {{ type.fixed_asset_type_title }}
                                    </option>
                                </select>
                            </div>
                            <div>
                                <label class="form-label">Source Type</label>
                                <select v-model="filterForm.fixed_asset_source_type" class="form-control">
                                    <option value="">All Sources</option>
                                    <option value="1">Opening Time Asset</option>
                                    <option value="2">Purchase Asset</option>
                                    <option value="3">Valuation</option>
                                </select>
                            </div>
                            <div>
                                <label class="form-label">Status</label>
                                <select v-model="filterForm.status" class="form-control">
                                    <option value="">All Statuses</option>
                                    <option value="0">Created</option>
                                    <option value="1">Approved</option>
                                </select>
                            </div>
                        </div>
                        <div class="flex justify-end gap-2 mt-4">
                            <button @click.prevent="applyFilter" class="px-5 py-2 text-sm ti-btn ti-btn-primary">
                                <i class="ti ti-search me-1"></i> Search
                            </button>
                            <button @click.prevent="resetFilter" class="px-5 py-2 text-sm ti-btn ti-btn-success-full">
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
                                    <th scope="col" class="text-start">Source Type</th>
                                    <th scope="col" class="text-start">Date</th>
                                    <th scope="col" class="text-end">Price</th>
                                    <th scope="col" class="text-end">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(asset, index) in fixedAssets" :key="asset.id"
                                    class="border-b border-defaultborder">
                                    <th>{{ index + 1 }}</th>
                                    <th>
                                        <a :href="`/fixed-assets/${asset.id}`" target="_blank"
                                            class="truncate text-primary hover:text-primary dark:text-primary">
                                            <div>
                                                <div class="pb-1 leading-none">
                                                    <span class="font-extrabold">FS-INV-{{ padToSixDigits(asset.id)
                                                    }}</span>
                                                </div>
                                            </div>
                                        </a>


                                    </th>
                                    <th>{{ asset.fixed_asset_source_type == 1 ? 'Investment' : 'Purchase' }}</th>
                                    <td>{{ asset?.fixed_asset_date && formatDate(asset?.fixed_asset_date) }}</td>


                                    <td class="text-end"> {{ (asset.fixed_asset_price).toFixed(decimalPoints) }}</td>
                                    <td class="w-20 text-end">
                                        <button @click="confirmDelete(asset.id)" class="ti-btn ti-btn-sm ti-btn-danger">
                                            <i class="ri-delete-bin-line"></i>
                                        </button>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot v-if="fixedAssets.length > 0">
                                <tr class="font-bold bg-gray-100 dark:bg-gray-800">
                                    <td colspan="4" class="px-2 text-right">Total Price</td>
                                    <td class="px-2 text-end">
                                        {{ currencySymbol }}
                                        {{fixedAssets.reduce((sum, asset) => sum + asset.fixed_asset_price,
                                            0).toFixed(decimalPoints)}}
                                    </td>

                                </tr>
                            </tfoot>

                        </table>
                    </div>
                </PrintLayout>
            </div>

            <div class="hidden border-t-0 box-footer no-print"></div>
        </div>

        <MyModal size="lg" class="no-print" v-model="showCreateModal" title="Add Fixed Asset" :submit="submitCreateForm"
            :submitBtn="true" :closeBtn="true">
            <div class="grid grid-cols-12 gap-3">
                <div class="col-span-12 md:col-span-4">
                    <label class="form-label required ">Date</label>
                    <input required v-model="createForm.fixed_asset_date" type="datetime-local" class="form-control" />

                </div>
                <div class="col-span-12 md:col-span-4">
                    <label class="form-label required">Source Type</label>
                    <Multiselect required v-model="createForm.fixed_asset_source_type" :options="sourceType"
                        placeholder="Select Type" />
                </div>
                <div v-if="createForm.fixed_asset_source_type == 'investment'" class="col-span-12 md:col-span-4">
                    <label class="form-label required">Investor</label>
                    <Multiselect :disabled="!createForm.fixed_asset_source_type" required v-model="selectedInvestor"
                        :options="props.investor" label="party_name" track-by="id" placeholder="Select Investor" />
                </div>
                <div v-if="createForm.fixed_asset_source_type != 'investment'" class="col-span-12 md:col-span-4">
                    <label class="form-label required">Invoice</label>
                    <Multiselect :disabled="!createForm.fixed_asset_source_type" required v-model="selectedInv"
                        :options="props.invoice" :custom-label="invoice => `EX-INV-ID: ${invoice.id} `" track-by="id"
                        placeholder="Select Invoice" />
                </div>

                <div class="col-span-12">



                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th class="text-start">SN</th>
                                    <th class="w-32 text-start">Asset Type</th>
                                    <th class="text-start">Name</th>
                                    <th class="text-start">Lifespan</th>
                                    <th class="text-start">Depreciation %</th>
                                    <th class="text-start">Quantity</th>
                                    <th class="text-start">Price</th>
                                    <th class="text-start">Value</th>
                                    <th class="text-start">Action</th>
                                </tr>
                            </thead>

                            <tbody>
                                <tr v-for="(item, index) in createForm.items" :key="index"
                                    class="border-b border-defaultborder">
                                    <td>{{ index + 1 }}</td>

                                    <!-- Asset Type -->
                                    <td class="">
                                        <Multiselect v-model="item.selectedType" :options="props.assetType"
                                            label="fixed_asset_type_title" track-by="id" placeholder="Select Type"
                                            required class="!w-48"
                                            @update:model-value="val => item.type_id = val?.id" />
                                    </td>

                                    <!-- Name -->
                                    <td>
                                        <input v-model="item.name" type="text" class="form-control" required />
                                    </td>

                                    <!-- Lifespan -->
                                    <td>
                                        <input v-model="item.lifespan" type="text" class="form-control" />
                                    </td>

                                    <!-- Depreciation -->
                                    <td>
                                        <input v-model="item.depreciation" type="number" class="form-control" />
                                    </td>
                                    <!-- Quantity -->
                                    <td>
                                        <input v-model.number="item.quantity" type="number" min="1" class="form-control"
                                            required />
                                    </td>
                                    <!-- Price -->
                                    <td>
                                        <input v-model="item.price" type="number" step="0.01" class="form-control"
                                            required />
                                    </td>
                                    <!-- Value -->
                                    <td>
                                        {{ (item.price * item.quantity) || 0 }}
                                    </td>
                                    <!-- Delete -->
                                    <td>
                                        <button @click="deleteRow(index)" class="ti-btn ti-btn-sm ti-btn-danger"
                                            :disabled="createForm.items.length === 1">
                                            <i class="ri-delete-bin-line"></i>
                                        </button>

                                    </td>
                                </tr>
                            </tbody>

                            <!-- Footer -->
                            <tfoot>
                                <tr class="font-semibold border-t border-defaultborder">
                                    <td colspan="7" class="text-end">Total:</td>
                                    <td>{{ totalPrice }}</td>
                                    <td>
                                        <button type="button" @click="addRow"
                                            class="px-3 py-1 text-white rounded bg-primary">
                                            + Add
                                        </button>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>



                    </div>

                </div>
                <div class="col-span-12 md:col-span-12">
                    <label class="form-label">Note</label>
                    <textarea v-model="createForm.fixed_asset_note" class="form-control"></textarea>
                    <span v-if="$page.props.errors.fixed_asset_note" class="error">{{
                        $page.props.errors.fixed_asset_note
                    }}</span>
                </div>
            </div>
        </MyModal>
    </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, computed, watch } from 'vue';
import { Link, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import Swal from 'sweetalert2'
import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
const page = usePage()
const appSettings = page.props.appSettings

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'
const decimalPoints = appSettings.point_length || 2

function formatDate(val) {
    if (!val || isNaN(new Date(val))) return 'N/A'
    return format(new Date(val), `${dateFormat} HH:mm`)
}



const props = defineProps({
    fixedAssets: Array,
    assetType: Array,
    investor: Array,
    invoice: Array,
});
const bankMethods = ['transfer', 'cheque'];

const sourceType = ref(['investment', 'expense'])
function getCurrentDateTimeLocal() {
    const now = new Date();
    const offset = now.getTimezoneOffset();
    const localTime = new Date(now.getTime() - offset * 60 * 1000);
    return localTime.toISOString().slice(0, 16);
}

const padToSixDigits = (num) => {
    return num.toString().padStart(6, '0');
};
const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);
const selectedInv = ref();
const selectedInvestor = ref();


const filterForm = ref({
    fixed_asset_type: '',
    fixed_asset_source_type: '',
    status: '',
});

const createForm = ref({
    fixed_asset_source_type: '',
    fixed_asset_source_id: '',
    fixed_asset_date: getCurrentDateTimeLocal(),
    fixed_asset_note: '',
    items: [
        {
            type_id: null,
            name: "",
            lifespan: "",
            depreciation: "",
            price: null,
            quantity: 1,
        },
    ],

});

const openCreateModal = () => {
    Object.assign(createForm, {
        fixed_asset_source_type: '',
        fixed_asset_source_id: '',
        fixed_asset_date: getCurrentDateTimeLocal(),
        fixed_asset_note: '',
        items: [
            {
                type_id: null,
                name: "",
                lifespan: "",
                depreciation: "",
                price: null,
            },
        ],

    });
    showCreateModal.value = true;
};

// Add row
const addRow = () => {
    createForm.value.items.push({
        type_id: null,
        name: "",
        lifespan: "",
        depreciation: "",
        price: null,
        quantity: 1,
    });
};

// Delete row
const deleteRow = (index) => {
    if (createForm.value.items.length > 1) {
        createForm.value.items.splice(index, 1);
    }
};
// Total Price
const totalPrice = computed(() =>
    createForm.value.items.reduce(
        (sum, item) => sum + ((parseFloat(item.price) || 0) * (parseInt(item.quantity) || 1)),
        0
    )
);

const submitCreateForm = () => {
    isSubmit.value = true;
    router.post(route('fixed-assets.store'), createForm.value, {
        onSuccess: () => {
            showCreateModal.value = false;
            isSubmit.value = false;
        },
        onError: (errs) => {
            isSubmit.value = false;
            console.error(errs);
        },
    });
};

const deleteData = (id) => {
    router.delete(route('fixed-assets.destroy', id));
};

const resetFilter = () => {
    filterForm.value = {
        fixed_asset_type: '',
        fixed_asset_source_type: '',
        status: '',
    };
};

const printPage = () => {
    window.print();
};
const confirmDelete = (id) => {
    Swal.fire({
        title: 'Are you sure?',
        text: "You won't be able to revert this!",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Yes, delete it!'
    }).then((result) => {
        if (result.isConfirmed) {
            deleteFixedAsset(id);
        }
    })
}

const deleteFixedAsset = (id) => {
    router.delete(route('fixed-assets.destroy', id), {
        onSuccess: () => {
            Swal.fire(
                'Deleted!',
                'Fixed Asset has been deleted.',
                'success'
            )
        },
        onError: (err) => {
            Swal.fire(
                'Error!',
                'Something went wrong.',
                'error'
            )
        }
    });
}


watch(() => createForm.value.fixed_asset_source_type, val => createForm.value.fixed_asset_source_id = null);

watch(selectedInv, val => {
    createForm.value.fixed_asset_source_id = val?.id || null;
}
);
watch(selectedInvestor, val => createForm.value.fixed_asset_source_id = val?.id || null);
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

.error {
    color: red;
    font-size: 0.8em;
}
</style>
