<script setup>
import { ref, computed, onMounted, watch } from "vue";
import AuthenticatedLayout from '@/Layouts/AuthenticatedLayout.vue';
import { useForm, Link, router } from '@inertiajs/vue3';

import { Head } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import ApexChart from "vue3-apexcharts";
import axios from 'axios'
import Echo from 'laravel-echo'
import Pusher from 'pusher-js'
import Swal from 'sweetalert2'


const props = defineProps({
    tomorrowPayments: Array,
    duePartyCount: Number,
    totalDueAmount: Number,

    //totalSales: Number,
    //totalQuantity: Number,
    //prevSales: Number,
    //prevQuantity: Number,
    //todaysSale: Number,
    //todaysQuantity: Number,

    //// Purchases
    //totalPurchase: Number,
    //totalPurchaseQuantity: Number,
    //prevPurchase: Number,
    //prevPurchaseQuantity: Number,
    //todaysPurchase: Number,
    //todaysPurchaseQuantity: Number,

    //// Shade-wise sales
    //shadeTotalSales: Number,
    //shadeTotalQuantity: Number,
    //shadeLastMonthSales: Number,
    //shadeLastMonthQuantity: Number,
    //shadeCurrentMonthSales: Number,
    //shadeCurrentMonthQuantity: Number,

    // Egg/Meat Sales
    meatTotalSalesAmount: Number,
    meatTotalMeatWeight: Number,
    meatLastMonthSalesAmount: Number,
    meatLastMonthMeatWeight: Number,
    meatCurrentMonthSalesAmount: Number,
    meatCurrentMonthMeatWeight: Number,

    // Egg Collection & Sale
    totalEggCollection: Number,
    totalEggSaleQuantity: Number,
    totalEggSaleAmount: Number,
    currentEggStock: Number,

    //// Stock
    //totalUniqueProducts: Number,
    //totalQuantityAvailable: Number,
    //stockOutProductCount: Number,

    //totalQuantity: Number,
    //stockOutCount: Number,
    //availProductCount: Number,

    //// Payments
    //totalPurchasePayment: Number,
    //totalSalePayment: Number,
});

///////  Chicks Chart

const selectedChicksFilter = ref('this_month')
const chartChicksData = ref({
    totalChickStock: 0,
    totalChickSale: 0,
    totalChickDeath: 0,
})
const fetchChicksData = async () => {
    try {
        const { data } = await axios.get(route('dashboard.summary'), {
            params: { filter: selectedChicksFilter.value },
        })
        // Ensure numeric values
        chartChicksData.value = {
            totalChickStock: Number(data.totalChickStock) || 0,
            totalChickSale: Number(data.totalChickSale) || 0,
            totalChickDeath: Number(data.totalChickDeath) || 0,
        }
    } catch (error) {
        console.error('Failed to fetch dashboard data:', error)
    }
}
const chartChicksOptions = ref({
    chart: {
        type: 'donut',
        toolbar: { show: false },
    },
    labels: ['Chick Stock', 'Chick Sale', 'Chick Death'],
    colors: ['#845adf', '#f5b849', '#e85f49'],
    legend: { position: 'bottom', labels: { colors: '#888' } },
    dataLabels: { enabled: true },
    plotOptions: {
        pie: {
            donut: {
                size: '65%',
                labels: {
                    show: true,
                    name: { show: true },
                    value: { show: true, formatter: val => val },
                    total: {
                        show: true,
                        label: 'Total',
                        formatter: w => {
                            const sum = w.globals.seriesTotals.reduce((a, b) => a + b, 0)
                            return sum.toFixed(0)
                        }
                    }
                }
            }
        }
    }
})
watch(selectedChicksFilter, fetchChicksData)


///////  Income Expense Chart

