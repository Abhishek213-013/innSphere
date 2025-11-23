<script setup>
import { ref, watch } from 'vue'
import { useForm, router, Head, Link } from '@inertiajs/vue3'
import AuthenticatedLayout from '@/Layouts/AuthenticatedLayout.vue'
import CustomLayout from '@/Layouts/CustomLayout.vue'

const props = defineProps({
  permissions: Array,
  permissionToEdit: Object,
  flash: Object,
})

const isEditing = ref(false)

const form = useForm({
  name: props.permissionToEdit?.name || '',
  id: props.permissionToEdit?.id || null,
})

watch(
  () => props.permissionToEdit,
  (newVal) => {
    if (newVal) {
      form.name = newVal.name
      form.id = newVal.id
      isEditing.value = true
    } else {
      form.reset('name', 'id')
      isEditing.value = false
    }
  }
)

const submit = () => {
  if (isEditing.value && form.id) {
    form.put(`/permissions/${form.id}`, {
      onSuccess: () => {
        form.reset()
        isEditing.value = false
      },
    })
  } else {
    form.post('/permissions', {
      onSuccess: () => form.reset(),
    })
  }
}

const editPermission = (permission) => {
  form.name = permission.name
  form.id = permission.id
  isEditing.value = true
}

const cancelEdit = () => {
  form.reset()
  isEditing.value = false
}

const deletePermission = (id) => {
  if (confirm('Are you sure you want to delete this permission?')) {
    router.delete(`/permissions/${id}`)
  }
}
</script>

<template>
  <Head title="Permission" />
  <div>
    <Head title="Manage Permissions" />

    <CustomLayout>
      <template #header>
        <div class="flex items-center justify-between">
          <h2 class="text-xl font-semibold leading-tight text-gray-800">Manage Permissions</h2>
          <Link
            href="/permissions/create"
            class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition"
          >
            Create Permission
          </Link>
        </div>
      </template>

      <div class="py-12 max-w-7xl mx-auto sm:px-6 lg:px-8">
        <div v-if="flash?.success" class="bg-green-100 text-green-700 p-2 mb-4 rounded">
          {{ flash.success }}
        </div>


        <form @submit.prevent="submit" class="mb-6">
          <div class="flex items-center gap-4">
            <input
              v-model="form.name"
              type="text"
              placeholder="Permission Name"
              class="border border-gray-300 px-4 py-2 rounded w-full"
              :class="{ 'border-red-500': form.errors.name }"
            />
            <button
              type="submit"
              class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition"
            >
              {{ isEditing ? 'Update' : 'Add' }}
            </button>
            <button
              v-if="isEditing"
              @click.prevent="cancelEdit"
              type="button"
              class="text-gray-500 hover:underline"
            >
              Cancel
            </button>
          </div>
          <div v-if="form.errors.name" class="text-red-500 text-sm mt-1">{{ form.errors.name }}</div>
        </form>


        <div class="overflow-hidden bg-white shadow-sm sm:rounded-lg table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                <th
                  scope="col"
                  class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider"
                >
                  Permission Name
                </th>
                <th scope="col" class="relative px-6 py-3">
                  <span class="sr-only">Edit</span>
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="permission in permissions" :key="permission.id">
                <td class="whitespace-nowrap px-6 py-4 text-sm font-medium text-gray-900">
                  {{ permission.name }}
                </td>
                <td class="whitespace-nowrap px-6 py-4 text-right text-sm font-medium">
                  <button
                    @click="editPermission(permission)"
                    class="text-indigo-600 hover:text-indigo-900 mr-4"
                  >
                    Edit
                  </button>
                  <button
                    @click="deletePermission(permission.id)"
                    class="text-red-600 hover:text-red-900"
                  >
                    Delete
                  </button>
                </td>
              </tr>
              <tr v-if="permissions.length === 0">
                <td colspan="2" class="p-6 text-center text-gray-500">No permissions found.</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </CustomLayout>
  </div>
</template>
