<template>
    <CustomLayout>
        <div class="justify-between block page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('transportationAllowance') }}
                </h3>
            </div>
        </div>

        <div class="box">
            <div class="items-center justify-between box-header no-print">
                <div class="text-lg font-semibold box-title">Setup List</div>
                <div class="flex gap-2 prism-toggle">
                    <button @click.prevent="openCreateModal" type="button"
                        class="px-3 py-2 text-sm font-medium ti-btn ti-btn-primary-full">
                        <i class="ti ti-plus text-[0.8rem]"></i>
                    </button>
                    <button @click.prevent="showFilter = !showFilter" type="button"
                        class="px-3 py-2 text-sm font-medium ti-btn ti-btn-info-full">
                        <i class="ti ti-filter text-[0.8rem]"></i>
                    </button>
                    <button @click.prevent="printPage" type="button"
                        class="px-3 py-2 text-sm font-medium ti-btn ti-btn-teal-full">
                        <i class="ti ti-printer text-[0.8rem]"></i>
                    </button>
                </div>
            </div>

            <div class="box-body">
                <!-- Filter -->
                <transition name="slide-fade">
                    <div v-if="showFilter" class="w-full p-4 mb-4 rounded-md bg-secondary/10 no-print">
                        <div class="grid grid-cols-1 gap-4 sm:grid-cols-2 md:grid-cols-3">
                            <div>
                                <label class="form-label">Vehicle Type</label>
                                <select v-model="filterForm.vehicle_type" class="form-control">
                                    <option value="">All</option>
                                    <option value="Motorcycle">Motorcycle</option>
                                    <option value="Car">Car</option>
                                </select>
                            </div>

                            <div>
                                <label class="form-label">Start Date</label>
                                <input type="date" v-model="filterForm.start_date" class="form-control" />
                            </div>
                            <div>
                                <label class="form-label">End Date</label>
                                <input type="date" v-model="filterForm.end_date" class="form-control" />
                            </div>
                        </div>
                        <div class="flex justify-end gap-2 mt-4">

                            <button class="px-5 py-2 text-sm ti-btn ti-btn-warning" @click="resetFilter">
                                <i class="ti ti-refresh me-1"></i> Reset
                            </button>
                            <button class="px-5 py-2 text-sm ti-btn ti-btn-primary-full" @click="submitFilter">
                                <i class="ti ti-search me-1"></i> Search
                            </button>
                        </div>
                    </div>
                </transition>

                <PrintLayout>
                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr>
                                    <th>Name</th>
                                    <th>Vehicle Type</th>
                                    <th>Rate</th>
                                    <th>Milage</th>
                                    <th>Total</th>
                                    <th>Start Date</th>
                                    <th>End Date</th>
                                    <th>Note</th>
                                    <th class="flex justify-end no-print">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="setup in setups" :key="setup.id">
                                    <td>{{ setup?.party?.party_name ?? '-' }}</td>
                                    <td>{{ setup.vehicle_type }}</td>
                                    <td>{{ setup.rate }}</td>
                                    <td>{{ setup.milage }}</td>
                                    <td>{{ setup.Rate * setup.milage }}</td>
                                    <td>{{ setup.start_date }}</td>
                                    <td>{{ setup.end_date }}</td>
                                    <td class="felx wrap">{{ setup.note }}</td>
                                    <td class="flex justify-end gap-2 no-print">
                                        <button class="ti-btn ti-btn-sm ti-btn-warning" @click="openEditModal(setup)">
                                            <i class="ri-edit-line"></i>
                                        </button>
                                        <Alert @confirm="deleteData(setup.id)" title="Delete" text="Are you sure?"
                                            confirm-button-text="Delete">
                                            <button class="ti-btn ti-btn-sm ti-btn-danger">
                                                <i class="ri-delete-bin-line"></i>
                                            </button>
                                        </Alert>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </PrintLayout>
            </div>
        </div>

        <!-- Create / Edit Modal -->
        <MyModal v-model="showCreateModal" :title="modalTitle" :submit="submitForm" :submitBtn="true" :closeBtn="true"
            :loading="isSubmit">
            <div class="grid grid-cols-1 gap-4">
                <div>
                    <label class="form-label required">Party</label>
                    <!--<Multiselect v-model="selectedParty" :options="parties" label="party_name" track-by="id"
            placeholder="Select Party" />-->
                    <Multiselect required v-model="selectedParty" :options="parties" label="party_name" track-by="id"
                        placeholder="Select Party" />
                </div>
                <div>
                    <label class="form-label required">Vehicle Type</label>
                    <select required v-model="form.vehicle_type" class="form-control">
                        <option disabled value=""></option>
                        <option value="Motorcycle">Motorcycle</option>
                        <option value="Car">Car</option>
                    </select>
                    <!--<input type="text" v-model="form.vehicle_type" class="form-control" />-->
                </div>
                <div>
                    <label class="form-label required">Rate</label>
                    <input type="number" required v-model="form.rate" class="form-control" />
                </div>
                <div>
                    <label class="form-label required">Milage</label>
                    <input type="number" required v-model="form.milage" class="form-control" />
                </div>
                <div>
                    <label class="form-label required">Start Date</label>
                    <input type="date" required v-model="form.start_date" class="form-control" />
                </div>
                <div>
                    <label class="form-label required">End Date</label>
                    <input type="date" required v-model="form.end_date" class="form-control" />
                </div>
                <div>
                    <label class="form-label required">Billing Date</label>
                    <input type="date" required v-model="form.billing_date" class="form-control" />
                </div>
                <div>
                    <label class="form-label">Note</label>
                    <textarea v-model="form.note" class="form-control"></textarea>
                </div>
            </div>
        </MyModal>
    </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { router, usePage } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import Alert from '@/Components/Alert.vue'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import PrintLayout from '../Print/PrintLayout.vue'

