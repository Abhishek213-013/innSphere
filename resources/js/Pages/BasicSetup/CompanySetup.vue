<script setup>
import { ref, computed, watch, reactive } from 'vue'
import { useForm, usePage, Link, router } from '@inertiajs/vue3'
import vueFilePond from 'vue-filepond'
import 'filepond/dist/filepond.min.css'
import 'filepond-plugin-image-preview/dist/filepond-plugin-image-preview.css'
import FilePondPluginImagePreview from 'filepond-plugin-image-preview'
import FilePondPluginFileValidateType from 'filepond-plugin-file-validate-type'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue'
import MyAccordion from '@/Components/MyAccordion.vue'
import axios from 'axios'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import { format } from "date-fns";
import { Head } from '@inertiajs/vue3';

function formatDate(date) {
  if (!date) return "N/A";
  return format(new Date(date), "dd MMM yyyy, hh:mm a");
}

const FilePond = vueFilePond(FilePondPluginImagePreview, FilePondPluginFileValidateType)
const selected = ref([])
const options = [
  { id: 1, name: 'One' },
  { id: 2, name: 'Two' },
  { id: 3, name: 'Three' }
]

const props = defineProps({
  company: Object,
  branches: Array,
  divisions: Array,
  districts: Array,
  upazilas: Array,
  unions: Array,
  recentParties: Array,
  partyTypes: Array,
  khamari: Array,
  shades: Array,
  basicSetup: Object,
  languages: Array,
  timezones: Array,
  dateFormats: Array,
  currencies: Array,
  themeColors: Array,
  printSetups: Array,
  invoiceSetups: Array,
  users: Array,
  bankAccount: Array,

})

const { divisions, districts, upazilas, unions, recentParties, partyTypes, khamari, shades } = usePage().props

const logoModalOpen = ref(false);
const isSubmit = ref(false);
const editing = ref(false)
const addBranchModal = ref(false)
const editBranchModal = ref(false)
const addPartyModal = ref(false)
const editPartyModal = ref(false)
const addShadeModal = ref(false)
const editShadeModal = ref(false)
const selectedPartyType = ref(false)
const allParty = ref([])
const selectedManager = ref();
const selectedKhamari = ref();
const selectedBranchManager = ref();


const openShadeModal = async () => {
  try {
    const res = await axios.get('/all-parties')
    if (res.data) {
      allParty.value = res.data.parties
    }
  } catch (error) {
    console.log(error)
  }
  addShadeModal.value = true
}

const form = useForm({
  company_name: props.company?.company_name || '',
  moto: props.company?.moto || '',
  address: props.company?.address || '',
  mobile: props.company?.mobile || '',
  email: props.company?.email || '',
  owner_name: props.company?.owner_name || '',
  opening_date: props.company?.opening_date || '',
  domain: props.company?.domain || '',
  company_reg_no: props.company?.company_reg_no || '',
  company_reg_date: props.company?.company_reg_date || '',
  company_last_reg_date: props.company?.company_last_reg_date || '',
  company_next_renewal_date: props.company?.company_next_renewal_date || '',
  logo: null,
})

const branchForm = useForm({
  company_id: props.company?.id,
  branch_name: '',
  branch_address: '',
  company_mobile: '',
  company_email: '',
  branch_manager: '',
  branch_manager_id: '',
  branch_reg_no: '',
  branch_start_date: '',
  branch_last_reg_date: '',
  branch_next_reg_renewal_date: '',
})

const basicForm = useForm({
  language: props.basicSetup[0]?.language || null,
  timezone: props.basicSetup[0]?.timezone || null,
  dateformat: props.basicSetup[0]?.dateformat || null,
  currency: props.basicSetup[0]?.currency || null,
  language_id: props.basicSetup[0]?.language_id || null,
  timezone_id: props.basicSetup[0]?.timezone_id || null,
  dateformat_id: props.basicSetup[0]?.dateformat_id || null,
  currency_id: props.basicSetup[0]?.currency_id || null,
  decimal_point_length: props.basicSetup[0]?.decimal_point_length || null,
  working_day: props.basicSetup[0]?.working_day || null,
  number_of_week: props.basicSetup[0]?.number_of_week || null,
  number_of_day_of_year: props.basicSetup[0]?.number_of_day_of_year || null,
  number_of_month: props.basicSetup[0]?.number_of_month || null,
});

const editMode = reactive({}); // track which field is in edit mode

const fields = [
  { key: 'language', label: 'Language', type: 'select', options: props.languages },
  { key: 'timezone', label: 'Timezone', type: 'select', options: props.timezones },
  { key: 'dateformat', label: 'Date Format', type: 'select', options: props.dateFormats },
  { key: 'currency', label: 'Currency', type: 'select', options: props.currencies },
  { key: 'decimal_point_length', label: 'Decimal Point Length', type: 'number', options: [0, 1, 2, 3, 4] },
  { key: 'working_day', label: 'Working Day', type: 'number', options: [5, 6, 7] },
  { key: 'number_of_week', label: 'Number Of Week', type: 'number', options: [...Array(54).keys()].map(i => i + 1) },
  { key: 'number_of_day_of_year', label: 'Number Of Day Of Year', type: 'number', options: [360, 365, 366] },
  { key: 'number_of_month', label: 'Number Of Month', type: 'number', options: [12] },
];

