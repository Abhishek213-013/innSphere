<template>

    <Head title="MonthlySalary Setup" />
    <CustomLayout>
        <!--{{ salaryData }}-->
        <div class="block justify-between page-header md:flex no-print">
            <div>
                <h3
                    class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
                    {{ $t('salaryMonthly') }}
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
                        href="/employees">
                        {{ $t('employee') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/designations">
                        {{ $t('designation') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/salary_setup/pay_advance">
                        {{ $t('salaryAdvance') }}
                        <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
                    </a>
                </li>
                <li class="text-[0.813rem] ps-[0.5rem]">
                    <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate"
                        href="/salary_setup/monthly">
                        {{ $t('salaryMonthly') }}
                    </a>
                </li>
            </ol>
        </div>

        <div class="box custom-box">
            <div class="box-header justify-between items-center no-print">
                <div class="box-title text-lg font-semibold">{{ $t('salaryMonthlyList') }}</div>
                <div class="prism-toggle flex gap-2">
                    <div class="flex items-center gap-2">
                        <select v-model="filterForm.month" class="form-control">
                            <option value="">Select Month</option>
                            <option v-for="month in months" :key="month.value" :value="month.value">{{ month.text }}
                            </option>
                        </select>
                        <input v-model.number="filterForm.year" type="number" class="form-control" placeholder="Year" />

                        <button @click.prevent="fetchSalaryData" class="ti-btn ti-btn-primary-full">Search</button>
                    </div>

                </div>
            </div>
            <div class="box-body">
                <transition name="slide-fade">
                    <div class="table-responsive">
                        <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
                            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
                                <tr class="border-b border-defaultborder">
                                    <th class="border border-gray-300 text-start" style="padding:3px 3px">Employee</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Basic</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Medical</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">House Rent</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Transport</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Dining</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Att.Bonus</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Others</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Absent</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">PF</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Gratuity</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Advance</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Total</th>
                                    <th class="border border-gray-300" style="padding:3px 3px">Status</th>
                                    <th class="border border-gray-300 no-print" style="padding:3px 3px">Actions</th>
                                </tr>
                            </thead>

                            <tbody>
                                <tr v-for="employee in employees" :key="employee.id"
                                    class="border-b border-gray-300 hover:bg-gray-50">
                                    <!-- Employee Name -->
                                    <td class="border border-gray-300" style="padding:3px 3px">{{ employee.party_name }}
                                    </td>

                                    <!-- Dynamic Cells -->
                                    <template v-for="(field, index) in [
                                        'sal_setup_monthly_basic',
                                        'sal_setup_monthly_medical',
                                        'sal_setup_monthly_house_rent',
                                        'sal_setup_monthly_transport_allowence',
                                        'sal_setup_monthly_dining_allowance',
                                        'sal_setup_monthly_attendence_bonus',
                                        'sal_setup_monthly_other_pay',
                                        'sal_setup_monthly_absent_deduction',
                                        'salary_pay_pf_deduction',
                                        'salary_pay_gratuity_deduction',
                                        'sal_setup_monthly_advance_deduction'
                                    ]" :key="index">
                                        <td class="border border-gray-300" style="padding:3px 3px">
                                            <template
                                                v-if="!employeeData[employee.id].sal_setup_monthly_id || employeeData[employee.id].isEditing">
                                                <input style="padding:3px 3px"
                                                    v-model.number="employeeData[employee.id][field]" type="number"
                                                    step="0.01" class="form-control"
                                                    :class="{ 'border-red-500': errors[employee.id]?.[field] }"
                                                    @input="clearError(employee.id, field); calculateTotalAmount(employeeData[employee.id], employee.id)" />
                                            </template>
                                            <template v-else>
                                                {{ currencySymbol }} {{ employeeData[employee.id][field].toFixed(2) }}
                                            </template>
                                        </td>
                                    </template>

                                    <!-- Total -->
                                    <td class="border border-gray-300 font-semibold" style="padding:3px 3px">
                                        {{ currencySymbol }} {{ (totalAmount[employee.id]) ||
                                            calculateTotal(employeeData[employee.id]).toFixed(2) }}
                                    </td>

                                    <!-- Status -->
                                    <td class="border border-gray-300" style="padding:3px 3px">
                                        <template v-if="employeeData[employee.id].status === 3">Paid</template>
                                        <template v-else>Unpaid</template>
                                    </td>

                                    <!-- Actions -->
                                    <td class="border border-gray-300 no-print" style="padding:3px 3px">
                                        <template v-if="employeeData[employee.id].status !== 3">
                                            <!-- Edit button -->
                                            <button
                                                v-if="employeeData[employee.id].sal_setup_monthly_id && !employeeData[employee.id].isEditing"
                                                @click="employeeData[employee.id].isEditing = true"
                                                class="ti-btn ti-btn-sm ti-btn-info m-1">
                                                <i class="ti ti-edit"></i>
                                            </button>

                                            <!-- Save button -->
                                            <button v-if="employeeData[employee.id].isEditing"
                                                @click="saveSalary(employeeData[employee.id])"
                                                class="ti-btn ti-btn-sm ti-btn-primary m-1">
                                                <i class="ti ti-device-floppy"></i>
                                            </button>

                                            <!-- Cancel button -->
                                            <button v-if="employeeData[employee.id].isEditing"
                                                @click="cancelEdit(employee.id)"
                                                class="ti-btn ti-btn-sm ti-btn-warning m-1">
                                                <i class="ti ti-x"></i>
                                            </button>

                                            <!-- Paid button -->
                                            <button @click="goToPaid(employeeData[employee.id].sal_setup_monthly_id)"
                                                class="ti-btn ti-btn-sm ti-btn-success m-1"
                                                v-if="employeeData[employee.id].sal_setup_monthly_id && !employeeData[employee.id].isEditing">
                                                Paid
                                            </button>

                                            <button v-if="employeeData[employee.id].sal_setup_monthly_id == null"
                                                @click="saveSalary(employeeData[employee.id])"
                                                class="ti-btn ti-btn-sm ti-btn-primary m-1">
                                                <i class="ti ti-device-floppy"></i>
                                            </button>


                                        </template>
                                        <Link v-if="employeeData[employee.id].status == 3"
                                            :href="route('salary.invoice.show', employeeData[employee.id].sal_setup_monthly_id)"
                                            class="ti-btn ti-btn-sm ti-btn-primary">
                                        <i class="ti ti-eye"></i>
                                        </Link>

                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </transition>
            </div>
        </div>

        <!-- Paid Confirmation Modal -->
        <MyModal v-model="showModal" title="Confirm Paid Status" :submit="confirmStatusChange" :submitBtn="true"
            :closeBtn="true" :loading="isSubmit" size="md">
            <div class="grid grid-cols-12 gap-3">
                <div class="col-span-12">
                    <p class="mb-4">Are you sure you want to mark the salary for <strong>{{
                        selectedEmployee?.employee.party_name
                            }}</strong> as Paid?</p>
                </div>
                <div class="col-span-12">
                    <h4 class="form-label">Salary Details for {{months.find(m => m.value === filterForm.month)?.text}}
                        {{
                            filterForm.year }}</h4>
                    <div class="grid grid-cols-2 gap-2 mt-2">
                        <div>Basic:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.sal_setup_monthly_basic?.toFixed(2) || '0.00' }}
                        </div>
                        <div>Medical:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.sal_setup_monthly_medical?.toFixed(2) || '0.00' }}
                        </div>
                        <div>House Rent:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.sal_setup_monthly_house_rent?.toFixed(2) || '0.00'
                            }}
                        </div>
                        <div>Transport:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.sal_setup_monthly_transport_allowence?.toFixed(2)
                            ||
                            '0.00' }}
                        </div>
                        <div>Dining:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.sal_setup_monthly_dining_allowance?.toFixed(2) ||
                            '0.00'
                            }}
                        </div>
                        <div>Attendance Bonus:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.sal_setup_monthly_attendence_bonus?.toFixed(2) ||
                            '0.00'
                            }}
                        </div>
                        <div>Others:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.sal_setup_monthly_other_pay?.toFixed(2) || '0.00'
                            }}</div>
                        <div>Absent Deduction:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.sal_setup_monthly_absent_deduction?.toFixed(2) ||
                            '0.00'
                            }}
                        </div>
                        <div>PF Deduction:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.salary_pay_pf_deduction?.toFixed(2) || '0.00' }}
                        </div>
                        <div>Gratuity Deduction:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.salary_pay_gratuity_deduction?.toFixed(2) ||
                            '0.00' }}
                        </div>
                        <div>Advance Deduction:</div>
                        <div>{{ currencySymbol }}{{ selectedEmployee?.sal_setup_monthly_advance_deduction?.toFixed(2) ||
                            '0.00'
                            }}
                        </div>
                        <div class="font-semibold">Total:</div>
                        <div class="font-semibold">{{ currencySymbol }}{{ selectedEmployee ?
                            calculateTotal(selectedEmployee).toFixed(2) : '0.00' }}</div>
                        <!--<div>Note:</div>
            <div>{{ selectedEmployee?.sal_setup_monthly_note || 'N/A' }}</div>-->
                    </div>
                </div>
                <div v-if="errors[selectedEmployee?.employee_id]?.status" class="col-span-12 text-red-600 text-sm mt-1">
                    {{ errors[selectedEmployee.employee_id].status }}
                </div>
                <div class="col-span-12">
                    <label class="form-label required">Payment Date</label>
                    <input class="form-control" required type="datetime-local" v-model="selectedDate">
                </div>
            </div>
        </MyModal>
    </CustomLayout>
