<template>
  <Head title="Products" />
  <CustomLayout>
    <!-- Header & Breadcrumbs -->
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('product') }}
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

    <!-- Controls -->
    <div class="box">
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('productList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button v-if="can('product-add')" @click.prevent="openCreateModal" class="ti-btn ti-btn-primary-full py-2 px-3 font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <button @click.prevent="showFilter = !showFilter"
            class="ti-btn ti-btn-info-full py-2 px-3 font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- Filter Panel -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-5 gap-4">
              <div>
                <label class="form-label">Branch</label>
                <Multiselect v-model="filterBranch" :options="branches" label="label" track-by="id"
                  @input="applyFilter" />
              </div>
              <div>
                <label class="form-label ">Type</label>
                <Multiselect v-model="filterType" :options="types" label="label" track-by="id" />
              </div>
              <div>
                <label class="form-label">Unit</label>
                <Multiselect v-model="filterUnit" :options="units" label="label" track-by="id" />
              </div>
              <div>
                <label class="form-label">Manufacturer</label>
                <Multiselect v-model="filterManufacturer" :options="manufacturers" label="label" track-by="id" />
              </div>
              <div>
                <label class="form-label">Brand</label>
                <Multiselect v-model="filterBrand" :options="brand" label="name" track-by="id" />
              </div>
              <div>
                <label class="form-label">Name</label>
                <input v-model="filter.product_name" type="text" class="form-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button @click="resetFilter" class="ti-btn ti-btn-success-full px-5 py-2 text-sm">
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
                <th class="text-start">SN</th>
                <th class="text-start">Name</th>
                <th class="text-start">Branch</th>
                <th class="text-start">Type</th>
                <th class="text-start">Unit</th>
                <th class="text-start">Manufacturer</th>
                <th class="text-start">Brand</th>
                <th class="flex justify-end">Action</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(p,index) in products" :key="p.id" class="border-b border-defaultborder hover:bg-gray-200 dark:hover:bg-gray-800">
                <td>{{ index+1 }}</td>
                <td>{{ p.product_name }}</td>
                <td>{{ findLabel(branches, p.branch_id) }}</td>
                <td>{{ findLabel(types, p.product_type_id) }}</td>
                <td>{{ findLabel(units, p.product_unit_id) }}</td>
                <td>{{ findLabel(manufacturers, p.product_manuf_id) }}</td>
                <td>{{ p.brand?.name }}</td>
                <td class="flex justify-end gap-2">
                  <button v-if="can('product-edit')"  @click="openEditModal(p)" class="ti-btn ti-btn-sm ti-btn-warning">
                    <i class="ri-edit-line"></i>
                  </button>
                  <Alert v-if="can('product-delete')"  @confirm="deleteData(p.id)" title="Delete" text="Are you sure?" confirm-button-text="Delete">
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

    <!-- Create/Edit Modal -->
    <MyModal size="lg" v-model="showCreateModal" :title="editing ? 'Edit Product' : 'Add Product'"
      :submit="editing ? submitEditForm : submitCreateForm" :submitBtn="true" :closeBtn="true" :loading="isSubmit">
      <div class="grid grid-cols-1 gap-4">
        <div>
          <label class="form-label">Branch</label>
          <Multiselect v-model="selectedBranch" :options="branches" label="label" track-by="id" />
        </div>
        <div>
          <label class="form-label  required">Name</label>
          <input required v-model="form.product_name" type="text" class="form-control" />
        </div>
        <div>
          <label class="form-label  required">Type</label>
          <Multiselect required v-model="selectedType" :options="types" label="label" track-by="id" />
        </div>
        <div>
          <label class="form-label">Unit</label>
          <Multiselect v-model="selectedUnit" :options="units" label="label" track-by="id" />
        </div>
        <div>
          <label class="form-label">Brand</label>
          <div class="flex">
          <Multiselect v-model="selectedBrand" :options="brand" label="name" track-by="id" />
        <button class="ti-btn ti-btn-primary" @click="brandModal.openModal()">+</button>
          
          </div>
           <BrandModal ref="brandModal" @saved="onSaved" />
        </div>
        <div>
          <label class="form-label">Manufacturer</label>
          <Multiselect v-model="selectedManufacturer" :options="manufacturers" label="label" track-by="id" />
        </div>

        <div>
          <label class="form-label">Detail</label>
          <input v-model="form.product_detail" type="text" class="form-control" />
        </div>
        <div>
          <label class="form-label">Weight</label>
          <input v-model="form.product_weight" type="number" class="form-control" />
        </div>
        <div>
          <label class="form-label">Color</label>
          <input v-model="form.product_color" type="text" class="form-control" />
        </div>
        <div>
          <label class="form-label">Warranty</label>
          <select v-model="form.product_waranty" class="form-control">
            <option :value="1">Yes</option>
            <option :value="0">No</option>
          </select>
        </div>
        <div v-if="form.product_waranty">
          <label class="form-label">Warranty Duration</label>
          <input v-model="form.proudct_warnaty_duration" type="text" class="form-control" />
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch } from 'vue'
import { router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import Alert from '@/Components/Alert.vue'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import { Head } from '@inertiajs/vue3';
import { usePage } from '@inertiajs/vue3';
import BrandModal from '@/Components/BrandModal.vue'


const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  products: Object,
  branches: Array,
  types: Array,
  units: Array,
  manufacturers: Array,
  brand: Array,
})

