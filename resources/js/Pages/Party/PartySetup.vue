<template>

    <Head title="PartySetup" />
    <CustomLayout>
        <div class="block justify-between page-header md:flex">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('partySetup') }}
                </h3>
            </div>
            <ol class="flex items-center whitespace-nowrap min-w-0">
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-dark hover:text-dark dark:text-dark truncate" href="dashboard">
                        {{ $t('dashboard') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-dark hover:text-dark dark:text-dark truncate"
                        href="/party-types">{{
                            $t('partyType') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-dark hover:text-dark dark:text-dark truncate"
                        href="/party-ledger">{{
                            $t('partyLedger') }}
                    </a>
                </li>
            </ol>
        </div>


        <div class="box custom-box">
            <div class="box-header justify-between items-center no-print">
                <div class="box-title text-lg font-semibold">{{ $t('partyList') }}</div>
                <div class="prism-toggle flex gap-2">
                    <button @click="showFilter = !showFilter"
                        class="py-2 px-3 ti-btn ti-btn-outline ti-btn-outline-dark font-medium text-sm">
                        <i class="ti ti-filter"></i>
                    </button>
                    <button @click.prevent="printPage" type="button"
                        class="ti-btn py-2 px-3 ti-btn-outline-dark font-medium text-sm">
                        <i class="ti ti-printer text-[0.8rem]"></i> Print
                    </button>
                    <button v-if="can('party-add')" @click.prevent="openCreateModal" type="button"
                        class="ti-btn py-2 px-3 ti-btn-dark font-medium text-sm">
                        <i class="ti ti-plus text-[0.8rem]"></i> Add New
                    </button>
                </div>
            </div>
            <!--{{party}}-->
            <div class="box-body">
                <transition name="slide-fade">
                    <div v-if="showFilter" class="bg-black/10 dark:bg-white/10 rounded-md w-full p-4 mb-4 no-print">
                        <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
                            <div class="">
                                <label class="form-label required">Search by Name</label>
                                <input required v-model="filter.search" type="text" class="form-control"
                                    placeholder="Enter party name" />
                            </div>
                            <div class="">
                                <label class="form-label required">Mobile</label>
                                <input required v-model="filter.mobile" type="text" class="form-control"
                                    placeholder="Enter mobile number" />
                            </div>
                            <div>
                                <label class="form-label">Party Type</label>
                                <Multiselect v-model="selectedFilterPartyType" :options="props.partyTypes"
                                    label="party_type_title" track-by="id" placeholder="Select Party" />
                            </div>
                        </div>

                        <div class="flex justify-end mt-4 gap-2">
                            <button @click="resetFilter"
                                class="ti-btn py-2 px-3 ti-btn ti-btn-outline ti-btn-outline-dark font-medium text-sm">
                                <i class="ti ti-refresh me-1"></i> Reset
                            </button>
                            <button @click="applyFilter" class="ti-btn py-2 px-3 ti-btn-dark font-medium text-sm">
                                <i class="ti ti-search me-1"></i> Search
                            </button>
                        </div>
                    </div>
                </transition>
                <div class="table-responsive">
                    <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                        <thead class="bg-black/10 dark:bg-white/10 dark:text-white">
                            <tr class="bg-black/10 dark:bg-white/10 dark:text-white">
                                <th>SN</th>
                                <th>Party Type</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th><Address></Address></th>
                                <th class="text-center">Opening Balance</th>
                                <!--<th>Status</th>-->
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr v-for="(party, index) in party.data" :key="index"
                                class="border-b border-defaultborder hover:bg-gray-200 dark:bg-white/10 dark:hover:bg-white/20">
                                <td>{{ ((props.party.current_page - 1) * props.party.per_page) + (index + 1) }}</td>
                                <td>{{ party.party_type?.party_type_title || '-' }}</td>
                                <td>{{ party.party_name }}</td>
                                <td>{{ party.party_email || '-' }}
                                    <small>{{ party.party_mobile || '-' }}</small>
                                </td>
                                <td>
                                    {{ party.present_division?.name  }}
                                    {{ party.present_district?.name  }}
                                    {{ party.present_upazila?.name  }}
                                    {{ party.present_union?.name  }}
                                    {{ party.party_present_address  }}
                                </td>
                                <td class="text-end font-italic">{{ (party.initial_balance != null ?
                                    party.initial_balance.toFixed(decimalPoint) :
                                    '0.00') }}</td>

                                <td class="flex justify-end space-x-2 text-end">
                                    <div class="hs-tooltip ti-main-tooltip">
                                        <button v-if="can('party-edit')" type="button"
                                            class="hs-tooltip-toggle ti-btn ti-btn-warning ti-btn-sm"
                                            @click="openEditModal(party)" style="margin-right: 5px !important;">
                                            <i class="ri-edit-line"></i>
                                            <span
                                                class="hs-tooltip-content ti-main-tooltip-content py-1 px-2 !bg-black !text-xs !font-medium !text-white shadow-sm">
                                                Edit
                                            </span>
                                        </button>

                                        <!--<button @click="deleteParty(party.id)" type="button"
                      class="hs-tooltip-toggle ti-btn ti-btn-sm ti-btn-danger">
                      <i class="ri-delete-bin-line"></i>

                    </button>-->
                                    </div>
                                </td>
                            </tr>
                            <tr v-if="party.length === 0">
                                <td colspan="6" class="text-center py-4">No parties found.</td>
                            </tr>
                        </tbody>
                        <tfoot v-if="props.party.data?.length && props.party.current_page === props.party.last_page"
                            class="bg-black/10 dark:bg-white/10 dark:text-white">
                            <tr class="bg-black/10 dark:bg-white/10 dark:text-white">
                                <td colspan="5" class="text-end pr-2">Total:</td>
                                <td class="text-end">{{ props.grandTotal.toFixed(2) }}</td>
                                <td colspan="1"></td>

                            </tr>
                        </tfoot>
                    </table>
                </div>
                <!-- Pagination -->
                <Pagination :links="party.links" :from="party.from" :to="party.to" :total="party.total"
                    :prev_page_url="party.prev_page_url" :next_page_url="party.next_page_url" :perPage="filter.per_page"
                    @change-page="goToPage" @change-per-page="changePerPage" />

            </div>
        </div>

        <!-- Create Modal -->
        <MyModal v-model="showCreateModal" title="Create Party" :submit="storeParty" :submitBtn="true" :closeBtn="true"
            :loading="isSubmit" size="lg">
            <div class="grid grid-cols-12 gap-3">
                <!-- Party Type -->
                <div class="xl:col-span-6 col-span-12">
                    <label class="form-label required">Party Type</label>
                    <Multiselect required v-model="selectedPartyTypeCreate" :options="partyTypes"
                        label="party_type_title" track-by="id" @update:modelValue="onPartyTypeChange" />
                </div>

                <!-- Child heads for selected party type -->
                <!--<div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Select Account</label>
          <Multiselect required v-model="selectedHead" :options="childHeads" label="name" track-by="id"
            placeholder="Select Head" @update:modelValue="onHeadChange" />
        </div>-->

                <!--<div class="xl:col-span-3 col-span-12">
          <label class="form-label required">File No: </label>
          <input required v-model="createForm.file_no" type="text" class="form-control" />
        </div>-->

                <div class="xl:col-span-6 col-span-12">
                    <label class="form-label">Initial Balance</label>
                    <input type="number" v-model="createForm.initial_balance" class="form-control" />
                </div>

                <!-- Party Info -->
                <div class="xl:col-span-4 col-span-12">
                    <label class="form-label required">Party Name</label>
                    <input required v-model="createForm.party_name" type="text" class="form-control" />
                    <p v-if="errors.party_name" class="text-red-600 text-sm mt-1">{{ errors.party_name[0] }}</p>
                </div>

                <div class="xl:col-span-4 col-span-12">
                    <label class="form-label">Mobile</label>
                    <input v-model="createForm.party_mobile" type="number" class="form-control" />
                    <p v-if="errors.party_mobile" class="text-red-600 text-sm mt-1">{{ errors.party_mobile[0] }}</p>
                </div>

                <div class="xl:col-span-4 col-span-12">
                    <label class="form-label">Email</label>
                    <input v-model="createForm.party_email" type="email" class="form-control" />
                    <p v-if="errors.party_email" class="text-red-600 text-sm mt-1">{{ errors.party_email[0] }}</p>
                </div>

                <!-- Present Address -->
                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Present Division</label>
                    <Multiselect v-model="selectedPresentDivision" :options="divisions" label="name" track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Present District</label>
                    <Multiselect v-model="selectedPresentDistrict" :options="filteredPresentDistricts" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Present Upazila</label>
                    <Multiselect v-model="selectedPresentUpazila" :options="filteredPresentUpazilas" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Present Union</label>
                    <Multiselect v-model="selectedPresentUnion" :options="filteredPresentUnions" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-12 col-span-12">
                    <label class="form-label">Present Address</label>
                    <textarea v-model="createForm.party_present_address" class="form-control" rows="3"></textarea>
                </div>



                <!-- Permanent Address -->
                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Permanent Division</label>
                    <Multiselect v-model="selectedPermanentDivision" :options="divisions" label="name" track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Permanent District</label>
                    <Multiselect v-model="selectedPermanentDistrict" :options="filteredPermanentDistricts" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Permanent Upazila</label>
                    <Multiselect v-model="selectedPermanentUpazila" :options="filteredPermanentUpazilas" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Permanent Union</label>
                    <Multiselect v-model="selectedPermanentUnion" :options="filteredPermanentUnions" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-12 col-span-12">
                    <label class="form-label">Permanent Address</label>
                    <textarea v-model="createForm.party_permanent_address" class="form-control" rows="3"></textarea>
                </div>

                <!-- Profile Image -->
                <div class="xl:col-span-12 col-span-12">
                    <label class="form-label">Profile Image</label>
                    <FilePond name="profile_img" accepted-file-types="image/*" :allow-multiple="false"
                        @updatefiles="files => createForm.profile_img = files[0]?.file" />
                </div>

                <div v-if="selectedPartyTypeCreate?.party_type_title?.toLowerCase() == 'employe'" class="col-span-12">
                    <!--{{ selectedPartyTypeCreate }}-->
                    <div class="grid grid-cols-12 gap-3">
                        <div class="md:col-span-4 col-span-12">
                            <label class="form-label">Name</label>
                            <input v-model="createForm.user_name" type="text" class="form-control"
                                :class="{ 'border-red-500': errors.user_name }" />
                            <span v-if="errors.user_name" class="text-red-500 text-sm">{{ errors.user_name }}</span>
                        </div>
                        <div class="md:col-span-4 col-span-12">
                            <label class="form-label">Email</label>
                            <input v-model="createForm.user_email" type="email" class="form-control"
                                :class="{ 'border-red-500': errors.user_email }" />
                            <span v-if="errors.user_email" class="text-red-500 text-sm">{{ errors.user_email }}</span>
                        </div>
                        <div class="md:col-span-4 col-span-12">
                            <label class="form-label ">Password</label>
                            <input v-model="createForm.user_password" type="password" class="form-control"
                                :class="{ 'border-red-500': errors.user_password }" />
                            <span v-if="errors.user_password" class="text-red-500 text-sm">{{ errors.user_password
                            }}</span>
                        </div>
                    </div>
                </div>
            </div>
        </MyModal>

        <!-- Edit Modal -->
        <MyModal v-model="showEditModal" title="Edit Party" :submit="updateParty" :submitBtn="true" :closeBtn="true"
            :loading="isSubmit" size="lg">
            <div class="grid grid-cols-12 gap-3">
                <!-- Party Type -->
                <div class="xl:col-span-6 col-span-12">
                    <label class="form-label required">Party Type</label>
                    <Multiselect required v-model="selectedPartyTypeEdit" :options="partyTypes" label="party_type_title"
                        track-by="id" @update:modelValue="onPartyTypeChange" />
                    <p v-if="errors.party_type_id" class="text-red-600 text-sm mt-1">{{ errors.party_type_id[0] }}</p>
                </div>
                <!--<div class="xl:col-span-6 col-span-12">
          <label class="form-label required">Select Account</label>
          <Multiselect required v-model="selectedHead" :options="childHeads" label="name" track-by="id"
            placeholder="Select Head" @update:modelValue="onHEditeadChange" />
        </div>-->


                <!--<div class="xl:col-span-3 col-span-12">
          <label class="form-label required">File No: </label>
          <input required v-model="editForm.file_no" type="text" class="form-control" />
        </div>-->


                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Initial Balance</label>
                    <input type="number" v-model="editForm.initial_balance" class="form-control" />
                </div>

                <!-- Party Info -->
                <div class="xl:col-span-4 col-span-12">
                    <label class="form-label">Party Name</label>
                    <input v-model="editForm.party_name" type="text" class="form-control" />
                    <p v-if="errors.party_name" class="text-red-600 text-sm mt-1">{{ errors.party_name[0] }}</p>
                </div>

                <div class="xl:col-span-4 col-span-12">
                    <label class="form-label">Mobile</label>
                    <input v-model="editForm.party_mobile" type="number" class="form-control" />
                    <p v-if="errors.party_mobile" class="text-red-600 text-sm mt-1">{{ errors.party_mobile[0] }}</p>
                </div>

                <div class="xl:col-span-4 col-span-12">
                    <label class="form-label">Email</label>
                    <input v-model="editForm.party_email" type="email" class="form-control" />
                    <p v-if="errors.party_email" class="text-red-600 text-sm mt-1">{{ errors.party_email[0] }}</p>
                </div>

                <!-- Present Address -->
                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Present Division</label>
                    <Multiselect v-model="selectedPresentDivision" :options="divisions" label="name" track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Present District</label>
                    <Multiselect v-model="selectedPresentDistrict" :options="filteredPresentDistricts" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Present Upazila</label>
                    <Multiselect v-model="selectedPresentUpazila" :options="filteredPresentUpazilas" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Present Union</label>
                    <Multiselect v-model="selectedPresentUnion" :options="filteredPresentUnions" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-12 col-span-12">
                    <label class="form-label">Present Address</label>
                    <textarea v-model="editForm.party_present_address" class="form-control" rows="3"></textarea>
                </div>


                <!-- Permanent Address -->
                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Permanent Division</label>
                    <Multiselect v-model="selectedPermanentDivision" :options="divisions" label="name" track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Permanent District</label>
                    <Multiselect v-model="selectedPermanentDistrict" :options="filteredPermanentDistricts" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Permanent Upazila</label>
                    <Multiselect v-model="selectedPermanentUpazila" :options="filteredPermanentUpazilas" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-3 col-span-12">
                    <label class="form-label">Permanent Union</label>
                    <Multiselect v-model="selectedPermanentUnion" :options="filteredPermanentUnions" label="name"
                        track-by="id" />
                </div>

                <div class="xl:col-span-12 col-span-12">
                    <label class="form-label">Permanent Address</label>
                    <textarea v-model="editForm.party_permanent_address" class="form-control" rows="3"></textarea>
                </div>

                <!-- Profile Image -->
                <div class="xl:col-span-4 col-span-12">
                    <label class="form-label">Profile Image</label>
                    <FilePond name="profile_img" accepted-file-types="image/*" :allow-multiple="false"
                        @updatefiles="files => editForm.profile_img = files[0]?.file" />
                    <img v-if="editForm.profile_img && editForm.profile_img.img_url"
                        :src="editForm.profile_img.img_url.img_base_url + '/' + editForm.profile_img.img_url.img_folder_url + '/' + editForm.profile_img.img_name"
                        class="w-20 h-20 mt-2" />
                </div>
            </div>
        </MyModal>
    </CustomLayout>
</template>

<script setup>
import { Head, usePage } from '@inertiajs/vue3';
import { ref, reactive, watch, computed } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css';
import vueFilePond from 'vue-filepond';
import 'filepond/dist/filepond.min.css';
import 'filepond-plugin-image-preview/dist/filepond-plugin-image-preview.css';
import FilePondPluginImagePreview from 'filepond-plugin-image-preview';
import FilePondPluginFileValidateType from 'filepond-plugin-file-validate-type';
import Swal from 'sweetalert2'
import { nextTick } from 'vue';
import Pagination from "@/Components/Pagination.vue";

const page = usePage()
const appSettings = page.props.appSettings

const currencySymbol = appSettings.currency_symbol
const decimalPoint = appSettings.point_length
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'


const FilePond = vueFilePond(FilePondPluginImagePreview, FilePondPluginFileValidateType);


const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
    branches: Array,
    party: Object,
    partyTypes: Array,
    divisions: Array,
    districts: Array,
    upazilas: Array,
    unions: Array,
    filters: Object,
    designations: Array,
    grandTotal: Number
});

// UI state
const showCreateModal = ref(false);
const showEditModal = ref(false);
const showFilter = ref(false);
const errors = reactive({});
const isSubmit = ref(false);


// Filter state
const filterForm = reactive({
    search: props.filters.search || '',
    party_type_id: props.filters.party_type_id || '',
    status: props.filters.status || '',
});

// Form for create
const createForm = reactive({
    user_id: '',
    party_type_id: '',
    party_img_id: '',
    head_id: '',
    party_name: '',
    file_no: '',
    party_mobile: '',
    party_email: '',
    present_division: '',
    party_present_district: '',
    party_present_ps: '',
    present_union: '',
    party_present_address: '',
    date: page.props.appSettings.company_opening_date,

    permanent_division: '',
    party_permanent_district: '',
    party_permanent_ps: '',
    permanent_union: '',
    party_permanent_address: '',


    user_name: '',
    user_email: '',
    designation_id: '',
    user_password: '',
    party_type: '',
    status: true,
    profile_img: null,
});

// Form for edit
const editForm = reactive({
    id: null,
    user_id: '',
    party_type_id: '',
    file_no: '',
    party_img_id: '',
    party_name: '',
    head_id: '',
    party_mobile: '',
    party_email: '',
    date: page.props.appSettings.company_opening_date,

    present_division: '',
    party_present_district: '',
    party_present_ps: '',
    present_union: '',
    party_present_address: '',

    permanent_division: '',
    party_permanent_district: '',
    party_permanent_ps: '',
    permanent_union: '',
    party_permanent_address: '',


    designation_id: '',
    status: true,
    profile_img: null,
});

// Multiselect refs
const selectedPartyTypeCreate = ref(null);
const childHeads = ref([])      // fetched children of selected party type head
const selectedHead = ref(null)  // selected child head


const selectedPartyTypeEdit = ref(null);
const selectedDesignationEdit = ref(null);
const selectedPresentDivision = ref(null);
const selectedPresentDistrict = ref(null);
const selectedPresentUpazila = ref(null);
const selectedPresentUnion = ref(null);

const selectedPermanentDivision = ref(null);
const selectedPermanentDistrict = ref(null);
const selectedPermanentUpazila = ref(null);
const selectedPermanentUnion = ref(null);
const selectedDesignation = ref(null);

// Computed properties for dependent dropdowns
const filteredPresentDistricts = computed(() => {
    const divisionId = selectedPresentDivision.value?.id;
    return divisionId ? props.districts.filter(d => d.division_id === divisionId) : [];
});

const filteredPresentUpazilas = computed(() => {
    const districtId = selectedPresentDistrict.value?.id;
    return districtId ? props.upazilas.filter(u => u.district_id === districtId) : [];
});

const filteredPresentUnions = computed(() => {
    const upazilaId = selectedPresentUpazila.value?.id;
    return upazilaId ? props.unions.filter(u => u.upazila_id === upazilaId) : [];
});

const filteredPermanentDistricts = computed(() => {
    const divisionId = selectedPermanentDivision.value?.id;
    return divisionId ? props.districts.filter(d => d.division_id === divisionId) : [];
});

const filteredPermanentUpazilas = computed(() => {
    const districtId = selectedPermanentDistrict.value?.id;
    return districtId ? props.upazilas.filter(u => u.district_id === districtId) : [];
});

const filteredPermanentUnions = computed(() => {
    const upazilaId = selectedPermanentUpazila.value?.id;
    return upazilaId ? props.unions.filter(u => u.upazila_id === upazilaId) : [];
});

// Watchers for form fields
watch(selectedPartyTypeCreate, (val) => {
    createForm.party_type_id = val?.id || '';
    createForm.party_type = val?.party_type_title || '';
});

watch(selectedDesignation, (val) => {
    createForm.designation_id = val?.id || '';
});


watch(selectedPresentDivision, (val) => {
    createForm.present_division = val?.id || '';
    selectedPresentDistrict.value = null;
    createForm.party_present_district = '';
    selectedPresentUpazila.value = null;
    createForm.party_present_ps = '';
    selectedPresentUnion.value = null;
    createForm.present_union = '';
});

watch(selectedPresentDistrict, (val) => {
    createForm.party_present_district = val?.id || '';
    selectedPresentUpazila.value = null;
    createForm.party_present_ps = '';
    selectedPresentUnion.value = null;
    createForm.present_union = '';
});

watch(selectedPresentUpazila, (val) => {
    createForm.party_present_ps = val?.id || '';
    selectedPresentUnion.value = null;
    createForm.present_union = '';
});

watch(selectedPresentUnion, (val) => {
    createForm.present_union = val?.id || '';
});

watch(selectedPermanentDivision, (val) => {
    createForm.permanent_division = val?.id || '';
    selectedPermanentDistrict.value = null;
    createForm.party_permanent_district = '';
    selectedPermanentUpazila.value = null;
    createForm.party_permanent_ps = '';
    selectedPermanentUnion.value = null;
    createForm.permanent_union = '';
});

watch(selectedPermanentDistrict, (val) => {
    createForm.party_permanent_district = val?.id || '';
    selectedPermanentUpazila.value = null;
    createForm.party_permanent_ps = '';
    selectedPermanentUnion.value = null;
    createForm.permanent_union = '';
});

watch(selectedPermanentUpazila, (val) => {
    createForm.party_permanent_ps = val?.id || '';
    selectedPermanentUnion.value = null;
    createForm.permanent_union = '';
});

watch(selectedPermanentUnion, (val) => {
    createForm.permanent_union = val?.id || '';
});

watch(selectedPartyTypeEdit, (val) => {
    editForm.party_type_id = val?.id || '';
});
watch(selectedDesignationEdit, (val) => {
    editForm.designation_id = val?.id || '';
});


watch(selectedPresentDivision, (val) => {
    editForm.present_division = val?.id || '';
    if (!filteredPresentDistricts.value.some(d => d.id === editForm.party_present_district)) {
        selectedPresentDistrict.value = null;
        editForm.party_present_district = '';
    }
    if (!filteredPresentUpazilas.value.some(u => u.id === editForm.party_present_ps)) {
        selectedPresentUpazila.value = null;
        editForm.party_present_ps = '';
    }
    if (!filteredPresentUnions.value.some(u => u.id === editForm.present_union)) {
        selectedPresentUnion.value = null;
        editForm.present_union = '';
    }
});

watch(selectedPresentDistrict, (val) => {
    editForm.party_present_district = val?.id || '';
    if (!filteredPresentUpazilas.value.some(u => u.id === editForm.party_present_ps)) {
        selectedPresentUpazila.value = null;
        editForm.party_present_ps = '';
    }
    if (!filteredPresentUnions.value.some(u => u.id === editForm.present_union)) {
        selectedPresentUnion.value = null;
        editForm.present_union = '';
    }
});

watch(selectedPresentUpazila, (val) => {
    editForm.party_present_ps = val?.id || '';
    if (!filteredPresentUnions.value.some(u => u.id === editForm.present_union)) {
        selectedPresentUnion.value = null;
        editForm.present_union = '';
    }
});

watch(selectedPresentUnion, (val) => {
    editForm.present_union = val?.id || '';
});

watch(selectedPermanentDivision, (val) => {
    editForm.permanent_division = val?.id || '';
    if (!filteredPermanentDistricts.value.some(d => d.id === editForm.party_permanent_district)) {
        selectedPermanentDistrict.value = null;
        editForm.party_permanent_district = '';
    }
    if (!filteredPermanentUpazilas.value.some(u => u.id === editForm.party_permanent_ps)) {
        selectedPermanentUpazila.value = null;
        editForm.party_permanent_ps = '';
    }
    if (!filteredPermanentUnions.value.some(u => u.id === editForm.permanent_union)) {
        selectedPermanentUnion.value = null;
        editForm.permanent_union = '';
    }
});

watch(selectedPermanentDistrict, (val) => {
    editForm.party_permanent_district = val?.id || '';
    if (!filteredPermanentUpazilas.value.some(u => u.id === editForm.party_permanent_ps)) {
        selectedPermanentUpazila.value = null;
        editForm.party_permanent_ps = '';
    }
    if (!filteredPermanentUnions.value.some(u => u.id === editForm.permanent_union)) {
        selectedPermanentUnion.value = null;
        editForm.permanent_union = '';
    }
});

watch(selectedPermanentUpazila, (val) => {
    editForm.party_permanent_ps = val?.id || '';
    if (!filteredPermanentUnions.value.some(u => u.id === editForm.permanent_union)) {
        selectedPermanentUnion.value = null;
        editForm.permanent_union = '';
    }
});

watch(selectedPermanentUnion, (val) => {
    editForm.permanent_union = val?.id || '';
});




// -----------START Create Modal logic---------------
function openCreateModal() {
    clearCreateForm();
    clearErrors();
    showCreateModal.value = true;
}

function closeCreateModal() {
    showCreateModal.value = false;
}

function clearCreateForm() {
    selectedPartyTypeCreate.value = null;
    selectedPresentDivision.value = null;
    selectedPresentDistrict.value = null;
    selectedPresentUpazila.value = null;
    selectedPresentUnion.value = null;
    selectedPermanentDivision.value = null;
    selectedPermanentDistrict.value = null;
    selectedPermanentUpazila.value = null;
    selectedPermanentUnion.value = null;
    selectedHead.value = null;

    Object.assign(createForm, {
        user_id: '',
        party_type_id: '',
        party_img_id: '',
        head_id: '',
        initial_balance: '',
        party_name: '',
        party_mobile: '',
        party_email: '',
        present_division: '',
        party_present_district: '',
        party_present_ps: '',
        present_union: '',
        date: page.props.appSettings.company_opening_date,

        permanent_division: '',
        party_permanent_district: '',
        party_permanent_ps: '',
        permanent_union: '',
        party_permanent_address: '',
        status: true,
        profile_img: null,
    });
}


async function openEditModal(party) {
    clearErrors();



    //const partyTypeHeadId = props.partyTypes?.find((i) => i.id == party.party_type_id)?.head_id
    //console.log(partyTypeHeadId)

    editForm.id = party.id;
    editForm.user_id = party.user_id || '';
    editForm.party_type_id = party.party_type_id || '';
    editForm.head_id = party.head_id || '';
    editForm.file_no = party.file_no || '';
    editForm.designation_id = party.designation_id || '';
    editForm.party_img_id = party.party_img_id || '';
    editForm.party_name = party.party_name || '';
    editForm.party_mobile = party.party_mobile || '';
    editForm.party_email = party.party_email || '';
    editForm.initial_balance = party.initial_balance || '';

    editForm.party_present_address = party.party_present_address || '';
    editForm.party_permanent_address = party.party_permanent_address || '';
    editForm.status = party.status;
    editForm.profile_img = party.image ? party.image : null;

    selectedPartyTypeEdit.value = props.partyTypes.find(t => t.id === party.party_type_id) || null;





    // Present address dependent dropdowns
    selectedPresentDivision.value = props.divisions.find(d => d.id === party.present_division) || null;

    // Filter present districts based on division
    filteredPresentDistricts.value = props.districts.filter(d => d.division_id === selectedPresentDivision.value?.id);
    await nextTick();
    selectedPresentDistrict.value = filteredPresentDistricts.value.find(d => d.id === party.party_present_district) || null;

    // Filter present upazilas based on district
    filteredPresentUpazilas.value = props.upazilas.filter(u => u.district_id === selectedPresentDistrict.value?.id);
    await nextTick();
    selectedPresentUpazila.value = filteredPresentUpazilas.value.find(u => u.id === party.party_present_ps) || null;

    // Filter present unions based on upazila
    filteredPresentUnions.value = props.unions.filter(u => u.upazila_id === selectedPresentUpazila.value?.id);
    await nextTick();
    selectedPresentUnion.value = filteredPresentUnions.value.find(u => u.id === party.present_union) || null;

    // Permanent address dependent dropdowns
    selectedPermanentDivision.value = props.divisions.find(d => d.id === party.permanent_division) || null;

    // Filter permanent districts based on division
    filteredPermanentDistricts.value = props.districts.filter(d => d.division_id === selectedPermanentDivision.value?.id);
    await nextTick();
    selectedPermanentDistrict.value = filteredPermanentDistricts.value.find(d => d.id === party.party_permanent_district) || null;

    // Filter permanent upazilas based on district
    filteredPermanentUpazilas.value = props.upazilas.filter(u => u.district_id === selectedPermanentDistrict.value?.id);
    await nextTick();
    selectedPermanentUpazila.value = filteredPermanentUpazilas.value.find(u => u.id === party.party_permanent_ps) || null;

    // Filter permanent unions based on upazila
    filteredPermanentUnions.value = props.unions.filter(u => u.upazila_id === selectedPermanentUpazila.value?.id);
    await nextTick();
    selectedPermanentUnion.value = filteredPermanentUnions.value.find(u => u.id === party.permanent_union) || null;

    showEditModal.value = true;
    childHeads.value = []
    if (!party) {
        childHeads.value = []
        //selectedHead.value = null
        //return
    } else {
        try {
            const res = await axios.get(`/head-options`, {
                params: { parent_id: selectedPartyTypeEdit.value.head_id }
            })
            childHeads.value = res.data || []
            //selectedHead.value = null
        } catch (err) {
            console.error('Failed to fetch child heads', err)
            childHeads.value = []
            selectedHead.value = null
        }
    }
}


function closeEditModal() {
    showEditModal.value = false;
}

// Error handling
function clearErrors() {
    for (const key in errors) delete errors[key];
}

//// Create
function storeParty() {

    isSubmit.value = true;
    clearErrors();

    const formData = new FormData();
    for (const key in createForm) {
        if (key !== 'profile_img') {
            formData.append(key, createForm[key] ?? '');
        }
    }
    if (createForm.profile_img) {
        formData.append('profile_img', createForm.profile_img);
    }

    router.post('/parties', formData, {
        onSuccess: () => {
            closeCreateModal();
        },
        onError: (errs) => {
            Object.assign(errors, errs);
            if (errs.initial_balance) {
                Swal.fire({
                    icon: 'error',
                    title: 'Configuration Error',
                    text: errs.initial_balance,
                    confirmButtonColor: '#d33',
                });
            } else {
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: 'Something went wrong while saving the party.',
                    confirmButtonColor: '#d33',
                });
            }
        },
        onFinish: () => {
            isSubmit.value = false;
        }
    });
}