</template>

<script setup>
import { Head, Link } from '@inertiajs/vue3';
import { ref, reactive, computed, onMounted, watch } from 'vue';
import { router, usePage } from '@inertiajs/vue3';
import CustomLayout from '@/Layouts/CustomLayout.vue';
import MyModal from '@/Components/MyModal.vue';
import { format } from 'date-fns';
import MyDropdown from '../../Components/MyDropdown.vue';

const page = usePage();
const appSettings = page.props.appSettings;
const currencySymbol = null;
const dateFormat = appSettings.date_format_string || 'MMM dd yyyy';
const totalAmount = ref({});
const selectedDate = ref();

function formatDate(val) {
    if (!val || isNaN(new Date(val))) return 'N/A';
    return format(new Date(val), `${dateFormat} HH:mm`);
}

const props = defineProps({
    employees: Array,
    salaryData: Array,
});

const filterForm = reactive({
    month: new Date().getMonth() + 1,
    year: new Date().getFullYear(),
});

onMounted(() => {
    const urlParams = new URLSearchParams(window.location.search);
    const month = urlParams.get('month');
    const year = urlParams.get('year');

    props.employees.forEach(emp => {
        totalAmount.value[emp.id] = 0;
    });

    filterForm.month = props.filters?.month ?? (month ? Number(month) : new Date().getMonth() + 1);
    filterForm.year = props.filters?.year ?? (year ? Number(year) : new Date().getFullYear());
});