const chartIncExOptions = ref({
    chart: {
        type: 'bar',
        toolbar: { show: false }
    },
    plotOptions: { bar: { horizontal: false, columnWidth: '45%', borderRadius: 4 } },
    dataLabels: { enabled: false },
    stroke: { show: true, width: 2, colors: ['transparent'] },
    xaxis: { categories: [] },
    yaxis: { title: { text: 'Amount' } },
    legend: { position: 'top' },
    fill: { opacity: 1 },
    colors: ['#23b7e5', '#e85f49'],
    grid: { borderColor: '#f1f1f1' }
})
const seriesIncEx = ref([
    { name: 'Income', data: [] },
    { name: 'Expense', data: [] }
])
const fetchIncExChartData = async () => {
    try {
        const { data } = await axios.get(route('dashboard.monthlyIncomeExpense'))
        chartIncExOptions.value = {
            ...chartIncExOptions.value,
            xaxis: { categories: data.labels }
        }
        seriesIncEx.value = [
            { name: 'Income', data: data.incomeData },
            { name: 'Expense', data: data.expenseData }
        ]
    } catch (error) {
        console.error('Chart data fetch failed', error)
    }
}


///////  Sale Purchase Chart
const selectedSalePurchaseOption = ref("today")
const chartSalePurchaseOptions = ref({
    chart: { type: 'bar', toolbar: { show: false } },
    plotOptions: {
        bar: {
            horizontal: false,
            columnWidth: '45%',
            borderRadius: 4,
            distributed: true, // multiple colors in same series
        },
    },
    dataLabels: { enabled: false },
    stroke: { show: true, width: 2, colors: ['transparent'] },
    xaxis: { categories: ['Sale', 'Purchase'] },
    yaxis: { title: { text: 'Amount' } },
    fill: { opacity: 1 },
    colors: ['#845adf', '#669db5'], // Sale, Purchase
})
const chartSeriesSalePurchase = ref([
    {
        name: 'Amount',
        data: [0, 0], // ✅ Initialize safely
    },
])
const fetchSalePurchaseChart = async () => {
    try {
        const { data } = await axios.get(route('dashboard.salePurchaseChart'), {
            params: { filter: selectedSalePurchaseOption.value },
        })

        chartSalePurchaseOptions.value.xaxis.categories = data.labels
        chartSeriesSalePurchase.value = [
            {
                name: data.filter.replace('_', ' ').toUpperCase(),
                data: data.data,
            },
        ]
    } catch (error) {
        console.error('Error fetching chart:', error)
    }
}
watch(selectedSalePurchaseOption, fetchSalePurchaseChart)

const batchProfit = ref(0)
const batchLoss = ref(0)

const fetchProfitLoss = async () => {
    try {
        let res = await axios.get('/batch-closing-profit-loss')

        batchProfit.value = res.data.batch_closing_profit
        batchLoss.value = res.data.batch_closing_loss

    } catch (e) {
        console.error(e)
    }
}

onMounted(() => {
    fetchChicksData();
    fetchIncExChartData();
    fetchSalePurchaseChart();
    fetchProfitLoss();
})



const tomorrowPayments = ref(props.tomorrowPayments || [])

const dismiss = (id) => {
    // Remove from frontend immediately
    const index = tomorrowPayments.value.findIndex(p => p.id === id)
    if (index !== -1) tomorrowPayments.value.splice(index, 1)

    // Notify backend
    router.post(route('upcomming-payments.markNotified', id))
}

</script>

