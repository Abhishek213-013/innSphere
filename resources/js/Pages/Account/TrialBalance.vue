<template>

  <Head title="Trial Balance" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex  no-print">
      <div>
        <h3
          class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          Trial Balance
        </h3>
      </div>
    </div>
    <div class="box">
      <div class="box-header justify-between items-center no-print">
        <div class="box-title text-lg font-semibold">Trial Balance</div>
        <div class="prism-toggle flex gap-2">
          <button @click.prevent="printPage" type="button"
            class="ti-btn py-2 px-3 ti-btn-teal-full font-medium text-sm">
            <i class="ti ti-printer text-[0.8rem]"></i>
          </button>
        </div>
      </div>
      <div class="box-body">
        <PrintLayout>
          <table class="table-auto w-full border-collapse">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr>
                <th class="border px-2 text-left">Head</th>
                <th class="border px-2 text-right">Debit (Dr)</th>
                <th class="border px-2 text-right">Credit (Cr)</th>
              </tr>
            </thead>
            <tbody>
              <template v-for="head in nestedHeads" :key="head.id">
                <tr class="" style="padding-left:10px">
                  <td class="border px-2"
                    :style="{ paddingLeft: head.level == 0 ? '10px' : `${(head.level + 1) * 20}px`, fontWeight: head.level == 0 ? '800' : `100` }">
                    {{ head.name }}
                  </td>
                  <td class="border px-2 text-right">{{ head.total_dr.toFixed(pointVal) == 0 ? '' :
                    head.total_dr.toFixed(pointVal) }}</td>
                  <td class="border px-2 text-right">{{ head.total_cr.toFixed(pointVal) == 0 ? '' :
                    head.total_cr.toFixed(pointVal) }}</td>
                </tr>
              </template>
            </tbody>
            <tfoot class="bg-gray-100 font-bold">
              <tr>
                <td class="border px-2 text-left">Total</td>
                <td class="border px-2 text-right">{{ grandTotal.total_dr.toFixed(pointVal) }}</td>
                <td class="border px-2 text-right">{{ grandTotal.total_cr.toFixed(pointVal) }}</td>
              </tr>
            </tfoot>
          </table>
        </PrintLayout>
      </div>
    </div>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { computed } from 'vue';
import { usePage } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';
import PrintLayout from '../Print/PrintLayout.vue';


const page = usePage()
const appSettings = page.props.appSettings
const pointVal = appSettings.point_length || 2


const { props } = usePage();
const heads = props.heads;
const grandTotal = props.grandTotal;

// Build nested list for indentation
const nestedHeads = computed(() => {
  const map = {};
  const result = [];

  heads.forEach(h => {
    map[h.id] = { ...h, children: [] };
  });

  heads.forEach(h => {
    if (h.parent_head_id && map[h.parent_head_id]) {
      map[h.parent_head_id].children.push(map[h.id]);
    } else {
      result.push(map[h.id]);
    }
  });

  const flatten = [];
  const traverse = (node, level = 0) => {
    flatten.push({ ...node, level });
    node.children.forEach(c => traverse(c, level + 1));
  };
  result.forEach(r => traverse(r));

  return flatten;
});


const printPage = () => {
  window.print();
}
</script>

<style scoped>
@media print {

  .no-print,
  .no-print * {
    display: none !important;
  }

  /* Ensure PrintLayout content is visible */
  #printArea {
    display: block !important;
    width: 100%;
    margin: 0;
    padding: 0.5in;
  }
}
</style>
