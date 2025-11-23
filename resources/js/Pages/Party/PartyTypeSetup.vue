<script setup>
import { Head,usePage } from '@inertiajs/vue3';
import { ref, reactive } from 'vue';
import { router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';

const props = defineProps({
  partyTypes: Array,
  flash: Object,
});

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const showCreateModal = ref(false);
const showEditModal = ref(false);
const isSubmitting = ref(false);
const errors = reactive({});

const createForm = reactive({
  party_type_title: '',
  status: true,
});

const editForm = reactive({
  id: null,
  party_type_title: '',
  status: true,
});

function clearErrors() {
  Object.keys(errors).forEach(key => delete errors[key]);
}

function openCreateModal() {
  clearErrors();
  createForm.party_type_title = '';
  createForm.status = true;
  showCreateModal.value = true;
}

function closeCreateModal() {
  showCreateModal.value = false;
}

function createPartyType() {
  clearErrors();
  isSubmitting.value = true;
  router.post(route('party-types.store'), { ...createForm }, {
    onSuccess: () => {
      showCreateModal.value = false;
      isSubmitting.value = false;
    },
    onError: (errs) => {
      Object.assign(errors, errs);
      isSubmitting.value = false;
    },
  });
}

function openEditModal(item) {
  clearErrors();
  editForm.id = item.id;
  editForm.party_type_title = item.party_type_title;
  editForm.status = item.status;
  showEditModal.value = true;
}

function closeEditModal() {
  showEditModal.value = false;
}

function updatePartyType() {
  clearErrors();
  isSubmitting.value = true;
  router.put(route('party-types.update', editForm.id), { ...editForm }, {
    onSuccess: () => {
      showEditModal.value = false;
      isSubmitting.value = false;
    },
    onError: (errs) => {
      Object.assign(errors, errs);
      isSubmitting.value = false;
    },
  });
}

function deletePartyType(id) {
  router.delete(route('party-types.destroy', id));
}
</script>

<template>
  <Head title="PartyType Setup" />
  <CustomLayout>
    <div>
      <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('partyType') }}</h3>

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
            href="/parties">{{ $t('party') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/party-ledger">{{ $t('partyLedger') }}
          </a>
        </li>
      </ol>
    </div>

      <div class="box">
        <div class="box-header justify-between items-center  no-print">
          <div class="box-title text-lg font-semibold">{{ $t('partyType') }}</div>
          <div class="prism-toggle flex gap-2">
            <button v-if="can('party-type-add')" @click.prevent="openCreateModal" type="button"
              class="hs-dropdown-toggle ti-btn ti-btn-primary-full !py-1 !px-2 !text-[0.75rem]"
              data-hs-overlay="#create-task">
              <i class="ri-add-line font-semibold align-middle"></i>
            </button>
          </div>
        </div>
        <!-- <div class="box-header justify-between ">
          <div class="box-title ">Party Types
            <button @click.prevent="openCreateModal" type="button"
              class="hs-dropdown-toggle ti-btn ti-btn-primary-full !py-1 !px-2 !text-[0.75rem]"
              data-hs-overlay="#create-task">
              <i class="ri-add-line font-semibold align-middle"></i>
            </button>
          </div>
        </div> -->
        
        <div class="box-body">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                <th class="p-2">#</th>
                <th class="p-2">Title</th>
                <th class="p-2">Status</th>
                <th class="p-2 text-right">Actions</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(item, i) in props.partyTypes" :key="item.id" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                <td class="p-2">{{ i + 1 }}</td>
                <td class="p-2">{{ item.party_type_title }}</td>
                <td class="p-2">
                  <span :class="item.status ? 'text-green-600' : 'text-red-600'">
                    {{ item.status ? 'Active' : 'Inactive' }}
                  </span>
                </td>
                <td class="p-2 text-right space-x-2">
                  <button  v-if="can('party-type-edit')" class="ti-btn ti-btn-sm ti-btn-primary" @click="openEditModal(item)">
                    <i class="ri-edit-line"></i>
                  </button>
                  <Alert  v-if="can('party-type-delete')" @confirm="deletePartyType(item.id)" title="Delete Party Type" text="Are you sure?"
                    confirm-button-text="Delete">
                    <button class="ti-btn ti-btn-sm ti-btn-danger">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </Alert>
                </td>
              </tr>
              <tr v-if="!props.partyTypes.length">
                <td colspan="4" class="text-center py-4 text-gray-500">No party types found.</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Create Modal -->
      <MyModal v-model="showCreateModal" title="Create Party Type" :submit="createPartyType" :submitBtn="true"
        :closeBtn="true" :loading="isSubmitting">
        <div class="mb-3">
          <label class="form-label">Party Type Title</label>
          <input v-model="createForm.party_type_title" type="text" class="form-control" />
          <p v-if="errors.party_type_title" class="text-red-600 text-sm mt-1">{{ errors.party_type_title }}</p>
        </div>
      </MyModal>

      <!-- Edit Modal -->
      <MyModal v-model="showEditModal" title="Edit Party Type" :submit="updatePartyType" :submitBtn="true"
        :closeBtn="true" :loading="isSubmitting">
        <div class="mb-3">
          <label class="form-label">Party Type Title</label>
          <input v-model="editForm.party_type_title" type="text" class="form-control" />
          <p v-if="errors.party_type_title" class="text-red-600 text-sm mt-1">{{ errors.party_type_title }}</p>
        </div>
      </MyModal>
    </div>
  </CustomLayout>
</template>