//// Update
function updateParty() {


    isSubmit.value = true;
    clearErrors();

    const formData = new FormData();
    for (const key in editForm) {
        if (key !== 'profile_img') {
            formData.append(key, editForm[key] ?? '');
        }
    }
    if (editForm.profile_img && editForm.profile_img instanceof File) {
        formData.append('profile_img', editForm.profile_img);
    }
    formData.append('_method', 'PUT');

    router.post(`/parties/${editForm.id}`, formData, {
        onSuccess: () => {
            closeEditModal();
        },
        onError: (errs) => {
            Object.assign(errors, errs);
            if (errs.initial_balance) {
                Swal.fire({
                    icon: 'error',
                    title: 'Configuration Error',
                    text: errs.initial_balance,
                    confirmButtonColor: '#d33',
                });
            } else {
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: 'Something went wrong while saving the party.',
                    confirmButtonColor: '#d33',
                });
            }
        },
        onFinish: () => {
            isSubmit.value = false;
        }
    });
}

//// Delete
const deleteParty = (id) => {
    const role = page.props.auth.user.role;

    Swal.fire({
        title: "Are you sure?",
        text: "You are about to delete this party.",
        icon: "warning",
        showCancelButton: true,
        confirmButtonColor: "#d33",
        cancelButtonColor: "#3085d6",
        confirmButtonText: "Yes, delete it!",
        cancelButtonText: "No, cancel",
    }).then((result) => {
        if (!result.isConfirmed) {
            Swal.fire({
                icon: "info",
                title: "Cancelled",
                text: "Party deletion was cancelled.",
                timer: 1500,
                showConfirmButton: false,
            });
            return;
        }

        // First delete attempt
        router.delete(route("parties.destroy", id), {
            preserveScroll: true,
            onSuccess: () => {
                Swal.fire({
                    icon: "success",
                    title: "Deleted!",
                    text: "Party deleted successfully",
                    timer: 1500,
                    showConfirmButton: false,
                });
            },
            onError: (errors) => {
                if (errors.deleteError) {
                    if (role.toLowerCase() !== "admin") {
                        // Non-admin: permission denied
                        Swal.fire({
                            icon: "error",
                            title: "Permission Denied",
                            text: "You can't delete this party because it has transactions.",
                        });
                    } else {
                        // Admin: ask again before force delete
                        Swal.fire({
                            icon: "warning",
                            title: "This party has transactions!",
                            text: "Do you still want to force delete this party?",
                            showCancelButton: true,
                            confirmButtonText: "Yes, delete it!",
                            cancelButtonText: "No, cancel",
                        }).then((forceResult) => {
                            if (forceResult.isConfirmed) {
                                router.delete(route("parties.destroy", id) + "?force=1", {
                                    preserveScroll: true,
                                    onSuccess: () => {
                                        Swal.fire({
                                            icon: "success",
                                            title: "Deleted!",
                                            text: "Party deleted successfully",
                                            timer: 1500,
                                            showConfirmButton: false,
                                        });
                                    },
                                    onError: () => {
                                        Swal.fire({
                                            icon: "error",
                                            title: "Error",
                                            text: "Something went wrong while deleting the party.",
                                        });
                                    },
                                });
                            }
                        });
                    }
                }
            },
        });
    });
};
const selectedFilterPartyType = ref(null);

