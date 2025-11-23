<template>
  <Head title="Product Category" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3 class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('productCategory') }}
        </h3>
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
            href="/company-setup">{{ $t('companySetup') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/shades">{{ $t('shades') }}
          </a>
        </li>
      </ol>
    </div>

    <div class="box">
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('productCategoryList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button v-if="can('product-type-add')"  @click.prevent="openCreateModal" type="button" class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <!--<button @click.prevent="showFilter = !showFilter" type="button" class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>-->
        </div>
      </div>

      <div class="box-body">
        <!-- Filter -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Category Name</label>
                <input v-model="filter.name" type="text" class="form-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button class="ti-btn ti-btn-primary px-5 py-2 text-sm" @click="filterData">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button class="ti-btn ti-btn-success-full px-5 py-2 text-sm" @click="resetFilter">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
            </div>
          </div>
        </transition>

        <!-- Table -->
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th class="text-start">Name</th>
                <th class="text-start">Note</th>
                <th class="text-start">Created On</th>
                <th class="text-start">Status</th>
                <th class="flex justify-end">Action</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="item in productCategories" :key="item.id" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                <td>{{ item.product_category_name }}</td>
                <td>{{ item.product_category_note }}</td>
                <td>{{ format(item.created_at, 'dd MMM yyyy') }}</td>
                <td>
                  <span :class="item.status === 1 ? 'badge bg-outline-primary' : 'badge bg-outline-danger'">
                    {{ item.status === 1 ? 'Active' : 'Inactive' }}
                  </span>
                </td>
                <td class="flex justify-end gap-2">
                  <button  v-if="can('product-type-edit')" @click="openEditModal(item)" class="ti-btn ti-btn-sm ti-btn-warning">
                    <i class="ri-edit-line"></i>
                  </button>
                  <Alert v-if="can('product-type-delete')" @confirm="deleteData(item.id)" title="Delete" text="Are you sure?" confirm-button-text="Delete">
                    <button class="ti-btn ti-btn-sm ti-btn-danger">
                      <i class="ri-delete-bin-line"></i>
                    </button>
                  </Alert>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Create Modal -->
    <MyModal v-model="showCreateModal" title="Add Product Category" :submit="submitCreateForm" :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="mb-3">
        <label class="form-label">Category Name</label>
        <input v-model="createForm.product_category_name" type="text" class="form-control" />
      </div>
      <div class="mb-3">
        <label class="form-label">Note</label>
        <input v-model="createForm.product_category_note" type="text" class="form-control" />
      </div>
    </MyModal>

    <!-- Edit Modal -->
    <MyModal v-model="showEditModal" title="Edit Product Category" :submit="submitEditForm" :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="mb-3">
        <label class="form-label">Category Name</label>
        <input v-model="editForm.product_category_name" type="text" class="form-control" />
      </div>
      <div class="mb-3">
        <label class="form-label">Note</label>
        <input v-model="editForm.product_category_note" type="text" class="form-control" />
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { router } from '@inertiajs/vue3'
import { format } from 'date-fns'
import Alert from '@/Components/Alert.vue'
import MyModal from '@/Components/MyModal.vue'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import { Head } from '@inertiajs/vue3';
import { usePage } from '@inertiajs/vue3'

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  productCategories: Array,
})

const showFilter = ref(false)
const showCreateModal = ref(false)
const showEditModal = ref(false)
const isSubmit = ref(false)
const filter = reactive({ name: '' })

const createForm = reactive({
  product_category_name: '',
  product_category_note: ''
})

const editForm = reactive({
  id: null,
  product_category_name: '',
  product_category_note: ''
})

function openCreateModal() {
  showCreateModal.value = true
  createForm.product_category_name = ''
  createForm.product_category_note = ''
}

function openEditModal(item) {
  showEditModal.value = true
  editForm.id = item.id
  editForm.product_category_name = item.product_category_name
  editForm.product_category_note = item.product_category_note
}

function submitCreateForm() {
  isSubmit.value = true
  router.post(route('product-category.store'), createForm, {
    onSuccess: () => {
      showCreateModal.value = false
      isSubmit.value = false
    },
    onError: () => isSubmit.value = false
  })
}

function submitEditForm() {
  isSubmit.value = true
  router.put(route('product-category.update', editForm.id), editForm, {
    onSuccess: () => {
      showEditModal.value = false
      isSubmit.value = false
    },
    onError: () => isSubmit.value = false
  })
}

function deleteData(id) {
  router.delete(route('product-category.destroy', id))
}

function filterData() {
  // Optional: Send filter via router.get() if server-side
}

function resetFilter() {
  filter.name = ''
}
</script>

<style scoped>
.slide-fade-enter-active,
.slide-fade-leave-active {
  transition: all 0.3s ease;
}
.slide-fade-enter-from,
.slide-fade-leave-to {
  opacity: 0;
  transform: translateY(-10px);
}
</style>
