<template>
  <div v-if="showModal" class="modal-overlay">
    <div :class="['fixed inset-0 z-50 flex items-center justify-center transition-opacity duration-300',
      { 'opacity-0': !showModal, 'opacity-100': showModal }]">
      <div class="fixed inset-0 bg-black bg-opacity-50 backdrop-blur-sm z-40" @click="closeOnBackdropClick"></div>

      <div :class="['box rounded-lg shadow-lg overflow-hidden z-50 transition-transform duration-300',
        {
          'transform scale-95': !showModal,
          'transform scale-100': showModal,
          'w-full max-w-[1500px] mx-4': size === 'xl',
          'w-full max-w-5xl mx-4': size === 'lg',
          'w-full max-w-2xl mx-4': size === 'md',
          'w-full max-w-md mx-4': size === 'sm'
        }]">
        <div class="p-4 border-b border-gray-200 flex items-center justify-between" v-if="title">
          <h2 class="text-lg font-semibold">{{ title }}</h2>
          <button @click="close" :disabled="loading" class="text-gray-500 hover:text-gray-700">
            <i class="ri-close-line text-xl"></i>
          </button>
        </div>

        <form @submit.prevent="submit">
          <div class="p-4 overflow-y-auto" :style="{ minHeight: minHeight + 'vh', maxHeight: '75vh' }">
            <slot />
          </div>

          <div v-if="submitBtn || closeBtn" class="p-4 border-t border-gray-200 flex justify-end gap-2">
            <button v-if="closeBtn" type="button" @click="close" :disabled="loading" class="ti-btn ti-btn-light">
              {{ closeLabel }}
            </button>
            <button v-if="submitBtn" type="submit" :disabled="loading || isActive" class="ti-btn ti-btn-primary-full ti-btn-wave">
              <span v-if="loading" class="ti-spinner"></span>
              <span v-else>{{ submitLabel }}</span>
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, watch } from 'vue';

const props = defineProps({
  modelValue: Boolean,
  title: String,
  submitBtn: Boolean,
  closeBtn: Boolean,
  submitLabel: { type: String, default: 'Save' },
  closeLabel: { type: String, default: 'Cancel' },
  submit: Function,
  loading: Boolean,
  isActive: Boolean,
  size: { type: String, default: 'sm' },
  minHeight: { type: [String, Number], default: 10 },
  backdropClose: { type: Boolean, default: false },
});

const emit = defineEmits(['update:modelValue']);
const showModal = ref(props.modelValue);

watch(() => props.modelValue, (val) => showModal.value = val);
watch(() => showModal.value, (val) => emit('update:modelValue', val));

const close = () => {
  showModal.value = false;
};

const closeOnBackdropClick = () => {
  if (props.backdropClose) close();
};
</script>

<style scoped>
.modal-overlay {
  position: fixed;
  inset: 0;
  z-index: 1000;
}
</style>
