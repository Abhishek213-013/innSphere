<script setup>
import { ref, reactive, watch } from 'vue';
import { usePage, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue'
import MyAccordion from '@/Components/MyAccordion.vue'
import { Head } from '@inertiajs/vue3';


const props = defineProps({
  currency: Array,
  flash: Object,
});
const showOffCanvas = ref(false);
const showCreateModal = ref(false);
const showEditModal = ref(false);
const errors = reactive({});

// Form for create
const createForm = reactive({
  name: '',
  value: '',
  status: true,
});

// Form for edit
const editForm = reactive({
  id: null,
  name: '',
  value: '',
  status: true,
});

function openCreateModal() {
  clearCreateForm();
  clearErrors();
  showCreateModal.value = true;
}

function closeCreateModal() {
  showCreateModal.value = false;
}

function clearCreateForm() {
  createForm.name = '';
  createForm.value = '';
  createForm.status = true;
}

function clearErrors() {
  for (const key in errors) {
    delete errors[key];
  }
}

function createLanguage() {
  clearErrors();
  router.post('/currency', { ...createForm }, {
    onSuccess: () => {
      closeCreateModal();
    },
    onError: (errs) => {
      Object.assign(errors, errs);
    },
  });
}

function openEditModal(tz) {
  clearErrors();
  editForm.id = tz.id;
  editForm.name = tz.name;
  editForm.value = tz.value;
  editForm.status = tz.status;
  showEditModal.value = true;
}

function closeEditModal() {
  showEditModal.value = false;
}

function updateLanguage() {
  clearErrors();
  router.put(`/currency/${editForm.id}`, {
    name: editForm.name,
    value: editForm.value,
    status: editForm.status,
  }, {
    onSuccess: () => {
      closeEditModal();
    },
    onError: (errs) => {
      Object.assign(errors, errs);
    },
  });
}

function deleteLanguage(id) {
  if (confirm('Are you sure you want to delete this currency?')) {
    router.delete(`/currency/${id}`);
  }
}

const deleteItem = (id) => {

}

</script>

<template>
  <Head title="Component" />
  <CustomLayout>
    <div class="">
      <h1 class="text-2xl font-bold mb-4">Currency</h1>

      <button @click="openCreateModal" class="mb-4 px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700">
        Add Currency
      </button>

      <!--<div v-if="flash.success" class="mb-4 p-2 bg-green-100 text-green-800 rounded">
        {{ flash.success }}
      </div>-->

      <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
        <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
          <tr class="border-b border-defaultborder">
            <th class="border border-gray-300 px-3 py-2">ID</th>
            <th class="border border-gray-300 px-3 py-2">Name</th>
            <th class="border border-gray-300 px-3 py-2">Value</th>
            <th class="border border-gray-300 px-3 py-2">Status</th>
            <th class="border border-gray-300 px-3 py-2">Actions</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="tz in currency" :key="tz.id" class="hover:bg-gray-100">
            <td class="border border-gray-300 px-3 py-2">{{ tz.id }}</td>
            <td class="border border-gray-300 px-3 py-2">{{ tz.name }}</td>
            <td class="border border-gray-300 px-3 py-2">{{ tz.value }}</td>
            <td class="border border-gray-300 px-3 py-2">
              <span :class="tz.status ? 'text-green-600' : 'text-red-600'">
                {{ tz.status ? 'Active' : 'Inactive' }}
              </span>
            </td>
            <td class="border border-gray-300 px-3 py-2 space-x-3">
              <button @click="openEditModal(tz)" class="text-blue-600 hover:underline" type="button">
                Edit
              </button>
              <button @click="deleteLanguage(tz.id)" class="text-red-600 hover:underline" type="button">
                Delete
              </button>
            </td>
          </tr>
          <tr v-if="currency.length === 0">
            <td colspan="5" class="text-center py-4">No currency found.</td>
          </tr>
        </tbody>
      </table>


      <!-- Edit Modal -->
      <div v-if="showEditModal" class="fixed inset-0 flex items-center justify-center  bg-opacity-50 z-50">
        <div class="box p-6 rounded shadow-md w-full max-w-md">
          <h2 class="text-xl font-semibold mb-4">Edit Currency</h2>
          <form @submit.prevent="updateLanguage">
            <div class="mb-3">
              <label class="block mb-1 font-medium">Name</label>
              <input v-model="editForm.name" type="text" class="w-full border border-gray-300 rounded px-3 py-2" />
              <p v-if="errors.name" class="text-red-600 text-sm mt-1">{{ errors.name[0] }}</p>
            </div>

            <div class="mb-3">
              <label class="block mb-1 font-medium">Value</label>
              <input v-model="editForm.value" type="text" class="w-full border border-gray-300 rounded px-3 py-2" />
              <p v-if="errors.value" class="text-red-600 text-sm mt-1">{{ errors.value[0] }}</p>
            </div>

            <div class="mb-3">
              <label class="inline-flex items-center">
                <input type="checkbox" v-model="editForm.status" class="mr-2" />
                Active
              </label>
            </div>

            <div class="flex justify-end space-x-3">
              <button type="button" @click="closeEditModal" class="px-4 py-2 border rounded">Cancel</button>
              <button type="submit" class="px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700">Update</button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <MyModal v-model="showCreateModal" title="Create Language" :submit="createLanguage" :submitBtn="true"
      :closeBtn="true" :loading="isSubmitting" size="sm">
      <div class="mb-3">
        <label class="form-label">Name</label>
        <input v-model="createForm.name" type="text" class="form-control" />
        <p v-if="errors.name" class="text-red-600 text-sm mt-1">{{ errors.name[0] }}</p>
      </div>

      <div class="mb-3">
        <label class="form-label">Value</label>
        <input v-model="createForm.value" type="text" class="form-control" />
        <p v-if="errors.value" class="text-red-600 text-sm mt-1">{{ errors.value[0] }}</p>
      </div>

      <div class="mb-3">
        <label class="inline-flex items-center">
          <input type="checkbox" v-model="createForm.status" class="mr-2" />
          Active
        </label>
      </div>
    </MyModal>

    <Alert @confirm="deleteItem(5)" title="Delete Item" text="Are you sure you want to delete this item?"
      confirm-button-text="Delete" cancel-button-text="Cancel" after-title="Deleted!"
      after-text="The item has been successfully deleted." after-icon="success">
      <button class="bg-red-500 text-white px-4 py-2 rounded">Delete</button>
    </Alert>

    <!--<div class="xl:col-span-6 col-span-12">
      <div class="box custom-box">
        <div class="box-header justify-between">
          <div class="box-title">
            Basic Accordion
          </div>
          <div class="prism-toggle">
            <button type="button" class="ti-btn !py-1 !px-2 ti-btn-primary !text-[0.75rem] !font-medium">Show
              Code<i class="ri-code-line ms-2 inline-block align-middle"></i></button>
          </div>
        </div>
        <div class="box-body">
          <div class="hs-accordion-group">
            <div class="hs-accordion active" id="hs-basic-heading-one">
              <button
                class="hs-accordion-toggle hs-accordion-active:text-primary py-3 inline-flex items-center gap-x-3 w-full font-semibold text-start text-gray-800 hover:text-gray-500 rounded-lg disabled:opacity-50 disabled:pointer-events-none dark:hs-accordion-active:text-blue-500 dark:text-gray-200 dark:hover:text-gray-400 dark:focus:outline-none dark:focus:text-gray-400"
                aria-controls="hs-basic-collapse-one">
                <svg class="hs-accordion-active:hidden block size-4" xmlns="http://www.w3.org/2000/svg" width="24"
                  height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                  stroke-linecap="round" stroke-linejoin="round">
                  <path d="M5 12h14" />
                  <path d="M12 5v14" />
                </svg>
                <svg class="hs-accordion-active:block hidden size-4" xmlns="http://www.w3.org/2000/svg" width="24"
                  height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                  stroke-linecap="round" stroke-linejoin="round">
                  <path d="M5 12h14" />
                </svg>
                Accordion #1
              </button>
              <div id="hs-basic-collapse-one"
                class="hs-accordion-content w-full overflow-hidden transition-[height] duration-300"
                aria-labelledby="hs-basic-heading-one">
                <p class="text-gray-800 dark:text-gray-200">
                  <em>This is the third item's accordion body.</em> It is hidden by default, until the collapse plugin
                  adds the appropriate classes that we use to style each element. These classes control the overall
                  appearance, as well as the showing and hiding via CSS transitions.
                </p>
              </div>
            </div>

            <div class="hs-accordion" id="hs-basic-heading-two">
              <button
                class="hs-accordion-toggle hs-accordion-active:text-primary py-3 inline-flex items-center gap-x-3 w-full font-semibold text-start text-gray-800 hover:text-gray-500 rounded-lg disabled:opacity-50 disabled:pointer-events-none dark:hs-accordion-active:text-blue-500 dark:text-gray-200 dark:hover:text-gray-400 dark:focus:outline-none dark:focus:text-gray-400"
                aria-controls="hs-basic-collapse-two">
                <svg class="hs-accordion-active:hidden block size-4" xmlns="http://www.w3.org/2000/svg" width="24"
                  height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                  stroke-linecap="round" stroke-linejoin="round">
                  <path d="M5 12h14" />
                  <path d="M12 5v14" />
                </svg>
                <svg class="hs-accordion-active:block hidden size-4" xmlns="http://www.w3.org/2000/svg" width="24"
                  height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                  stroke-linecap="round" stroke-linejoin="round">
                  <path d="M5 12h14" />
                </svg>
                Accordion #2
              </button>
              <div id="hs-basic-collapse-two"
                class="hs-accordion-content hidden w-full overflow-hidden transition-[height] duration-300"
                aria-labelledby="hs-basic-heading-two">
                <p class="text-gray-800 dark:text-gray-200">
                  <em>This is the third item's accordion body.</em> It is hidden by default, until the collapse plugin
                  adds the appropriate classes that we use to style each element. These classes control the overall
                  appearance, as well as the showing and hiding via CSS transitions.
                </p>
              </div>
            </div>

            <div class="hs-accordion" id="hs-basic-heading-three">
              <button
                class="hs-accordion-toggle hs-accordion-active:text-primary py-3 inline-flex items-center gap-x-3 w-full font-semibold text-start text-gray-800 hover:text-gray-500 rounded-lg disabled:opacity-50 disabled:pointer-events-none dark:hs-accordion-active:text-blue-500 dark:text-gray-200 dark:hover:text-gray-400 dark:focus:outline-none dark:focus:text-gray-400"
                aria-controls="hs-basic-collapse-three">
                <svg class="hs-accordion-active:hidden block size-4" xmlns="http://www.w3.org/2000/svg" width="24"
                  height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                  stroke-linecap="round" stroke-linejoin="round">
                  <path d="M5 12h14" />
                  <path d="M12 5v14" />
                </svg>
                <svg class="hs-accordion-active:block hidden size-4" xmlns="http://www.w3.org/2000/svg" width="24"
                  height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                  stroke-linecap="round" stroke-linejoin="round">
                  <path d="M5 12h14" />
                </svg>
                Accordion #3
              </button>
              <div id="hs-basic-collapse-three"
                class="hs-accordion-content hidden w-full overflow-hidden transition-[height] duration-300"
                aria-labelledby="hs-basic-heading-three">
                <p class="text-gray-800 dark:text-gray-200">
                  <em>This is the third item's accordion body.</em> It is hidden by default, until the collapse plugin
                  adds the appropriate classes that we use to style each element. These classes control the overall
                  appearance, as well as the showing and hiding via CSS transitions.
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>-->

    <MyAccordion>
      <template #title>
        Single Accordion Title
      </template>

      <template #content>
        <div class="p-4 bg-gray-100 rounded dark:bg-white/5">
          <p>This is a single accordion block. You can place <strong>anything</strong> here — forms, buttons, tables,
            etc.</p>
        </div>
      </template>
    </MyAccordion>


  </CustomLayout>
</template>