const cancelEdit = (key) => {
  // reset to view mode
  editMode[key] = false;
};


const editModeMfs = ref({
  bkash: false,
  nagad: false,
  rocket: false,
  tap: false,
})

const saveMfsAcc = async (type) => {
  try {
    const payload = {
      bkash_acc: selectedBkash.value?.id ?? null,
      nagad_acc: selectedNagad.value?.id ?? null,
      rocket_acc: selectedRocket.value?.id ?? null,
      tap_acc: selectedTap.value?.id ?? null,
    }

    await axios.post('/set-mfs-acc', payload)
    editModeMfs.value[type] = false
  } catch (e) {
    console.error(e)
  }
}

const cancelEditMfs = (type) => {
  editModeMfs.value[type] = false
}

// helper to show text
const getFieldText = (key) => {
  const val = basicForm[key];
  if (!val) return '-';
  return typeof val === 'object' ? val.name : val;
};

// update value for select
const updateField = (key, val) => {
  basicForm[key] = val;
  if (val?.id) basicForm[`${key}_id`] = val.id;
};

// save field individually
const saveField = (key) => {
  basicForm.post(route('basic-setup.store-or-update'), {
    only: [key, `${key}_id`],
    preserveScroll: true,
    onSuccess: () => {
      editMode[key] = false;
    }
  });
};

const toggleEdit = () => {
  editing.value = !editing.value
}

const submit = () => {
  isSubmit.value = true
  form.post(route('company.setup.save'), {
    forceFormData: true,
    preserveScroll: true,
    onSuccess: () => {
      logoModalOpen.value = false
      editing.value = false
    },
    onFinish: () => {
      isSubmit.value = false
    }
  })
}
const selectedBkash = ref(props.company?.bkash);
const selectedNagad = ref(props.company?.nagad);
const selectedRocket = ref(props.company?.rocket);
const selectedTap = ref(props.company?.tap);

const submitMfsAcc = async () => {
  //alert(selectedBkash.value.id)
  const res = await axios.post('/set-mfs-acc', {
    bkash_acc: selectedBkash.value?.id ?? null,
    nagad_acc: selectedNagad.value?.id ?? null,
    rocket_acc: selectedRocket.value?.id ?? null,
    tap_acc: selectedTap.value?.id ?? null,

  })


}

const branchSubmit = () => {
  isSubmit.value = true
  branchForm.post(route('company-branches.store'), {
    preserveScroll: true,
    onFinish: () => {
      isSubmit.value = false
      addBranchModal.value = false
      branchForm.reset()
    }
  })
}

const partyForm = useForm({
  user_id: 1,
  party_type_id: '',
  party_name: '',
  party_mobile: '',
  party_email: '',
  party_present_address: '',
  party_present_ps: '',
  party_present_district: '',
  party_parmanent_address: '',
  party_parmanent_ps: '',
  party_parmanent_district: '',
  profile_img: null,

  present_division_id: '',
  present_district_id: '',
  present_upazila_id: '',
  present_union_id: '',

  permanent_division_id: '',
  permanent_district_id: '',
  permanent_upazila_id: '',
  permanent_union_id: '',
})


watch(
  [
    () => partyForm.present_division_id,
    () => partyForm.present_district_id,
    () => partyForm.present_upazila_id,
    () => partyForm.present_union_id,
  ],
  () => {
    const div = divisions.find(d => d.id === partyForm.present_division_id)?.name || ''
    const dis = districts.find(d => d.id === partyForm.present_district_id)?.name || ''
    const upa = upazilas.find(u => u.id === partyForm.present_upazila_id)?.name || ''
    const uni = unions.find(u => u.id === partyForm.present_union_id)?.name || ''

    partyForm.party_present_address = [div, dis, upa, uni].filter(Boolean).join(', ')
    partyForm.party_present_district = dis
    partyForm.party_present_ps = upa
  }
)

watch(
  [
    () => partyForm.permanent_division_id,
    () => partyForm.permanent_district_id,
    () => partyForm.permanent_upazila_id,
    () => partyForm.permanent_union_id,
  ],
  () => {
    const div = divisions.find(d => d.id === partyForm.permanent_division_id)?.name || ''
    const dis = districts.find(d => d.id === partyForm.permanent_district_id)?.name || ''
    const upa = upazilas.find(u => u.id === partyForm.permanent_upazila_id)?.name || ''
    const uni = unions.find(u => u.id === partyForm.permanent_union_id)?.name || ''

    partyForm.party_parmanent_address = [div, dis, upa, uni].filter(Boolean).join(', ')
    partyForm.party_parmanent_district = dis
    partyForm.party_parmanent_ps = upa
  }
)

const partySubmit = () => {
  isSubmit.value = true
  partyForm.post(route('parties.store'), {
    preserveScroll: true,
    onFinish: () => {
      isSubmit.value = false
      addPartyModal.value = false
      partyForm.reset()
    }
  })
}

const openPartyModalWithType = (typeTitle) => {
  const partyType = partyTypes.find(p =>
    p?.party_type_title?.toLowerCase() === typeTitle.toLowerCase()
  )

  if (partyType) {
    partyForm.party_type_id = partyType.id
    selectedPartyType.value = true
    addPartyModal.value = true
  } else {
    console.warn(`Party type '${typeTitle}' not found.`)
  }
}

