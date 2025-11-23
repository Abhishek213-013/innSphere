<template>
  <Head title="BankAccounts" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          {{ $t('bankAccount') }}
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
            href="/bank-accounts">
            {{ $t('bankAccount') }}
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="/bank-books">{{ $t('bankBook') }}
          </a>
        </li>
      </ol>
    </div>
    <div class="box">
      <div class="box-header justify-between items-center">
        <div class="box-title text-lg font-semibold">{{ $t('bankAccountList') }}</div>
        <div class="prism-toggle flex gap-2">
          <button  v-if="can('bank-account-add')"  @click.prevent="openCreateModal" class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i>
          </button>
          <button @click.prevent="showFilter = !showFilter"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
        </div>
      </div>
      <div class="box-body">
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
           
              <div>
                <label class="form-label">Branch</label>
                <Multiselect v-model="selectedBranchFilter" :options="branches" label="branch_name" track-by="id"
                  placeholder="Select Branch" />
              </div>
              <div>
                <label class="form-label">Bank</label>
                <Multiselect v-model="selectedBankFilter" :options="banks" label="bank_name" track-by="id"
                  placeholder="Select Bank" />
              </div>
              <div>
                <label class="form-label">Account Type</label>
                <select v-model="filters.bank_account_type" class="form-control">
                  <option value="">-- Select --</option>
                  <option v-for="(label, key) in accountTypes" :key="key" :value="key">{{ label }}</option>
                </select>
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">

              <button @click.prevent="clearFilters" class="ti-btn ti-btn-warning-full px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click.prevent="applyFilters" class="ti-btn ti-btn-primary px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>


            </div>
          </div>
        </transition>
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th class="text-start">Account Title</th>
                <th class="text-start">Account Number</th>
                <th class="text-start">Bank</th>
                <th class="text-start">Type</th>
                <th class="text-start">Opening Amount</th>
                <th class="text-start">Status</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="item in props.data" :key="item.id" class="border-b border-defaultborder">
                <td>{{ item.bank_account_title }}</td>
                <td>{{ item.bank_account_number }}</td>
                <td>{{ item.bank?.bank_name }}</td>
                <td>{{ accountTypes[item.bank_account_type] }}</td>
                <td>{{ item.bank_account_opening_amount }}</td>
                <td>
                  <span :class="item.status === 1 ? 'badge bg-outline-success' : 'badge bg-outline-secondary'">
                    {{ item.status === 1 ? 'Active' : 'Inactive' }}
                  </span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
    <MyModal size="md" v-model="showCreateModal" title="Add Account" :submit="submitCreateForm" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div class="mb-3">
          <label class="form-label required">Account Title</label>
          <input required v-model="createForm.bank_account_title" type="text" class="form-control" />
        </div>
        <div class="mb-3">
          <label class="form-label  required">Account Type</label>
          <select required v-model="createForm.bank_account_type" class="form-control">
            <option v-for="(label, key) in accountTypes" :key="key" :value="key">{{ label }}</option>
          </select>
        </div>
        <div class="mb-3">
          <label class="form-label required">Bank</label>
          <Multiselect required v-model="selectedBank" :options="banks" label="bank_name" track-by="id"
            placeholder="Select Bank" />
        </div>
        <div class="mb-3">
             <!--{{ selectedBranch }} dd<br/>
              {{filteredBankBranch}} cc<br/>
              {{ branches }} bb<br/>-->
          <label class="form-label">Branch</label>
          <Multiselect v-model="selectedBranch" :options="filteredBankBranch" label="bank_branch_name" track-by="id"
            placeholder="Select Branch" />
        </div>
        <div class="mb-3">
          <label class="form-label  required">Bank Account Number</label>
          <input v-model="createForm.bank_account_number" type="text" class="form-control" required />
        </div>
        <div class="mb-3">
          <label class="form-label required">Opening Date</label>
          <input v-model="createForm.bank_account_opening_date" type="datetime-local" class="form-control" required />
        </div>
        <div class="mb-3">
          <label class="form-label required">Opening Amount</label>
          <input v-model="createForm.bank_account_opening_amount" type="number" class="form-control" required />
        </div>
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head,usePage } from '@inertiajs/vue3';
import { ref, reactive, watch, computed } from 'vue';
import { router } from '@inertiajs/vue3';
import Multiselect from 'vue-multiselect';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import 'vue-multiselect/dist/vue-multiselect.css';

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const props = defineProps({
  data: Array,
  branches: Array,
  banks: Array,
});

function getCurrentDateTimeLocal() {
  const now = new Date();
  const offset = now.getTimezoneOffset();
  const localTime = new Date(now.getTime() - offset * 60 * 1000);
  return localTime.toISOString().slice(0, 16); // YYYY-MM-DDTHH:MM
}

const showFilter = ref(false);
const showCreateModal = ref(false);
const isSubmit = ref(false);

const selectedBranch = ref(null);
const selectedBank = ref(null);
const selectedBranchFilter = ref(null);
const selectedBankFilter = ref(null);

const filters = reactive({
  branch_id: null,
  bank_id: null,
  bank_account_type: '',
});

watch(selectedBranchFilter, (val) => {
  filters.branch_id = val?.id || null;
});

watch(selectedBankFilter, (val) => {
  filters.bank_id = val?.id || null;
});

watch(selectedBranch, (val) => {
  createForm.branch_id = val?.id || null;
});

watch(selectedBank, (val) => {
  createForm.bank_id = val?.id || null;
});

const accountTypes = {
  1: 'Personal',
  2: 'Company',
  3: 'Current',
  4: 'Savings',
  5: 'Salary',
  6: 'MFS',
};

const createForm = reactive({
  bank_account_title: '',
  bank_account_type: '',
  bank_account_opening_date: getCurrentDateTimeLocal(),
  bank_account_opening_amount: '',
  bank_account_number: '',
  branch_id: null,
  bank_id: null,
});

const openCreateModal = () => {
  createForm.bank_account_title = '';
  createForm.bank_account_type = '';
  createForm.bank_account_opening_date = getCurrentDateTimeLocal();
  createForm.bank_account_opening_amount = '';
  createForm.bank_account_number = '';
  createForm.branch_id = null;
  createForm.bank_id = null;


  showCreateModal.value = true;
};

const submitCreateForm = () => {
  isSubmit.value = true;
  router.post(route('bank-accounts.store'), createForm, {
    onSuccess: () => {
      isSubmit.value = false;
      showCreateModal.value = false;
    },
    onError: () => {
      isSubmit.value = false;
    }
  });
};

const applyFilters = () => {
  router.get(route('bank-accounts.index'), filters);
};

const clearFilters = () => {
  filters.branch_id = null;
  filters.bank_id = null;
  filters.bank_account_type = '';
  selectedBranchFilter.value = null;
  selectedBankFilter.value = null;
  router.get(route('bank-accounts.index'));
};

const filteredBankBranch = computed(() => {
  if (!selectedBank.value) return []
  return props.branches.filter(b => b.bank_id == selectedBank.value.id)
})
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
