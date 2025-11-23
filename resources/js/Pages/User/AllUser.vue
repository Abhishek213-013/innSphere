<template>
  <Head title="User Management" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('userManagement') }}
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
            href="/damage">{{ $t('expenseVoucherPayment') }}
          </a>
        </li>
      </ol>
    </div>

    <div class="box">
      <div class="box-header justify-between items-center flex">
        <div class="box-title text-lg font-semibold">User List</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('user-add')"  @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i> 
          </button>
          <!--<button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i> Filter
          </button>-->
        </div>
      </div>
      <div class="box-body">
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th>SN</th>
                <th>Name</th>
                <th>Email</th>
                <th>Current Role</th>
                <th class="flex justify-end">Actions</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(user,index) in allUsers" :key="index" class="border-b hover:bg-gray-50">
                <td>{{ index + 1 }}</td>
                <td>{{ user.name }}</td>
                <td>{{ user.email }}</td>
                <td>{{ user.role }}</td>
                <td class="flex justify-end gap-2 no-print">
                <!--v-if="can('user-edit')"-->
                  <button  v-if="can('user-edit')"  @click="openChangeRoleModal(user)" class="ti-btn ti-btn-sm ti-btn-info">
                    <i class="ri-edit-line"></i>
                  </button>
                </td>
              </tr>
              <tr v-if="allUsers.length === 0">
                <td colspan="5" class="text-center py-4">No users found.</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Change Role Modal -->
    <MyModal v-model="showChangeRoleModal" title="Change Role" :submit="submitChangeRole" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit">
      <div class="mb-3">
        <label class="form-label">Select Role</label>
        <div class="space-y-2">
          <div v-for="role in allRoles" :key="role.id" class="flex items-center">
            <input v-model="selectedRole" :value="role.name" type="radio" :id="'role-' + role.id" class="form-radio" />
            <label :for="'role-' + role.id" class="ml-2">{{ role.name }}</label>
          </div>
        </div>
        <span v-if="errors.role" class="text-red-500 text-sm">{{ errors.role }}</span>
      </div>
    </MyModal>

    <!-- Create User Modal -->
    <MyModal v-model="showCreateModal" title="Add New User" :submit="submitCreateForm" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit">
      <div class="mb-3">
        <label class="form-label">Name</label>
        <input v-model="createForm.name" type="text" class="form-control" :class="{ 'border-red-500': errors.name }" />
        <span v-if="errors.name" class="text-red-500 text-sm">{{ errors.name }}</span>
      </div>
      <div class="mb-3">
        <label class="form-label">Branch</label>
        <Multiselect v-model="selectedBranch" :options="branch" label="branch_name" track-by="id" />
      </div>
      <div class="mb-3">
        <label class="form-label">Email</label>
        <input v-model="createForm.email" type="email" class="form-control"
          :class="{ 'border-red-500': errors.email }" />
        <span v-if="errors.email" class="text-red-500 text-sm">{{ errors.email }}</span>
      </div>
      <div class="mb-3">
        <label class="form-label">Password</label>
        <input v-model="createForm.password" type="password" class="form-control"
          :class="{ 'border-red-500': errors.password }" />
        <span v-if="errors.password" class="text-red-500 text-sm">{{ errors.password }}</span>
      </div>
      <div class="mb-3">
        <label class="form-label">Role</label>
        <select v-model="createForm.role" class="form-control" :class="{ 'border-red-500': errors.role }">
          <option value="" disabled>Select Role</option>
          <option v-for="role in allRoles" :key="role.id" :value="role.name">{{ role.name }}</option>
        </select>
        <span v-if="errors.role" class="text-red-500 text-sm">{{ errors.role }}</span>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, onMounted, watch } from 'vue'
import { useForm,usePage} from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import axios from 'axios'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'



const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions?.includes(perm)

const props = defineProps({
  allUsers: Array,
  branch: Array,
})

const allRoles = ref([])
const showCreateModal = ref(false)
const showChangeRoleModal = ref(false)
const isSubmit = ref(false)
const errors = ref({})
const selectedUser = ref(null)
const selectedBranch = ref(null)
const selectedRole = ref('')

const createForm = useForm({
  name: '',
  email: '',
  password: '',
  role: '',
  branch_id: '',
})

const getAllRoles = async () => {
  try {
    const res = await axios.get('/all-role')
    allRoles.value = res.data.roles
  } catch (error) {
    console.error('Error fetching roles:', error)
  }
}

const openChangeRoleModal = (user) => {
  selectedUser.value = user
  selectedRole.value = user.role
  errors.value = {}
  showChangeRoleModal.value = true
}

const submitChangeRole = async () => {
  if (!selectedRole.value) {
    errors.value = { role: 'Please select a role' }
    return
  }

  isSubmit.value = true
  errors.value = {}

  try {
    const res = await axios.put(`/users/${selectedUser.value.id}/role`, { role: selectedRole.value })
    const userToUpdate = props.allUsers.find(u => u.id === selectedUser.value.id)
    if (userToUpdate) {
      userToUpdate.role = selectedRole.value
    }
    showChangeRoleModal.value = false
  } catch (error) {
    if (error.response?.status === 422) {
      errors.value = error.response.data.errors
    } else {
      errors.value = { role: 'Failed to update role' }
    }
  } finally {
    isSubmit.value = false
  }
}

const submitCreateForm = async () => {
  isSubmit.value = true
  errors.value = {}

  try {
    const res = await axios.post('/users', createForm.data())
    props.allUsers.push(res.data.user)
    showCreateModal.value = false
    createForm.reset()
  } catch (error) {
    if (error.response?.status === 422) {
      errors.value = error.response.data.errors
    }
  } finally {
    isSubmit.value = false
  }
}

const deleteUser = async (userId) => {
  if (confirm('Are you sure you want to delete this user?')) {
    try {
      await axios.delete(`/users/${userId}`)
      const index = props.allUsers.findIndex(u => u.id === userId)
      if (index !== -1) {
        props.allUsers.splice(index, 1)
      }
    } catch (error) {
      console.error('Error deleting user:', error)
    }
  }
}

const openCreateModal = () => {
  createForm.reset()
  errors.value = {}
  selectedBranch.value = null;
  showCreateModal.value = true
}

watch(selectedBranch, (val) => {
  createForm.branch_id = val?.id || null
})
onMounted(() => {
  getAllRoles()
})
</script>
