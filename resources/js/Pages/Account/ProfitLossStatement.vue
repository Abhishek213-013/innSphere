<template>
  <Head title="ProfitLosssStatement" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex  no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          Profit Loss Satement</h3>

      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="javascript:void(0);">
            Dashboard
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible ">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
            href="javascript:void(0);">
            Profit Loss
          </a>
        </li>
      </ol>
    </div>


 <!--grossSale: {{grossSale}} , <br/>
  saleDiscount: {{saleDiscount}}, <br/>
  saleReturn: {{saleReturn}}, <br/>
  openingStock: {{openingStock}}, <br/>
  closingStock: {{closingStock}}, <br/>
  purchaseAmount: {{purchaseAmount}}, <br/>
  purchaseReturn: {{purchaseReturn}}, <br/>

  income: {{income}}, <br/>
  expense: {{expense}}, <br/>

  totalIncome: {{totalIncome}}, <br/>
  totalExpense: {{totalExpense}}, <br/>-->



    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Profit Loss Statement</div>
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
        <!-- Filter block with transition -->
        <transition name="slide-fade">
          <div v-if="showFilter" class="bg-secondary/10 rounded-md w-full p-4 mb-4  no-print">
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="form-label">Start Date</label>
                <input type="date" v-model="filter.start_date" class="form-control" />
              </div>
              <div>
                <label class="form-label">End Date</label>
                <input type="date" v-model="filter.end_date" class="form-control" />
              </div>
            </div>

            <div class="flex justify-end mt-4 gap-2">
              <button @click.prevent="resetFilter" class="ti-btn ti-btn-warning px-5 py-2 text-sm">
                <i class="ti ti-refresh me-1"></i> Reset
              </button>
              <button @click.prevent="applyFilter" class="ti-btn ti-btn-primary-full px-5 py-2 text-sm">
                <i class="ti ti-search me-1"></i> Search
              </button>
            </div>
          </div>
        </transition>
        <PrintLayout>
          <!-- Table always visible -->
          <div class="table-responsive">
            <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
              <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                <tr class="border-b border-defaultborder">
                  <th scope="col" class="text-start w-6/12">Particulars</th>
                  <th scope="col" class="text-center">Amount</th>
                  <th scope="col" class="text-center">Amount</th>
                  <th scope="col" class="text-end">Amount</th>
                </tr>
              </thead>
              <tbody>
                <tr class="border-b border-defaultborder">
                  <th class="text-start"> Neet Sale</th>
                  <td class="text-center"> </td>
                  <td class="text-end"> {{ (grossSale - saleDiscount).toFixed(decimalPoint) }}</td>
                  <td class="text-end"> </td>
                </tr>

                <tr class="border-b border-defaultborder">
                  <th class="text-start"> Gross Sale </th>
                  <td class="text-end">{{ grossSale.toFixed(decimalPoint) }} </td>
                  <td class="text-center"> </td>
                  <td class="text-end"> </td>
                </tr>
                
                <tr class="border-b border-defaultborder">
                  <th class="text-start"> (-) Sale Discount </th>
                  <td class="text-end">({{ saleDiscount.toFixed(decimalPoint) }}) </td>
                  <td class="text-center"> </td>
                  <td class="text-end"> </td>
                </tr>
                <tr class="border-b border-defaultborder">
                  <th class="text-start">(-) Sale Return</th>
                  <td class="text-center"> </td>
                  <td class="text-end"> ({{ (saleReturn + saleReturnDiscount).toFixed(decimalPoint) }})</td>
                  <td class="text-end"> </td>
                </tr>
                <!-- <tr class="border-b border-defaultborder">
                  <th class="text-start">(-) Sale Return Discount</th>
                  <td class="text-center"> </td>
                  <td class="text-end"> ({{ saleReturnDiscount.toFixed(decimalPoint) }})</td>
                  <td class="text-end"> </td>
                </tr> -->
                <tr class="border-b border-defaultborder  bg-info/10 ">
                  <th class="text-center"> Net Sale </th>
                  <td class="text-center"></td>
                  <td class="text-center"> </td>
                  <td class="text-end"> {{ (netSale).toFixed(decimalPoint) }} </td>
                </tr>


                <tr class="border-b border-defaultborder">
                  <th class="text-start"> <b >Less: Cost of Goods</b> </th>
                  <td class="text-center"></td>
                  <td class="text-center"> </td>
                  <td class="text-end"> </td>
                </tr>
                <tr class="border-b border-defaultborder">
                  <th class="text-start"> Opening Stock </th>
                  <td class="text-end"></td>
                  <td class="text-end"> {{ openingStock.toFixed(decimalPoint) || 0 }}</td>
                  <td class="text-end"> </td>
                </tr>
                <tr class="border-b border-defaultborder">
                  <th class="text-start"> (+) Purchase Amount </th>
                  <td class="text-end"> {{ purchaseAmount.toFixed(decimalPoint) || 0 }}</td>
                  <td class="text-end"> </td>
                  <td class="text-end"> </td>
                </tr>
                <tr class="border-b border-defaultborder">
                  <th class="text-start font-bold">(-) Purchase Return Amount </th>
                  <td class="text-end">{{ purchaseReturn.toFixed(decimalPoint) || 0 }}</td>
                  <td class="text-end"> </td>
                  <td class="text-end"> </td>
                </tr>
                <tr class="border-b border-defaultborder">
                  <th class="text-start font-bold">(-) Damage </th>
                  <td class="text-end">{{ totalDamage.toFixed(decimalPoint) || 0 }}</td>
                  <td class="text-end"> </td>
                  <td class="text-end"> </td>
                </tr>
                <tr class="border-b border-defaultborder">
                  <th class="text-start font-bold">(-) Closing Stock </th>
                  <td class="text-end"></td>
                  <td class="text-end"> {{ closingStock.toFixed(decimalPoint) || 0 }}</td>
                  <td class="text-end"> </td>
                </tr>

                <tr class="border-b border-defaultborder bg-info/10">
                  <th class="text-start font-bold">Total Costs of Goods</th>
                  <td class="text-end"></td>
                  <td class="text-end"> </td>
                  <td class="text-end">{{ (costOfGoods).toFixed(decimalPoint) }} </td>
                  <!--<td class="text-end"> {{ ((openingStock + purchaseAmount).toFixed(decimalPoint) - (purchaseReturn + closingStock).toFixed(decimalPoint)).toFixed(decimalPoint) || 0 }}
                  </td>-->
                </tr>
                <tr class="border-b border-defaultborder bg-warning/10 ">
                  <th class="text-center font-bold text-bolder">Gross Profit </th>
                  <td class="text-center"></td>
                  <td class="text-center"> </td>
                  <td class="text-end"> 
                  {{ ((netSale) - (costOfGoods)).toFixed(decimalPoint)}}
                  </td>
                </tr>

                <tr class="border-b border-defaultborder">
                  <th class="text-left font-bold"> <b>Income of Operations</b> </th>
                  <td class="text-center"></td>
                  <td class="text-center"> </td>
                  <td class="text-end"> </td>
                </tr>

                <tr class="border-b border-defaultborder">
                  <th class="text-start font-bold">Others Income</th>
                  <td class="text-center"></td>
                  <td class="text-center"> </td>
                  <td class="text-end"> </td>
                </tr>
                <tr v-for="item in income" :key="item.head_id" class="border-b border-defaultborder">
                  <th class="text-start">{{ item.name }}</th>
                  <td class="text-end">{{ item.total_income.toFixed(decimalPoint) }}</td>
                  <td class="text-center"> </td>
                  <td class="text-end"> </td>
                </tr>
                <tr class="border-b border-defaultborder">
                  <th class="text-start font-bold">Net Others Income</th>
                  <td class="text-center"></td>
                  <td class="text-end">{{ (totalIncome).toFixed(decimalPoint) }}</td>
                  <td class="text-end"> </td>
                </tr>

                <tr class="border-b border-defaultborder">
                  <th class="text-start font-bold"></th>
                  <td class="text-center"></td>
                  <td class="text-center"></td>
                  <td class="text-end">{{((totalIncome + (netSale - costOfGoods)).toFixed(decimalPoint))}}</td>
                  <!-- <td class="text-end">{{(((grossSale - saleDiscount) - ((openingStock + purchaseAmount) - (purchaseReturn + closingStock)) + totalIncome).toFixed(decimalPoint))}}</td> -->
                </tr>


                <tr class="border-b border-defaultborder">
                  <th class="text-center font-bold">Operational Expense</th>
                  <td class="text-center"></td>
                  <td class="text-center"> </td>
                  <td class="text-end"> </td>
                </tr>

                <tr class="border-b border-defaultborder">
                  <th class="text-start font-bold">Net Others Expense</th>
                  <td class="text-center"></td>
                  <td class="text-end"> {{ totalExpense.toFixed(decimalPoint) }}</td>
                  <td class="text-end"> </td>
                </tr>

                <tr class="border-b border-defaultborder">
                  <th class="text-start font-bold"></th>
                  <td class="text-center"></td>
                  <td class="text-center"></td>
                  <td class="text-end">{{ (((netSale - costOfGoods) + totalIncome - totalExpense)).toFixed(decimalPoint) }}</td>
                  <!-- <td class="text-end">{{ ((grossSale - saleDiscount) - ((openingStock + purchaseAmount) - (purchaseReturn + closingStock)) + totalIncome - totalExpense).toFixed(decimalPoint) }}</td> -->
                </tr>



              </tbody>
            </table>
          </div>
        </PrintLayout>
      </div>

      <div class="box-footer hidden border-t-0  no-print"></div>
    </div>

  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, reactive, computed, watch } from 'vue'
