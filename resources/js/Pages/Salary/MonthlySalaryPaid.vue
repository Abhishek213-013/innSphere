<template>

    <Head title="MonthlySalary Paid" />
    <CustomLayout>
        <!--{{ salary }}-->
        <div class="relative p-6 box custom-box">
            <!-- Employee Info Row -->
            <div class="grid grid-cols-12 gap-6 pb-6 mb-6 border-b">
                <!-- Employee Info -->
                <div class="col-span-12 md:col-span-8">
                    <h3 class="mb-4 text-xl font-bold">Employee Details</h3>
                    <div class="[&>*:nth-child(odd)]:bg-gray-100 dark:[&>*:nth-child(odd)]:bg-black/20
                   border rounded-lg overflow-hidden">
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-4 font-semibold">Name</div>
                            <div class="col-span-8">{{ employee.party_name }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-4 font-semibold">Mobile</div>
                            <div class="col-span-8">{{ employee.party_mobile ?? '-' }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-4 font-semibold">Email</div>
                            <div class="col-span-8">{{ employee.party_email ?? '-' }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-4 font-semibold">Present Address</div>
                            <div class="col-span-8">{{ employee.party_present_address ?? '-' }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-4 font-semibold">Designation</div>
                            <div class="col-span-8">{{ employee.designation?.designation_title ?? '-' }}</div>
                        </div>
                    </div>
                </div>

                <!-- Employee Image -->
                <div class="col-span-12 rounded-md md:col-span-4 mt-11">
                    <div @click="logoModalOpen = true" class="cursor-pointer">
                        <div v-if="props.employee?.image" class="w-full p-4 text-center bg-white border rounded shadow">
                            <img :src="`/storage/${props.employee.image}`" alt="Image"
                                class="object-contain w-auto h-auto mx-auto rounded max-h-48" />
                        </div>
                        <div v-else class="w-full p-4 text-center text-gray-400 bg-white border rounded shadow">
                            <div class="flex items-center justify-center w-full h-32 mx-auto bg-gray-100 rounded">
                                No Image
                            </div>
                            <p class="mt-2 text-sm">No Image uploaded</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Salary Breakdown Row -->
            <h4 class="mb-3 text-lg font-semibold">Salary Details ({{ salaryMonthName
            }} , {{ salary.sal_setup_monthly_for_year }} )</h4>

            <div class="grid grid-cols-1 gap-6 md:grid-cols-3">

                <!-- Additions -->
                <div>
                    <div class="[&>*:nth-child(odd)]:bg-gray-100 dark:[&>*:nth-child(odd)]:bg-black/20
                   border rounded-lg overflow-hidden">
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-6 font-semibold">Basic</div>
                            <div class="col-span-6">{{ salary.sal_setup_monthly_basic }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-6 font-semibold">Medical</div>
                            <div class="col-span-6">{{ salary.sal_setup_monthly_medical }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-6 font-semibold">House Rent</div>
                            <div class="col-span-6">{{ salary.sal_setup_monthly_house_rent }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-6 font-semibold">Transport Allowance</div>
                            <div class="col-span-6">{{ salary.sal_setup_monthly_transport_allowence }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-6 font-semibold">Dining Allowance</div>
                            <div class="col-span-6">{{ salary.sal_setup_monthly_dining_allowance }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-6 font-semibold">Attendance Bonus</div>
                            <div class="col-span-6">{{ salary.sal_setup_monthly_attendence_bonus }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-6 font-semibold">Other Pay</div>
                            <div class="col-span-6">{{ salary.sal_setup_monthly_other_pay }}</div>
                        </div>
                    </div>
                </div>

                <!-- Deductions -->
                <div>
                    <h4 class="mb-3 text-lg font-semibold"></h4>
                    <div class="[&>*:nth-child(odd)]:bg-gray-100 dark:[&>*:nth-child(odd)]:bg-black/20
                   border rounded-lg overflow-hidden">
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-6 font-semibold">Advance Deduction</div>
                            <div class="col-span-6">{{ advancePay }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-6 font-semibold">PF Deduction</div>
                            <div class="col-span-6">{{ salary.salary_pay_pf_deduction }}</div>
                        </div>
                        <div class="grid grid-cols-12 gap-4 p-3">
                            <div class="col-span-6 font-semibold">Gratuity Deduction</div>
                            <div class="col-span-6">{{ salary.salary_pay_gratuity_deduction }}</div>
                        </div>
                    </div>
                </div>

                <!-- Total -->
                <div>
                    <h4 class="mb-3 text-lg font-semibold"></h4>
                    <div class="p-6 text-center border rounded-lg bg-gray-50 dark:bg-black/30">
                        <p class="text-xl font-bold text-green-600">Total Amount</p>
                        <p class="text-2xl font-extrabold">{{ netSalary }}</p>
                    </div>
                </div>
            </div>

            <!-- Mark as Paid Button -->
            <div class="flex justify-end mt-6">
                <form v-if="salary.status != 3" @submit.prevent="markPaid">
                    <button class="px-6 py-2 rounded-lg shadow ti-btn ti-btn-success">
                        Pay now
                    </button>
                </form>

                <form v-else>
                    <button class="px-6 py-2 rounded-lg shadow ti-btn ti-btn-success">
                        Paid
                    </button>
                </form>
            </div>
        </div>


    </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, computed } from 'vue'
import { router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import vueFilePond from 'vue-filepond'
import 'filepond/dist/filepond.min.css'
import 'filepond-plugin-image-preview/dist/filepond-plugin-image-preview.css'
import FilePondPluginImagePreview from 'filepond-plugin-image-preview'
import FilePondPluginFileValidateType from 'filepond-plugin-file-validate-type'

const props = defineProps({
    salary: Object,
    employee: Object,
    advancePay: Number,
    netSalary: Number,
})

const logoModalOpen = ref(false)
const form = ref({ logo: null })
const isSubmit = ref(false)
const monthNames = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
]

// Example: computed property for salary month
const salaryMonthName = computed(() => {
    const monthNumber = props.salary.sal_setup_monthly_for_month; // 1-12
    return monthNames[monthNumber - 1] || 'N/A';
})
//function submit() {
//  isSubmit.value = true
//  // handle upload
//  setTimeout(() => {
//    isSubmit.value = false
//    logoModalOpen.value = false
//    alert('Image uploaded!')
//  }, 1000)
//}

function markPaid() {
    router.post(`/salary_setup/monthly/${props.salary.id}/pay`, { netSalary: props.netSalary }, {
        onSuccess: () => {
            alert('Salary marked as Paid!')
            //router.back();
        },
    })
}
</script>
