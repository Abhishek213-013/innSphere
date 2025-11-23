<template>
  <Head title="CashAccount" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('cashAccount') }}</h3>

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
            href="/ac-heads">
            {{ $t('accountHead') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/transaction">
            {{ $t('transaction') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/ac-cash-account">
            {{ $t('cashAccount') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/ac-cash-book">{{ $t('cashBook') }}
          </a>
        </li>
      </ol>
    </div>

    <div class="box">
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('cashAccountList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button   v-if="can('cash-account-add')"  @click="openCreate" class="ti-btn py-2 px-3 ti-btn-primary-full text-sm">
            <i class="ti ti-plus"></i>
          </button>
          <button @click="showFilter = !showFilter" class="ti-btn py-2 px-3 ti-btn-info-full text-sm">
            <i class="ti ti-filter"></i>
          </button>
          <button type="button" class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Search</label>
                <Multiselect v-model="selectedTitleFilter" :options="titleOption" label="label" track-by="value"
                  placeholder="Select Title" />
              </div>
              <div>
                <label class="form-label">Branch</label>
                <Multiselect v-model="selectedBranchFilter" :options="branches" label="branch_name" track-by="id"
                  placeholder="Select Branch" class="" />
              </div>
            </div>
            <div class="flex justify-end gap-2 mt-4">
              <button @click="applyFilters" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
              <button @click="clearFilters" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Clear
              </button>
            </div>
          </div>
        </transition>

        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th class="text-start">Title</th>
                <th class="text-start">Branch</th>
                <th class="text-start">Created</th>
                <th class="text-start">Status</th>
                <th class="text-start">Action</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="item in acCashAccount.data" :key="item.id" class="border-b border-defaultborder">
                <td>{{ item.cash_account_title }}</td>
                <td>{{ item.branch?.branch_name || '-' }}</td>
                <td>{{ format(new Date(item.created_at), 'dd, MMM yyyy') }}</td>
                <td>
                  <span :class="item.status === 1 ? 'badge bg-outline-success' : 'badge bg-outline-secondary'">
                    {{ item.status === 1 ? 'Active' : 'Inactive' }}
                  </span>
                </td>
                <td>
                  <button  v-if="can('cash-account-edit')"  @click="openEdit(item)" class="ti-btn ti-btn-sm ti-btn-info">
                    <i class="ri-edit-line"></i>
                  </button>
                  <Alert  v-if="can('cash-account-delete')"  @confirm="deleteData(item.id)" title="Delete" text="Are you sure?"
                    confirm-button-text="Delete">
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
    <MyModal v-model="showModal" :submit="submitForm" :submitBtn="true" :loading="isSubmitting"
      :title="form.id ? 'Edit Account' : 'Create Account'">
      <div class="mb-3">
        <label class="form-label">Title</label>
        <select required v-model="form.cash_account_title" class="form-control">
          <option value="">Select Title</option>
          <option value="main_cash">Main Cash</option>
          <option value="patty_cash">Patty Cash</option>
          <option value="counter_cash">Counter Cash</option>
        </select>
      </div>
      <div class="mb-3">
        <label class="form-label">Branch</label>
        <Multiselect v-model="selectedBranch" :options="branches" label="branch_name" track-by="id"
          placeholder="Select Branch" />
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head,usePage } from '@inertiajs/vue3';
import { ref, reactive, watch } from 'vue';
import { router } from '@inertiajs/vue3';
import Multiselect from 'vue-multiselect';
import 'vue-multiselect/dist/vue-multiselect.css'
import { format } from 'date-fns';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import CustomLayout from '@/Layouts/CustomLayout.vue';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  acCashAccount: Object,
  branches: Array,
});

const showModal = ref(false);
const showFilter = ref(false);
const isSubmitting = ref(false);
const selectedTitleFilter = ref(null);

watch(selectedTitleFilter, (val) => {
  filters.search = val?.value || '';
});

const filters = reactive({
  search: '',
  branch_id: null,
});
const titleOption = ref([
  { label: 'main_cash', value: 'main_cash' },
  { label: 'patty_cash', value: 'patty_cash' },
  { label: 'counter_cash', value: 'counter_cash' },
])

const selectedBranchFilter = ref(null);
watch(selectedBranchFilter, (val) => {
  filters.branch_id = val?.id || null;
});

function applyFilters() {
  router.get(route('ac-cash-account.index'), {
    search: filters.search,
    branch_id: filters.branch_id,
  }, {
    preserveState: true,
    replace: true,
  });
}

function clearFilters() {
  filters.search = '';
  filters.branch_id = null;
  selectedBranchFilter.value = null;
  applyFilters();
}

const form = reactive({
  id: null,
  cash_account_title: '',
  branch_id: null,
});

const selectedBranch = ref(null);
watch(selectedBranch, (val) => {
  form.branch_id = val?.id || null;
});

function openCreate() {
  form.id = null;
  form.cash_account_title = '';
  selectedBranch.value = null;
  showModal.value = true;
}

function openEdit(item) {
  form.id = item.id;
  form.cash_account_title = item.cash_account_title;
  selectedBranch.value = props.branches.find(b => b.id === item.branch_id) || null;
  showModal.value = true;
}

function submitForm() {
  isSubmitting.value = true;
  const data = {
    cash_account_title: form.cash_account_title,
    branch_id: form.branch_id,
  };
  const method = form.id ? 'patch' : 'post';
  const url = form.id ? route('ac-cash-account.update', form.id) : route('ac-cash-account.store');
  router[method](url, data, {
    onSuccess: () => {
      showModal.value = false;
      isSubmitting.value = false;
    },
    onError: () => isSubmitting.value = false,
  });
}

function deleteData(id) {
  router.delete(route('ac-cash-account.destroy', id));
}
</script>

<style scoped>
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
</style>
