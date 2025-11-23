<template>
  <CustomLayout>
    <div class="block justify-between page-header md:flex  no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          pageHeader</h3>

      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="javascript:void(0);">
            Link
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible ">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="javascript:void(0);">
            Link
          </a>
        </li>
      </ol>
    </div>
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Content Header</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="openCreateModal" type="button"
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
                <label class="form-label">Filter 2</label>
                <input type="text" class="form-control" />
              </div>

            </div>

            <div class="flex justify-end mt-4 gap-2">
              <button class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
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
                  <th scope="col" class="text-start">Name</th>
                  <th scope="col" class="text-start">Created On</th>
                  <th scope="col" class="text-start">Number</th>
                  <th scope="col" class="text-start">Status</th>
                  <th scope="col" class="flex justify-end no-print">Action</th>
                </tr>
              </thead>
              <tbody>
                <tr class="border-b border-defaultborder">
                  <th scope="row" class="text-start">Mark</th>
                  <td>21, Dec 2021</td>
                  <td>+1234-12340</td>
                  <td><span class="badge bg-outline-primary">Completed</span></td>
                  <td class="flex justify-end no-print">
                    
                    <Alert @confirm="deleteData(1)" title="Delete " text="Are you sure?" confirm-button-text="Delete">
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

      <div class="box-footer hidden border-t-0  no-print"></div>
    </div>

    <MyModal class=" no-print" v-model="showCreateModal" title="Add " :submit="submitCreateForm" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit">
      <div class="mb-3">
        <label class="form-label">label</label>
        <input v-model="createForm.a" type="text" class="form-control" />
      </div>
    </MyModal>

  </CustomLayout>
</template>

<script setup>
import { ref, reactive, computed, watch } from 'vue'
import { useForm, usePage, Link, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import axios from 'axios'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import { format } from "date-fns";
import PrintLayout from './Print/PrintLayout.vue';


const props = defineProps({
  data: Object,
});

const showFilter = ref(false);
const isSubmit = ref(false);
const showCreateModal = ref(false);
const errors = reactive({});


const createForm = reactive({
  a: ''
});

const openCreateModal = () => {
  showCreateModal.value = true
}


const printPage = () => {
  window.print();
}

const submitCreateForm = () => {
  isSubmit.value = true;
  router.post(route('route.store'), { ...createForm }, {
    onSuccess: () => {
      showCreateModal.value = false;
      isSubmit.value = false;
    },
    onError: (errs) => {
      isSubmit.value = false;
    },
  });
}

function deleteData(id) {
  router.delete(route('route.destroy', id));
}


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

  /* Ensure PrintLayout content is visible */
  #printArea {
    display: block !important;
    width: 100%;
    margin: 0;
    padding: 0.5in;
  }
}
</style>