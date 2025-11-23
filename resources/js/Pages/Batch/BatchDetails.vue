<template>

    <Head title="Batch Details" />
    <CustomLayout>
        <div class="justify-between block page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white text-[1.125rem] font-semibold">
                    Batch Details
                </h3>
            </div>
        </div>

        <div class="mb-4 box">
            <div class="box-header">
                <div class="text-lg font-semibold box-title">Batch, Shade & Khamari Info</div>
            </div>

            <div class="grid grid-cols-12 gap-4 box-body">
                <!-- Batch Info -->
                <div class="col-span-12 rounded-md md:col-span-8">
                    <div class="table-responsive mv-4">
                        <table class="table min-w-full table-striped table-hover table-bordered whitespace-nowrap">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr>
                                    <th colspan="2" class="px-2 border text-start">
                                        <h6>Batch Information</h6>
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="py-3">Batch Title</td>
                                    <td class="py-3">{{ batchInfo.batch_title }}</td>
                                </tr>
                                <tr>
                                    <td class="py-3">Production Type</td>
                                    <td class="py-3">{{ batchInfo.production_item_type }}</td>
                                </tr>
                                <tr>
                                    <td class="py-3">Chickes Quantity</td>
                                    <td class="py-3">{{ batchInfo.batch_standard_quantity }}</td>
                                </tr>
                                <tr>
                                    <td class="py-3">Start Date</td>
                                    <td class="py-3">{{ formatDate(batchInfo.batch_start_date) }}</td>
                                </tr>
                                <tr>
                                    <td class="py-3">End Date</td>
                                    <td class="py-3">{{ formatDate(batchInfo.batch_end_date) }}</td>
                                </tr>
                                <tr>
                                    <td class="py-3">Status</td>
                                    <td class="py-3">
                                        <!--<span>{{ batchInfo.running_status == 1 ? 'Running' : 'Closed' }}</span>-->
                                        <span>
                                            {{
                                                {
                                                    1: 'Initiated',
                                                    2: 'Running',
                                                    3: 'Sold',
                                                    4: 'Closed',
                                                    5: 'Wating for approval',
                                                    9: 'Inactive'
                                                }[batchInfo.status] || 'Unknown'
                                            }}

                                            <!-- {{ batchInfo.status }} -->
                                        </span>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <div class="grid grid-cols-12 gap-3 mt-5">
                        <div class="col-span-3 p-4 text-center rounded-md bg-primary/10">
                            <h6>Total Chickes In</h6>
                            <p>{{ liveStockTotal }} Pcs</p>
                        </div>
                        <div class="col-span-3 p-4 text-center rounded-md bg-primary/10">
                            <h6>Total Death</h6>
                            <p>{{ totalDeathCount || 0 }}</p>
                        </div>
                        <div class="col-span-3 p-4 text-center rounded-md bg-primary/10">
                            <h6>Total Sold</h6>
                            <p>{{ totalSaleQuantity }} Pcs </p>
                        </div>
                        <div class="col-span-3 p-4 text-center rounded-md bg-primary/10">
                            <h6>Current Stock</h6>
                            <p>{{ liveStockTotal - totalSaleQuantity - totalDeathCount }} Pcs</p>
                        </div>
                    </div>
                </div>

                <!-- Shade Info -->
                <div class="col-span-12 md:col-span-4">
                    <div class="table-responsive">
                        <table class="table min-w-full table-striped table-hover table-bordered whitespace-nowrap">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr>
                                    <th colspan="2" class="px-2 border text-start">
                                        <h6>Shade Information</h6>
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                                    <td class="py-4 text-start">Name</td>
                                    <td class="py-4 text-start">{{ shadeInfo.shade_name }}</td>
                                </tr>
                                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                                    <td class="py-4 text-start">Address</td>
                                    <td class="py-4 text-start">{{ shadeInfo.district?.name || 'N/A' }} {{
                                        shadeInfo.upazila?.name }}</td>
                                </tr>
                                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                                    <td class="py-4 text-start">Shade Size</td>
                                    <td class="py-4 text-start">
                                        Width: {{ shadeInfo.shade_width }}, Height: {{ shadeInfo.shade_height || 'N/A'
                                        }}
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <div class="table-responsive">
                        <table class="table min-w-full table-striped table-hover table-bordered whitespace-nowrap">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr>
                                    <th colspan="2" class="px-2 border text-start">
                                        <h6>Khamri Information</h6>
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                                    <td class="py-4 text-start">Name</td>
                                    <td class="py-4 text-start">{{ khamariInfo.party_name }}</td>
                                </tr>
                                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                                    <td class="py-4 text-start">Mobile</td>
                                    <td class="py-4 text-start">{{ khamariInfo.party_mobile || 'N/A' }}</td>
                                </tr>
                                <tr class="hover:bg-gray-200 dark:hover:bg-gray-800">
                                    <td class="py-4 text-start">Email</td>
                                    <td class="py-4 text-start">
                                        {{ khamariInfo.party_email || 'N/A' }}
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Totals -->
                <div class="grid grid-cols-4 col-span-12 gap-4 mt-4">
                    <div class="p-4 text-center border rounded bg-info/10">
                        <h6 class="font-bold">Total Expense</h6>
                        <p>{{ currencySymbol }} {{ totalExpense }}</p>
                    </div>
                    <div class="p-4 text-center border rounded bg-info/10">
                        <h6 class="font-bold">Total Income</h6>
                        <p>{{ currencySymbol }} {{ totalIncomeAmount }}</p>
                    </div>
                    <div class="p-4 text-center border rounded bg-info/10">
                        <h6 class="font-bold">Profit</h6>
                        <p>Khamari: {{ currencySymbol }} {{ actualIncome - totalExpense
                            }} | Actual: {{ currencySymbol }} {{ totalIncome - totalExpense }}</p>
                    </div>

                </div>
                <!-- Expenses Table -->
                <div class="col-span-8 mt-6">
                    <div class="rounded-md box bg-gray-50">
                        <div class="table-responsive">
                            <table class="w-full border-collapse table-auto">
                                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                    <tr>
                                        <th colspan="7" class="px-2 border text-start">Expenses</th>
                                    </tr>

                                </thead>
                                <tbody>
                                    <tr>
                                        <th class="px-2 border text-start">SN</th>
                                        <th class="px-2 border text-start">Ref Inv</th>
                                        <th class="px-2 border text-start">Date</th>
                                        <th class="px-2 border text-start">Product</th>
                                        <th class="px-2 border text-end">Quantity</th>
                                        <th class="px-2 border text-end">Rate</th>
                                        <th class="px-2 border text-end">Total</th>
                                    </tr>
                                    <tr v-for="(invoice, index) in expenses" :key="invoice.id">
                                        <td class="px-2 border">{{ index + 1 }}</td>
                                        <td class="px-2 border">{{ invoice.sale_inv_id }}</td>
                                        <td class="px-2 border">{{ formatDate(invoice.date) }}</td>
                                        <td class="px-2 border">{{ invoice.product_name }}</td>
                                        <td class="px-2 border text-end">{{ invoice.quantity }}</td>
                                        <td class="px-2 border text-end">{{ (invoice.rate)?.toFixed(pointLength) }}</td>
                                        <td class="px-2 border text-end">{{ (invoice.rate *
                                            invoice.quantity)?.toFixed(pointLength) }}</td>
                                        <!--<td v-if="batchInfo.production_item_type == 'broiler'" class="px-2 border">{{ invoice.egg_sale_rate * invoice.weight }}</td>
                    <td v-else class="px-2 border">{{ invoice.egg_sale_rate * invoice.quantity }}</td>-->
                                    </tr>
                                    <tr v-if="expenses.length > 0" class="font-bold bg-gray-50">
                                        <td colspan="4" class="px-2 border text-end">Total</td>
                                        <td class="px-2 border text-end">{{ totalExpenseQuantity }}</td>
                                        <td class="px-2 border text-end"></td>
                                        <td class="px-2 border text-end">{{ totalExpenseAmount?.toFixed(pointLength) }}
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <div class="rounded-md box bg-gray-50">
                        <div class="table-responsive">
                            <table class="w-full border-collapse table-auto">
                                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                    <tr>
                                        <th colspan="7" class="px-2 border text-start">Expense Voucher</th>
                                    </tr>

                                </thead>
                                <tbody>
                                    <tr>
                                        <th class="px-2 border text-start">SN</th>
                                        <th class="px-2 border text-start">Ref Inv</th>
                                        <th class="px-2 border text-start">Date</th>
                                        <th class="px-2 border text-end">Amount</th>
                                    </tr>
                                    <tr v-for="(invoice, index) in expenseVoucher" :key="invoice.id">
                                        <td class="px-2 border">{{ index + 1 }}</td>
                                        <td class="px-2 border">{{ invoice.id }}</td>
                                        <td class="px-2 border">{{ formatDate(invoice.exp_voucher_date) }}</td>
                                        <td class="px-2 border text-end">{{
                                            invoice.exp_voucerh_amount?.toFixed(pointLength) }}</td>
                                    </tr>
                                    <tr v-if="expenses.length > 0" class="font-bold bg-gray-50">
                                        <td colspan="3" class="px-2 border text-end">Total</td>
                                        <td class="px-2 border text-end">{{
                                            totalExpenseVoucherAmount?.toFixed(pointLength) }}</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <div class="rounded-md box bg-gray-50">
                        <div class="table-responsive">
                            <table class="w-full border-collapse table-auto">
                                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                    <tr>
                                        <th colspan="9" class="px-2 py-2 border">
                                            <div class="flex justify-between ">
                                                <h6>Stock Return</h6>
                                                <button @click.prevent="openCreateModal" type="button"
                                                    class="px-1 py-2 text-sm font-medium ti-btn ti-btn-primary-full">
                                                    <i class="ti ti-plus text-[0.8rem]"></i>
                                                </button>
                                            </div>

                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <th class="px-2 border text-start">SN</th>
                                        <th class="px-2 border text-start">Ref Inv</th>
                                        <th class="px-2 border text-start">Date</th>
                                        <th class="px-2 border text-start">Product</th>
                                        <th class="px-2 border text-end">Quantity</th>
                                        <th class="px-2 border text-end">Rate</th>
                                        <th class="px-2 border text-end">Total</th>
                                    </tr>
                                    <tr v-for="(item, index) in returnInv" :key="index">
                                        <td class="px-2 border">{{ index + 1 }}</td>
                                        <td class="px-2 border">{{ item.sale_inv_id }}</td>
                                        <td class="px-2 border">{{ item.date }}</td>
                                        <td class="px-2 border">{{ item.product_name }}</td>
                                        <td class="px-2 border text-end">{{ item.quantity }}</td>
                                        <td class="px-2 border text-end">{{ item.rate?.toFixed(pointLength) }}</td>
                                        <td class="px-2 border text-end">{{ (item.quantity *
                                            item.rate)?.toFixed(pointLength) }}</td>
                                    </tr>
                                </tbody>
                                <tfoot v-if="expenses.length > 0" class="font-bold bg-gray-200">
                                    <tr>
                                        <td class="px-2 border text-end" colspan="4">Total</td>
                                        <td class="px-2 border text-end">{{ totalReturnQuantity }}</td>
                                        <td class="px-2 border text-end"></td>
                                        <td class="px-2 border text-end">{{ totalReturnPrice?.toFixed(pointLength) }}
                                        </td>
                                    </tr>
                                </tfoot>

                            </table>
                        </div>
                    </div>

                    <div class="rounded-md box bg-gray-50">
                        <!--gross profit share -->
                        <div v-if="batchInfo.production_item_type == 'broiler'">
                            <div class="table-responsive">
                                <table
                                    class="table min-w-full table-striped table-hover table-bordered whitespace-nowrap">
                                    <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                        <tr>
                                            <th colspan="3" class="px-2 border text-start">
                                                <h6>Khamari Profit Calculation For Broiler</h6>
                                            </th>
                                        </tr>
                                    </thead>
                                </table>
                            </div>

                            <div class="grid grid-cols-12 gap-4 mt-3">
                                <div class="col-span-6">
                                    <div class="table-responsive">
                                        <table
                                            class="table min-w-full table-striped table-hover table-bordered whitespace-nowrap">
                                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                                <tr>
                                                    <th colspan="3">Step 1</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <td class="py-3">Total Batch cost</td>
                                                    <td class="py-3 text-end">{{ totalExpense?.toFixed(pointLength) }}
                                                    </td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Total Chickes </td>
                                                    <td class="py-3 text-end">{{
                                                        (props.totalCollectedWeight)?.toFixed(pointLength) }}</td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Cost Per KG </td>
                                                    <td class="py-3 text-end">{{
                                                        batchCalculations.costPerKg?.toFixed(pointLength) }}</td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Setup Cost/ KG </td>
                                                    <td class="py-3 text-end">{{
                                                        batchInfo.batch_fixed_cost_for_meat?.toFixed(pointLength) }}
                                                    </td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Profit / KG</td>
                                                    <td class="py-3 text-end">{{
                                                        batchCalculations.profitPerKg?.toFixed(pointLength) }}</td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Profit Processing Fee</td>
                                                    <td class="py-3 text-end">{{
                                                        batchInfo.batch_processing_fee?.toFixed(pointLength) }}</td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Net Profit</td>
                                                    <td class="py-3 text-end">{{
                                                        batchCalculations.netProfit?.toFixed(pointLength) }}</td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Khamari profit share/Kg [{{
                                                        batchInfo.batch_khamari_profit_share }} %]</td>
                                                    <td class="py-3 text-end">{{
                                                        batchCalculations.khamariProfitShareKg?.toFixed(pointLength) }}
                                                    </td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Processing fee share for khamari[ {{
                                                        batchInfo?.batch_khamari_processing_fee_share }} % ]</td>
                                                    <td class="py-3 text-end">{{
                                                        batchCalculations.khamariProcessingFeeShare?.toFixed(pointLength)
                                                        }}
                                                    </td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3"> Actual operational profit </td>
                                                    <td class="py-3 text-end">{{
                                                        batchCalculations.totalKhamariShare?.toFixed(pointLength) }}
                                                    </td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </div>
                                </div>

                                <div class="col-span-6">
                                    <div class="table-responsive">
                                        <table
                                            class="table min-w-full table-striped table-hover table-bordered whitespace-nowrap">
                                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                                <tr>
                                                    <th colspan="3">Step 2</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <td class="py-3 font-bold">Actual operational profit</td>
                                                    <td class="py-3 text-end">{{
                                                        batchCalculations.totalKhamariShare?.toFixed(pointLength) }}
                                                    </td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Fixed incentive/KG</td>
                                                    <td class="py-3 text-end">{{
                                                        batchInfo.batch_khamari_incentive?.toFixed(pointLength) }}</td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Total Profit/KG</td>
                                                    <td class="py-3 text-end">{{ (batchCalculations.totalKhamariShare +
                                                        batchInfo.batch_khamari_incentive)?.toFixed(pointLength) }}
                                                    </td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Total Chickes Production</td>
                                                    <td class="py-3 text-end">{{
                                                        props.totalCollectedWeight?.toFixed(pointLength)
                                                    }}</td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td class="py-3">Khamari Gross Profit From This Batch</td>
                                                    <td class="py-3 text-end">{{
                                                        batchCalculations.khamariGrossProfit?.toFixed(pointLength) }}
                                                    </td>
                                                    <td class="py-3 text-end">{{ currencySymbol }}</td>
                                                </tr>
                                                <tr>
                                                    <td colspan="3" class="text-end">
                                                        <button v-if="[1, 2, 3].includes(batchInfo?.status)"
                                                            class="ti-btn ti-btn-primary-full"
                                                            @click.prevent="goForApproveState()">Closing batch</button>

                                                        <button class="ti-btn ti-btn-primary-full"
                                                            @click.prevent="showBatchCloseModal = true"
                                                            v-if="$page.props.auth.user.role == 'Admin' && [4, 5].includes(batchInfo?.status)"
                                                            :disabled="batchInfo?.status == 4">
                                                            {{ batchInfo?.status == 4 ? 'Closed' :
                                                                'waiting for approval' }}
                                                        </button>

                                                        <button class="ti-btn ti-btn-primary-full"
                                                            v-if="$page.props.auth.user.role == 'User' && [4, 5].includes(batchInfo?.status)"
                                                            :disabled="batchInfo?.status == 4">
                                                            {{ batchInfo?.status == 4 ? 'Closed' :
                                                                'waiting for approval' }}
                                                        </button>
                                                    </td>
                                                </tr>
                                            </tbody>

                                        </table>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>

                <!-- Income Table -->
                <div class="col-span-4 mt-6">
                    <div class="rounded-md box bg-gray-50">
                        <div class="table-responsive">
                            <table class="table min-w-full table-striped table-hover table-bordered whitespace-nowrap">
                                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                    <tr>
                                        <th colspan="9" class="px-2 border text-start">Income</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <th class="px-2 border">SN</th>
                                        <th class="px-2 border">Date</th>
                                        <th class="px-2 border">Product</th>
                                        <th class="px-2 border">Category</th>
                                        <th class="px-2 border">Quantity</th>
                                        <th class="px-2 border">Weight</th>
                                        <th class="px-2 border">Rate</th>
                                        <th class="px-2 border">Setup Rate</th>
                                        <th class="px-2 border text-end">Total</th>
                                    </tr>
                                    <tr v-for="(inc, i) in income" :key="i">
                                        <td class="px-2 border">{{ i + 1 }}</td>
                                        <td class="px-2 border">{{ formatDate(inc.egg_sale_date) }}</td>
                                        <td class="px-2 border">{{ inc.product_name }}</td>
                                        <td class="px-2 border">{{ inc.category }}</td>
                                        <td class="px-2 border">{{ inc.quantity }}</td>
                                        <td class="px-2 border">{{ inc.weight }}</td>
                                        <td class="px-2 border">{{ inc.rate?.toFixed(pointLength) }}</td>
                                        <td class="px-2 border">{{ inc.setup_rate?.toFixed(pointLength) }}</td>
                                        <td class="px-2 border text-end">{{ inc.actual }}</td>
                                    </tr>
                                    <tr v-if="income.length == 0">
                                        <td colspan="8" class="py-4 text-center">No income records</td>
                                    </tr>
                                </tbody>
                                <tfoot>
                                    <tr class="font-bold bg-gray-50">
                                        <td colspan="4" class="px-2 py-1 border text-end">Total:</td>
                                        <td class="px-2 py-1 text-center border">{{ totalIncomeQuantity }}</td>
                                        <td></td>
                                        <td></td>
                                        <td></td>
                                        <td class="px-2 py-1 border text-end">{{ totalIncomeAmount?.toFixed(pointLength)
                                        }}</td>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>
                    </div>

                    <div class="rounded-md box bg-gray-50">
                        <div class="table-responsive">
                            <table class="table min-w-full table-striped table-hover table-bordered whitespace-nowrap">
                                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                    <tr>
                                        <th colspan="9" class="px-2 border text-start">Income Voucher</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <th class="px-2 border">SN</th>
                                        <th class="px-2 border">Ref Inv</th>
                                        <th class="px-2 border">Date</th>
                                        <th class="px-2 border text-end">Total</th>
                                    </tr>
                                    <tr v-for="(inc, i) in incomeVoucher" :key="i">
                                        <td class="px-2 border">{{ i + 1 }}</td>
                                        <td class="px-2 border">{{ inc.id }}</td>
                                        <td class="px-2 border">{{ formatDate(inc.inc_voucher_date) }}</td>
                                        <td class="px-2 border text-end">{{ inc.inc_voucerh_amount?.toFixed(pointLength)
                                        }}</td>
                                    </tr>
                                    <tr v-if="incomeVoucher?.length == 0">
                                        <td colspan="4" class="py-4 text-center">No income records</td>
                                    </tr>
                                </tbody>
                                <tfoot>
                                    <tr class="font-bold bg-gray-50">
                                        <td colspan="3" class="px-2 py-1 border text-end">Total:</td>
                                        <td class="px-2 py-1 border text-end">{{
                                            totalIncomeVoucherAmount?.toFixed(pointLength) }}</td>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>
                    </div>

                    <div class="rounded-md box bg-gray-50">

                        <div class="table-responsive">
                            <table class="w-full border-collapse table-auto">
                                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                    <tr>
                                        <th colspan="9" class="px-2 py-2 border">
                                            <div class="flex justify-between ">
                                                <h6>Stock</h6>
                                            </div>

                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <th class="px-2 border text-start">SN</th>
                                        <th class="px-2 border text-start">Product</th>
                                        <!--<th class="px-2 border text-start">Batch ID</th>-->
                                        <th class="px-2 border text-start">Average Buy Price</th>
                                        <!--<th class="px-2 border text-start">Average Sale Price</th>-->
                                        <th class="px-2 border text-start">Last Buy Price</th>
                                        <th class="px-2 border text-start">Last MRP</th>
                                        <!--<th class="px-2 border text-start">Last Sale Price</th>-->
                                        <th class="px-2 border text-start">Stock Quantity</th>
                                    </tr>
                                    <tr v-for="(i, index) in shadeStore" :key="i.id">
                                        <td class="px-2 border">{{ index + 1 }}</td>
                                        <td class="px-2 border">{{ i.product?.product_name || 'N/A' }}</td>
                                        <!--<td class="px-2 border">{{ i.batch_id }}</td>-->
                                        <td class="px-2 border">{{ i.shade_average_buy_price?.toFixed(pointLength) }}
                                        </td>
                                        <!--<td class="px-2 border">{{ i.shade_average_sale_price }}</td>-->
                                        <td class="px-2 border">{{ i.shade_last_buy_price?.toFixed(pointLength) }}</td>
                                        <td class="px-2 border">{{ i.shade_last_mrp?.toFixed(pointLength) }}</td>
                                        <!--<td class="px-2 border">{{ i.shade_last_sale_price }}</td>-->
                                        <td class="px-2 border">{{ i.shade_stock_quantity }}</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>





            </div>
        </div>
        <MyModal size="md" class="no-print" v-model="showCreateModal" title="Return Stock" :submit="submitCreateForm"
            :submitBtn="true" :closeBtn="true">
            <div class="grid grid-cols-12 gap-3">
                <!-- Khamari -->
                <div class="col-span-12 md:col-span-3">
                    <label class="form-label">Khamari</label>
                    <input readonly :value="khamariInfo.party_name" type="text" class="form-control" />
                </div>

                <!-- Shade -->
                <div class="col-span-12 md:col-span-3">
                    <label class="form-label">Shade</label>
                    <input readonly :value="shadeInfo.shade_name" type="text" class="form-control" />
                </div>

                <!-- Batch -->
                <div class="col-span-12 md:col-span-3">
                    <label class="form-label">Batch</label>
                    <input readonly :value="batchInfo.batch_title" type="text" class="form-control" />
                </div>

                <!-- Date -->
                <div class="col-span-12 md:col-span-3">
                    <label class="form-label">Date</label>
                    <input v-model="returnDate" type="datetime-local" class="form-control" />
                </div>

                <!-- Stock Table -->
                <div class="col-span-12">
                    <div class="table-responsive">
                        <table class="w-full border-collapse table-auto">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr>
                                    <th class="px-2 border text-start">SN</th>
                                    <th class="px-2 border text-start">Product</th>
                                    <th class="px-2 border text-start">Available</th>
                                    <th class="px-2 border text-start">Buy Price</th>
                                    <th class="px-2 border text-start">Return Qty</th>
                                    <th class="px-2 border text-start">Total</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(i, index) in returnItems" :key="i.id">
                                    <td class="px-2 border">{{ index + 1 }}</td>
                                    <td class="px-2 border">{{ i.product?.product_name || 'N/A' }}</td>
                                    <td class="px-2 border">{{ i.shade_stock_quantity }}</td>
                                    <td class="px-2 border">{{ i.shade_average_buy_price }}</td>
                                    <td class="px-2 border">
                                        <input type="number" min="0" :max="i.shade_stock_quantity"
                                            v-model.number="i.return_qty" @input="updateAmount()"
                                            class="form-control" />
                                    </td>
                                    <td class="px-2 border">
                                        {{ (i.return_qty || 0) * i.shade_average_buy_price }}
                                    </td>
                                </tr>
                            </tbody>
                            <!-- Footer total -->
                            <tfoot>
                                <tr>
                                    <td colspan="5" class="px-2 font-bold border text-end">Total</td>
                                    <td class="px-2 font-bold border">{{ totalReturn }}</td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>

                <!-- Discount -->
                <div class="col-span-12 md:col-span-6">
                    <label class="form-label">Discount Amount</label>
                    <input @input="updateAmount()" type="number" v-model.number="discountAmount" class="form-control" />
                </div>

                <!-- Due Adjustment -->
                <div class="col-span-12 md:col-span-6">
                    <label class="form-label">Due Adjustment</label>
                    <input readonly type="number" v-model.number="dueAdjustment" class="form-control" />
                </div>
            </div>
        </MyModal>

        <MyModal size="lg" class=" no-print" v-model="showBatchCloseModal" title="Batch Close "
            :submit="submitBatchClosing" :submitBtn="true" :closeBtn="true" :loading="isSubmit">
            <div class="grid grid-cols-12 gap-3">
                <div class="col-span-12 md:col-span-6">
                    <label class="form-label">Date</label>
                    <input v-model="closingDate" type="datetime-local" class="form-control" />
                </div>
                <div class="col-span-12 md:col-span-12">
                    <div class="table-responsive">
                        <table class="table min-w-full table-striped table-hover table-bordered whitespace-nowrap">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr>
                                </tr>
                            </thead>

                            <tbody>
                                <tr class="border-b">
                                    <th class="py-3"></th>
                                    <th class="py-3">Profit</th>
                                    <th class="py-3">Loss</th>
                                </tr>
                                <tr class="border-b">
                                    <td class="py-3">Khamari Gross Profit From This Batch</td>
                                    <td class="py-3">{{ batchCalculations.khamariGrossProfit > 0 ?
                                        batchCalculations.khamariGrossProfit : '' }}</td>
                                    <td class="py-3">{{ batchCalculations.khamariGrossProfit < 0 ? ((-1) *
                                        (batchCalculations.khamariGrossProfit)) : '' }}</td>
                                </tr>
                                <tr class="border-b">
                                    <td class="py-3">Company Profit</td>
                                    <td class="py-3">{{ (actualIncome - totalExpense -
                                        batchCalculations.khamariGrossProfit) > 0 ? (actualIncome - totalExpense -
                                            batchCalculations.khamariGrossProfit).toFixed(pointLength) : '' }}</td>
                                    <td class="py-3">{{ (actualIncome - totalExpense -
                                        batchCalculations.khamariGrossProfit) < 0 ? ((-1) * (actualIncome - totalExpense
                                            - batchCalculations.khamariGrossProfit)).toFixed(pointLength) : '' }}</td>
                                </tr>
                                <tr
                                    class="bg-gray-400 border-b dark:bg-black-800 hover:bg-gray-400 dark:hover:bg-gray-800">
                                    <td class="py-3 text-end">Total {{ (actualIncome - totalExpense) > 0 ? 'Profit' :
                                        'Loss' }}</td>
                                    <td class="py-3">{{ (actualIncome - totalExpense) > 0 ? (actualIncome -
                                        totalExpense).toFixed(pointLength) : '' }}</td>
                                    <td class="py-3">{{ (actualIncome - totalExpense) < 0 ? ((-1) * (actualIncome -
                                        totalExpense)).toFixed(pointLength) : '' }}</td>
                                </tr>
                            </tbody>

                        </table>
                    </div>
                </div>

                <!--<label class="form-label">Khamari</label>
          <input readonly :value="khamariInfo.party_name" type="text" class="form-control" />-->
            </div>
        </MyModal>
    </CustomLayout>
