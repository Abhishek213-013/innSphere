<script setup>
import { ref, watch } from 'vue'
import { router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)
const appSettings = page.props.appSettings
const currencySymbol = appSettings.currency_symbol
const decimalPoint = appSettings.point_length
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'

function formatDate(val) {
  if (!val || isNaN(new Date(val))) return 'N/A'
  return format(new Date(val), `${dateFormat} HH:mm`)
}

const props = defineProps({
  expenses: Array,
  sales: Array,
  parties: Array,
  endDate: String,
  startDate: String,
  partyId: [String, Number],
});

const showFilter = ref(false);
const startDate = ref(props.startDate || '');
const endDate = ref(props.endDate || '');
const partyId = ref(props.partyId || '');

const selectedParty = ref()

const submitFilter = () => {
  router.get(
    '/expense-report',
    { start_date: startDate.value, end_date: endDate.value, party_id:partyId.value },
    { preserveState: true, preserveScroll: true }
  );
}

const resetFilter = () => {
  startDate.value = '';
  endDate.value = '';
  partyId.value = '';
  submitFilter();
}

const printPage = () => {
  window.print();
}

watch(selectedParty, (val) => {
  partyId.value = val?.id || null;
});
</script>


<template>
  <CustomLayout>
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          Expense Report
        </h3>
      </div>
    </div>

    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Filters</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="showFilter = !showFilter" type="button"
            class="ti-btn py-2 px-3 ti-btn-info-full font-medium text-sm">
            <i class="ti ti-filter text-[0.8rem]"></i>
          </button>
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>

      <div class="box-body">
        <!-- Filter block -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4 no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
              <div>
                <label class="form-label">Party</label>
                <Multiselect v-model="selectedParty" :options="parties" label="party_name" track-by="id"
                  placeholder="Select Party" />
              </div>
              <div>
                <label class="form-label">Start Date</label>
                <input type="date" v-model="startDate" class="form-control" />
              </div>
              <div>
                <label class="form-label">End Date</label>
                <input type="date" v-model="endDate" class="form-control" />
              </div>
            </div>
            <div class="flex justify-end mt-4 gap-2">
              <button class="ti-btn ti-btn-warning px-5 py-2 text-sm" @click="resetFilter">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button class="ti-btn ti-btn-primary-full px-5 py-2 text-sm" @click="submitFilter">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>

        <PrintLayout>
          <div class="grid grid-cols-12 gap-3">

            <div class="md:col-span-6 col-span-12">
              <div class="table-responsive mb-6">
                <h3 class="font-semibold text-lg mb-2">Expenses</h3>
                <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                  <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                    <tr>
                      <th class="text-start">SN</th>
                      <th class="text-start">Party</th>
                      <th class="text-start">Particulars</th>
                      <th class="text-start">Date</th>
                      <!--<th class="text-start">Note</th>-->
                      <th class="text-start">Amount</th>
                    </tr>
                  </thead>
                  <tbody>
                    <tr v-for="(expense, index) in props.expenses" :key="expense.id">
                      <td>{{ index + 1 }}</td>
                      <td>{{ expense.party_name }}</td>
                      <td>
                        <div class="">
                          <span class="font-bold"> Head: {{ expense.head_name }}</span><br>
                          <small>{{ expense.exp_voucehr_note }}</small>

                        </div>

                      </td>
                      <td>{{ expense.exp_voucher_date }}</td>
                      <!--<td>{{ expense.exp_voucehr_note }}</td>-->
                      <td>{{ expense.exp_voucerh_amount }}</td>
                    </tr>
                  </tbody>
                  <tfoot class="bg-primary/10 dark:bg-primary/20 dark:text-white font-semibold">
                    <tr>
                      <td colspan="4" class="text-end">Total</td>
                      <td>
                        {{props.expenses.reduce((sum, e) => sum + Number(e.exp_voucerh_amount || 0), 0)}}
                      </td>
                    </tr>
                  </tfoot>
                </table>
              </div>
            </div>
            <div class="md:col-span-6 col-span-12">
              <div class="table-responsive">
                <h3 class="font-semibold text-lg mb-2">Expense For Khamari</h3>
                <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                  <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                    <tr>
                      <th class="text-start">SN</th>
                      <th class="text-start">Date</th>
                      <th class="text-start">Party</th>
                      <th class="text-start">Product</th>
                      <th class="text-start">Quantity</th>
                      <th class="text-start"> Amount</th>
                    </tr>
                  </thead>
                  <tbody>
                    <tr v-for="(sale, index) in props.sales" :key="sale.id">
                      <td>{{ index + 1 }}</td>
                      <td>{{ sale.sale_inv_date }}</td>
                      <td>
                        <div class="">
                          <span class="font-bold">{{ sale.party_name }}</span><br />
                          <span>Shade: {{ sale.shade_name }}</span><br />
                          <small>Batch: {{ sale.batch_title ?? '-' }}</small>
                        </div>
                      </td>
                      <td>{{ sale.product_name }}</td>
                      <td>{{ sale.product_quantity }}</td>

                      <td>{{ sale.product_quantity * sale.rate }}</td>
                      <!--<td>{{ sale }}</td>-->
                    </tr>
                  </tbody>
                  <tfoot class="bg-primary/10 dark:bg-primary/20 dark:text-white font-semibold">
                    <tr>
                      <td colspan="4" class="text-end">Total</td>
                      <td>{{props.sales.reduce((sum, s) => sum + Number(s.product_quantity || 0), 0)}}</td>
                      <td>{{props.sales.reduce((sum, s) => sum + Number((s.product_quantity * s.rate) || 0), 0)}}</td>
                    </tr>
                  </tfoot>
                </table>
              </div>
            </div>




          </div>
          <!-- Expenses Table -->


          <!-- Sales Table -->

        </PrintLayout>
      </div>
    </div>
  </CustomLayout>
</template>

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

@media print {

  .no-print,
  .no-print * {
    display: none !important;
  }

  #printArea {
    display: block !important;
    width: 100%;
    margin: 0;
    padding: 0.5in;
  }
}
</style>
