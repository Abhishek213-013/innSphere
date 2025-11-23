<script setup>
import { Head, router, usePage } from '@inertiajs/vue3'
import { ref } from 'vue'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import { format } from 'date-fns'
import PrintLayout from '../Print/PrintLayout.vue';

const page = usePage()
const appSettings = page.props.appSettings

const currencySymbol = appSettings.currency_symbol
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy'
const pointLength = appSettings.point_length || 2

function formatDate(val) {
    if (!val || isNaN(new Date(val))) return 'N/A'
    return format(new Date(val), `${dateFormat} HH:mm`)
}
function padToSixDigits(num) {
    //return num.toString().padStart(6, '0');
}

const props = defineProps({
    data: Object,
});

const data = page.props.data
const filters = page.props.filters || {}
const startDate = ref(filters.start_date || '')
const endDate = ref(filters.end_date || '')

const submitFilters = () => {
    router.get(route('day-book.index'), {
        start_date: startDate.value,
        end_date: endDate.value,
    }, {
        preserveState: true,
        preserveScroll: true,
    })
}
const printPage = () => {
    window.print();
};


</script>




<template>

    <Head title="DayBook Report" class="no-print" />
    <CustomLayout>
        <div class="justify-between block page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    Day Book
                </h3>
            </div>
            <ol class="flex items-center min-w-0 whitespace-nowrap">
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <Link class="flex items-center truncate text-primary hover:text-primary dark:text-primary"
                        href="/dashboard">
                    Dashboard
                    <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </Link>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <span class="flex items-center truncate text-primary hover:text-primary dark:text-primary">
                        Day Book
                    </span>
                </li>
            </ol>
        </div>

        <div class="box">
            <div class="items-center justify-between box-header no-print">
                <div class="text-lg font-semibold box-title">Day Book</div>
                <div class="flex gap-2 prism-toggle">

                    <button @click.prevent="printPage" type="button"
                        class="px-3 py-2 text-sm font-medium ti-btn ti-btn-teal-full">
                        <i class="ti ti-printer text-[0.8rem]"></i>
                    </button>
                </div>
            </div>
        </div>


        <div class="w-full p-4 mb-4 rounded-md box bg-secondary/10 no-print">
            <div class="grid grid-cols-1 gap-4 sm:grid-cols-2 md:grid-cols-3">
                <div>
                    <label class="form-label">Start Date</label>
                    <input type="date" v-model="startDate" class="form-control" />
                </div>
                <div>
                    <label class="form-label">End Date</label>
                    <input type="date" v-model="endDate" class="form-control" />
                </div>
            </div>
            <div class="flex justify-end gap-2 mt-4">
                <button @click.prevent="submitFilters" class="px-5 py-2 text-sm ti-btn ti-btn-primary">
                    <i class="ti ti-search me-1"></i> Search
                </button>
            </div>
        </div>
        <div class="box">
            <div class="box-body">
                <PrintLayout>

                    <div class="grid grid-cols-12 gap-3">
                        <div class="col-span-12 md:col-span-6">
                            <div class="table-responsive">
                                <table
                                    class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                                    <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                        <tr class="border-b border-defaultborder">
                                            <th colspan="2" class="text-start">Cash Transaction</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td class="py-4 text-center">Opening Cash</td>
                                            <td class="py-4 text-center">{{ currencySymbol }}
                                                {{ props.data.openingCash }}
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="py-4 text-center">Collection</td>
                                            <td class="py-4 text-center">{{ currencySymbol }}
                                                {{
                                                    props.data.cash_books?.reduce((sum, i) => sum +
                                                        (parseFloat(i.cash_transaction_amount_in) || 0),
                                                        0).toFixed(pointLength)
                                                }}
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="py-4 text-center">Payment</td>
                                            <td class="py-4 text-center">{{ currencySymbol }}
                                                {{
                                                    props.data.cash_books?.reduce((sum, i) => sum +
                                                        (parseFloat(i.cash_transaction_amount_out) ||
                                                            0),
                                                        0).toFixed(pointLength)
                                                }}
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="py-4 text-center">Closing Cash</td>
                                            <td class="py-4 text-center">{{ currencySymbol }}
                                                {{
                                                    (
                                                        props.data.openingCash +
                                                        props.data.cash_books?.reduce((sum, i) => sum +
                                                            (parseFloat(i.cash_transaction_amount_in) || 0),
                                                            0)
                                                        -
                                                        props.data.cash_books?.reduce((sum, i) => sum +
                                                            (parseFloat(i.cash_transaction_amount_out) ||
                                                                0),
                                                            0)
                                                    ).toFixed(pointLength)
                                                }}
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        <div class="col-span-12 md:col-span-6">
                            <div class="table-responsive">
                                <table
                                    class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                                    <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                        <tr class="border-b border-defaultborder">
                                            <th colspan="2" class="text-start">Bank Transaction</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td class="py-4 text-center">Opening Bank</td>
                                            <td class="py-4 text-center">{{ currencySymbol }}
                                                {{ (props.data.openingBank || 0) }}
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="py-4 text-center">Collection</td>
                                            <td class="py-4 text-center">{{ currencySymbol }}
                                                {{
                                                    props.data.bank_books?.reduce((sum, i) => sum +
                                                        (parseFloat(i.bank_transaction_amount_in) || 0),
                                                        0).toFixed(pointLength)
                                                }}
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="py-4 text-center">Payment</td>
                                            <td class="py-4 text-center">{{ currencySymbol }}
                                                {{
                                                    props.data.bank_books?.reduce((sum, i) => sum +
                                                        (parseFloat(i.bank_transaction_amount_out) ||
                                                            0),
                                                        0).toFixed(pointLength)
                                                }}
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="py-4 text-center">Closing Bank</td>
                                            <td class="py-4 text-center">{{ currencySymbol }}
                                                {{
                                                    (
                                                        props.data.openingBank +
                                                        props.data.bank_books?.reduce((sum, i) => sum +
                                                            (parseFloat(i.bank_transaction_amount_in) || 0),
                                                            0)
                                                        -
                                                        props.data.bank_books?.reduce((sum, i) => sum +
                                                            (parseFloat(i.bank_transaction_amount_out) ||
                                                                0),
                                                            0)
                                                    ).toFixed(pointLength)
                                                }}
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        <!--<div class="col-span-12 md:col-span-12">
            <div class="table-responsive">
              <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                  <tr class="border-b border-defaultborder">
                    <th colspan="2" class="text-start">Invoice Transaction</th>
                  </tr>
                </thead>
              </table>
            </div>
          </div>
          <div class="col-span-12 md:col-span-6">
            <div class="table-responsive">
              <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                <tbody>
                  <tr>
                    <td class="py-4 text-center">In Amount</td>
                    <td class="py-4 text-center">
                      {{
                        props.data.purchase_returns?.reduce((sum, i) => sum + (parseFloat(i.purchase_return_paid_amount)
                          ||
                          0), 0) +
                        props.data.sale_invoice_payments?.reduce((sum, i) => sum + (parseFloat(i.sale_payment_amount) ||
                          0), 0) +
                        props.data.income_voucher_payments?.reduce((sum, i) => sum + (parseFloat(i.inc_vou_pay_amount) ||
                          0), 0) +
                        props.data.loans?.reduce((sum, i) => sum + (parseFloat(i.loan_amount) || 0), 0)

                      }}
                    </td>
                  </tr>
                  <tr>
                    <td class="py-4 text-center">out Amount</td>
                    <td class="py-4 text-center">
                      {{
                        props.data.purchase_invoice_payments?.reduce((sum, i) => sum +
                          (parseFloat(i.purchase_inv_payment_amount) || 0), 0) +
                        props.data.sale_returns?.reduce((sum, i) => sum + (parseFloat(i.sale_return_paid_amount) || 0), 0)
                        +
                        props.data.expense_voucher_payments?.reduce((sum, i) => sum + (parseFloat(i.exp_vou_pay_amount) ||
                          0), 0) +
                        props.data.loan_payments?.reduce((sum, i) => sum + (parseFloat(i.loan_payment_amount) || 0), 0) +
                        props.data.loan_payments?.reduce((sum, i) => sum + (parseFloat(i.loan_interest_amount) || 0), 0)

                      }}
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>-->
                    </div>
                    <!-- 1. Purchase Invoices -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Purchase Invoices List</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th scope="col" class="text-start">SN</th>
                                    <th scope="col" class="text-start">ID</th>
                                    <th scope="col" class="text-start">Supplier</th>
                                    <th scope="col" class="text-start">Invoice Date</th>
                                    <th scope="col" class="text-start">Net Amount</th>
                                    <th scope="col" class="text-start">Paid Amount</th>
                                    <th scope="col" class="text-start">Due Amount</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(invoice, index) in props.data.purchase_invoices" :key="invoice.id"
                                    class="border-b border-defaultborder">
                                    <th>{{ index + 1 }}</th>
                                    <td>
                                        <a :href="`/purchase_invoices/${invoice.id}`" target="_blank"
                                            class="truncate text-primary hover:text-primary dark:text-primary">
                                            <div>
                                                <div class="pb-1 leading-none">
                                                    <span class="font-extrabold">P-INV-{{ padToSixDigits(invoice.id)
                                                    }}</span>
                                                </div>
                                                <div class="leading-none">
                                                    <span class="text-[0.6875rem] font-bold">Chalan No: </span>
                                                    <span class="text-[0.6875rem]">{{ invoice.purchase_chalan_number
                                                    }}</span>
                                                </div>
                                            </div>
                                        </a>
                                    </td>
                                    <td>{{ invoice.party_name || 'N/A' }}</td>
                                    <td>{{ formatDate(invoice?.purchase_inv_date) }}</td>
                                    <td>{{ invoice.purchase_inv_neet_amount }} {{ currencySymbol }}</td>
                                    <td>{{ invoice.total_paid_amount || '0.00' }} {{ currencySymbol }}</td>
                                    <td>{{ invoice.due_amount || '0.00' }} {{ currencySymbol }}</td>
                                </tr>
                                <tr v-if="props.data.purchase_invoices?.length == 0">
                                    <td colspan="7" class="py-4 text-center">No invoices found.</td>
                                </tr>
                            </tbody>
                            <tfoot v-if="props.data.purchase_invoices?.length">
                                <tr class="font-bold bg-gray-100">
                                    <td colspan="4" class="pr-2 text-right">Total:</td>
                                    <td>
                                        {{
                                            props.data.purchase_invoices?.reduce((sum, i) => sum +
                                                (parseFloat(i.purchase_inv_neet_amount) ||
                                                    0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                    <td>
                                        {{
                                            props.data.purchase_invoices?.reduce((sum, i) => sum +
                                                (parseFloat(i.total_paid_amount) || 0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                    <td>
                                        {{
                                            props.data.purchase_invoices?.reduce((sum, i) => sum + (parseFloat(i.due_amount)
                                                || 0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>

                    <!-- 2. Purchase Invoice Payments -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Purchase Invoices Payments</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th>SN</th>
                                    <th>Invoice ID</th>
                                    <th>Party</th>
                                    <th>Payment Date</th>
                                    <th>Amount</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(invoice, index) in props.data.purchase_invoice_payments" :key="invoice.id"
                                    class="border-b border-defaultborder">
                                    <th>{{ index + 1 }}</th>
                                    <td>
                                        <a :href="`/due-payment/${invoice.id}`" target="_blank"
                                            class="truncate text-primary hover:text-primary dark:text-primary">
                                            <div>
                                                <div class="pb-1 leading-none">
                                                    <span class="font-extrabold">P_PAY-INV-{{ padToSixDigits(invoice.id)
                                                    }}</span>
                                                </div>
                                            </div>
                                        </a>
                                    </td>
                                    <td>{{ invoice.party_name || 'N/A' }}</td>
                                    <td>{{ formatDate(invoice?.purchase_inv_payment_date) }}</td>
                                    <td> {{ currencySymbol }} {{ invoice.purchase_inv_payment_amount || '0.00' }}</td>
                                </tr>
                                <tr v-if="props.data.purchase_invoice_payments?.length == 0">
                                    <td colspan="5" class="py-4 text-center">No invoices found.</td>
                                </tr>
                            </tbody>
                            <tfoot v-if="props.data.purchase_invoice_payments?.length">
                                <tr class="font-bold bg-gray-100">
                                    <td colspan="4" class="pr-2 text-right">Total:</td>
                                    <td>
                                        {{ currencySymbol }}
                                        {{
                                            props.data.purchase_invoice_payments?.reduce((sum, i) => sum +
                                                (parseFloat(i.purchase_inv_payment_amount) ||
                                                    0),
                                                0).toFixed(pointLength)
                                        }}
                                    </td>

                                </tr>
                            </tfoot>
                        </table>
                    </div>



                    <!-- 3. Purchase Returns -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Purchase Return List</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th scope="col" class="text-start">SN</th>
                                    <th scope="col" class="text-start">ID</th>
                                    <th scope="col" class="text-start">Supplier</th>
                                    <th scope="col" class="text-start">Invoice Date</th>
                                    <th scope="col" class="text-start">Net Amount</th>
                                    <th scope="col" class="text-start">Paid Amount</th>
                                    <th scope="col" class="text-start">Due Adjustment</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(invoice, index) in props.data.purchase_returns" :key="invoice.id"
                                    class="border-b border-defaultborder">
                                    <th>{{ index + 1 }}</th>
                                    <td>
                                        <a :href="`/purchase-returns/${invoice.id}`" target="_blank"
                                            class="truncate text-primary hover:text-primary dark:text-primary">
                                            <div>
                                                <div class="pb-1 leading-none">
                                                    <span class="font-extrabold">P-R-INV-{{ padToSixDigits(invoice.id)
                                                    }}</span>
                                                </div>
                                            </div>
                                        </a>
                                    </td>
                                    <td>{{ invoice.party_name || 'N/A' }}</td>
                                    <td>{{ formatDate(invoice?.purchase_return_date) }}</td>
                                    <td>{{ invoice.purchase_return_amount }} {{ currencySymbol }}</td>
                                    <td>{{ invoice.purchase_return_paid_amount || '0.00' }} {{ currencySymbol }}</td>
                                    <td>{{ invoice.purchase_return_adj_amount || '0.00' }} {{ currencySymbol }}</td>
                                </tr>
                                <tr v-if="props.data.purchase_returns?.length == 0">
                                    <td colspan="7" class="py-4 text-center">No invoices found.</td>
                                </tr>
                            </tbody>
                            <tfoot v-if="props.data.purchase_returns?.length">
                                <tr class="font-bold bg-gray-100">
                                    <td colspan="4" class="pr-2 text-right">Total:</td>
                                    <td>
                                        {{
                                            props.data.purchase_returns?.reduce((sum, i) => sum +
                                                (parseFloat(i.purchase_return_amount) || 0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                    <td>
                                        {{
                                            props.data.purchase_returns?.reduce((sum, i) => sum +
                                                (parseFloat(i.purchase_return_paid_amount) ||
                                                    0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                    <td>
                                        {{
                                            props.data.purchase_returns?.reduce((sum, i) => sum +
                                                (parseFloat(i.purchase_return_adj_amount) ||
                                                    0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>


                    <!-- 4. Sale Invoices -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Sale Invoices</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                        <thead class="bg-primary/10">
                            <tr>
                                <th>SN</th>
                                <th>ID</th>
                                <th>Customer</th>
                                <th>Invoice Date</th>
                                <th>Neet</th>
                                <th>paid</th>
                                <th>Due</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr v-for="(item, i) in props.data.sale_invoices" :key="item.id">
                                <td>{{ i + 1 }}</td>
                                <td>
                                    <a :href="`/sale_invoices/${item.id}`" target="_blank"
                                        class="truncate text-primary hover:text-primary dark:text-primary">
                                        <div>
                                            <div class="pb-1 leading-none">
                                                <span class="font-extrabold">S-INV-{{ padToSixDigits(item.id) }}</span>
                                            </div>
                                        </div>
                                    </a>
                                </td>
                                <td>{{ item.party_name }}</td>
                                <td>{{ formatDate(item.sale_inv_date) }}</td>
                                <td>{{ item.sale_inv_neet_amount }} {{ currencySymbol }}</td>
                                <td>{{ item.sale_inv_paid_amount }} {{ currencySymbol }}</td>
                                <td>{{ item.sale_inv_neet_amount - item.sale_inv_paid_amount -
                                    item.sale_inv_return_amount }} {{
                                        currencySymbol }}</td>
                            </tr>
                            <tr v-if="!props.data.sale_invoices?.length">
                                <td colspan="7" class="py-2 text-center">No records</td>
                            </tr>
                        </tbody>
                        <tfoot v-if="props.data.sale_invoices?.length">
                            <tr class="font-bold bg-gray-100">
                                <td colspan="4" class="pr-2 text-right">Total:</td>
                                <td>
                                    {{
                                        props.data.sale_invoices?.reduce((sum, i) => sum +
                                            (parseFloat(i.sale_inv_neet_amount) || 0),
                                            0).toFixed(pointLength)
                                    }} {{ currencySymbol }}
                                </td>
                                <td>
                                    {{
                                        props.data.sale_invoices?.reduce((sum, i) => sum +
                                            (parseFloat(i.sale_inv_paid_amount) || 0),
                                            0).toFixed(pointLength)
                                    }} {{ currencySymbol }}
                                </td>
                                <td>
                                    {{
                                        props.data.sale_invoices?.reduce((sum, i) => sum +
                                            (parseFloat(i.sale_inv_neet_amount -
                                                i.sale_inv_paid_amount
                                                - i.sale_inv_return_amount) || 0),
                                            0).toFixed(pointLength)
                                    }} {{ currencySymbol }}
                                </td>
                            </tr>
                        </tfoot>
                    </table>

                    <!-- 5. Sale Invoice Payments -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Sale Invoice Payments</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                        <thead class="bg-primary/10">
                            <tr>
                                <th>SN</th>
                                <th>ID</th>
                                <th>Party</th>
                                <th>Date</th>
                                <th>Amount</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr v-for="(item, i) in props.data.sale_invoice_payments" :key="item.id">
                                <td>{{ i + 1 }}</td>
                                <td>{{ item.id }}</td>
                                <td>{{ formatDate(item.sale_payment_date) }}</td>
                                <td>{{ item.party_name }}</td>
                                <td>{{ item.sale_payment_amount }} {{ currencySymbol }}</td>
                            </tr>
                            <tr v-if="!props.data.sale_invoice_payments?.length">
                                <td colspan="5" class="py-2 text-center">No records</td>
                            </tr>
                        </tbody>
                        <tfoot v-if="props.data.sale_invoice_payments?.length">
                            <tr class="font-bold bg-gray-100">
                                <td colspan="4" class="pr-2 text-right">Total:</td>
                                <td>
                                    {{
                                        props.data.sale_invoice_payments?.reduce((sum, i) => sum +
                                            (parseFloat(i.sale_payment_amount) || 0),
                                            0).toFixed(pointLength)
                                    }} {{ currencySymbol }}
                                </td>
                            </tr>
                        </tfoot>
                    </table>

                    <!-- 6. Sale Returns -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Sale Returns</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                        <thead class="bg-primary/10">
                            <tr>
                                <th>SN</th>
                                <th>Customer</th>
                                <th>Return Date</th>
                                <th>Memo No</th>
                                <th>Paid</th>
                                <th>Due</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr v-for="(item, i) in props.data.sale_returns" :key="item.id">
                                <td>{{ i + 1 }}</td>
                                <td>{{ item.party_name }}</td>
                                <td>{{ formatDate(item.sale_return_date) }}</td>
                                <td>{{ item.memo_no }}</td>
                                <td>{{ item.sale_return_paid_amount }} {{ currencySymbol }}</td>
                                <td>{{ item.sale_return_adj_amount }} {{ currencySymbol }}</td>
                            </tr>
                            <tr v-if="!props.data.sale_returns?.length">
                                <td colspan="5" class="py-2 text-center">No records</td>
                            </tr>
                        </tbody>
                        <tfoot v-if="props.data.sale_returns?.length">
                            <tr class="font-bold bg-gray-100">
                                <td colspan="4" class="pr-2 text-right">Total:</td>
                                <td>
                                    {{
                                        props.data.sale_returns?.reduce((sum, i) => sum +
                                            (parseFloat(i.sale_return_paid_amount) || 0),
                                            0).toFixed(pointLength)
                                    }} {{ currencySymbol }}
                                </td>
                                <td>
                                    {{
                                        props.data.sale_returns?.reduce((sum, i) => sum +
                                            (parseFloat(i.sale_return_adj_amount) || 0),
                                            0).toFixed(pointLength)
                                    }} {{ currencySymbol }}
                                </td>
                            </tr>
                        </tfoot>
                    </table>

                    <!-- 7. Income Vouchers -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Income Vouchers</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                        <thead class="bg-primary/10">
                            <tr>
                                <th>SN</th>
                                <th>ID</th>
                                <th>Date</th>
                                <th>Party</th>
                                <th>Amount</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr v-for="(item, i) in props.data.income_vouchers" :key="item.id">
                                <td>{{ i + 1 }}</td>
                                <td>{{ item.id }}</td>
                                <td>{{ formatDate(item.inc_voucher_date) }}</td>
                                <td>{{ item.party_name }}</td>
                                <td>{{ item.inc_voucerh_amount }} {{ currencySymbol }}</td>
                            </tr>
                            <tr v-if="!props.data.income_vouchers?.length">
                                <td colspan="5" class="py-2 text-center">No records</td>
                            </tr>
                        </tbody>
                        <tfoot v-if="props.data.income_vouchers?.length">
                            <tr class="font-bold bg-gray-100">
                                <td colspan="4" class="pr-2 text-right">Total:</td>
                                <td>
                                    {{
                                        props.data.income_vouchers?.reduce((sum, i) => sum +
                                            (parseFloat(i.inc_voucerh_amount) || 0),
                                            0).toFixed(pointLength)
                                    }} {{ currencySymbol }}
                                </td>
                            </tr>
                        </tfoot>
                    </table>

                    <!-- 8. Income Voucher Payments -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Income Voucher Payments</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                        <thead class="bg-primary/10">
                            <tr>
                                <th>SN</th>
                                <th>ID</th>
                                <th>Payment Date</th>
                                <th>Party</th>
                                <th>Amount</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr v-for="(item, i) in props.data.income_voucher_payments" :key="item.id">
                                <td>{{ i + 1 }}</td>
                                <td>{{ item.id }}</td>
                                <td>{{ formatDate(item.inc_vou_pay_date) }}</td>
                                <td>{{ item.party_name }}</td>
                                <td>{{ item.inc_vou_pay_amount }} {{ currencySymbol }}</td>
                            </tr>
                            <tr v-if="!props.data.income_voucher_payments?.length">
                                <td colspan="5" class="py-2 text-center">No records</td>
                            </tr>
                        </tbody>
                        <tfoot v-if="props.data.income_voucher_payments?.length">
                            <tr class="font-bold bg-gray-100">
                                <td colspan="4" class="pr-2 text-right">Total:</td>
                                <td>
                                    {{
                                        props.data.income_voucher_payments?.reduce((sum, i) => sum +
                                            (parseFloat(i.inc_vou_pay_amount) || 0),
                                            0).toFixed(pointLength)
                                    }} {{ currencySymbol }}
                                </td>
                            </tr>
                        </tfoot>
                    </table>

                    <!-- 9. Expense Vouchers -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Expense Vouchers</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                        <thead class="bg-primary/10">
                            <tr>
                                <th>SN</th>
                                <th>ID</th>
                                <th>Date</th>
                                <th>Party</th>
                                <th>Amount</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr v-for="(item, i) in props.data.expense_vouchers" :key="item.id">
                                <td>{{ i + 1 }}</td>
                                <td>{{ item.id }}</td>
                                <td>{{ formatDate(item.exp_voucher_date) }}</td>
                                <td>{{ item.party_name }}</td>
                                <td>{{ item.exp_voucerh_amount }} {{ currencySymbol }}</td>
                            </tr>
                            <tr v-if="!props.data.expense_vouchers?.length">
                                <td colspan="4" class="py-2 text-center">No records</td>
                            </tr>
                        </tbody>
                        <tfoot v-if="props.data.expense_vouchers?.length">
                            <tr class="font-bold bg-gray-100">
                                <td colspan="4" class="pr-2 text-right">Total:</td>
                                <td>
                                    {{
                                        props.data.expense_vouchers?.reduce((sum, i) => sum +
                                            (parseFloat(i.exp_voucerh_amount) || 0),
                                            0).toFixed(pointLength)
                                    }} {{ currencySymbol }}
                                </td>
                            </tr>
                        </tfoot>
                    </table>

                    <!-- 10. Expense Voucher Payments -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Expense Voucher Payments</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                        <thead class="bg-primary/10">
                            <tr>
                                <th>SN</th>
                                <th>ID</th>
                                <th>Payment Date</th>
                                <th>Party</th>
                                <th>Amount</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr v-for="(item, i) in props.data.expense_voucher_payments" :key="item.id">
                                <td>{{ i + 1 }}</td>
                                <td>{{ item.id }}</td>
                                <td>{{ formatDate(item.exp_vou_pay_date) }}</td>
                                <td>{{ item.party_name }}</td>
                                <td>{{ item.exp_vou_pay_amount }} {{ currencySymbol }}</td>
                            </tr>
                            <tr v-if="!props.data.expense_voucher_payments?.length">
                                <td colspan="4" class="py-2 text-center">No records</td>
                            </tr>
                        </tbody>
                        <tfoot v-if="props.data.expense_voucher_payments?.length">
                            <tr class="font-bold bg-gray-100">
                                <td colspan="4" class="pr-2 text-right">Total:</td>
                                <td>
                                    {{
                                        props.data.expense_voucher_payments?.reduce((sum, i) => sum +
                                            (parseFloat(i.exp_vou_pay_amount) || 0),
                                            0).toFixed(pointLength)
                                    }} {{ currencySymbol }}
                                </td>
                            </tr>
                        </tfoot>
                    </table>

                    <!--11 -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Damages</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th scope="col" class="text-start">SN</th>
                                    <th scope="col" class="text-start">ID</th>
                                    <th scope="col" class="text-start">Date</th>
                                    <th scope="col" class="text-start">Party</th>
                                    <th scope="col" class="text-start">Neet Amount</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(invoice, index) in props.data.damages" :key="invoice.id"
                                    class="border-b border-defaultborder">
                                    <th>{{ index + 1 }}</th>
                                    <td>
                                        <!--<a :href="`/purchase_invoices/${invoice.id}`" target="_blank"
                    class="truncate text-primary hover:text-primary dark:text-primary">-->
                                        <div>
                                            <div class="pb-1 leading-none">
                                                <span class="font-extrabold">DR-{{ padToSixDigits(invoice.id) }}</span>
                                            </div>
                                        </div>
                                        <!--</a>-->
                                    </td>
                                    <td>{{ formatDate(invoice?.damage_record_date) }}</td>
                                    <td>{{ invoice.party_name || 'N/A' }}</td>
                                    <td> {{ currencySymbol }} {{ invoice.damage_record_amount }}</td>
                                </tr>
                                <tr v-if="props.data.damages?.length == 0">
                                    <td colspan="5" class="py-4 text-center">No invoices found.</td>
                                </tr>
                            </tbody>
                            <tfoot v-if="props.data.damages?.length">
                                <tr class="font-bold bg-gray-100">
                                    <td colspan="4" class="pr-2 text-right">Total:</td>
                                    <td>
                                        {{
                                            props.data.damages?.reduce((sum, i) => sum + (parseFloat(i.damage_record_amount)
                                                || 0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>

                    <!--12 -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Investment</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th scope="col" class="text-start">SN</th>
                                    <th scope="col" class="text-start">ID</th>
                                    <th scope="col" class="text-start">Date</th>
                                    <th scope="col" class="text-start">Party</th>
                                    <th scope="col" class="text-start">Neet Amount</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(invoice, index) in props.data.investments" :key="invoice.id"
                                    class="border-b border-defaultborder">
                                    <th>{{ index + 1 }}</th>
                                    <td>
                                        <!--<a :href="`/purchase_invoices/${invoice.id}`" target="_blank"
                    class="truncate text-primary hover:text-primary dark:text-primary">-->
                                        <div>
                                            <div class="pb-1 leading-none">
                                                <span class="font-extrabold">I-{{ padToSixDigits(invoice.id) }}</span>
                                            </div>
                                        </div>
                                        <!--</a>-->
                                    </td>
                                    <td>{{ formatDate(invoice?.invest_date) }}</td>
                                    <td>{{ invoice.party_name || 'N/A' }}</td>
                                    <td> {{ currencySymbol }} {{ invoice.invest_amount }}</td>
                                </tr>
                                <tr v-if="props.data.investments?.length == 0">
                                    <td colspan="5" class="py-4 text-center">No invoices found.</td>
                                </tr>
                            </tbody>
                            <tfoot v-if="props.data.investments?.length">
                                <tr class="font-bold bg-gray-100">
                                    <td colspan="4" class="pr-2 text-right">Total:</td>
                                    <td>
                                        {{
                                            props.data.investments?.reduce((sum, i) => sum + (parseFloat(i.invest_amount) ||
                                                0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>

                    <!--13 -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Loan</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th scope="col" class="text-start">SN</th>
                                    <th scope="col" class="text-start">ID</th>
                                    <th scope="col" class="text-start">Date</th>
                                    <th scope="col" class="text-start">Party</th>
                                    <th scope="col" class="text-start">Amount</th>
                                    <th scope="col" class="text-start">Interest</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(invoice, index) in props.data.loans" :key="invoice.id"
                                    class="border-b border-defaultborder">
                                    <th>{{ index + 1 }}</th>
                                    <td>
                                        <!--<a :href="`/purchase_invoices/${invoice.id}`" target="_blank"
                    class="truncate text-primary hover:text-primary dark:text-primary">-->
                                        <div>
                                            <div class="pb-1 leading-none">
                                                <span class="font-extrabold">L-{{ padToSixDigits(invoice.id) }}</span>
                                            </div>
                                        </div>
                                        <!--</a>-->
                                    </td>
                                    <td>{{ formatDate(invoice?.loan_date) }}</td>
                                    <td>{{ invoice.party_name || 'N/A' }}</td>
                                    <td> {{ currencySymbol }} {{ invoice.loan_amount }}</td>
                                    <td> {{ currencySymbol }} {{ invoice.loan_interest_amount }}</td>
                                </tr>
                                <tr v-if="props.data.loans?.length == 0">
                                    <td colspan="5" class="py-4 text-center">No invoices found.</td>
                                </tr>
                            </tbody>
                            <tfoot v-if="props.data.loans?.length">
                                <tr class="font-bold bg-gray-100">
                                    <td colspan="4" class="pr-2 text-right">Total:</td>
                                    <td>
                                        {{
                                            props.data.loans?.reduce((sum, i) => sum + (parseFloat(i.loan_amount) || 0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                    <td>
                                        {{
                                            props.data.loans?.reduce((sum, i) => sum + (parseFloat(i.loan_interest_amount)
                                                || 0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>

                    <!--14 -->
                    <div class="items-center justify-between box-header no-print">
                        <div class="text-lg font-semibold box-title">Loan Payment</div>
                        <div class="flex gap-2 prism-toggle">
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table min-w-full whitespace-nowrap table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th scope="col" class="text-start">SN</th>
                                    <th scope="col" class="text-start">ID</th>
                                    <th scope="col" class="text-start">Date</th>
                                    <th scope="col" class="text-start">Party</th>
                                    <th scope="col" class="text-start">Amount</th>
                                    <th scope="col" class="text-start">Interest</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(invoice, index) in props.data.loan_payments" :key="invoice.id"
                                    class="border-b border-defaultborder">
                                    <th>{{ index + 1 }}</th>
                                    <td>
                                        <!--<a :href="`/purchase_invoices/${invoice.id}`" target="_blank"
                    class="truncate text-primary hover:text-primary dark:text-primary">-->
                                        <div>
                                            <div class="pb-1 leading-none">
                                                <span class="font-extrabold">L-{{ padToSixDigits(invoice.id) }}</span>
                                            </div>
                                        </div>
                                        <!--</a>-->
                                    </td>
                                    <td>{{ formatDate(invoice?.loan_payment_date) }}</td>
                                    <td>{{ invoice.party_name || 'N/A' }}</td>
                                    <td> {{ currencySymbol }} {{ invoice.loan_payment_amount }}</td>
                                    <td> {{ currencySymbol }} {{ invoice.loan_interest_amount }}</td>
                                </tr>
                                <tr v-if="props.data.loan_payments?.length == 0">
                                    <td colspan="5" class="py-4 text-center">No invoices found.</td>
                                </tr>
                            </tbody>
                            <tfoot v-if="props.data.loan_payments?.length">
                                <tr class="font-bold bg-gray-100">
                                    <td colspan="4" class="pr-2 text-right">Total:</td>
                                    <td>
                                        {{
                                            props.data.loan_payments?.reduce((sum, i) => sum +
                                                (parseFloat(i.loan_payment_amount) || 0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                    <td>
                                        {{
                                            props.data.loan_payments?.reduce((sum, i) => sum +
                                                (parseFloat(i.loan_interest_amount) || 0),
                                                0).toFixed(pointLength)
                                        }} {{ currencySymbol }}
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>

                </PrintLayout>

            </div>
        </div>
    </CustomLayout>
</template>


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

    #printArea {
        display: block !important;
        width: 100%;
        margin: 0;
        padding: 0.5in;
    }
}

.error {
    color: red;
    font-size: 0.8em;
}
</style>
