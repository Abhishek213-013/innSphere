<script setup>
import { Head } from '@inertiajs/vue3';
import { ref } from 'vue';
import { useForm, router } from '@inertiajs/vue3';
import Accordion from '@/Components/MyAccordion.vue';
import Alert from '@/Components/Alert.vue';
import MyModal from '@/Components/MyModal.vue';
import CustomLayout from '@/Layouts/CustomLayout.vue';

defineProps({ modules: Array });

const showModuleModal = ref(false);
const showSubmoduleModal = ref(false);
const showPermissionModal = ref(false);

const editingModule = ref(null);
const editingSubmodule = ref(null);

const selectedModuleId = ref(null);
const selectedSubmoduleId = ref(null);

const moduleForm = useForm({ title: '', description: '' });
const submoduleForm = useForm({ title: '', description: '', module_id: null });
const permissionForm = useForm({ name: '', guard_name: 'web' });

const isSubmitting = ref(false);

const openModuleModal = (module = null) => {
  //alert(module)
  editingModule.value = module;
  if (module) {
    moduleForm.title = module.title;
    moduleForm.description = module.description;
  } else {
    moduleForm.reset();
  }
  showModuleModal.value = true;
};

const openSubmoduleModal = (moduleId, submodule = null) => {
  alert(moduleId)
  editingSubmodule.value = submodule;
  selectedModuleId.value = moduleId;
  submoduleForm.module_id = moduleId;

  if (submodule) {
    submoduleForm.title = submodule.title;
    submoduleForm.description = submodule.description;
  } else {
    submoduleForm.reset({ title: '', description: '', module_id: moduleId });
  }
  showSubmoduleModal.value = true;
};

const openPermissionModal = (submoduleId) => {
  selectedSubmoduleId.value = submoduleId;
  permissionForm.reset();
  showPermissionModal.value = true;
};

const saveModule = () => {
  const routeName = editingModule.value ? 'modules.update' : 'modules.store';
  //alert(routeName)
  const method = editingModule.value ? 'put' : 'post';
  isSubmitting.value = true;

  moduleForm[method](route(routeName, editingModule.value?.id), {
    onSuccess: () => {
      showModuleModal.value = false;
      editingModule.value = null;
    },
    onFinish: () => {
      isSubmitting.value = false;
    }
  });
};

const deleteModule = (id) => {
  router.delete(route('modules.destroy', id));
};

const saveSubmodule = () => {
  const method = editingSubmodule.value ? 'put' : 'post';
  const routeName = editingSubmodule.value ? route('submodules.update', editingSubmodule.value.id) : route('submodules.store');
  isSubmitting.value = true;

  submoduleForm[method](routeName, {
    onSuccess: () => {
      showSubmoduleModal.value = false;
      editingSubmodule.value = null;
    },
    onFinish: () => {
      isSubmitting.value = false;
    }
  });
};

const deleteSubmodule = (id) => {
  router.delete(route('submodules.destroy', id));
};

const createPermission = () => {
  isSubmitting.value = true;
  permissionForm.post(route('permissions.store', selectedSubmoduleId.value), {
    onSuccess: () => {
      showPermissionModal.value = false;
    },
    onFinish: () => {
      isSubmitting.value = false;
    }
  });
};
</script>

