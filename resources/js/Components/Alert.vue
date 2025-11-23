<!-- resources/js/Components/SweetConfirm.vue -->
<template>
  <button @click="handleClick">
    <slot />
  </button>
</template>

<script setup>
import Swal from 'sweetalert2'
import { defineEmits } from 'vue'

const props = defineProps({
  title: { type: String, default: 'Are you sure?' },
  text: { type: String, default: 'This action cannot be undone!' },
  confirmButtonText: { type: String, default: 'Yes, do it!' },
  cancelButtonText: { type: String, default: 'Cancel' },
  confirmIcon: { type: String, default: 'warning' },
  afterTitle: { type: String, default: 'Done!' },
  afterText: { type: String, default: 'Your action has been confirmed.' },
  afterIcon: { type: String, default: 'success' }
})

const emit = defineEmits(['confirm'])

function handleClick() {
  Swal.fire({
    title: props.title,
    text: props.text,
    icon: props.confirmIcon,
    showCancelButton: true,
    confirmButtonColor: '#d33',
    cancelButtonColor: '#3085d6',
    confirmButtonText: props.confirmButtonText,
    cancelButtonText: props.cancelButtonText
  }).then((result) => {
    if (result.isConfirmed) {
      emit('confirm')

      // Show second alert after confirming
      Swal.fire({
        title: props.afterTitle,
        text: props.afterText,
        icon: props.afterIcon,
        confirmButtonColor: '#3085d6',
        confirmButtonText: 'OK'
      })
    }
  })
}
</script>