const months = [
    { value: 1, text: 'January' },
    { value: 2, text: 'February' },
    { value: 3, text: 'March' },
    { value: 4, text: 'April' },
    { value: 5, text: 'May' },
    { value: 6, text: 'June' },
    { value: 7, text: 'July' },
    { value: 8, text: 'August' },
    { value: 9, text: 'September' },
    { value: 10, text: 'October' },
    { value: 11, text: 'November' },
    { value: 12, text: 'December' },
];

const statusOptions = [
    { value: 1, text: 'Active' },
    { value: 3, text: 'Paid' },
];

const errors = reactive({});

const employeeData = reactive({});

// reusable function to initialize employeeData
function initEmployeeData(employees, salaryData) {
    employees.forEach(employee => {
        const salary = salaryData.find(s => s.employee_id === employee.id) || {
            sal_setup_monthly_id: null,
            employee_id: employee.id,
            sal_setup_monthly_for_month: filterForm.month || null,
            sal_setup_monthly_for_year: filterForm.year || null,
            sal_setup_monthly_basic: employee.sal_desig_basic || 0.00,
            sal_setup_monthly_medical: employee.sal_desig_medical || 0.00,
            sal_setup_monthly_house_rent: employee.sal_desig_house_rent || 0.00,
            sal_setup_monthly_transport_allowence:
                (employee.sal_desig_transport_allowence || 0.00) +
                (employee.sal_emp_ext_benifit_transport_allowence || 0.00),
            sal_setup_monthly_dining_allowance:
                (employee.sal_desig_dining_allowance || 0.00) +
                (employee.sal_emp_ext_benifit_dining_allowance || 0.00),
            sal_setup_monthly_attendence_bonus:
                (employee.sal_desig_attendence_bounus || 0.00) +
                (employee.sal_emp_ext_benifit_attendence_bonus || 0.00),
            sal_setup_monthly_other_pay:
                (employee.sal_desig_other_pay || 0.00) +
                (employee.sal_emp_ext_benifit_other_pay || 0.00),
            sal_setup_monthly_absent_deduction: 0.00,
            sal_setup_monthly_advance_deduction: 0.00,
            sal_setup_monthly_other_deduction: 0.00,
            salary_pay_pf_deduction: 0.00,
            salary_pay_gratuity_deduction: 0.00,
            sal_setup_monthly_note: '',
            sal_setup_date: new Date().toISOString().slice(0, 16),
            status: 1,
            isEditing: false,
        };

        // Update properties in-place instead of replacing the object
        if (!employeeData[employee.id]) {
            employeeData[employee.id] = reactive({ ...salary, employee: { party_name: employee.party_name } });
        } else {
            Object.assign(employeeData[employee.id], salary, { employee: { party_name: employee.party_name } });
        }
    });
}