<template>

  <Head title="Module & Submodule Setup" />
  <CustomLayout>
    <div class="p-0">
      <div class="block justify-between page-header md:flex no-print">
        <div>
          <h3
            class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
            {{ $t('moduleAndSubModuleSetup') }}
          </h3>
        </div>
        <ol class="flex items-center whitespace-nowrap min-w-0">
          <li class="text-[0.813rem] ps-[0.5rem]">
            <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/dashboard">
              {{ $t('dashboard') }}
              <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
            </a>
          </li>
          <li class="text-[0.813rem] ps-[0.5rem]">
            <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
              href="/purchase-returns">{{ $t('purchaseReturn') }}
              <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
            </a>
          </li>
          <li class="text-[0.813rem] ps-[0.5rem]">
            <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
              href="/purchase_invoices">{{ $t('purchaseInvoice') }}
            </a>
          </li>
        </ol>
      </div>

      <div class="box custom-box mt-4">
        <div class="box-header justify-between items-center no-print">
          <div class="box-title text-lg font-semibold">{{ $t('addModule') }}</div>
          <div class="prism-toggle flex gap-2">
            <button @click.prevent="() => openModuleModal()" type="button"
              class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
              <i class="ti ti-plus text-[0.8rem]"></i>
            </button>
            <!--<button @click.prevent="showFilter = !showFilter" type="button"
              class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
              <i class="ti ti-filter text-[0.8rem]"></i>
            </button>-->
            <button @click.prevent="printOp" type="button"
              class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
              <i class="ti ti-printer text-[0.8rem]"></i>
            </button>
          </div>
        </div>
        <div class="box-body">
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full">
              <!--<thead>
                <tr class="border-b border-defaultborder">
                  <th>Module Title</th>
                </tr>
              </thead>-->
              <tbody>
                <tr v-for="module in modules" :key="module.id" class="border-b border-defaultborder">
                  <td>
                    <Accordion>
                      <template #title>
                        <div class="flex justify-between w-full">
                          <div class="flex w-full">
                            {{ module.title }}
                            <svg :class="{ 'rotate-180': isOpen }" class="w-4 h-4 transition-transform duration-300"
                              fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                              <path d="M19 9l-7 7-7-7" />
                            </svg>
                          </div>
                          <div class="flex">
                            <button @click="openModuleModal(module)" class="ti-btn ti-btn-sm ti-btn-info">
                              <i class="ri-edit-line"></i>
                            </button>
                            <Alert @confirm="() => deleteModule(module.id)" title="Delete Module"
                              text="Are you sure you want to delete this module?">
                              <button type="button" class="ti-btn ti-btn-sm ti-btn-danger">
                                <i class="ri-delete-bin-line"></i>
                              </button>
                            </Alert>
                            <button @click.prevent="openSubmoduleModal(module.id)"
                              class="ti-btn ti-btn-sm ti-btn-primary">
                              + 
                            </button>

                          </div>
                        </div>
                      </template>
                      <template #content>
                        <div v-for="sub in module.submodules" :key="sub.id" class="mb-2">
                          <div class="flex justify-between items-center">
                            <div>
                              <strong>{{ sub.title }}</strong> - <small>{{ sub.description }}</small>
                            </div>
                            <div class="flex space-x-2">
                              <button @click="openSubmoduleModal(module.id, sub)" class="ti-btn ti-btn-sm ti-btn-info">
                                <i class="ri-edit-line"></i>
                              </button>
                              <Alert @confirm="() => deleteSubmodule(sub.id)" title="Delete Submodule"
                                text="Are you sure you want to delete this submodule?">
                                <button type="button" class="ti-btn ti-btn-sm ti-btn-danger">
                                  <i class="ri-delete-bin-line"></i>
                                </button>
                              </Alert>
                              <button @click="openPermissionModal(sub.id)" class="text-purple-600 text-sm underline">+
                                Permission</button>
                            </div>
                          </div>
                          <div v-if="sub.permissions && sub.permissions.length" class="ml-4 mt-2">
                            <span v-for="permission in sub.permissions" :key="permission.id"
                              class="inline-block mr-2 mb-1 px-2 py-1 bg-gray-200 rounded text-sm">
                              {{ permission.name }}
                            </span>
                          </div>
                        </div>
                        <!--<button @click="openSubmoduleModal(module.id)" class="text-green-600 text-sm underline mt-2">
                          + Add Submodule
                        </button>-->
                      </template>
                    </Accordion>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>

    <!-- Module Modal -->
    <MyModal v-model="showModuleModal" title="Module" :submit="saveModule" :submitBtn="true" :closeBtn="true"
      :loading="isSubmitting" size="sm">
      <!--{{editingModule}}-->
      <div class="mb-3">
        <label class="form-label">Module Title</label>
        <input v-model="moduleForm.title" class="form-control" placeholder="Module Title" />
      </div>
      <div class="mb-3">
        <label class="form-label">Module Description</label>
        <textarea v-model="moduleForm.description" class="form-control" placeholder="Module Description" />
      </div>
    </MyModal>

    <!-- Submodule Modal -->
    <MyModal v-model="showSubmoduleModal" title="Submodule" :submit="saveSubmodule" :submitBtn="true" :closeBtn="true"
      :loading="isSubmitting" size="sm">
      <div class="mb-3">
        <label class="form-label">Submodule Title</label>
        <input v-model="submoduleForm.title" class="form-control" placeholder="Submodule Title" />
      </div>
      <div class="mb-3">
        <label class="form-label">Submodule Description</label>
        <textarea v-model="submoduleForm.description" class="form-control" placeholder="Submodule Description" />
      </div>
    </MyModal>

    <!-- Permission Modal -->
    <MyModal v-model="showPermissionModal" title="Create Permission" :submit="createPermission" :submitBtn="true"
      :closeBtn="true" :loading="isSubmitting" size="sm">
      <div class="mb-3">
        <label class="form-label">Permission Name</label>
        <input v-model="permissionForm.name" class="form-control" placeholder="Permission Name (e.g. view_users)" />
      </div>
    </MyModal>
  </CustomLayout>
</template>