const resetPartyModal = () => {
  addPartyModal.value = false
  selectedPartyType.value = false
  partyForm.party_type_id = null
}

watch(addPartyModal, (newVal) => {
  if (!newVal) {
    selectedPartyType.value = false
    partyForm.party_type_id = null
  }
})

const getPartyTypeTitle = (typeId) => {
  const match = partyTypes.find(p => p.id === typeId)
  return match ? match.party_type_title : 'Unknown'
}

const shadeForm = useForm({
  khamari_id: '',
  shade_name: '',
  shade_address: '',
  shade_upazila_id: '',
  shade_district_id: '',
  shade_width: '',
  shade_length: '',
  shade_height: '',
  shade_capacity: '',
  shade_condition: '',
});

const shadeSubmit = () => {
  isSubmit.value = true;
  shadeForm.post(route('shades.store'), {
    preserveScroll: true,
    onSuccess: () => {
      addShadeModal.value = false;
      shadeForm.reset();
    },
    onFinish: () => {
      isSubmit.value = false;
    }
  });
};


// 💡 Filter options for cascading selects
const presentDistricts = computed(() =>
  districts.filter(d => d.division_id === partyForm.present_division_id)
)
const presentUpazilas = computed(() =>
  upazilas.filter(u => u.district_id === partyForm.present_district_id)
)
const presentUnions = computed(() =>
  unions.filter(u => u.upazila_id === partyForm.present_upazila_id)
)
const permanentDistricts = computed(() =>
  districts.filter(d => d.division_id === partyForm.permanent_division_id)
)
const permanentUpazilas = computed(() =>
  upazilas.filter(u => u.district_id === partyForm.permanent_district_id)
)
const permanentUnions = computed(() =>
  unions.filter(u => u.upazila_id === partyForm.permanent_upazila_id)
)
const filteredUpazilas = computed(() =>
  upazilas.filter(u => u.district_id === shadeForm.shade_district_id)
)

watch(selectedKhamari, (val) => {
  shadeForm.khamari_id = val?.id || null;
});

watch(selectedBranchManager, (val) => {
  branchForm.branch_manager = val?.name || null;
  branchForm.branch_manager_id = val?.id || null;
});
</script>

