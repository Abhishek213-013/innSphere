<template>
  <Head title="EmployeeInfo" />
  <CustomLayout>
    <!-- Page Header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('employeeInfo') }} 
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
            href="/employees">
            {{ $t('employee') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/designations">
            {{ $t('designation') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/salary_setup/pay_advance">
            {{ $t('salaryAdvance') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/salary_setup/monthly">
            {{ $t('salaryMonthly') }}
          </a>
        </li>        
      </ol>
    </div>
    <div class="grid grid-cols-2 gap-4">
      <!--{{ party }}-->
      <div class="box">
        <div class="box-header justify-between items-center no-print">
          <div class="box-title text-lg font-semibold">{{ $t('currentDetails') }}</div>
          <div class="prism-toggle flex gap-2">
          </div>

        </div>
        <div class="box-body">
          <div class="grid grid-cols-12 gap-4">
            <div class="md:col-span-8 col-span-12">
              <div class="[&>*:nth-child(odd)]:bg-gray-100 dark:[&>*:nth-child(odd)]:bg-black/20">
                <div
                  class="b-setup b-setup-form grid grid-cols-12 gap-4 table table-hover table-striped mb-4 dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
                  <div class="col-span-6">
                    <label class="form-label">Name</label>
                  </div>
                  <div class="col-span-6">
                    {{ party.party_name || 'N/A' }}
                  </div>
                  <!-- Actions -->
                  <!--<div class="col-span-3 flex justify-end">
                <button v-if="editingField !== field.key" @click="editField(field.key)" class="ti-btn ti-btn-primary">
                  Edit
                </button>
                <div v-else class="flex space-x-2 ">
                  <button @click="saveField(field.key)" class="ti-btn ti-btn-success mx-2">
                    Save
                  </button>
                  <button @click="cancelEdit" class="ti-btn ti-btn-danger">
                    Cancel
                  </button>
                </div>
              </div>-->
                </div>
                <div
                  class="b-setup b-setup-form grid grid-cols-12 gap-4 table table-hover table-striped mb-4 dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
                  <div class="col-span-6">
                    <label class="form-label">Mobile</label>
                  </div>
                  <div class="col-span-6">
                    {{ party.party_mobile || 'N/A' }}
                  </div>
                </div>
                <div
                  class="b-setup b-setup-form grid grid-cols-12 gap-4 table table-hover table-striped mb-4 dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
                  <div class="col-span-6">
                    <label class="form-label">Email</label>
                  </div>
                  <div class="col-span-6">
                    {{ party.party_email || 'N/A' }}
                  </div>
                </div>
                <div
                  class="b-setup b-setup-form grid grid-cols-12 gap-4 table table-hover table-striped mb-4 dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800">
                  <div class="col-span-6">
                    <label class="form-label">Designation</label>
                  </div>
                  <div class="col-span-6 text-capitalize text-primary font-semibold">
                    {{props.designations.find(d => d.id == form.designation_id)?.designation_title || '—'}}
                  </div>
                </div>
              </div>
            </div>
            <div class="md:col-span-4 col-span-12">
              <div @click="logoModalOpen = true" class="cursor-pointer">
                <div v-if="party?.image" class="w-full p-4 border rounded bg-white shadow text-center">
                  <img :src="`/storage/${party.image}`" alt="Employee Image"
                    class="w-auto h-auto max-h-48 object-contain mx-auto rounded" />
                </div>
                <div v-else class="w-full p-4 border rounded bg-white shadow text-center text-gray-400">
                  <div class="w-full h-32 flex items-center justify-center bg-gray-100 mx-auto rounded">
                    No Image
                  </div>
                  <p class="mt-2 text-sm">No Image uploaded</p>
                </div>
              </div>
            </div>
          </div>

        </div>
      </div>
      <div class="box">
        <div class="box-header justify-between items-center no-print">
          <div class="box-title text-lg font-semibold">Education Details</div>
          <div class="prism-toggle flex gap-2">
            <button v-if="can('employee-add')" @click.prevent="openEduModal('add')" type="button"
              class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
              <i class="ti ti-plus text-[0.8rem]"></i>
            </button>
          </div>

        </div>
        <div class="box-body">
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start">Examination</th>
                  <th scope="col" class="text-start">Year</th>
                  <th scope="col" class="text-start">GPA</th>
                  <th scope="col" class="text-start">Institution</th>
                  <th scope="col" class="text-start">Board</th>
                  <th scope="col" class="flex justify-end no-print">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr v-for="item in education" :key="item.id" class="border-b border-defaultborder">
                  <td>{{ item.examination }}</td>
                  <td>{{ item.year }}</td>
                  <td>{{ item.gpa }}</td>
                  <td>{{ item.institution }}</td>
                  <td>{{ item.board }}</td>
                  <td class="flex justify-end no-print gap-2">
                    <button @click="openEduModal('edit', item)" class="ti-btn ti-btn-sm ti-btn-info">
                      <i class="ri-edit-line"></i>
                    </button>
                    <button @click="confirmEduDelete(item.id)" class="ti-btn ti-btn-sm ti-btn-danger">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>

    <!-- Section 2: Experience Info -->
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Experience Details</div>
        <div class="prism-toggle flex gap-2">
          <button v-if="can('employee-add')" @click.prevent="openExpModal('add')" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr>
                <th>Company</th>
                <th>Position</th>
                <th>Start</th>
                <th>End</th>
                <th>Description</th>
                <th class="flex justify-end no-print">Action</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="item in experiences" :key="item.id">
                <td>{{ item.company_name }}</td>
                <td>{{ item.position }}</td>
                <td>{{ item.start_date }}</td>
                <td>{{ item.end_date }}</td>
                <td>{{ item.description }}</td>
                <td class="flex justify-end no-print gap-2">
                  <button v-if="can('employee-add')" @click="openExpModal('edit', item)" class="ti-btn ti-btn-sm ti-btn-info">
                    <i class="ri-edit-line"></i>
                  </button>
                  <button @click="confirmExpDelete(item.id)" class="ti-btn ti-btn-sm ti-btn-danger">
                    <i class="ri-delete-bin-line"></i>
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
    <!-- Section 3: Current Info -->
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Current Details</div>
        <div class="prism-toggle flex gap-2">

        </div>
      </div>

      <div class="box-body">
        <div class="[&>*:nth-child(odd)]:bg-gray-100 dark:[&>*:nth-child(odd)]:bg-black/20">
          <div
            class="b-setup b-setup-form grid grid-cols-12 gap-4 table table-hover table-striped mb-4 dark:bg-black-800 hover:bg-gray-200 dark:hover:bg-gray-800"
            v-for="field in fields" :key="field.key">
            <!-- Label -->
            <div class="col-span-4">
              <label class="form-label">{{ field.label }}</label>
            </div>

            <!-- Value / Input -->
            <div class="col-span-5">

              <!--<span v-if="editingField !== field.key">{{ form[field.key] || '—' }}</span>-->
              <span v-if="editingField !== field.key">
                <!-- If designation_id, show the title -->
                <template v-if="field.key === 'designation_id'">
                  {{props.designations.find(d => d.id == form.designation_id)?.designation_title || '—'}}
                </template>
                <template v-else>
                  {{ form[field.key] || '—' }}
                </template>
              </span>
              <div v-else>
                <!-- If the field is designation_id, use multiselect -->
                <template v-if="field.key == 'designation_id'">
                  <select v-model="form.designation_id" class="form-control">
                    <option value="" disabled>Select Designation</option>
                    <option v-for="desig in props.designations" :key="desig.id" :value="desig.id">
                      {{ desig.designation_title }}
                    </option>
                  </select>
                </template>

                <!-- Otherwise, normal input / textarea -->
                <input v-else-if="field.type !== 'textarea'" v-model="form[field.key]" :type="field.type"
                  class="form-control" />
                <textarea v-else v-model="form[field.key]" class="form-control"></textarea>
              </div>

            </div>

            <!-- Actions -->
            <div class="col-span-3 flex justify-end">
              <button  v-if="editingField !== field.key" @click="can('employee-add') && editField(field.key)  " class="ti-btn ti-btn-primary">
                Edit
              </button>
              <div v-else class="flex space-x-2 ">
                <button @click="saveField(field.key)" class="ti-btn ti-btn-success mx-2">
                  Save
                </button>
                <button @click="cancelEdit" class="ti-btn ti-btn-danger">
                  Cancel
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>


    <!-- Add/Edit Modal -->
    <MyModal v-model="showEduModal" :title="modalEduMode === 'add' ? 'Add Education' : 'Edit Education'"
      :submit="submitForm" :submitBtn="true" :closeBtn="true">
      <div class="mb-3">
        <label class="formEducation-label">Examination</label>
        <Multiselect v-model="formEducation.examination" :options="examOptions" placeholder="Select Examination" />
      </div>
      <div class="mb-3">
        <label class="form-label">Year</label>
        <input v-model="formEducation.year" type="text" class="form-control" />
      </div>
      <div class="mb-3">
        <label class="form-label">GPA</label>
        <input v-model="formEducation.gpa" type="text" class="form-control" />
      </div>
      <div class="mb-3">
        <label class="form-label">Institution</label>
        <input v-model="formEducation.institution" type="text" class="form-control" />
      </div>
      <div class="mb-3">
        <label class="form-label">Board</label>
        <input v-model="formEducation.board" type="text" class="form-control" />
      </div>
    </MyModal>

    <MyModal v-model="showExpModal" :title="modalExpMode === 'add' ? 'Add Experience' : 'Edit Experience'"
      :submit="submitExpForm" :submitBtn="true" :closeBtn="true">

      <div class="mb-3">
        <label class="form-label">Company Name</label>
        <input v-model="formExperience.company_name" type="text" class="form-control" />
      </div>
      <div class="mb-3">
        <label class="form-label">Position</label>
        <input v-model="formExperience.position" type="text" class="form-control" />
      </div>
      <div class="mb-3">
        <label class="form-label">Start Date</label>
        <input v-model="formExperience.start_date" type="date" class="form-control" />
      </div>
      <div class="mb-3">
        <label class="form-label">End Date</label>
        <input v-model="formExperience.end_date" type="date" class="form-control" />
      </div>
      <div class="mb-3">
        <label class="form-label">Description</label>
        <textarea v-model="formExperience.description" class="form-control"></textarea>
      </div>
    </MyModal>
<!--
    <MyModal v-model="logoModalOpen" title="Change Image" :submit="submitLogo" :submitBtn="true" :closeBtn="true"
      :loading="isSubmit" size="sm">
      <div>
        <label class="form-label">Image</label>
        <FilePond name="image" accepted-file-types="image/*" :allow-multiple="false"
          @updatefiles="files => formLogo.image = files[0]?.file" />
      </div>
    </MyModal>-->
  </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch } from 'vue';
import { useForm, usePage, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import vueFilePond from 'vue-filepond'
import 'filepond/dist/filepond.min.css'
import 'filepond-plugin-image-preview/dist/filepond-plugin-image-preview.css'
import FilePondPluginImagePreview from 'filepond-plugin-image-preview'
import FilePondPluginFileValidateType from 'filepond-plugin-file-validate-type'
import { Head } from '@inertiajs/vue3';

const FilePond = vueFilePond(FilePondPluginImagePreview, FilePondPluginFileValidateType)

import { format } from 'date-fns';
import Swal from 'sweetalert2'

const page = usePage();
const appSettings = page.props.appSettings;
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const currencySymbol = appSettings.currency_symbol;
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy';
const pointLengthFormat = Number(appSettings.point_length) || 2;

const isSubmit = ref(false)

function formatNumber(value) {
  if (value === null || value === undefined || isNaN(value)) {
    return (0).toFixed(pointLengthFormat);
  }
  return Number(value).toFixed(pointLengthFormat);
}

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A';
  return format(new Date(val), `${dateFormat} HH:mm`);
}

const padToSixDigits = (num) => {
  return num ? num.toString().padStart(6, '0') : '000000';
};

const props = defineProps({
  party: Object,
  education: Array,
  experiences: Array,
  currentInfo: Array,
  employeeId: Number,
  designations: Array,
})

const formLogo = useForm({
  party_id: props.employeeId,
  image: null
})

const showEduModal = ref(false)
const modalEduMode = ref('add')
const showExpModal = ref(false)
const modalExpMode = ref('add')
const logoModalOpen = ref(false)
const selectedDesignation = ref();

watch(selectedDesignation, (val) => {
  if (val) {
    form.designation_id = val.id; // set the id in form
  } else {
    form.designation_id = null;
  }
});

const examOptions = ['SSC', 'HSC', 'BSc', 'MSc', 'PhD']

const formEducation = reactive({
  id: null,
  examination: '',
  year: '',
  gpa: '',
  institution: '',
  board: ''
})

function resetEduForm() {
  formEducation.id = null
  formEducation.examination = ''
  formEducation.year = ''
  formEducation.gpa = ''
  formEducation.institution = ''
  formEducation.board = ''
}

const formExperience = reactive({
  id: null,
  company_name: '',
  position: '',
  start_date: '',
  end_date: '',
  description: ''
})

function resetExpForm() {
  Object.assign(formExperience, {
    id: null,
    company_name: '',
    position: '',
    start_date: '',
    end_date: '',
    description: ''
  })
}

function openEduModal(mode, item = null) {
  modalEduMode.value = mode
  if (mode === 'edit' && item) {
    Object.assign(formEducation, item)
  } else {
    resetEduForm()
  }
  showEduModal.value = true
}

function submitForm() {
  if (modalEduMode.value === 'add') {
    router.post(route('employee.education.store', props.party.id), formEducation, {
      onSuccess: () => {
        showEduModal.value = false
        resetEduForm()
      }
    })
  } else {
    router.put(route('employee.education.update', formEducation.id), formEducation, {
      onSuccess: () => {
        showEduModal.value = false
        resetEduForm()
      }
    })
  }
}

function confirmEduDelete(id) {
  Swal.fire({
    title: 'Are you sure?',
    text: 'This action cannot be undone!',
    icon: 'warning',
    showCancelButton: true,
    confirmButtonText: 'Yes, delete it!',
    cancelButtonText: 'Cancel',
    confirmButtonColor: '#d33'
  }).then((result) => {
    if (result.isConfirmed) {
      router.delete(route('employee.education.destroy', id))
    }
  })
}

function openExpModal(mode, item = null) {
  modalExpMode.value = mode
  if (mode === 'edit' && item) {
    Object.assign(formExperience, item)
  } else {
    resetExpForm()
  }
  showExpModal.value = true
}

function submitExpForm() {
  if (modalExpMode.value === 'add') {
    router.post(route('employee.experience.store', props.party.id), formExperience, {
      onSuccess: () => { showExpModal.value = false; resetExpForm() }
    })
  } else {
    router.put(route('employee.experience.update', formExperience.id), formExperience, {
      onSuccess: () => { showExpModal.value = false; resetExpForm() }
    })
  }
}

function confirmExpDelete(id) {
  Swal.fire({
    title: 'Are you sure?',
    text: 'This will delete the experience permanently!',
    icon: 'warning',
    showCancelButton: true,
    confirmButtonText: 'Yes, delete it!',
    cancelButtonText: 'Cancel',
    confirmButtonColor: '#d33'
  }).then((result) => {
    if (result.isConfirmed) {
      router.delete(route('employee.experience.destroy', id))
    }
  })
}



const editingField = ref(null);

const form = ref({
  designation_id: props.currentInfo?.designation_id ?? "",
  //selectedDesignation.value = props.designations?.filter(i => i.id == props.currentInfo?.designation_id) ?? null,
  sal_desig_basic: props.currentInfo?.sal_desig_basic ?? "",
  sal_desig_medical: props.currentInfo?.sal_desig_medical ?? "",
  sal_desig_house_rent: props.currentInfo?.sal_desig_house_rent ?? "",
  sal_desig_transport_allowance: props.currentInfo?.sal_desig_transport_allowance ?? "",
  sal_desig_dining_allowance: props.currentInfo?.sal_desig_dining_allowance ?? "",
  sal_desig_attendance_bonus: props.currentInfo?.sal_desig_attendance_bonus ?? "",
  sal_desig_other_pay: props.currentInfo?.sal_desig_other_pay ?? "",
  sal_desig_effective_from: props.currentInfo?.sal_desig_effective_from ?? "",
  sal_desig_effective_to: props.currentInfo?.sal_desig_effective_to ?? "",
  sal_desig_note: props.currentInfo?.sal_desig_note ?? "",
  performance_score: props.currentInfo?.performance_score ?? "",
});

const fields = [
  { key: "designation_id", label: "Designation", type: "text" },
  { key: "sal_desig_basic", label: "Basic Salary", type: "number" },
  { key: "sal_desig_medical", label: "Medical", type: "number" },
  { key: "sal_desig_house_rent", label: "House Rent", type: "number" },
  { key: "sal_desig_transport_allowance", label: "Transport Allowance", type: "number" },
  { key: "sal_desig_dining_allowance", label: "Dining Allowance", type: "number" },
  { key: "sal_desig_attendance_bonus", label: "Attendance Bonus", type: "number" },
  { key: "sal_desig_other_pay", label: "Other Pay", type: "number" },
  { key: "sal_desig_effective_from", label: "Effective From", type: "date" },
  { key: "sal_desig_effective_to", label: "Effective To", type: "date" },
  { key: "sal_desig_note", label: "Note", type: "textarea" },
  { key: "performance_score", label: "Performance Score", type: "number" },
];

const editField = (key) => {
  editingField.value = key;
};

const cancelEdit = () => {
  editingField.value = null;
};

const saveField = (key) => {
  router.post(route('employee.current.updateOrCreate', props.party.id), { [key]: form.value[key] }, {
    preserveScroll: true,
    onSuccess: () => {
      editingField.value = null;
      //alert('Employee current info saved successfully')
    },
  })
}

function submitLogo() {
  isSubmit.value = true
  // handle upload
  setTimeout(() => {
    isSubmit.value = false
    logoModalOpen.value = false
    alert('Image uploaded!')
  }, 1000)
}


function submitImage() {
  if (!formLogo.image) {
    Swal.fire('Error', 'Please select an image to upload.', 'error');
    return;
  }

  isSubmit.value = true;

  const formData = new FormData();
  formData.append('party_id', formLogo.party_id);
  formData.append('image', formLogo.image);

  router.post('/employee/upload-logo', formData, {
    preserveState: true,
    preserveScroll: true,
    onSuccess: () => {
      Swal.fire('Success', 'Image uploaded successfully!', 'success');
      logoModalOpen.value = false;
      formLogo.image = null;
    },
    onError: (errors) => {
      Swal.fire('Error', 'Failed to upload image.', 'error');
      console.error(errors);
    },
    onFinish: () => {
      isSubmit.value = false;
    },
  });
}

watch(selectedDesignation, (val) => {
  form.designation_id = val?.id || null;
});
</script>