const page = usePage()
//const setups = ref(page.props.setups || [])
//const parties = ref(page.props.parties || [])

const showFilter = ref(false)
const showCreateModal = ref(false)
const isSubmit = ref(false)
const modalTitle = ref('Add Transportation Cost')
const selectedParty = ref()

const props = defineProps({
    setups: Array,
    parties: Array,
});

const filterForm = reactive({
    party_id: null,
    vehicle_type: '',
    start_date: '',
    end_date: '',
})

const form = reactive({
    id: null,
    party_id: null,
    vehicle_type: '',
    rate: '',
    milage: '',
    start_date: '',
    end_date: '',
    billing_date: '',
    note: '',
})

const openCreateModal = () => {
    modalTitle.value = 'Add Transportation Cost'
    form.id = null
    Object.assign(form, { party_id: null, vehicle_type: '', rate: '', milage: '', start_date: '', end_date: '', billing_date: '', note: '' })
    showCreateModal.value = true
}

watch(selectedParty, (val) => {
    form.party_id = val?.id || null;
});

const openEditModal = (setup) => {
    modalTitle.value = 'Edit Transportation Cost'
    Object.assign(form, setup)
    // make sure multiselect shows current value
    selectedParty.value = props.parties.find(p => p.id == setup.party_id) || null
    showCreateModal.value = true
}

const submitForm = () => {
    isSubmit.value = true
    if (form.id) {
        router.put(route('transportation-cost-setup.update', form.id), form, {
            onFinish: () => { isSubmit.value = false; showCreateModal.value = false; },
        })
    } else {
        router.post(route('transportation-cost-setup.store'), form, {
            onFinish: () => { isSubmit.value = false; showCreateModal.value = false; },
        })
    }
}

const deleteData = (id) => {
    router.delete(route('transportation-cost-setup.destroy', id))
}

const submitFilter = () => {
    router.get(route('transportation-cost-setup.index'), filterForm, { preserveState: true, preserveScroll: true })
}

const resetFilter = () => {
    filterForm.party_id = null
    filterForm.vehicle_type = ''
    submitFilter()
}



watch(selectedParty, (val) => {
    //alert(val?.id)
    form.party_id = val?.id || null;
});


const printPage = () => window.print()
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