</template>

<script setup>
import { ref, reactive, watch, computed } from 'vue'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import { usePage } from '@inertiajs/vue3'
import { format } from 'date-fns'
import MyModal from '@/Components/MyModal.vue';
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'
import { router } from '@inertiajs/vue3'
import { Head } from '@inertiajs/vue3';
import Swal from 'sweetalert2'

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)
const currencySymbol = page.props.appSettings.currency
const pointLength = page.props.appSettings.point_length



const formatDate = (date) => {
    if (!date) return 'N/A'
    return format(new Date(date), 'dd-MM-yyyy')
}

const showCreateModal = ref(false);
const isSubmit = ref(false);
const closingDate = ref(getCurrentDateTimeLocal())



function getCurrentDateTimeLocal() {
    const now = new Date();
    const offset = now.getTimezoneOffset();
    const localTime = new Date(now.getTime() - offset * 60 * 1000);
    return localTime.toISOString().slice(0, 16); // YYYY-MM-DDTHH:MM
}


const props = defineProps({
    batchInfo: Object,
    shadeInfo: Object,
    khamariInfo: Object,
    expenses: Array,
    collections: Array,
    income: Array,
    totalExpense: Number,
    totalIncome: Number,


    totalPurchaseAmount: Number,
    totalSaleAmount: Number,

    totalExpenseVoucherAmount: Number,
    totalIncomeVoucherAmount: Number,


    profit: Number,
    totalCollectedQuantity: Number,
    totalCollectedWeight: Number,
    totalSaleQuantity: Number,
    liveStockTotal: Number,
    totalDeathCount: [Number, String],

    actualIncome: Number,
    shadeStore: Array,
    returnInv: Array,
    expenseVoucher: Array,
    incomeVoucher: Array,

})

