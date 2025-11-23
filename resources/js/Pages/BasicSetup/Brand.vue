<template>

  <Head title="Brand Setup" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <h3 class="text-lg font-semibold">Brand List</h3>
    </div>

    <div class="box custom-box">
      <div class="box-header flex justify-between">
        <!--<div class="box-title">-->
        <div class="box-title text-lg font-semibold">{{ $t('brandList') }}</div>
        <button @click.prevent="openCreateModal" type="button" class="ti-btn ti-btn-dark font-medium text-sm">
          <i class="ti ti-plus"></i>
        </button>
        <!--</div>-->
      </div>
      <div class="box-body">

        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-black/10 dark:bg-white/10 dark:text-white">
              <tr class="">
                <th>SN</th>
                <th>Brand Name</th>
                <th class="text-end">Actions</th>
              </tr>
            </thead>

            <tbody>
              <tr v-for="(brand, index) in brands.data" :key="brand.id">
                <td>{{ ((brands.current_page - 1) * brands.per_page) + (index + 1) }}</td>
                <td>{{ brand.name }}</td>

                <td class="text-end">
                  <button class="ti-btn ti-btn-warning ti-btn-sm mr-2" @click="openEditModal(brand)">
                    <i class="ri-edit-line"></i>
                  </button>

                  <button class="ti-btn ti-btn-danger ti-btn-sm" @click="deleteBrand(brand.id)">
                    <i class="ri-delete-bin-line"></i>
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <Pagination :links="brands.links" :from="brands.from" :to="brands.to" :total="brands.total"
          :prev_page_url="brands.prev_page_url" :next_page_url="brands.next_page_url" :perPage="filter.per_page"
          @change-page="goToPage" @change-per-page="changePerPage" />

      </div>
    </div>

    <!-- CREATE Brand -->
    <MyModal v-model="showCreateModal" title="Create Brand" :submit="storeBrand" :submitBtn="true" :closeBtn="true"
      :loading="isSubmit" size="sm">

      <label class="form-label required">Brand Name</label>
      <input v-model="createForm.name" type="text" class="form-control" required>

    </MyModal>

    <!-- EDIT Brand -->
    <MyModal v-model="showEditModal" title="Edit Brand" :submit="updateBrand" :submitBtn="true" :closeBtn="true"
      :loading="isSubmit" size="sm">

      <label class="form-label required">Brand Name</label>
      <input v-model="editForm.name" type="text" class="form-control" required>

    </MyModal>

  </CustomLayout>
</template>


<script setup>
import { ref, reactive } from "vue";
import { Head, router } from "@inertiajs/vue3";
import CustomLayout from "@/Layouts/CustomLayout.vue";
import MyModal from "@/Components/MyModal.vue";
import Pagination from "@/Components/Pagination.vue";

const props = defineProps({
  brands: Object, // ✅ Laravel pagination data
  filters: Object,
});

// UI state
const showCreateModal = ref(false);
const showEditModal = ref(false);
const isSubmit = ref(false);

const errors = reactive({});
const filter = reactive({
  per_page: props.brands.per_page || 50
});

// FORM Create
const createForm = reactive({
  name: "",
});

// FORM Edit
const editForm = reactive({
  id: null,
  name: "",
});

// Create
function openCreateModal() {
  Object.assign(createForm, { name: "" });
  showCreateModal.value = true;
}

function storeBrand() {
  isSubmit.value = true;
  router.post("/brands", createForm, {
    onSuccess: () => {
      showCreateModal.value = false;
    },
    onFinish: () => {
      isSubmit.value = false;
    }
  });
}

// Edit
function openEditModal(brand) {
  Object.assign(editForm, {
    id: brand.id,
    name: brand.name,
  });
  showEditModal.value = true;
}

function updateBrand() {
  isSubmit.value = true;
  router.put(`/brands/${editForm.id}`, editForm, {
    onSuccess: () => {
      showEditModal.value = false;
    },
    onFinish: () => {
      isSubmit.value = false;
    }
  });
}

// Delete
function deleteBrand(id) {
  if (!confirm("Are you sure?")) return;
  router.delete(`/brands/${id}`);
}

// Pagination
const goToPage = (url) => {
  if (!url) return;
  router.get(url, filter);
};

const changePerPage = (newPerPage) => {
  filter.per_page = newPerPage;
  goToPage("/brands");
};
</script>
