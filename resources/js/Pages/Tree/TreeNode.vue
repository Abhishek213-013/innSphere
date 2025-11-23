<template>
  <div class="ml-4">
    <div class="flex items-center gap-2 py-1 cursor-pointer rounded-md hover:bg-primary/5" @click="toggle">

      <span v-if="isFolder" class="text-xs text-gray-500">
        <i :class="isOpen ? 'ti ti-chevron-down' : 'ti ti-chevron-right'"></i>
      </span>
      <span v-else class="w-3"></span>


      <span class="flex-1">
        <span class="font-medium">{{ node.name }}</span>
        <span class="ml-2 text-gray-500 text-sm">
          ({{ formattedBalance }})
        </span>
      </span>
    </div>


    <transition name="slide-fade">
      <div v-show="isOpen" class="ml-4 border-l pl-3">
        <TreeNode v-for="(child, index) in node.children" :key="index" :node="child" :expand-all="expandAll" />
      </div>
    </transition>
  </div>
</template>

<script setup>
import { ref, computed, watch } from "vue";
import { usePage } from '@inertiajs/vue3'


const page = usePage()
const appSettings = page.props.appSettings
const pointVal = appSettings.point_length || 2

const props = defineProps({
  node: { type: Object, required: true },
  expandAll: { type: Boolean, default: false }
});

const isOpen = ref(false)
const isFolder = computed(() => props.node.children && props.node.children.length > 0)



const toggle = () => {
  if (isFolder.value) {
    isOpen.value = !isOpen.value
  }
}

// ✅ Format balance with Dr/Cr
//const formattedBalance = computed(() => {
//  const bal = Number(props.node.balance) || 0
//  if (bal > 0) return `${bal} Dr`
//  if (bal < 0) return `${Math.abs(bal)} Cr`
//  return "0"
//})
const formattedBalance = computed(() => {
  const bal = Number(props.node.balance) || 0
  const formatted = bal.toFixed(pointVal) // <-- set decimal length
  if (bal > 0) return `${formatted} Dr`
  if (bal < 0) return `${Math.abs(formatted)} Cr`
  return "0"
})

// Watch for expandAll changes
watch(() => props.expandAll, (newVal) => {
  if (isFolder.value) {
    isOpen.value = newVal
  }
})
</script>

<style scoped>
/* Smooth expand/collapse */
.slide-fade-enter-active,
.slide-fade-leave-active {
  transition: all 0.2s ease;
}

.slide-fade-enter-from,
.slide-fade-leave-to {
  opacity: 0;
  transform: translateY(-4px);
}
</style>