const filter = reactive({
    per_page: props.party.per_page || 50,
    search: props.filters.search || '',
    mobile: props.filters.mobile || '',
    party_type_id: props.filters.party_type_id || '',
})

watch(selectedFilterPartyType, (val) => {
    filter.party_type_id = val?.id || '';
});
//// Filter
function applyFilter() {
    router.get('/parties', filter, {
        preserveState: true,
        preserveScroll: true,
    });
}
function resetFilter() {
    filter.search = '';
    filter.mobile = '';
    filter.party_type_id = ''; // default from server (if desired) or ''
    filter.per_page = props.party.per_page || 50;
    selectedFilterPartyType.value = null; // also reset UI select
    router.get('/parties', filter, {
        preserveState: true,
        preserveScroll: true,
    });
}
//// Print
function printPage() {
    window.print();
}

////
const goToPage = (url) => {
    if (!url) return
    router.get(url, filter, {
        preserveState: true,
        preserveScroll: true,
    })
}

////
const changePerPage = (newPerPage) => {
    filter.per_page = newPerPage
    goToPage(route('parties.index'))
}

////
const onPartyTypeChange = async (party) => {
    childHeads.value = []
    if (!party || !party.head_id) {
        childHeads.value = []
        selectedHead.value = null
        return
    }

    try {
        const res = await axios.get(`/head-options`, {
            params: { parent_id: party.head_id }
        })
        childHeads.value = res.data || []
        selectedHead.value = null
    } catch (err) {
        console.error('Failed to fetch child heads', err)
        childHeads.value = []
        selectedHead.value = null
    }
}

const onHeadChange = (val) => {
    createForm.head_id = val?.id
}
const onHEditeadChange = (val) => {
    editForm.head_id = val?.id
}

</script>