// initialize at start
initEmployeeData(props.employees, props.salaryData);

// watch for filter changes
watch(() => props.salaryData.slice(), (val) => {
    console.log('salaryData changed', val);
    initEmployeeData(props.employees, val);
}, { immediate: true });


//props.employees.forEach(employee => {
//  const salary = props.salaryData.find(s => s.employee_id === employee.id) || {
//    sal_setup_monthly_id: null,
//    employee_id: employee.id,
//    sal_setup_monthly_for_month: filterForm.month || null,
//    sal_setup_monthly_for_year: filterForm.year || null,
//    sal_setup_monthly_basic: employee.sal_desig_basic || 0.00,
//    sal_setup_monthly_medical: employee.sal_desig_medical || 0.00,
//    sal_setup_monthly_house_rent: employee.sal_desig_house_rent || 0.00,
//    sal_setup_monthly_transport_allowence: (employee.sal_desig_transport_allowence || 0.00) + (employee.sal_emp_ext_benifit_transport_allowence || 0.00),
//    sal_setup_monthly_dining_allowance: (employee.sal_desig_dining_allowance || 0.00) + (employee.sal_emp_ext_benifit_dining_allowance || 0.00),
//    sal_setup_monthly_attendence_bonus: (employee.sal_desig_attendence_bounus || 0.00) + (employee.sal_emp_ext_benifit_attendence_bonus || 0.00),
//    sal_setup_monthly_other_pay: (employee.sal_desig_other_pay || 0.00) + (employee.sal_emp_ext_benifit_other_pay || 0.00),
//    sal_setup_monthly_absent_deduction: 0.00,
//    sal_setup_monthly_advance_deduction: 0.00,
//    sal_setup_monthly_other_deduction: 0.00,
//    salary_pay_pf_deduction: 0.00,
//    salary_pay_gratuity_deduction: 0.00,
//    sal_setup_monthly_note: '',
//    sal_setup_date: new Date().toISOString().slice(0, 16),
//    status: 1,
//    isEditing: false, // add editing state
//  };
//  employeeData[employee.id] = { ...salary, employee: { party_name: employee.party_name } };
//});

// Cancel edit
function cancelEdit(employeeId) {
    const original = props.salaryData.find(s => s.employee_id === employeeId);
    if (original) {
        employeeData[employeeId] = { ...original, employee: { party_name: employeeData[employeeId].employee.party_name }, isEditing: false };
    } else {
        // If new row, just reset values
        employeeData[employeeId].isEditing = false;
    }
}





