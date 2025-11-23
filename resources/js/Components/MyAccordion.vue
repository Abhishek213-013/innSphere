<!-- resources/js/Components/Accordion.vue -->
<template>
  <div class="border-b border-gray-200 dark:border-white/10">
    <button
      @click="isOpen = !isOpen"
      class="items-center w-full py-3 text-start font-semibold text-gray-800 dark:text-gray-200 hover:text-primary transition"
    >
      <span><slot name="title" /></span>
    </button>

    <transition name="accordion">
      <div v-show="isOpen" class="py-2 text-gray-700 dark:text-gray-300 text-sm">
        <slot name="content" />
      </div>
    </transition>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const isOpen = ref(false)
</script>

<style scoped>
.accordion-enter-active,
.accordion-leave-active {
  transition: all 0.3s ease;
}
.accordion-enter-from,
.accordion-leave-to {
  max-height: 0;
  opacity: 0;
  overflow: hidden;
}
.accordion-enter-to,
.accordion-leave-from {
  max-height: 1000px;
  opacity: 1;
}
</style>
