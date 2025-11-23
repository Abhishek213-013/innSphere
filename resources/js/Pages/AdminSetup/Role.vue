<template>
  <CustomLayout>
    <!-- Page Header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          Manage Roles
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="#">
            Home
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="#">
            Roles
          </a>
        </li>
      </ol>
    </div>

    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Roles List</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- Flash Message -->
        <div v-if="flash?.success" class="bg-green-100 text-green-700 p-2 mb-4 rounded">
          {{ flash.success }}
        </div>

        <!-- Filter (example, can add more) -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Role Name</label>
                <input type="text" class="form-control" v-model="filterName" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button class="ti-btn ti-btn-primary px-5 py-2 text-sm" @click="applyFilter">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button class="ti-btn ti-btn-success-full px-5 py-2 text-sm" @click="resetFilter">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
            </div>
          </div>
        </transition>

        <!-- Table -->
        <PrintLayout>
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th >
                    Role Name
                  </th>
                  <th class="text-end" >
                    Actions
                  </th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="role in filteredRoles" :key="role.id">
                  <td class="whitespace-nowrap px-6 py-4 text-sm font-medium text-gray-900">{{ role.name }}</td>
                  <td class="whitespace-nowrap px-6 py-4 text-right text-sm font-medium">
                    <!-- Edit -->
                    <button @click="editRole(role)" class="ti-btn ti-btn-sm ti-btn-info" title="Edit">
                      <i class="ri-edit-line"></i>
                    </button>
                    <!-- Delete -->
                    <button @click="confirmDelete(role.id)" class="ti-btn ti-btn-sm ti-btn-danger" title="Delete">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </td>
                </tr>
                <tr v-if="filteredRoles.length === 0">
                  <td colspan="2" class="p-6 text-center text-gray-500">No roles found.</td>
                </tr>
              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>

      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>

    <!-- Create / Edit Modal -->
    <MyModal class="no-print" v-model="showCreateModal" title="Add Role" :submit="submit" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit">
      <div class="mb-3">
        <label class="form-label">Role Name</label>
        <input v-model="form.name" type="text" class="form-control" :class="{ 'border-red-500': form.errors.name }" />
        <div v-if="form.errors.name" class="text-red-500 text-sm mt-1">{{ form.errors.name }}</div>
      </div>
    </MyModal>

  </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch, computed } from 'vue';
import { useForm, router } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import Swal from 'sweetalert2'

const props = defineProps({
  roles: Array,
  roleToEdit: Object,
  flash: Object,
});

const showFilter = ref(false);
const showCreateModal = ref(false);
const isSubmit = ref(false);
const filterName = ref('');

const form = useForm({
  name: props.roleToEdit?.name || '',
  id: props.roleToEdit?.id || null,
});

const filteredRoles = computed(() => {
  if (!filterName.value) return props.roles;
  return props.roles.filter((r) => r.name.toLowerCase().includes(filterName.value.toLowerCase()));
});

const openCreateModal = () => {
  form.name = ''
  showCreateModal.value = true
}

watch(
  () => props.roleToEdit,
  (newVal) => {
    if (newVal) {
      form.name = newVal.name;
      form.id = newVal.id;
      showCreateModal.value = true;
    } else {
      form.reset('name', 'id');
    }
  }
);

const submit = () => {
  isSubmit.value = true;
  if (form.id) {
    form.put(`/roles/${form.id}`, {
      onSuccess: () => {
        form.reset();
        isSubmit.value = false;
        showCreateModal.value = false;
      },
      onError: () => {
        isSubmit.value = false;
      },
    });
  } else {
    form.post('/roles', {
      onSuccess: () => {
        form.reset();
        isSubmit.value = false;
        showCreateModal.value = false;
      },
      onError: () => {
        isSubmit.value = false;
      },
    });
  }
};

const editRole = (role) => {
  form.name = role.name;
  form.id = role.id;
  showCreateModal.value = true;
};

const confirmDelete = (id) => {
  Swal.fire({
    title: 'Are you sure?',
    text: 'This action cannot be undone!',
    icon: 'warning',
    showCancelButton: true,
    confirmButtonColor: '#d33',
    cancelButtonColor: '#3085d6',
    confirmButtonText: 'Delete',
  }).then((result) => {
    if (result.isConfirmed) {
      router.delete(`/roles/${id}`)
      Swal.fire('Deleted!', 'Role has been deleted.', 'success')
    }
  })
}

const applyFilter = () => {
  // filteredRoles is reactive via computed
};

const resetFilter = () => {
  filterName.value = '';
};
</script>