<template>

  <Head title="Company Setup" />
  <CustomLayout class="">
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('companySetup') }}</h3>

      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="dashboard">
            {{ $t('dashboard') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/company-setup">{{ $t('companySetup') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/shades">{{
            $t('shades') }}
          </a>
        </li>
      </ol>
    </div>

    <div class="grid grid-cols-12 gap-6">
      <div class="xl:col-span-7 col-span-12">
        <div class="box">
          <div class="box-header justify-between">
            <div class="box-title">{{ $t('companyDetails') }}</div>
            <div class="btn-list">
              <button aria-label="button" type="button" @click="toggleEdit" :class="[
                'ti-btn !py-1 !px-2 !font-medium text-white !text-[0.75rem] me-0',
                editing ? 'bg-warning' : 'bg-success'
              ]">
                <i :class="[editing ? 'ri-close-line' : 'ri-edit-line', 'me-1', 'align-middle']"></i>
                {{ editing ? $t('cancel') : $t('edit') }}
              </button>
            </div>
          </div>
          <div class="box-body">
            <div class="grid grid-cols-12 gap-6">
              <div class="xl:col-span-9 col-span-12">
                <div class="">
                  <div v-if="!editing" class="space-y-3">
                    <div class="table-responsive">
                      <table class="table whitespace-nowrap min-w-full table-hover table-striped">
                        <tbody class=" dark:[&>*:nth-child(odd)]:bg-black/20">
                          <tr class="dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Name</th>
                            <td>:</td>
                            <td>{{ props.company?.company_name }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Moto</th>
                            <td>:</td>
                            <td>{{ props.company?.moto }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Address</th>
                            <td>:</td>
                            <td>{{ props.company?.address }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Owner Name</th>
                            <td>:</td>
                            <td>{{ props.company?.owner_name }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Mobile</th>
                            <td>:</td>
                            <td>{{ props.company?.mobile }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Email</th>
                            <td>:</td>
                            <td>{{ props.company?.email }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Domain</th>
                            <td>:</td>
                            <td>{{ props.company?.domain }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Opening Date</th>
                            <td>:</td>
                            <td>{{ formatDate(props.company?.opening_date) }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Registration No</th>
                            <td>:</td>
                            <td>{{ props.company?.company_reg_no }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Registration Date</th>
                            <td>:</td>
                            <td>{{ formatDate(props.company?.company_reg_date) }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Last Registration Date</th>
                            <td>:</td>
                            <td>{{ formatDate(props.company?.company_last_reg_date) }}</td>
                          </tr>
                          <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                            <th>Next Renewal Date</th>
                            <td>:</td>
                            <td>{{ formatDate(props.company?.company_next_renewal_date) }}</td>
                          </tr>
                        </tbody>
                      </table>
                    </div>
                  </div>

                  <form v-else @submit.prevent="submit" class="space-y-4">
                    <div class="grid grid-cols-12 gap-2">
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Company Name</label>
                        <input v-model="form.company_name" type="text" class="form-control" required />
                      </div>
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Moto</label>
                        <input v-model="form.moto" type="text" class="form-control" />
                      </div>
                      <div class="xl:col-span-12 col-span-12">
                        <label class="form-label">Address</label>
                        <textarea v-model="form.address" class="form-control" rows="2" />
                      </div>
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Owner Name</label>
                        <input type="text" v-model="form.owner_name" class="form-control" />
                      </div>
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Contact</label>
                        <input v-model="form.mobile" type="text" class="form-control" />
                      </div>
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Email</label>
                        <input v-model="form.email" type="email" class="form-control" />
                      </div>
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Opening Date</label>
                        <input v-model="form.opening_date" type="date" class="form-control" />
                      </div>
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Company Reg. No</label>
                        <input v-model="form.company_reg_no" type="text" class="form-control" />
                      </div>
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Registration Date</label>
                        <input v-model="form.company_reg_date" type="date" class="form-control" />
                      </div>
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Last Renewal Date</label>
                        <input v-model="form.company_last_reg_date" type="date" class="form-control" />
                      </div>
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Next Renewal Date</label>
                        <input v-model="form.company_next_renewal_date" type="date" class="form-control" />
                      </div>
                      <div class="xl:col-span-6 col-span-12">
                        <label class="form-label">Domain</label>
                        <input v-model="form.domain" type="text" class="form-control" />
                      </div>
                    </div>
                    <button type="submit" class="ti-btn ti-btn-success mt-2" :disabled="isSubmit">
                      {{ isSubmit ? 'Saving...' : 'Save' }}
                    </button>

                  </form>
                </div>
              </div>
              <div class="xl:col-span-3 col-span-12">
                <div @click="logoModalOpen = true" class="">
                  <div v-if="props.company?.logo" class="w-full p-4 border rounded bg-white shadow text-center">
                    <img :src="`/storage/${props.company.logo}`" alt="Company Logo"
                      class="w-auto h-auto object-contain mx-auto rounded" />
                    <p class="mt-2 text-sm text-gray-600">Company Logo</p>
                  </div>
                  <div v-else class="w-full p-4 border rounded bg-white shadow text-center text-gray-400">
                    <div class="w-full h-32 flex items-center justify-center bg-gray-100 mx-auto rounded">
                      No Logo
                    </div>
                    <p class="mt-2 text-sm">No logo uploaded</p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        <div class="box ">
          <div class="box-header justify-between">
            <div class="box-title">{{ $t('basicSetup') }}</div>
          </div>
          <div class="box-body">

            <div class="[&>*:nth-child(odd)]:bg-gray-100 dark:[&>*:nth-child(odd)]:bg-black/20 ">
              <div
                class="b-setup b-setup-form grid grid-cols-12 gap-4 table table-hover table-striped mb-4 dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800"
                v-for="field in fields" :key="field.key">
                <div class="col-span-4">
                  <label class="form-label">{{ field.label }}</label>
                </div>
                <!-- <div class="col-span-1">:</div> -->
                <div class="col-span-8 flex items-center justify-between" v-if="!editMode[field.key]">
                  <span>: {{ getFieldText(field.key) }}</span>
                  <button @click="editMode[field.key] = true" class="ti-btn ti-btn-sm ti-btn-primary ml-2"><i
                      class="ri-edit-line"></i></button>
                </div>

                <div class="col-span-8  flex items-center justify-between" v-else>
                  <Multiselect v-if="field.type === 'select'" class="bg-dark" :model-value="basicForm[field.key]"
                    @update:modelValue="val => updateField(field.key, val)" :options="field.options" label="name"
                    track-by="id" value-by="id" :placeholder="`Select ${field.label}`" />
                  <Multiselect v-else-if="field.type === 'number'" v-model="basicForm[field.key]"
                    :options="field.options" :placeholder="`Select ${field.label}`" />

                  <div class="flex justify-end gap-2 mb-2 ps-2" v-if="editMode[field.key]">
                    <button @click="saveField(field.key)" class="ti-btn ti-btn-success ti-btn-sm mx-2">
                      <i class="ri-check-line"></i>
                    </button>
                    <!-- Cancel button -->
                    <button @click="cancelEdit(field.key)" class="ti-btn ti-btn-warning ti-btn-sm">
                      <i class="ri-close-line"></i>
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        <div class="box">
          <div class="box-header justify-between">
            <div class="box-title">MFS Account setup</div>
          </div>
          <div class="box-body">
            <div class="[&>*:nth-child(odd)]:bg-gray-100 dark:[&>*:nth-child(odd)]:bg-black/20">
              <!-- Bkash -->
              <div
                class="grid grid-cols-12 gap-4 mb-2 b-setup p-2 table table-hover table-striped bg-primary/5 dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
                <div class="col-span-5">
                  <label class="form-label">Bkash Account</label>
                </div>

                <div v-if="!editModeMfs.bkash" class="col-span-7 flex items-center justify-between">
                  <div>
                    <span>Title: {{ selectedBkash?.bank_account_title ?? 'Not set' }}</span> <br />
                    <span> <span style="font-weight:600;">A/C:</span>{{ selectedBkash?.bank_account_number ?? 'Not set'
                    }}</span>
                  </div>

                  <button @click="editModeMfs.bkash = true" class="ti-btn ti-btn-sm ti-btn-primary ml-2">
                    <i class="ri-edit-line"></i>
                  </button>
                </div>

                <div v-else class="col-span-7 flex items-center justify-between">
                  <Multiselect v-model="selectedBkash"
                    :options="props.bankAccount.filter(i => i.bank_name?.toLowerCase() == 'bkash')"
                    :custom-label="b => `${b.bank_account_title} ( ${b.bank_account_number})  `" track-by="id"
                    placeholder="Select Bkash Account" />
                  <div class="flex justify-end ps-2 mb-2 gap-2">
                    <button @click="saveMfsAcc('bkash')" class="ti-btn ti-btn-success ti-btn-sm"><i
                        class="ri-check-line"></i></button>
                    <button @click="cancelEditMfs('bkash')" class="ti-btn ti-btn-warning ti-btn-sm">
                      <i class="ri-close-line"></i>
                    </button>
                  </div>
                </div>
              </div>
              <!-- Nagad -->
              <div
                class="grid grid-cols-12 gap-4 mb-2 b-setup  p-2 my-2 dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
                <div class="col-span-5">
                  <label class="form-label">Nagad Account</label>
                </div>

                <div v-if="!editModeMfs.nagad" class="col-span-7 flex items-center justify-between">
                  <div>
                    <span>Title: {{ selectedNagad?.bank_account_title ?? 'Not set' }}</span> <br />
                    <span> <span style="font-weight:600;">A/C:</span> {{ selectedNagad?.bank_account_number ?? 'Not set'
                    }}</span>
                  </div>
                  <button @click="editModeMfs.nagad = true" class="ti-btn ti-btn-sm ti-btn-primary ml-2">
                    <i class="ri-edit-line"></i>
                  </button>
                </div>

                <div v-else class="col-span-7 flex items-center justify-between">
                  <Multiselect v-model="selectedNagad"
                    :options="props.bankAccount.filter(i => i.bank_name?.toLowerCase() == 'nagad')"
                    :custom-label="b => `${b.bank_account_title} ( ${b.bank_account_number})  `" track-by="id"
                    placeholder="Select Nagad Account" />
                  <div class="flex justify-end mb-2 ps-2 gap-2">
                    <button @click="saveMfsAcc('nagad')" class="ti-btn ti-btn-success ti-btn-sm"><i
                        class="ri-check-line"></i></button>
                    <button @click="cancelEditMfs('nagad')" class="ti-btn ti-btn-waning ti-btn-sm">
                      <i class="ri-close-line"></i>
                    </button>
                  </div>
                </div>
              </div>

              <!-- Rocket -->
              <div
                class="grid grid-cols-12 gap-4 mb-2 b-setup p-2 bg-primary/5 dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
                <div class="col-span-5">
                  <label class="form-label">Rocket Account</label>
                </div>

                <div v-if="!editModeMfs.rocket" class="col-span-7 flex items-center justify-between">
                  <div>
                    <span>Title: {{ selectedRocket?.bank_account_title ?? 'Not set' }}</span> <br />
                    <span> <span style="font-weight:600;">A/C:</span>{{ selectedRocket?.bank_account_number ?? 'Not set'
                    }}</span>
                  </div>
                  <button @click="editModeMfs.rocket = true" class="ti-btn ti-btn-sm ti-btn-primary ml-2">
                    <i class="ri-edit-line"></i>
                  </button>
                </div>

                <div v-else class="col-span-7 flex items-center justify-between">
                  <Multiselect v-model="selectedRocket"
                    :options="props.bankAccount.filter(i => i.bank_name?.toLowerCase() == 'rocket')"
                    :custom-label="b => `${b.bank_account_title} ( ${b.bank_account_number})  `" track-by="id"
                    placeholder="Select Rocket Account" />
                  <div class="flex justify-end mb-2 ps-2 gap-2">
                    <button @click="saveMfsAcc('rocket')" class="ti-btn ti-btn-success ti-btn-sm"><i
                        class="ri-check-line"></i></button>
                    <button @click="cancelEditMfs('rocket')" class="ti-btn ti-btn-warning ti-btn-sm">
                      <i class="ri-close-line"></i>
                    </button>
                  </div>
                </div>
              </div>
              <!-- Tap -->
              <div
                class="grid grid-cols-12 gap-4 mb-2 b-setup p-2 my-2 dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
                <div class="col-span-5">
                  <label class="form-label">Tap Account</label>
                </div>

                <div v-if="!editModeMfs.tap" class="col-span-7 flex items-center justify-between">
                  <div>
                    <span>Title: {{ selectedTap?.bank_account_title ?? 'Not set' }}</span> <br />
                    <span> <span style="font-weight:600;">A/C:</span> {{ selectedTap?.bank_account_number ?? 'Not set'
                    }}</span>
                  </div>
                  <button @click="editModeMfs.tap = true" class="ti-btn ti-btn-sm ti-btn-primary ml-2">
                    <i class="ri-edit-line"></i>
                  </button>
                </div>

                <div v-else class="col-span-7 flex items-center justify-between">
                  <Multiselect v-model="selectedTap"
                    :options="props.bankAccount.filter(i => i.bank_name?.toLowerCase() == 'tap')"
                    :custom-label="b => `${b.bank_account_title} ( ${b.bank_account_number})  `" track-by="id"
                    placeholder="Select Tap Account" />
                  <div class="flex justify-end mb-2 ps-2 gap-2">
                    <button @click="saveMfsAcc('tap')" class="ti-btn ti-btn-success ti-btn-sm"><i
                        class="ri-check-line"></i></button>
                    <button @click="cancelEditMfs('tap')" class="ti-btn ti-btn-warning ti-btn-sm">
                      <i class="ri-close-line"></i>
                    </button>
                  </div>
                </div>
              </div>
            </div>

          </div>
        </div>
      </div>
      <div class="xl:col-span-5 col-span-12">
        <div class="box ">
          <div class="box-header justify-between">
            <div class="box-title">{{ $t('branch') }}</div>
            <div>
              <button type="button" @click="addBranchModal = true"
                class="ti-btn ti-btn-secondary !py-1 !px-2 !font-medium !text-[0.75rem]">
                <i class="ri-add-line  align-middle"></i>
              </button>
            </div>
          </div>
          <div class="box-body">
            <div class="table-responsive">
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                  <tr class="border-b border-defaultborder">
                    <th>SN</th>
                    <th>Branch</th>
                    <th>Conatact</th>
                    <th>Reg No</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="(item, index) in props.branches" :key="item.id"
                    class="border-b border-defaultborder hover:bg-gray-50 hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td>{{ index + 1 }}</td>
                    <td class="text-wrap">{{ item.branch_name }} <br><small><b class="text-primary">Address:</b> {{
                      item.branch_address || 'No address' }}</small></td>
                    <td class="text-wrap">{{ item.company_mobile || 'N/A' }} <br><small> <b
                          class="text-primary">Email:</b> {{ item.company_email || 'N/A' }}</small></td>
                    <td class="text-wrap">{{ item.branch_reg_no || 'N/A' }} <br><small><b
                          class="text-primary">Manager:</b> {{ item.branch_contact || 'N/A' }}</small></td>
                  </tr>
                  <tr v-if="props.branches.length === 0">
                    <td colspan="7" class="text-center py-4 text-gray-500">
                      No branches found.
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
          <div class="flex justify-end px-4 pb-4">
            <!--<button @click.prevent="" type="button"
              class="ti-btn !py-1 !px-2 ti-btn-primary !font-medium !text-[0.75rem]">
              Show
              More...
            </button>-->
            <Link :href="route('company-branches.index')"
              class="ti-btn !py-1 !px-2 ti-btn-primary !font-medium !text-[0.75rem]">
            <span class="">Show More...</span>
            </Link>
          </div>
        </div>

        <div class="box ">
          <div class="box-header justify-between">
            <div class="box-title">{{ $t('shade') }}</div>
            <div>
              <button type="button" @click="openShadeModal"
                class="ti-btn ti-btn-secondary !py-1 !px-2 !font-medium !text-[0.75rem]">
                <i class="ri-add-line  align-middle"></i>
              </button>
            </div>
          </div>
          <div class="box-body">
            <div class="table-responsive">
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                  <tr class="border-b border-defaultborder">
                    <th>SN</th>
                    <th>Shade Info</th>
                    <th>Khamari</th>
                    <th>Condition</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="(shade, index) in props.shades" :key="shade.shade_id"
                    class="border-b border-defaultborder hover:bg-gray-50 hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td>{{ index + 1 }}</td>
                    <td>{{ shade.shade_name }} <br> <small><b class="text-primary">Address: </b>{{ shade.shade_address
                      || 'No address' }}</small></td>
                    <td>{{ shade.khamari?.party_name || 'N/A' }} <br> <small><b class="text-primary">Capacity: </b>{{
                      shade.shade_capacity || 'N/A' }} </small> </td>
                    <td>{{ shade.shade_condition || 'No notes' }} <br>
                      <small><b class="text-primary">Dimensions: </b>
                        {{ shade.shade_width }} X {{ shade.shade_length }} X {{ shade.shade_height }} ft
                      </small>
                    </td>
                  </tr>
                  <tr v-if="props.shades.length === 0">
                    <td colspan="10" class="text-center py-4 text-gray-500">
                      No shades found.
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>

        <div class="box ">
          <div class="box-header justify-between">
            <div class="box-title">Party</div>
            <div>
              <button type="button" @click="addPartyModal = true"
                class="ti-btn ti-btn-secondary !py-1 !px-2 !font-medium !text-[0.75rem]">
                <i class="ri-add-line  align-middle"></i>
              </button>
            </div>
          </div>
          <div class="box-body">
            <div class="table-responsive">
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                  <tr class="border-b border-defaultborder">
                    <th>SN</th>
                    <th>Image</th>
                    <th>Name</th>
                    <th>Type</th>
                    <th>Mobile</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="(party, index) in props.recentParties" :key="party.id"
                    class="border-b border-defaultborder hover:bg-gray-50 hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td>{{ index + 1 }}</td>
                    <td>
                      <img v-if="party.image?.image_url"
                        :src="`${party.image.image_url.img_folder_url}/${party.image.img_name}`" alt="Party Image"
                        class="w-9 h-9 rounded-full object-cover border" />
                      <div v-else
                        class="w-9 h-9 rounded-full bg-gray-200 flex items-center justify-center text-xs text-gray-500">
                        N/A
                      </div>
                    </td>
                    <td>{{ party.party_name || 'Unnamed' }}</td>
                    <td>{{ getPartyTypeTitle(party.party_type_id) }}</td>
                    <td>{{ party.party_mobile || 'N/A' }}</td>
                  </tr>
                  <tr v-if="props.recentParties.length === 0">
                    <td colspan="5" class="text-center py-4 text-gray-500">No parties found.</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>

        <div class="box ">
          <div class="box-header justify-between">
            <div class="box-title">{{ $t('khamari') }}</div>
            <div>
              <button type="button" @click="openPartyModalWithType('Khamari')"
                class="ti-btn ti-btn-secondary !py-1 !px-2 !font-medium !text-[0.75rem]">
                <i class="ri-add-line  align-middle"></i>
              </button>
            </div>
          </div>
          <div class="box-body">
            <div class="table-responsive">
              <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                  <tr class="border-b border-defaultborder">
                    <th>#</th>
                    <th>Image</th>
                    <th>Name</th>
                    <th>Type</th>
                    <th>Mobile</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="(party, index) in props.khamari" :key="party.id"
                    class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                    <td>{{ index + 1 }}</td>
                    <td>
                      <img v-if="party.image?.image_url"
                        :src="`${party.image.image_url.img_folder_url}/${party.image.img_name}`" alt="Party Image"
                        class="w-9 h-9 rounded-full object-cover border" />
                      <div v-else
                        class="w-9 h-9 rounded-full bg-gray-200 flex items-center justify-center text-xs text-gray-500">
                        N/A
                      </div>
                    </td>
                    <td>{{ party.party_name || 'Unnamed' }}</td>
                    <td>{{ getPartyTypeTitle(party.party_type_id) }}</td>
                    <td>{{ party.party_mobile || 'N/A' }}</td>
                  </tr>
                  <tr v-if="props.khamari.length === 0">
                    <td colspan="5" class="text-center py-4 text-gray-500">No khamari found.</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- LOGO CHANGE MODAL -->
    <MyModal v-model="logoModalOpen" title="Change Logo" :submit="submit" :submitBtn="true" :closeBtn="true"
      :loading="isSubmit" size="sm">
      <div>
        <div v-if="props.company?.logo" class="mt-2">
          <img :src="`/storage/${props.company.logo}`" alt="Company Logo" class="h-16 mt-1 rounded" />
        </div>
        <label class="form-label">Logo</label>
        <FilePond name="logo" accepted-file-types="image/*" :allow-multiple="false"
          @updatefiles="files => form.logo = files[0]?.file" />
      </div>
    </MyModal>

    <MyModal v-model="addBranchModal" title="Create Branch" :submit="branchSubmit" :submitBtn="true" :closeBtn="true"
      :loading="isSubmit" size="lg">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="form-label required">Branch Name</label>
          <input required v-model="branchForm.branch_name" type="text" class="form-control" />
        </div>

        <!--<div>
          <label class="form-label">Branch Manager</label>
          <input v-model="branchForm.branch_manager" type="text" class="form-control" />
        </div>-->

        <div>
          <label class="form-label required">Manager User </label>
          <Multiselect required v-model="selectedBranchManager" :options="props.users" label="name" track-by="id"
            placeholder="Select User" />
        </div>

        <div>
          <label class="form-label">Company Mobile</label>
          <input v-model="branchForm.company_mobile" type="text" class="form-control" />
        </div>

        <div>
          <label class="form-label">Company Email</label>
          <input v-model="branchForm.company_email" type="email" class="form-control" />
        </div>

        <div class="col-span-2">
          <label class="form-label">Branch Address</label>
          <textarea v-model="branchForm.branch_address" class="form-control" />
        </div>

        <div>
          <label class="form-label">Branch Reg. No</label>
          <input v-model="branchForm.branch_reg_no" type="text" class="form-control" />
        </div>

        <div>
          <label class="form-label">Start Date</label>
          <input v-model="branchForm.branch_start_date" type="date" class="form-control" />
        </div>

        <div>
          <label class="form-label">Last Reg. Date</label>
          <input v-model="branchForm.branch_last_reg_date" type="date" class="form-control" />
        </div>

        <div>
          <label class="form-label">Next Renewal Date</label>
          <input v-model="branchForm.branch_next_reg_renewal_date" type="date" class="form-control" />
        </div>
      </div>
    </MyModal>

    <MyModal v-model="addPartyModal" title="Create Party" :submit="partySubmit" :submitBtn="true" :closeBtn="true"
      :loading="isSubmit" size="lg">
      <div class="grid grid-cols-12 gap-3">

        <!-- Party Type -->
        <div class="xl:col-span-3 col-span-12">
          <label class="form-label required">Party Type</label>
          <select required v-model="partyForm.party_type_id" :disabled="selectedPartyType" class="form-control">
            <option value="">Select Party Type</option>
            <option v-for="type in partyTypes" :key="type.id" :value="type.id">{{ type.party_type_title }}</option>
          </select>
        </div>

        <!-- Party Info -->
        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Party Name</label>
          <input v-model="partyForm.party_name" type="text" class="form-control" />
        </div>

        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Mobile</label>
          <input v-model="partyForm.party_mobile" type="text" class="form-control" />
        </div>

        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Email</label>
          <input v-model="partyForm.party_email" type="email" class="form-control" />
        </div>

        <!-- Present Address -->
        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Present Division</label>
          <select v-model="partyForm.present_division_id" class="form-control">
            <option value="">Select Division</option>
            <option v-for="div in divisions" :key="div.id" :value="div.id">{{ div.name }}</option>
          </select>
        </div>

        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Present District</label>
          <select v-model="partyForm.present_district_id" class="form-control">
            <option value="">Select District</option>
            <option v-for="dis in presentDistricts" :key="dis.id" :value="dis.id">{{ dis.name }}</option>
          </select>
        </div>

        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Present Upazila</label>
          <select v-model="partyForm.present_upazila_id" class="form-control">
            <option value="">Select Upazila</option>
            <option v-for="upa in presentUpazilas" :key="upa.id" :value="upa.id">{{ upa.name }}</option>
          </select>
        </div>

        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Present Union</label>
          <select v-model="partyForm.present_union_id" class="form-control">
            <option value="">Select Union</option>
            <option v-for="uni in presentUnions" :key="uni.id" :value="uni.id">{{ uni.name }}</option>
          </select>
        </div>

        <!-- Permanent Address -->
        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Permanent Division</label>
          <select v-model="partyForm.permanent_division_id" class="form-control">
            <option value="">Select Division</option>
            <option v-for="div in divisions" :key="div.id" :value="div.id">{{ div.name }}</option>
          </select>
        </div>

        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Permanent District</label>
          <select v-model="partyForm.permanent_district_id" class="form-control">
            <option value="">Select District</option>
            <option v-for="dis in permanentDistricts" :key="dis.id" :value="dis.id">{{ dis.name }}</option>
          </select>
        </div>

        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Permanent Upazila</label>
          <select v-model="partyForm.permanent_upazila_id" class="form-control">
            <option value="">Select Upazila</option>
            <option v-for="upa in permanentUpazilas" :key="upa.id" :value="upa.id">{{ upa.name }}</option>
          </select>
        </div>

        <div class="xl:col-span-3 col-span-12">
          <label class="form-label">Permanent Union</label>
          <select v-model="partyForm.permanent_union_id" class="form-control">
            <option value="">Select Union</option>
            <option v-for="uni in permanentUnions" :key="uni.id" :value="uni.id">{{ uni.name }}</option>
          </select>
        </div>

        <!-- Profile Image -->
        <div class="xl:col-span-4 col-span-12">
          <label class="form-label">Profile Image</label>
          <FilePond name="profile_img" accepted-file-types="image/*" :allow-multiple="false"
            @updatefiles="files => partyForm.profile_img = files[0]?.file" />
        </div>
      </div>
    </MyModal>

    <MyModal v-model="addShadeModal" title="Create Shade" :submit="shadeSubmit" :submitBtn="true" :closeBtn="true"
      :loading="isSubmit" size="lg">
      <div class="grid grid-cols-12 gap-3">
        <div class="col-span-6">
          <label class="form-label required">Select Khamari</label>
          <Multiselect required v-model="selectedKhamari" :options="props.khamari" track-by="id"
            :custom-label="party => `${party.party_name} ( id: ${party.id || ''})`" placeholder="Select Khamari" />

        </div>
        <div class="col-span-6">
          <label class="form-label required">Shade Name</label>
          <input required v-model="shadeForm.shade_name" type="text" class="form-control" />
        </div>

        <div class="col-span-12">
          <label class="form-label">Address</label>
          <input v-model="shadeForm.shade_address" type="text" class="form-control" />
        </div>

        <div class="col-span-6">
          <label class="form-label">District</label>
          <select v-model="shadeForm.shade_district_id" class="form-control">
            <option v-for="district in districts" :key="district.id" :value="district.id">{{ district.name }}</option>
          </select>
        </div>

        <div class="col-span-6">
          <label class="form-label">Upazila</label>
          <select v-model="shadeForm.shade_upazila_id" class="form-control">
            <option value="" disabled>Select Upazila</option>
            <option v-for="upazila in filteredUpazilas" :key="upazila.id" :value="upazila.id">
              {{ upazila.name }}
            </option>
          </select>
          <!--<select v-model="shadeForm.shade_upazila_id" class="form-control">
            <option v-for="upazila in upazilas" :key="upazila.id" :value="upazila.id">{{ upazila.name }}</option>
          </select>-->
        </div>

        <!--<div class="col-span-3">
          <label class="form-label">Width (ft)</label>
          <input v-model="shadeForm.shade_width" type="number" class="form-control" />
        </div>

        <div class="col-span-3">
          <label class="form-label">Length (ft)</label>
          <input v-model="shadeForm.shade_length" type="number" class="form-control" />
        </div>

        <div class="col-span-3">
          <label class="form-label">Height (ft)</label>
          <input v-model="shadeForm.shade_height" type="number" class="form-control" />
        </div>-->

        <div class="col-span-12">
          <label class="form-label">Capacity</label>
          <input v-model="shadeForm.shade_capacity" type="number" class="form-control" />
        </div>

        <div class="col-span-12">
          <label class="form-label">Condition</label>
          <textarea v-model="shadeForm.shade_condition" class="form-control" rows="2" />
        </div>
      </div>
    </MyModal>

  </CustomLayout>
</template>

<style scoped>
.b-setup-form:nth-child(odd) {
  /* background-color: hsla(0, 0%, 81%, 0.1); */
}

.company_table tr th {
  font-weight: 600;
  max-width: 80px;
}

.b-setup {
  border-radius: 5px;
  padding: 5px 8px;
}

.company_table tr:hover,
.b-setup:hover {
  /* background-color: hsla(240, 1%, 65%, 0.1); */
}
</style>