//const employeeData = computed(() => {
//  const data = {};
//  props.employees.forEach(employee => {
//    const salary = props.salaryData.find(s => s.employee_id === employee.id) || {
//      sal_setup_monthly_id: null,
//      employee_id: employee.id,
//      sal_setup_monthly_for_month: filterForm.month || null,
//      sal_setup_monthly_for_year: filterForm.year || null,
//      sal_setup_monthly_basic: employee.sal_desig_basic || 0.00,
//      sal_setup_monthly_medical: employee.sal_desig_medical || 0.00,
//      sal_setup_monthly_house_rent: employee.sal_desig_house_rent || 0.00,
//      sal_setup_monthly_transport_allowence: (employee.sal_desig_transport_allowence || 0.00) + (employee.sal_emp_ext_benifit_transport_allowence || 0.00),
//      sal_setup_monthly_dining_allowance: (employee.sal_desig_dining_allowance || 0.00) + (employee.sal_emp_ext_benifit_dining_allowance || 0.00),
//      sal_setup_monthly_attendence_bonus: (employee.sal_desig_attendence_bounus || 0.00) + (employee.sal_emp_ext_benifit_attendence_bonus || 0.00),
//      sal_setup_monthly_other_pay: (employee.sal_desig_other_pay || 0.00) + (employee.sal_emp_ext_benifit_other_pay || 0.00),
//      sal_setup_monthly_absent_deduction: 0.00,
//      sal_setup_monthly_advance_deduction: 0.00,
//      sal_setup_monthly_other_deduction: 0.00,
//      salary_pay_pf_deduction: 0.00,
//      salary_pay_gratuity_deduction: 0.00,
//      sal_setup_monthly_note: '',
//      sal_setup_date: new Date().toISOString().slice(0, 16),
//      status: 1,
//    };
//    data[employee.id] = { ...salary, employee: { party_name: employee.party_name } };
//  });
//  return data;
//});

function calculateTotal(salary) {
    const allowances = [
        salary.sal_setup_monthly_basic,
        salary.sal_setup_monthly_medical,
        salary.sal_setup_monthly_house_rent,
        salary.sal_setup_monthly_transport_allowence,
        salary.sal_setup_monthly_dining_allowance,
        salary.sal_setup_monthly_attendence_bonus,
        salary.sal_setup_monthly_other_pay,
    ].reduce((sum, value) => sum + (Number(value) || 0), 0);

    const deductions = [
        salary.sal_setup_monthly_absent_deduction,
        salary.salary_pay_pf_deduction,
        salary.salary_pay_gratuity_deduction,
        salary.sal_setup_monthly_advance_deduction,
    ].reduce((sum, value) => sum + (Number(value) || 0), 0);

    const total = allowances - deductions;
    //console.log(`Employee ${salary.employee_id} Total:`, { allowances, deductions, total });
    return total;
}

function calculateTotalAmount(salary, employeeId) {
    const allowances = [
        salary.sal_setup_monthly_basic,
        salary.sal_setup_monthly_medical,
        salary.sal_setup_monthly_house_rent,
        salary.sal_setup_monthly_transport_allowence,
        salary.sal_setup_monthly_dining_allowance,
        salary.sal_setup_monthly_attendence_bonus,
        salary.sal_setup_monthly_other_pay,
    ].reduce((sum, value) => sum + (Number(value) || 0), 0);

    const deductions = [
        salary.sal_setup_monthly_absent_deduction,
        salary.salary_pay_pf_deduction,
        salary.salary_pay_gratuity_deduction,
        salary.sal_setup_monthly_advance_deduction,
    ].reduce((sum, value) => sum + (Number(value) || 0), 0);

    totalAmount.value[employeeId] = allowances - deductions;
}

function clearError(employeeId, field) {
    if (errors[employeeId]?.[field]) {
        delete errors[employeeId][field];
        if (Object.keys(errors[employeeId]).length === 0) {
            delete errors[employeeId];
        }
    }
}

// Modal state
const showModal = ref(false);
const selectedEmployee = ref(null);
const previousStatus = ref(null);
const isSubmit = ref(false);

function handleStatusChange(employeeId, event) {
    const newStatus = event.target.value;
    if (newStatus == '3') { // Paid status
        selectedEmployee.value = { ...employeeData.value[employeeId] };
        previousStatus.value = employeeData.value[employeeId].status; // Store the current status
        showModal.value = true;
    } else {
        updateStatus(employeeData.value[employeeId].sal_setup_monthly_id, newStatus);
    }
}

