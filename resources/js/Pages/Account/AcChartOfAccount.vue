<template>

  <Head title="Chart Of Accounts" />
  <CustomLayout>
    <!-- Page header -->
    <div class="block justify-between page-header md:flex no-print">
      <div>
        <h3 class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 text-[1.125rem] font-semibold">
          Chart of Accounts
        </h3>
      </div>

    </div>

    <!-- Tree container -->
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Accounts Tree</div>
        <div>
          <!--<button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>-->
        </div>
      </div>

      <div class="box-body">
        <div class="tree-container">
          <TreeNode v-for="(node, index) in treeData" :key="index" :node="node" :expand-all="expandAll" />
        </div>
      </div>

    </div>
    <div class=" md:mt-0 text-end">
      <label class="inline-flex items-center gap-2">
        <input type="checkbox" v-model="expandAll" class="form-checkbox" />
        <span>Full Chart</span>
      </label>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref } from 'vue'
import { usePage } from '@inertiajs/vue3'
import CustomLayout from '../../Layouts/CustomLayout.vue'
import TreeNode from '../Tree/TreeNode.vue'

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions.includes(perm)

const treeData = ref(page.props.tree || [])
const expandAll = ref(false)

const printPage = () => {
  window.print()
}
</script>

<style scoped>
.tree-container {
  padding: 1rem;
  font-size: 0.95rem;
}
</style>