const openCreateModal = () => {
    showCreateModal.value = true
}

const returnItems = ref(
    props.shadeStore.map((item) => ({
        ...item,
        return_qty: 0,
    }))
);

const discountAmount = ref(0);
const dueAdjustment = ref(0);
const returnDate = ref(getCurrentDateTimeLocal());
const showBatchCloseModal = ref(false);

// computed total
const totalReturn = computed(() =>
    returnItems.value.reduce(
        (sum, i) => sum + (i.return_qty || 0) * i.shade_average_buy_price,
        0
    )
);

const submitCreateForm = async () => {
    try {
        isSubmit.value = true;

        const payload = {
            party_id: props.khamariInfo.id,
            shade_id: props.shadeInfo.id,
            batch_id: props.batchInfo.id,
            date: returnDate.value,
            discount_amount: discountAmount.value,
            due_adjustment: dueAdjustment.value,
            total_return_amount: totalReturn.value,
            items: returnItems.value
                .filter((i) => i.return_qty > 0)
                .map((i) => ({
                    shade_store_id: i.id,
                    product_id: i.product_id,
                    return_qty: i.return_qty,
                    price: i.shade_average_buy_price,
                    total: i.return_qty * i.shade_average_buy_price,
                })),
        };

        console.log("Submitting return payload:", payload); // ✅ inside try

        await router.post(route('batch-stock-return.BatchStockReturn'), payload, {
            onSuccess() {
                isSubmit.value = false;
                showCreateModal.value = false;
                resetModalData();
                router.reload();
            },
            onError() {
                isSubmit.value = false;
            }
        });

    } catch (error) {
        console.error("Submit error:", error);
        isSubmit.value = false;
    }
};

