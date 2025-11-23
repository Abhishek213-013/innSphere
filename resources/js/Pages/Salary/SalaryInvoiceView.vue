<template>

    <Head title="Salary Invoice" />
    <CustomLayout>
        <div class="block justify-between page-header md:flex no-print">
            <div>
                <h3 class="text-[1.125rem] font-semibold text-defaulttextcolor dark:text-white">
                    {{ $t('salaryInvoiceDetails') }}
                </h3>
            </div>
            <ol class="flex items-center whitespace-nowrap min-w-0">
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a href="/dashboard" class="flex items-center text-primary hover:text-primary dark:text-primary">
                        {{ $t('dashboard') }}
                        <i class="ti px-[0.5rem] text-[#8c9097] dark:text-white/50">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a href="/salary-setup" class="flex items-center text-primary hover:text-primary dark:text-primary">
                        {{ $t('salarySetup') }}
                    </a>
                </li>
            </ol>
        </div>

        <PrintLayout>
            <div class="box">
                <div class="box-header no-print flex justify-end">
                    <button @click.prevent="printPage" type="button"
                        class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
                        <i class="ti ti-printer text-[0.8rem]"></i>
                    </button>
                </div>

                <div class="box-body">
                    <div class="flex justify-between mb-4">
                        <div>
                            <h6 class="font-semibold">SALARY INVOICE</h6>
                            <p><strong>Salary ID:</strong> {{ padToSixDigits(salary.id) }}</p>
                            <p><strong>Employee:</strong> {{ salary.employee?.party_name || 'N/A' }}</p>
                            <p><strong>Month:</strong> {{ salary.sal_setup_monthly_for_month }}</p>
                            <p><strong>Year:</strong> {{ salary.sal_setup_monthly_for_year }}</p>
                            <p><strong>Status:</strong>
                                <span v-if="salary.status == 3" class="text-green-600 font-bold">Paid</span>
                                <span v-else class="text-red-500 font-bold">Unpaid</span>
                            </p>
                        </div>

                        <div class="text-end">
                            <h6 class="font-semibold">CREATED BY</h6>
                            <p><strong>Name:</strong> {{ salary.created_by?.name }} || {{ salary.created_by?.role }}</p>
                            <p><strong>Created Date:</strong> {{ formatDate(salary.created_at) }}</p>
                            <h6 class="font-semibold">PRINT BY</h6>
                            <p><strong>Name:</strong> {{ loggedInUser?.name }} || {{ loggedInUser?.role }}</p>
                            <p><strong>Print Date:</strong> {{ formatDate(new Date()) }}</p>
                        </div>
                    </div>

                    <!-- Earnings and Deductions -->
                    <div class="flex justify-between mb-4">
                        <div class="w-1/2 me-2">
                            <h6 class="text-center font-semibold mb-2">EARNINGS</h6>
                            <table class="w-full border-collapse border border-gray-300">
                                <tbody>
                                    <tr>
                                        <th class="border px-2 text-start">Basic</th>
                                        <td class="border px-2 text-end">{{ salary.sal_setup_monthly_basic }}</td>
                                    </tr>
                                    <tr>
                                        <th class="border px-2 text-start">Medical</th>
                                        <td class="border px-2 text-end">{{ salary.sal_setup_monthly_medical }}</td>
                                    </tr>
                                    <tr>
                                        <th class="border px-2 text-start">House Rent</th>
                                        <td class="border px-2 text-end">{{ salary.sal_setup_monthly_house_rent }}</td>
                                    </tr>
                                    <tr>
                                        <th class="border px-2 text-start">Transport</th>
                                        <td class="border px-2 text-end">{{ salary.sal_setup_monthly_transport_allowence
                                            }}</td>
                                    </tr>
                                    <tr>
                                        <th class="border px-2 text-start">Dining</th>
                                        <td class="border px-2 text-end">{{ salary.sal_setup_monthly_dining_allowance }}
                                        </td>
                                    </tr>
                                    <tr>
                                        <th class="border px-2 text-start">Attendance Bonus</th>
                                        <td class="border px-2 text-end">{{ salary.sal_setup_monthly_attendence_bonus }}
                                        </td>
                                    </tr>
                                    <tr>
                                        <th class="border px-2 text-start">Other Pay</th>
                                        <td class="border px-2 text-end">{{ salary.sal_setup_monthly_other_pay }}</td>
                                    </tr>
                                    <tr class="font-bold bg-gray-100">
                                        <th class="border px-2 text-start">Total Earnings</th>
                                        <td class="border px-2 text-end">{{ totalEarnings }}</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>

                        <div class="w-1/2">
                            <h6 class="text-center font-semibold mb-2">DEDUCTIONS</h6>
                            <table class="w-full border-collapse border border-gray-300">
                                <tbody>
                                    <tr>
                                        <th class="border px-2 text-start">Absent</th>
                                        <td class="border px-2 text-end">{{ salary.sal_setup_monthly_absent_deduction }}
                                        </td>
                                    </tr>
                                    <tr>
                                        <th class="border px-2 text-start">Other Deduction</th>
                                        <td class="border px-2 text-end">{{ salary.sal_setup_monthly_other_deduction }}
                                        </td>
                                    </tr>
                                    <tr>
                                        <th class="border px-2 text-start">Advance</th>
                                        <td class="border px-2 text-end">{{ salary.sal_setup_monthly_advance_deduction
                                            }}</td>
                                    </tr>
                                    <tr>
                                        <th class="border px-2 text-start">PF Deduction</th>
                                        <td class="border px-2 text-end">{{ salary.salary_pay_pf_deduction }}</td>
                                    </tr>
                                    <tr>
                                        <th class="border px-2 text-start">Gratuity</th>
                                        <td class="border px-2 text-end">{{ salary.salary_pay_gratuity_deduction }}</td>
                                    </tr>
                                    <tr class="font-bold bg-gray-100">
                                        <th class="border px-2 text-start">Total Deductions</th>
                                        <td class="border px-2 text-end">{{ totalDeductions }}</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <div class="text-end font-semibold mt-4">
                        <h6>Net Salary: {{ netSalary }}</h6>
                    </div>

                    <div class="flex justify-between pt-6 mt-6 border-t">
                        <div>
                            <h6 class="mb-7">Employee Signature</h6>
                            <p>............................</p>
                            <p class="font-semibold">{{ salary.employee?.party_name }}</p>
                        </div>
                        <div class="text-end">
                            <h6 class="mb-7">Authorized Signature</h6>
                            <p>............................</p>
                            <p class="font-semibold">{{ companyName[0]?.company_name }}</p>
                        </div>
                    </div>
                </div>
            </div>
        </PrintLayout>
    </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';
import { format } from 'date-fns';
// import { defineProps } from 'vue';

const props = defineProps({
    salary: Object,
    totalEarnings: Number,
    totalDeductions: Number,
    netSalary: Number,
    loggedInUser: Object,
    companyName: Array
});

const dateFormat = 'MMM dd yyyy';

function formatDate(val) {
    if (!val || isNaN(new Date(val))) return 'N/A';
    return format(new Date(val), `${dateFormat} HH:mm`);
}

const padToSixDigits = (num) => num.toString().padStart(6, '0');

const printPage = () => window.print();
</script>

<style scoped>
@media print {

    .no-print,
    .no-print * {
        display: none !important;
    }
}
</style>