const showFilter = ref(false)
const showCreateModal = ref(false)
const isSubmit = ref(false)
const editing = ref(false)
const brandModal = ref(null)

// Separate refs for Multiselects in filter
const filterBranch = ref(null)
const filterType = ref(null)
const filterUnit = ref(null)
const filterManufacturer = ref(null)
const filterBrand = ref(null)


// Separate refs for Multiselects in form
const selectedBranch = ref(null)
const selectedType = ref(null)
const selectedUnit = ref(null)
const selectedManufacturer = ref(null)
const selectedBrand = ref(null)

const filter = reactive({
  branch_id: null,
  brand_id: null,
  product_type_id: null,
  product_unit_id: null,
  product_manuf_id: null,
  product_name: ''
})

const form = reactive({
  id: null,
  branch_id: null,
  brand_id: null,
  product_type_id: null,
  product_unit_id: null,
  product_manuf_id: null,
  product_name: '',
  product_detail: '',
  product_weight: '',
  product_color: '',
  product_waranty: 0,
  proudct_warnaty_duration: ''
})

// Watchers for filter Multiselects
watch(filterBranch, (val) => {
  filter.branch_id = val?.id || null
  //applyFilter()
})
watch(filterType, (val) => {
  filter.product_type_id = val?.id || null
  //applyFilter()
})
watch(filterUnit, (val) => {
  filter.product_unit_id = val?.id || null
  //applyFilter()
})
watch(filterManufacturer, (val) => {
  filter.product_manuf_id = val?.id || null
  //applyFilter()
})
watch(filterBrand, (val) => {
  filter.brand_id = val?.id || null
  //applyFilter()
})



// Watchers for form Multiselects
watch(selectedBranch, (val) => {
  form.branch_id = val?.id || null
})
watch(selectedType, (val) => {
  form.product_type_id = val?.id || null
})
watch(selectedUnit, (val) => {
  form.product_unit_id = val?.id || null
})
watch(selectedManufacturer, (val) => {
  form.product_manuf_id = val?.id || null
})
watch(selectedBrand, (val) => {
  form.brand_id = val?.id || null
})


const onSaved = (brand) => {
  //console.log(brand.brand)
  //selectedBrand.value = brand.brand
  console.log(brand)
  props.brand.push(brand)

selectedBrand.value = brand
}
//const onSaved = (brand) => {
//  console.log(brand)
//  props.brand.data.unshift(brand) // instantly shows new brand in table
//}
function applyFilter() {
  router.get(route('products.index'), filter, { preserveState: true, replace: true })
}

function resetFilter() {
  filterBranch.value = null
  filterType.value = null
  filterUnit.value = null
  filterManufacturer.value = null
  filterBrand.value = null
  Object.assign(filter, { branch_id: null, brand_id:null, product_type_id: null, product_unit_id: null, product_manuf_id: null, product_name: '' })
  applyFilter()
}

function findLabel(list, id) {
  const item = list.find(i => i.id === id)
  return item ? item.label : '-'
}

function openCreateModal() {
  editing.value = false
  showCreateModal.value = true
  selectedBranch.value = null
  selectedType.value = null
  selectedUnit.value = null
  selectedManufacturer.value = null
  selectedBrand.value = null
  Object.assign(form, { id: null, branch_id: null, brand_id:null, product_type_id: null, product_unit_id: null, product_manuf_id: null, product_name: '', product_detail: '', product_weight: '', product_color: '', product_waranty: 0, proudct_warnaty_duration: '' })
}

function openEditModal(p) {
  editing.value = true
  Object.assign(form, p)
  selectedBranch.value = props.branches.find(b => b.id === p.branch_id) || null
  selectedType.value = props.types.find(t => t.id === p.product_type_id) || null
  selectedUnit.value = props.units.find(u => u.id === p.product_unit_id) || null
  selectedManufacturer.value = props.manufacturers.find(m => m.id === p.product_manuf_id) || null
  selectedBrand.value = props.brand.find(m => m.id === p.brand_id) || null
  showCreateModal.value = true
}

function submitCreateForm() {
  isSubmit.value = true
  router.post(route('products.store'), form, {
    onFinish: () => { isSubmit.value = false; showCreateModal.value = false }
  })
}

function submitEditForm() {
  isSubmit.value = true
  router.put(route('products.update', form.id), form, {
    onFinish: () => { isSubmit.value = false; showCreateModal.value = false }
  })
}

function deleteData(id) {
  router.delete(route('products.destroy', id))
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

.slide-fade-enter-to,
.slide-fade-leave-from {
  opacity: 1;
  transform: translateY(0);
}
</style>