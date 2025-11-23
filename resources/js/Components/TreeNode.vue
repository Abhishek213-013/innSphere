<template>
  <li>
    <div class="flex justify-between items-center py-1 hover:bg-gray-100 px-2 rounded">
      <div class="flex items-center gap-2">
        <button v-if="node.children?.length" @click.stop="toggle" class="text-xs font-bold w-4"
          v-html="expanded ? folderOpenIcon : folderClosedIcon"></button>
        <i v-else>•</i>

        <span class="cursor-pointer font-medium" :class="{ 'text-blue-600 font-semibold': isSelected }"
          @click.stop="selectNode">
          {{ node.name }}
        </span>

        <template v-if="isSelected && showActions">
          <button v-if="canEdit" @click.stop="$emit('edit', node)" class="text-yellow-800 text-xs ml-2">
            Edit
          </button>

          <button v-if="canDelete" @click.stop="$emit('delete', node.id)" class="text-red-500 text-xs ml-1">
            Delete
          </button>

          <button v-if="canAddChild" @click.stop="$emit('add-child', node)" class="text-green-800 text-xs ml-1">
            Add Child
          </button>
          <span v-else class="text-gray-400 text-xs ml-1 cursor-not-allowed">Add Child</span>

          <button @click.stop="$emit('view-ledger', node.id)" class="text-gray-800 text-xs ml-1">
            View Ledger
          </button>

          <button @click.stop="closeActions" class="text-gray-500 text-xs ml-1">
            ✕
          </button>
        </template>
      </div>

      <div class="text-xs text-gray-600 whitespace-nowrap">
        {{ currencySymbol }} {{ node.balance?.amount?.toLocaleString() ?? '0.00' }} {{ node.balance?.type ?? '' }}
      </div>
    </div>

    <ul v-if="expanded && node.children?.length" class="tree ml-4 border-l border-gray-200 pl-4">
      <TreeNode v-for="child in node.children" :key="child.id" :node="child" :selected-id="selectedId"
        :full-chart-open="fullChartOpen" @update:selected-id="$emit('update:selected-id', $event)"
        @edit="$emit('edit', $event)" @delete="$emit('delete', $event)" @add-child="$emit('add-child', $event)"
        @view-ledger="$emit('view-ledger', $event)" />
    </ul>
  </li>
</template>

<script setup>
import { ref, computed, watch } from 'vue'
import TreeNode from './TreeNode.vue'

const props = defineProps({
  node: Object,
  selectedId: [Number, String],
  fullChartOpen: Boolean
})

const emits = defineEmits([
  'edit',
  'delete',
  'add-child',
  'view-ledger',
  'update:selected-id'
])

const currencySymbol = '$'
const expanded = ref(false)
const showActions = ref(false)

watch(
  () => props.fullChartOpen,
  (newVal) => {
    expanded.value = newVal
  },
  { immediate: true }
)

const toggle = () => {
  if (!props.fullChartOpen) {
    expanded.value = !expanded.value
  }
}

const selectNode = () => {
  emits('update:selected-id', props.node.id)
  showActions.value = true // show actions when node is selected
}

const isSelected = computed(() => String(props.selectedId) === String(props.node.id))



const hasTransactions = computed(() =>
  props.node.transactions && props.node.transactions.length > 0
)

const anyChildHasTransactions = computed(() => {
  const checkRecursively = (children) => {
    return children?.some((child) => {
      return (
        (child.transactions && child.transactions.length > 0) ||
        (child.children && checkRecursively(child.children))
      )
    })
  }
  return checkRecursively(props.node.children)
})

const canAddChild = computed(() => {
  return props.node.accept_child || (!props.node.accept_child && !hasTransactions.value)
})

const canEdit = computed(() => {
  return !props.node.predefined
})

const canDelete = computed(() => {
  return (
    !props.node.predefined &&
    (!props.node.children || props.node.children.length === 0) &&
    !hasTransactions.value
  )
})

const closeActions = () => {
  showActions.value = false
}

const folderOpenIcon =
  "<i class='bi bi-folder2-open' style='font-size:16px; color:black;'></i>"
const folderClosedIcon =
  "<i class='bi bi-folder' style='font-size:16px; color:black;'></i>"
</script>

<style scoped>
.tree {
  list-style-type: none;
  padding-left: 0;
}
</style>