<template>

    <Head title="Dashboard" />

    <CustomLayout>
        <div class="justify-between block page-header md:flex">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('dashboard') }}
                </h3>
            </div>
            <ol class="flex items-center min-w-0 whitespace-nowrap">

            </ol>
        </div>

        <div v-if="tomorrowPayments.length" class="p-4 mb-4 border border-yellow-300 rounded-lg bg-yellow-50">
            <h3 class="mb-2 font-semibold text-yellow-800">🔔 Upcoming Payments (Tomorrow)</h3>
            <ul>
                <li v-for="p in tomorrowPayments" :key="p.id" class="flex items-center justify-between py-2 border-b">
                    <div>
                        <p class="font-medium">{{ p.party?.party_name || 'N/A' }}</p>
                        <p class="text-sm text-gray-600">Amount: {{ p.amount }} | Date: {{ p.reminder_date }}</p>
                    </div>
                    <button @click="dismiss(p.id)" class="px-3 py-1 text-red-600 bg-red-100 rounded hover:bg-red-200">
                        Close
                    </button>
                </li>
            </ul>
        </div>
        <div class="grid grid-cols-12 gap-3">
            <div class="col-span-12 md:col-span-8">
                <div class="box">
                    <div class="justify-between box-header">
                        <div class="box-title">Income & Expense</div>
                        <div class="hs-dropdown ti-dropdown">

                        </div>
                    </div>
                    <div class="box-body">
                        <apexchart type="bar" height="300" :options="chartIncExOptions" :series="seriesIncEx" />
                    </div>
                </div>
            </div>
            <div class="col-span-12 md:col-span-4">
                <div class="box">
                    <div class="justify-between box-header">
                        <div class="box-title">Chicks Summary</div>
                        <div class="hs-dropdown ti-dropdown">
                            <select v-model="selectedChicksFilter" class="p-2 text-sm border rounded-md form-select">
                                <option value="today">Today</option>
                                <option value="this_week">This Week</option>
                                <option value="this_month">This Month</option>
                                <option value="prev_month">Previous Month</option>
                                <option value="all">All</option>
                            </select>

                        </div>
                    </div>
                    <div class="box-body">
                        <apexchart height="300" type="pie" :options="chartChicksOptions" :series="[
                            chartChicksData.totalChickStock,
                            chartChicksData.totalChickSale,
                            chartChicksData.totalChickDeath
                        ]" />
                    </div>
                </div>
            </div>
            <div class="col-span-12 md:col-span-4">
                <div class="box">
                    <div class="justify-between box-header">
                        <div class="box-title">Sale And Purchase</div>
                        <div class="hs-dropdown ti-dropdown">
                            <select v-model="selectedSalePurchaseOption" class="form-control">
                                <option value="today">Today</option>
                                <option value="prev">Previous</option>
                                <option value="this_week">This Week</option>
                                <option value="last_week">Last Week</option>
                                <option value="this_month">This Month</option>
                                <option value="last_month">Last Month</option>
                            </select>
                        </div>
                    </div>
                    <div class="box-body">
                        <ApexChart type="bar" height="220" :options="chartSalePurchaseOptions"
                            :series="chartSeriesSalePurchase" />
                    </div>
                </div>
            </div>


            <div class="col-span-12 md:col-span-8">
                <!--<div class="box custom-box">
                    <div class="box-body">
                        <div class="flex flex-wrap items-start justify-between ">
                            <div class="flex-grow">
                                <div class="flex items-center justify-between me-5">
                                    <div class="">
                                        <p class="">Total Due</p>
                                        <span class="text-[1.25rem]  text-success font-semibold">{{ totalDueAmount
                                            }}</span>
                                    </div>
                                    <div class="">
                                        <p class="">Due Customer </p>
                                        <span
                                            class="text-[1.25rem]  text-success font-semibold">{{ duePartyCount }}</span>
                                    </div>
                                </div>
                            </div>
                            <div>
                                <span
                                    class="avatar avatar-md !rounded-full bg-primary/10 !text-primary text-[1.125rem]">
                                    <i class="bi bi-people-fill text-[1rem]"></i>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>-->
                <div class="grid grid-cols-12 gap-3">
                    <div class="col-span-12 md:col-span-6">
                        <div class="box custom-box border-t-[0.188rem] border-solid !border-t-primary !rounded-none">
                            <div class="box-body">
                                <div class="text-center">
                                    <span class="avatar avatar-md bg-primary shadow-sm !rounded-full mb-2">
                                        <i class="ri-briefcase-2-line text-[1rem] text-white"></i>
                                    </span>
                                    <p class="text-[.875rem] font-semibold mb-2">Total Due</p>
                                    <div class="flex flex-wrap items-center justify-center">
                                        <h5 class="mb-0 font-semibold">{{ totalDueAmount }}</h5>
                                        <!--<span class="rounded-full badge bg-success/10 text-success ms-1">+25.8%</span>-->
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-span-12 md:col-span-6">
                        <div class="box custom-box border-t-[0.188rem] border-solid !border-t-secondary !rounded-none">
                            <div class="box-body">
                                <div class="text-center">
                                    <span class="avatar avatar-md bg-secondary shadow-sm !rounded-full mb-2">
                                        <i class="ri-bill-line text-[1rem] text-white"></i>
                                    </span>
                                    <p class="text-[.875rem] font-semibold mb-2">Due Customer</p>
                                    <div class="flex flex-wrap items-center justify-center">
                                        <h5 class="mb-0 font-semibold">{{ duePartyCount }}</h5>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-span-12 md:col-span-6">
                        <div class="box custom-box border-t-[0.188rem] border-solid border-t-warning !rounded-none">
                            <div class="box-body">
                                <div class="text-center">
                                    <span class="avatar avatar-md bg-warning shadow-sm !rounded-full mb-2">
                                        <i class="ri-money-dollar-box-line text-[1rem] text-white"></i>
                                    </span>
                                    <p class="text-[.875rem] font-semibold mb-2">Total Egg Collection</p>
                                    <div class="flex flex-wrap items-center justify-center">
                                        <h5 class="mb-0 font-semibold">{{ totalEggCollection }}</h5>
                                        <span class="rounded-full badge bg-success/10 text-success ms-1">Stock : {{
                                            currentEggStock }}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-span-12 md:col-span-6">
                        <div class="box custom-box border-t-[0.188rem] border-solid border-t-danger !rounded-none">
                            <div class="box-body">
                                <div class="text-center">
                                    <span class="avatar avatar-md bg-danger shadow-sm !rounded-full mb-2">
                                        <i class="ri-profile-line text-[1rem] text-white"></i>
                                    </span>
                                    <p class="text-[.875rem] font-semibold mb-2">Total Egg Sale</p>
                                    <div class="flex flex-wrap items-center justify-center">
                                        <h5 class="mb-0 font-semibold">{{ totalEggSaleQuantity }}</h5>
                                        <!--<span class="rounded-full badge bg-success/10 text-success ms-1">+0.89%</span>-->
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-span-12 md:col-span-6">
                <div class="box custom-box border-t-[0.188rem] border-solid !border-t-primary !rounded-none">
                    <div class="box-body">
                        <div class="text-center">
                            <span class="avatar avatar-md bg-primary shadow-sm !rounded-full mb-2">
                                <i class="ri-bill-line text-[1rem] text-white"></i>
                            </span>
                            <p class="text-[.875rem] font-semibold mb-2">Total Batch Closing Profit</p>
                            <div class="flex flex-wrap items-center justify-center">
                                <h5 class="mb-0 font-semibold">{{ Math.abs(batchProfit) }}</h5>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-span-12 md:col-span-6">
                <div class="box custom-box border-t-[0.188rem] border-solid !border-t-danger !rounded-none">
                    <div class="box-body">
                        <div class="text-center">
                            <span class="avatar avatar-md bg-danger shadow-sm !rounded-full mb-2">
                                <i class="ri-bill-line text-[1rem] text-white"></i>
                            </span>
                            <p class="text-[.875rem] font-semibold mb-2">Total Batch Closing Loss</p>
                            <div class="flex flex-wrap items-center justify-center">
                                <h5 class="mb-0 font-semibold">{{ batchLoss }}</h5>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- <div class="p-6">
            <h2 class="mb-4 text-xl font-bold">Batch Closing Profit & Loss</h2>

            <div class="grid grid-cols-2 gap-4">
                <div class="p-4 bg-green-100 rounded shadow">
                    <p class="font-semibold">Total Profit</p>
                    <p class="text-2xl font-bold">{{ batchProfit }}</p>
                </div>

                <div class="p-4 bg-red-100 rounded shadow">
                    <p class="font-semibold">Total Loss</p>
                    <p class="text-2xl font-bold">{{ batchLoss }}</p>
                </div>
            </div>
        </div> -->


    </CustomLayout>

</template>
