<template>
  <Head title="Developer Tools" />
  <CustomLayout>
    <!-- PAGE HEADER -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3 class="text-[1.125rem] font-semibold text-defaulttextcolor dark:text-white">
          Developer Tools
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a href="/dashboard" class="flex items-center text-primary hover:text-primary">
            Dashboard <i class="ti px-[0.5rem]">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem] text-primary">
          Developer Tools
        </li>
      </ol>
    </div>

    <!-- BOX -->
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Dev Tools</div>
        <div class="flex gap-2">
          <button
            class="btn btn-primary"
            :disabled="isCreating"
            @click="handleCreate"
          >
            <span v-if="!isCreating">Run Task</span>
            <span v-else>Processing...</span>
          </button>
        </div>
      </div>

      <div class="box-body">
        <div class="text-gray-700 dark:text-gray-300">
          <strong>Company Info:</strong><br>
          Name: {{ company?.name ?? 'N/A' }}<br>
          Opening Date: {{ company?.opening_date ?? 'N/A' }}
        </div>
      </div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { ref } from 'vue'
import { Head, router } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import Swal from 'sweetalert2'
import axios from 'axios'

const props = defineProps({
  company: {
    type: Object,
    default: null // Explicitly allow null
  }
})

const isCreating = ref(false)

const handleCreate = async () => {
  // Enhanced null check
  if (!props.company?.opening_date) {
    Swal.fire({
      icon: 'warning',
      title: 'Opening Date Missing',
      text: 'Company opening date is not set. Please update company setup first.',
    })
    return
  }

  isCreating.value = true

  try {
    const response = await axios.post(route('devtools.create'))

    if (response.data.status === 'success') {
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: response.data.message,
      })
    } else {
      Swal.fire({
        icon: 'error',
        title: 'Failed',
        text: response.data.message || 'Unknown error occurred.',
      })
    }
  } catch (error) {
    Swal.fire({
      icon: 'error',
      title: 'Error',
      text: error.response?.data?.message || 'Server error occurred.',
    })
  } finally {
    isCreating.value = false
  }
}
</script>