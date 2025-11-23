<template>
  <div v-if="showModal" class="modal-overlay">
    <div
      :class="['hs-overlay ti-modal fixed inset-0 z-50 flex items-center justify-center transition-opacity duration-300', { 'opacity-0': !showModal, 'opacity-100': showModal }]">
      <div class="fixed inset-0 bg-black bg-opacity-50 backdrop-blur-sm z-40" @click="() => showModal = false"></div>
      <div
        :class="['ti-modal-box mt-0 ease-out z-50 transition-transform duration-300',
          { 'transform scale-95': !showModal, 'transform scale-100': showModal, 'md:!max-w-2xl md:w-full m-3 md:mx-auto': size === 'lg' }]">
        <div class="ti-modal-content">
          <div v-if="title !== ''" class="ti-modal-header">
            <h6 class="modal-title text-[1rem] font-semibold" id="mail-ComposeLabel">{{ title }}</h6>
            <button type="button" class="hs-dropdown-toggle !text-[1rem] !font-semibold !text-defaulttextcolor"
              @click="() => showModal = false" :disabled="loading">
              <i class="ri-close-line"></i>
            </button>
          </div>
          <form @submit.prevent="submit">
            <div class="ti-modal-body px-4"  :style="{ minHeight: minHeight + 'vh', maxHeight: '75vh', overflowY: 'auto' }">
              <slot />
            </div>
            <div v-if="submitBtn || closeBtn" class="ti-modal-footer">
              <button v-if="closeBtn" type="button" class="ti-btn ti-btn-light" @click="() => showModal = false"
                :disabled="loading">
                {{ closeLabel }}
              </button>
              <button v-if="submitBtn" type="submit" class="ti-btn ti-btn-primary-full ti-btn-wave" :disabled="loading">
                <span v-if="loading" class="ti-spinner"></span>
                <span v-else>{{ submitLabel }}</span>
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
  import { ref, watch } from 'vue';

  const props = defineProps({
    modelValue: {
      type: Boolean,
      default: false
    },
    title: {
      type: String,
      default: ''
    },
    submitBtn: {
      type: Boolean,
      default: false
    },
    closeBtn: {
      type: Boolean,
      default: false
    },
    submitLabel: {
      type: String,
      default: 'Save Changes'
    },
    closeLabel: {
      type: String,
      default: 'Close'
    },
    submit: {
      type: Function,
      default: () => { }
    },
    loading: {
      type: Boolean,
      default: false
    },
    size: {
      type: String,
      default: 'sm'
    },
    minHeight: {
      default: '10'
    }
  });

  // console.log(props.modelValue);

  const emit = defineEmits(['update:modelValue']);
  const showModal = ref(props.modelValue);

  watch(() => props.modelValue, (newValue) => {
    showModal.value = newValue;
  });

  watch(() => showModal.value, (newValue) => {
    emit('update:modelValue', newValue);
  });

</script>

<style scoped>
  .modal-overlay {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(255, 255, 255, 0.1);
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 1000;
  }
</style>