import { useForm, usePage, Link, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import Alert from '@/Components/Alert.vue';
import axios from 'axios'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import { format } from "date-fns";
import PrintLayout from '../Print/PrintLayout.vue';

const page = usePage()
const appSettings = page.props.appSettings
const currencySymbol = appSettings.currency_symbol
const decimalPoint = appSettings.point_length || 2

const props = defineProps({
  grossSale: Number,
  saleDiscount: Number,
  saleReturn: Number,
  saleReturnDiscount: Number,
  openingStock: Number,
  closingStock: Number,
  purchaseAmount: Number,
  purchaseReturn: Number,

  income: Array,
  expense: Array,

  totalIncome: Number,
  totalExpense: Number,
  totalDamage: Number,

  // totalIncome: Number,
  // totalExpense: Number,

});

const netSale = computed(() => {
  return (props.grossSale - (props.saleDiscount + props.saleReturn + props.saleReturnDiscount));
});

const costOfGoods = computed(() => {
  return ((props.openingStock + props.purchaseAmount) - (props.purchaseReturn + props.closingStock + props.totalDamage));
});


const showFilter = ref(false);
const isSubmit = ref(false);

const filter = reactive({
  start_date: props.filters?.start_date || '',
  end_date: props.filters?.end_date || '',
});

const printPage = () => {
  window.print();
}

function applyFilter() {
  if (filter.start_date && filter.end_date) {
    router.get(route('profit-loss-statement.profitLossStatement'), { start_date: filter.start_date, end_date: filter.end_date }, {
      preserveState: true,
      replace: true,
    });
  } else {
    alert('Please select start and end dates');
  }
}

function resetFilter() {
  filter.start_date = '';
  filter.end_date = '';
  router.get(route('profit-loss-statement.profitLossStatement'), {}, {
    preserveState: true,
    replace: true,
  });
}

</script>

<style scoped>
/* Slide-fade transition */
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

  /* Ensure PrintLayout content is visible */
  #printArea {
    display: block !important;
    width: 100%;
    margin: 0;
    padding: 0.5in;
  }
}
</style>