async function confirmStatusChange() {
    if (selectedEmployee.value && selectedEmployee.value.sal_setup_monthly_id) {
        isSubmit.value = true;
        try {
            await router.post(`/salary_setup/monthly_status_update/${selectedEmployee.value.sal_setup_monthly_id}`, {
                status: 3,
                employee_id: selectedEmployee.value.employee_id,
                id: selectedEmployee.value.sal_setup_monthly_id,
                salary_pay_for_month: selectedEmployee.value.sal_setup_monthly_for_month,
                salary_pay_for_year: selectedEmployee.value.sal_setup_monthly_for_year,
                salary_pay_date: selectedEmployee.value.id,
                sal_setup_monthly_id: selectedEmployee.value.id,
                date: selectedDate.value,
                salary_pay_amount: selectedEmployee.value ? calculateTotal(selectedEmployee.value).toFixed(2) : 0.00,
            }, {
                onSuccess: () => fetchSalaryData(),
                onError: (err) => {
                    console.error('Status update error:', err);
                    if (selectedEmployee.value && selectedEmployee.value.employee_id) {
                        if (!errors[selectedEmployee.value.employee_id]) errors[selectedEmployee.value.employee_id] = {};
                        errors[selectedEmployee.value.employee_id].status = err.status || 'Failed to update status';
                    }
                },
            });
            showModal.value = false;
            selectedEmployee.value = null;
            previousStatus.value = null;
        } finally {
            isSubmit.value = false;
        }
    }
}

function cancelStatusChange() {
    if (selectedEmployee.value) {
        //console.log('Reverting status for employee', selectedEmployee.value.employee_id, 'to', previousStatus.value || 1);
        employeeData.value[selectedEmployee.value.employee_id].status = previousStatus.value || 1; // Revert to previous status or default to 1
        showModal.value = false;
        selectedEmployee.value = null;
        previousStatus.value = null;
    }
}

// Watch for modal close to trigger status reversion
watch(showModal, (newVal) => {
    if (!newVal && selectedEmployee.value) {
        cancelStatusChange();
    }
});

async function updateStatus(id, status) {
    if (!id) return;
    try {
        await router.post(`/salary_setup/monthly_status_update/${id}`, { status }, {
            onSuccess: () => fetchSalaryData(),
            onError: (err) => {
                console.error('Status update error:', err);
                if (selectedEmployee.value && selectedEmployee.value.employee_id) {
                    if (!errors[selectedEmployee.value.employee_id]) errors[selectedEmployee.value.employee_id] = {};
                    errors[selectedEmployee.value.employee_id].status = err.status || 'Failed to update status';
                }
            },
        });
    } catch (error) {
        console.error('Status update error:', error);
    }
}

async function fetchSalaryData() {
    await router.get('/salary_setup/monthly', filterForm, {
        preserveState: true,
        preserveScroll: true,
        onSuccess: () => {
            //console.log('Fetched salary data:', props.employees, props.salaryData);
        },
    });
}

async function saveSalary(salary) {
    const data = {
        employee_id: salary.employee_id,
        sal_setup_monthly_for_month: filterForm.month || null,
        sal_setup_monthly_for_year: filterForm.year || null,
        sal_setup_monthly_basic: salary.sal_setup_monthly_basic,
        sal_setup_monthly_medical: salary.sal_setup_monthly_medical,
        sal_setup_monthly_house_rent: salary.sal_setup_monthly_house_rent,
        sal_setup_monthly_transport_allowence: salary.sal_setup_monthly_transport_allowence,
        sal_setup_monthly_dining_allowance: salary.sal_setup_monthly_dining_allowance,
        sal_setup_monthly_attendence_bonus: salary.sal_setup_monthly_attendence_bonus,
        sal_setup_monthly_other_pay: salary.sal_setup_monthly_other_pay,
        sal_setup_monthly_absent_deduction: salary.sal_setup_monthly_absent_deduction,
        sal_setup_monthly_advance_deduction: salary.sal_setup_monthly_advance_deduction,
        sal_setup_monthly_other_deduction: salary.sal_setup_monthly_other_deduction,
        salary_pay_pf_deduction: salary.salary_pay_pf_deduction,
        salary_pay_gratuity_deduction: salary.salary_pay_gratuity_deduction,
        sal_setup_monthly_note: salary.sal_setup_monthly_note,
        sal_setup_date: salary.sal_setup_date || new Date().toISOString().slice(0, 16),
        status: salary.status,
        salary_pay_amount: calculateTotal(salary),
    };

    try {
        if (salary.sal_setup_monthly_id) {
            await router.put(`/salary_setup/monthly/${salary.sal_setup_monthly_id}`, data, {
                onSuccess: () => {
                    fetchSalaryData()
                    employeeData[salary.employee_id].isEditing = false;// exit edit mode
                },
                onError: (err) => {
                    console.error('Update error:', err);
                    if (!errors[salary.employee_id]) errors[salary.employee_id] = {};
                    Object.assign(errors[salary.employee_id], err);
                },
            });
        } else {
            await router.post('/salary_setup/monthly', data, {
                onSuccess: () => {
                    fetchSalaryData()
                    employeeData[salary.employee_id].isEditing = false; // exit edit mode
                },
                onError: (err) => {
                    console.error('Create error:', err);
                    if (!errors[salary.employee_id]) errors[salary.employee_id] = {};
                    Object.assign(errors[salary.employee_id], err);
                },
            });
        }
    } catch (error) {
        console.error('Save error:', error);
    }
}

