<template>
  <div id="printArea" class="">
    <div v-if="layoutData" class="header print-only">
      <div v-if="layoutData?.header_banner" class="w-full">
        <img :src="layoutData.header_banner" alt="Header Banner" class="w-full max-h-[120px] object-cover" />
      </div>
      <h2 v-if="layoutData?.title" class="text-xl font-bold mt-2 text-center">
        {{ layoutData.title }}
      </h2>
      <p v-if="layoutData?.subtitle" class="text-sm text-center">{{ layoutData.subtitle }}</p>
    </div>


    <div class="content-print">
      <slot></slot>
    </div>

    <!-- Footer -->
    <div v-if="layoutData?.footer_type === 'Image' && layoutData?.footer_banner" class="footer print-only">
      <img :src="layoutData.footer_banner" alt="Footer Banner" class="w-full max-h-[100px] object-cover" />
    </div>
    <div v-else-if="layoutData?.footer_type === 'Custom'" class="footer print-only">
      <div class="text-center text-sm">
        <div>
          <span v-if="layoutData.org_mail"><i class="ri-mail-line"></i> {{ layoutData.org_mail }}</span>
          <span v-if="layoutData.org_phone" class="ms-2"><i class="ri-phone-line"></i> {{ layoutData.org_phone
          }}</span>
        </div>
        <div>
          <span v-if="layoutData.org_address"><i class="ri-map-pin-line"></i> {{ layoutData.org_address }}</span>
          <span v-if="layoutData.org_website" class="ms-2"><i class="ri-global-line"></i> {{ layoutData.org_website
          }}</span>
        </div>
      </div>
    </div>

    <!-- Optional print info -->
    <div v-if="layoutData && (layoutData.show_date || layoutData.show_time || layoutData.show_printed_by)"
      class="mt-4 text-xs text-center print-only">
      <span v-if="layoutData.show_date">{{ currentDate }}</span>
      <span v-if="layoutData.show_date && layoutData.show_time"> at {{ currentTime }}</span>
      <div v-if="layoutData.show_printed_by">Printed by: {{ authUser?.name || 'N/A' }}</div>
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

    // Adjust URLs for images if your backend returns relative paths
    if (layoutData.value) {
      const baseUrl = 'http://localhost:8000/storage'; // Replace with your actual CDN or server URL
      if (layoutData.value.logo) layoutData.value.logo = `${baseUrl}/${layoutData.value.logo}`;
      if (layoutData.value.header_banner) layoutData.value.header_banner = `${baseUrl}/${layoutData.value.header_banner}`;
      if (layoutData.value.footer_banner) layoutData.value.footer_banner = `${baseUrl}/${layoutData.value.footer_banner}`;
    }
  } catch (error) {
    console.error('Failed to load print layout:', error);
  }
};

// Load auth user from localStorage or other means
authUser.value = JSON.parse(localStorage.getItem('authUser') || 'null');

const printPage = () => {
  window.print();
};

const currentDate = computed(() => {
  return new Date().toLocaleDateString(undefined, { year: 'numeric', month: 'short', day: 'numeric' });
});
const currentTime = computed(() => {
  return new Date().toLocaleTimeString(undefined, { hour: '2-digit', minute: '2-digit' });
});

onMounted(() => {
  getPrintLayout();
});

// Expose printPage method
defineExpose({ printPage });
</script>


<style scoped>
/*-----start print layout---*/


.print-only {
  display: none !important;
}



/* ============media start========== */
@media print {
  * {
    font-family: Arial, Roboto, sans-serif;
  }

  .content-wrapper {
    min-height: 100vh;
    font-size: 13px;
  }

  .page-container .page {
    min-height: auto !important;
  }

  .content-wrapper table td {
    vertical-align: top !important;
  }

  .page-container {
    width: 8.5in;
    margin: 0.5in auto;
    padding: 0 0.5in;
  }

  .header {
    width: 100%;
  }

  .footer {
    width: 100%;
  }

  .content {
    padding-top: 130px;
    /* Slightly more than header height to ensure no overlap */
    padding-bottom: 110px;
    /* Slightly more than footer height to ensure no overlap */
  }

  .page-container {
    margin: 0;
    padding: 0;
  }

  .header {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    z-index: 99999999;
    visibility: visible;
  }

  .footer {
    position: fixed;
    bottom: 0;
    left: 0;
    width: 100%;
    z-index: 99999999;
    visibility: visible;
  }

  .content-print {
    position: relative;
    top: 0;
    padding-top: 130px;
    /* Adjusted for header height */
    padding-bottom: 110px;
    /* Adjusted for footer height */
  }

  .print-only {
    display: block !important;
  }

  .no-print,
  .no-print * {
    display: none !important;
  }

  @page {
    size: A4;
    -webkit-print-color-adjust: exact;
    margin: 0in !important;
    /* Remove default margins to fill the page */
    padding: 0 !important;
    width: 100%;
    height: 100%;
  }

  html,
  body {
    height: 100%;
    margin: 0;
    padding: 0;
    page-break-after: avoid;
    page-break-before: avoid;
  }

  .page {
    page-break-before: always;
    margin: 0;
  }

  #printArea {
    display: block !important;
    width: 100%;
    margin: 0;
    padding: 0;
    height: 100%;
  }

  .table {
    width: 100%;
    border-collapse: collapse;
  }

  .table th,
  .table td {
    border: 1px solid #000;
    padding: 8px;
    text-align: left;
  }

  .table thead {
    display: table-header-group;
  }

  .table tbody {
    display: table-row-group;
  }
}
</style>