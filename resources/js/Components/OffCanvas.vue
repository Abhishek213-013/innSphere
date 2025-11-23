<template>
  <div
    class="box hs-overlay ti-offcanvas ti-offcanvas-right"
    :class="{ opened: modelValue }"
    tabindex="-1"
  >
    <!-- Header -->
    <div class="ti-offcanvas-header flex justify-between items-center p-4 border-b">
      <h6 class="ti-offcanvas-title text-lg font-semibold">{{ title }}</h6>
      <button
        type="button"
        class="ti-btn text-gray-500 hover:text-gray-700 dark:text-white/50 dark:hover:text-white/80"
        @click="emit('update:modelValue', false)"
      >
        <span class="sr-only">Close modal</span>
        <svg class="w-4 h-4" viewBox="0 0 8 8" fill="none">
          <path
            d="M0.26 1.01a.6.6 0 01.71-.15l2.64 2.64L6.26.86a.6.6 0 11.85.85L4.21 4.5l2.9 2.9a.6.6 0 01-.85.85L3.61 5.36.96 8a.6.6 0 01-.85-.85l2.65-2.65L.11 1.86a.6.6 0 01.15-.85z"
            fill="currentColor"
          />
        </svg>
      </button>
    </div>

    <!-- Body -->
    <div class="ti-offcanvas-body h-[90%] p-4 overflow-y-auto">
      <slot />
    </div>
  </div>

<!--import OffCanvas from '@/Components/OffCanvas.vue';
const showOffCanvas = ref(false);
      <button type="button" class="ti-btn bg-primary text-white !text-[0.85rem]" @click="showOffCanvas = true">
        <i class="ri-add-line !text-[0.85rem]"></i> Add
      </button>
      <OffCanvas v-model="showOffCanvas" title="Module Entry">
        <div class="space-y-4">
          <p>This is dynamic content inside offcanvas.</p>
          <input type="text" class="ti-form-input" placeholder="Module name" />
       </div>
     </OffCanvas>-->
</template>

<script setup>
const props = defineProps({
  modelValue: {
    type: Boolean,
    default: false,
  },
  title: {
    type: String,
    default: 'Offcanvas',
  },
})

const emit = defineEmits(['update:modelValue'])
</script>

<style scoped>
.hs-overlay.ti-offcanvas {
  transform: translateX(100%);
  transition: transform 0.4s ease-in-out;
  position: fixed;
  top: 0;
  bottom: 0;
  right: 0;
  width: 400px;
  /*background-color: white;*/
  z-index: 50;
  box-shadow: -2px 0 10px rgba(0, 0, 0, 0.1);
  overflow-y: auto;
}

.hs-overlay.ti-offcanvas.opened {
  transform: translateX(0%);
}
</style>