async function saveAll() {
    const data = Object.values(employeeData.value).map(salary => ({
        sal_setup_monthly_id: salary.sal_setup_monthly_id,
        employee_id: salary.employee_id,
        sal_setup_monthly_for_month: filterForm.month || null,
        sal_setup_monthly_for_year: filterForm.year || null,
        sal_setup_monthly_basic: salary.sal_setup_monthly_basic,
        sal_setup_monthly_medical: salary.sal_setup_monthly_medical,
        sal_setup_monthly_house_rent: salary.sal_setup_monthly_house_rent,
        sal_setup_monthly_transport_allowence: salary.sal_setup_monthly_transport_allowence,
        sal_setup_monthly_dining_allowance: salary.sal_setup_monthly_dining_allowance,
        sal_setup_monthly_attendence_bonus: salary.sal_setup_monthly_attendence_bonus,
        sal_setup_monthly_other_pay: salary.sal_setup_monthly_other_pay,
        sal_setup_monthly_absent_deduction: salary.sal_setup_monthly_absent_deduction,
        sal_setup_monthly_advance_deduction: salary.sal_setup_monthly_advance_deduction,
        sal_setup_monthly_other_deduction: salary.sal_setup_monthly_other_deduction,
        salary_pay_pf_deduction: salary.salary_pay_pf_deduction,
        salary_pay_gratuity_deduction: salary.salary_pay_gratuity_deduction,
        sal_setup_monthly_note: salary.sal_setup_monthly_note,
        sal_setup_date: salary.sal_setup_date || new Date().toISOString().slice(0, 16),
        status: salary.status,
    }));

    let hasError = false;
    data.forEach(salary => {
        const fields = [
            'sal_setup_monthly_basic',
            'sal_setup_monthly_medical',
            'sal_setup_monthly_house_rent',
            'sal_setup_monthly_transport_allowence',
            'sal_setup_monthly_dining_allowance',
            'sal_setup_monthly_attendence_bonus',
            'sal_setup_monthly_other_pay',
            'sal_setup_monthly_absent_deduction',
            'sal_setup_monthly_advance_deduction',
            'sal_setup_monthly_other_deduction',
            'salary_pay_pf_deduction',
            'salary_pay_gratuity_deduction',
        ];

        fields.forEach(field => {
            if (isNaN(salary[field]) || salary[field] === null || salary[field] < 0) {
                if (!errors[salary.employee_id]) errors[salary.employee_id] = {};
                errors[salary.employee_id][field] = 'Invalid or negative value';
                hasError = true;
            }
        });
    });

    if (hasError) {
        console.error('Bulk validation errors:', errors);
        return;
    }

    try {
        await router.post('/salary_setup/monthly/bulk', data, {
            onSuccess: () => fetchSalaryData(),
            onError: (err) => {
                console.error('Bulk save error:', err);
                Object.keys(err).forEach(key => {
                    const employeeId = key.split('.')[0];
                    if (!errors[employeeId]) errors[employeeId] = {};
                    errors[employeeId][key.split('.')[1]] = err[key];
                });
            },
        });
    } catch (error) {
        console.error('Bulk save error:', error);
    }
}

function goToPaid(monthlySalaryId) {
    if (!monthlySalaryId) {
        alert('No salary setup found for this employee.');
        return;
    }
    // Open a new page using Inertia
    router.get(`/salary_setup/monthly/${monthlySalaryId}/pay`, {}, {
        preserveState: true,
    });

}
</script>

<style scoped>
.slide-fade-enter-active,
.slide-fade-leave-active {
    transition: all 0.3s ease;
}

.slide-fade-enter-from,
.slide-fade-leave-to {
    transform: translateY(-10px);
    opacity: 0;
}

.border-red-500 {
    border-color: #ef4444 !important;
}
</style>
```
