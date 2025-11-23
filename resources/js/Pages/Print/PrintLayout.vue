<template>
  <div id="printArea">
    <!-- Header -->
    <div v-if="layoutData" class="header print-only">
      <div v-if="layoutData?.header_banner" class="w-full">
        <img :src="layoutData.header_banner" alt="Header Banner" class="w-full max-h-[120px] object-cover" />
      </div>
    </div>

    <!-- Table/content -->
    <div class="content-print">
      <slot></slot>
    </div>

    <!-- Footer -->
    <div v-if="layoutData" class="footer print-only">
      <div v-if="layoutData?.footer_type === 'Image' && layoutData?.footer_banner">
        <img :src="layoutData.footer_banner" alt="Footer Banner" class="w-full max-h-[100px] object-cover" />
      </div>
      <div v-else-if="layoutData?.footer_type === 'Custom'" class="text-center text-sm">
        <div>
          <span v-if="layoutData.org_mail"><i class="ri-mail-line"></i> {{ layoutData.org_mail }}</span>
          <span v-if="layoutData.org_phone" class="ms-2"><i class="ri-phone-line"></i> {{ layoutData.org_phone }}</span>
        </div>
        <div>
          <span v-if="layoutData.org_address"><i class="ri-map-pin-line"></i> {{ layoutData.org_address }}</span>
          <span v-if="layoutData.org_website" class="ms-2"><i class="ri-global-line"></i> {{ layoutData.org_website }}</span>
        </div>
      </div>
      <div v-if="layoutData.show_date || layoutData.show_time || layoutData.show_printed_by"
        class="mt-4 text-xs text-center">
        <span v-if="layoutData.show_date">{{ currentDate }}</span>
        <span v-if="layoutData.show_date && layoutData.show_time"> at {{ currentTime }}</span>
        <div v-if="layoutData.show_printed_by">Printed by: {{ authUser?.name || 'N/A' }}</div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue';
import axios from 'axios';

const layoutData = ref(null);
const authUser = ref(null);

const getPrintLayout = async () => {
  try {
    const res = await axios.get('/print/print-layout');
    layoutData.value = res.data.layout;
    const baseUrl = 'http://localhost:8000/storage';
    if (layoutData.value) {
      if (layoutData.value.logo) layoutData.value.logo = `${baseUrl}/${layoutData.value.logo}`;
      if (layoutData.value.header_banner) layoutData.value.header_banner = `${baseUrl}/${layoutData.value.header_banner}`;
      if (layoutData.value.footer_banner) layoutData.value.footer_banner = `${baseUrl}/${layoutData.value.footer_banner}`;
    }
  } catch (error) {
    console.error('Failed to load print layout:', error);
  }
};

authUser.value = JSON.parse(localStorage.getItem('authUser') || 'null');

const currentDate = computed(() => new Date().toLocaleDateString(undefined, { year: 'numeric', month: 'short', day: 'numeric' }));
const currentTime = computed(() => new Date().toLocaleTimeString(undefined, { hour: '2-digit', minute: '2-digit' }));

onMounted(() => getPrintLayout());
</script>

<style scoped>
.print-only { display: none !important; }

@media print {
  * { font-family: Arial, Roboto, sans-serif; }

  #printArea { width: 100%; margin: 0; padding: 0; }

  .header { position: fixed; top: 0; left: 0; width: 100%; z-index: 9999; }
  .content-print { padding-top: 130px; padding-bottom: 0; } 
  .footer { position: static; width: 100%; margin-top: 10px; }

  .print-only { display: block !important; }
  .no-print, .no-print * { display: none !important; }

  /* Table print rules */
  table { border-collapse: collapse; width: 100%; }
  th, td { border: 1px solid #ccc; padding: 2px; font-size: 12px; }
  thead { display: table-header-group; } 
  tfoot { display: table-footer-group; } 
  tbody { display: table-row-group; }
  tr { page-break-inside: avoid; }

  @page { size: A4; margin: 0.5in; }
  html, body { margin: 0; padding: 0; height: 100%; }
}
</style>