const updateAmount = () => {
    dueAdjustment.value = totalReturn.value - discountAmount.value
}



// Computed values for table
const batchCalculations = computed(() => {
    const quantity = props.batchInfo.batch_standard_quantity || 0;
    const totalCollectedWeight = props.totalCollectedWeight || 0;

    // Avoid division by zero
    const costPerKg = totalCollectedWeight > 0
        ? Number((props.totalExpense / totalCollectedWeight).toFixed(2))
        : 0;

    const profitPerKg = Number((props.batchInfo.batch_fixed_cost_for_meat - costPerKg).toFixed(2));

    const netProfit = Number((profitPerKg - props.batchInfo.batch_processing_fee).toFixed(2));

    const khamariProfitShareKg = quantity > 0
        ? Number((netProfit * (props.batchInfo?.batch_khamari_profit_share / 100)).toFixed(2))
        : 0;

    const khamariProcessingFeeShare = Number((props.batchInfo.batch_processing_fee * (props.batchInfo?.batch_khamari_processing_fee_share / 100)).toFixed(2));

    const totalKhamariShare = Number((khamariProfitShareKg + khamariProcessingFeeShare).toFixed(2));

    const batchFixedProductionCost = Number(props.batchInfo.batch_fixed_production_cost || 0);

    const totalProfitPerKg = Number((props.batchInfo.batch_khamari_incentive + khamariProfitShareKg).toFixed(2));

    const grossProfit = totalCollectedWeight > 0
        ? Number((props.totalCollectedWeight * (totalKhamariShare + props.batchInfo.batch_khamari_incentive)).toFixed(2))
        : 0;
    const khamariGrossProfit = grossProfit > 0 ? grossProfit : 0;

    return {
        costPerKg,
        profitPerKg,
        netProfit,
        khamariProfitShareKg,
        khamariProcessingFeeShare,
        totalKhamariShare,
        batchFixedProductionCost,
        totalProfitPerKg,
        khamariGrossProfit,
    };
});
const totalReturnQuantity = computed(() =>
    props.returnInv.reduce((sum, item) => sum + Number(item.quantity), 0)
)

