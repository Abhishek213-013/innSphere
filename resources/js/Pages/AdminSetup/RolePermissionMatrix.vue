<script setup>
import { ref } from 'vue';
import { Head } from '@inertiajs/vue3';
import axios from 'axios';
import CustomLayout from '@/Layouts/CustomLayout.vue';

const props = defineProps({
  roles: Array,
  permissions: Object, // grouped by submodule_id
  rolePermissionsMap: Object,
  flash: Object,
});

const updating = ref(false);

// Toggle single permission
const togglePermission = async (roleId, permissionId, currentValue) => {
  try {
    updating.value = true;
    await axios.post(route('role-permissions.update'), {
      role_id: roleId,
      permission_id: permissionId,
      value: !currentValue,
    });
    props.rolePermissionsMap[permissionId][roleId] = !currentValue;
  } catch (error) {
    alert('Failed to update permission');
  } finally {
    updating.value = false;
  }
};

// Toggle all permissions inside a submodule for one role
const toggleSubmodule = async (submoduleId, roleId, checked) => {
  try {
    updating.value = true;
    const subPermissions = props.permissions[submoduleId];

    const updates = subPermissions.map(p => ({
      id: p.id,
      value: checked,
    }));

    await axios.post(route('role-permissions.bulk-update'), {
      role_id: roleId,
      permissions: updates,
    });

    for (const perm of subPermissions) {
      props.rolePermissionsMap[perm.id][roleId] = checked;
    }
  } catch (error) {
    alert('Failed to update submodule permissions');
  } finally {
    updating.value = false;
  }
};

// Toggle all permissions for a given role
const toggleAll = async (roleId, checked) => {
  try {
    updating.value = true;

    const updates = [];
    for (const subPermissions of Object.values(props.permissions)) {
      for (const p of subPermissions) {
        updates.push({ id: p.id, value: checked });
      }
    }

    await axios.post(route('role-permissions.bulk-update'), {
      role_id: roleId,
      permissions: updates,
    });

    for (const subPermissions of Object.values(props.permissions)) {
      for (const p of subPermissions) {
        props.rolePermissionsMap[p.id][roleId] = checked;
      }
    }
  } catch (error) {
    alert('Failed to update all permissions');
  } finally {
    updating.value = false;
  }
};
</script>

<template>

  <Head title="RolePermission" />
  <CustomLayout>

    <!-- Page Header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3 class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 text-[1.125rem] font-semibold">
          Role-Permission Management
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary" href="#">
            Dashboard
            <i class="ti px-[0.5rem]">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary" href="#">
            Role-Permissions
          </a>
        </li>
      </ol>
    </div>

    <div class="box">
      <!-- Box Header -->
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Role-Permission Table</div>
      </div>

      <!-- Box Body -->
      <div class="box-body">
        <div class="overflow-auto border rounded">
          <table class="min-w-full border-collapse border border-gray-300 table-hover table-striped table-bordered">
            <thead class="bg-primary/20 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th class="p-2">Permission</th>
                <th v-for="role in roles" :key="role.id" class="border border-gray-300 p-2 text-center">
                  <div>{{ role.name }}</div>
                  <div>
                    <input type="checkbox" :checked="Object.values(rolePermissionsMap).every(p => p[role.id])"
                      :disabled="updating" @change="toggleAll(role.id, $event.target.checked)" />
                    <span class="text-xs ml-1">All</span>
                  </div>
                </th>
              </tr>
            </thead>
            <tbody>
              <template v-for="(subPermissions, submoduleId) in permissions" :key="submoduleId">
                <!-- Submodule Row -->
                <tr class="bg-gray-200 font-semibold">
                  <td class="border p-3">
                    {{ subPermissions?.[0]?.submodule_name }}
                  </td>
                  <td v-for="role in roles" :key="role.id" class="border p-3 text-center">
                    <input type="checkbox" :checked="subPermissions.every(p => rolePermissionsMap[p.id][role.id])"
                      :disabled="updating" @change="toggleSubmodule(submoduleId, role.id, $event.target.checked)" />
                    <span class="text-xs ml-1">All</span>
                  </td>
                </tr>

                <!-- Permission Rows -->
                <tr v-for="permission in subPermissions" :key="permission.id" class="hover:bg-gray-50">
                  <td class="border border-gray-300 p-2 pl-8 bg-white whitespace-nowrap">
                    • {{ permission.name }}
                  </td>
                  <td v-for="role in roles" :key="role.id" class="border border-gray-300 p-2 text-center">
                    <input type="checkbox" :checked="rolePermissionsMap[permission.id][role.id]" :disabled="updating"
                      @change="togglePermission(role.id, permission.id, rolePermissionsMap[permission.id][role.id])" />
                  </td>
                </tr>
              </template>
            </tbody>
          </table>
        </div>
      </div>

      <div class="box-footer hidden border-t-0 no-print"></div>
    </div>

  </CustomLayout>
</template>

<style scoped>
th.sticky,
td.sticky {
  position: sticky;
  left: 0;
  background: white;
  z-index: 10;
}
</style>