// Computed total price
const totalReturnPrice = computed(() =>
    props.returnInv.reduce((sum, item) => sum + Number(item.quantity) * Number(item.rate), 0)
)

const totalIncomeQuantity = computed(() => {
    return props.income.reduce((sum, row) => sum + (row.quantity || 0), 0);
});

const totalIncomeAmount = computed(() => {
    return props.income.reduce((sum, row) => sum + (row.actual || 0), 0);
});

const totalExpenseQuantity = computed(() =>
    props.expenses.reduce((sum, inv) => sum + (Number(inv.quantity) || 0), 0)
);

const totalExpenseAmount = computed(() =>
    props.expenses.reduce((sum, inv) => sum + ((Number(inv.quantity) || 0) * (Number(inv.rate) || 0)), 0)
);

// const goForApproveState = () => {
//     router.post(route('batch-close.BatchCloseApprove', props.batchInfo.id), {
//     },
//         {
//             onSuccess: () => {
//             },
//             onError: (errs) => {
//             },
//         }
//     )
// }

const goForApproveState = () => {
    Swal.fire({
        title: 'Are you sure?',
        text: "Do you want to approve this batch?",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Yes, approve it!',
        cancelButtonText: 'Cancel'
    }).then((result) => {
        if (result.isConfirmed) {
            // Make the request only if user confirms
            router.post(
                route('batch-close.BatchCloseApprove', props.batchInfo.id),
                {},
                {
                    onSuccess: () => {
                        Swal.fire(
                            'Approved!',
                            'The batch has been approved.',
                            'success'
                        )
                    },
                    onError: (errs) => {
                        Swal.fire(
                            'Error!',
                            'Something went wrong.',
                            'error'
                        )
                    },
                }
            )
        }
    })
}

const submitBatchClosing = () => {
    // Correct way: use .value
    //alert(batchCalculations.value.khamariGrossProfit)

    router.post(route('batch-close.BatchClosing', props.batchInfo.id), {
        khamari_gross_profit: batchCalculations.value.khamariGrossProfit,
        company_profit: props.actualIncome - props.totalExpense - batchCalculations.value.khamariGrossProfit,
        total_profit: props.actualIncome - props.totalExpense,
        khamari_id: props.khamariInfo.id,
        date: closingDate.value
    },
        {
            onSuccess: () => {
                showBatchCloseModal.value = false
                isSubmit.value = false
            },
            onError: (errs) => {
                isSubmit.value = false
            },
        }
    )
}


</script>
