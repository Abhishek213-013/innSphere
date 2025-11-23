<template>
  <div v-if="links && links.length > 1" class="flex justify-between items-center mt-4 flex-wrap no-print">
    <!-- Left: per-page selector and count -->
    <div class="flex items-center gap-2 mb-2 md:mb-0 flex-nowrap">
      <span class="text-sm text-gray-500 whitespace-nowrap">Show</span>
      <select v-model.number="perPageLocal" @change="onPerPageChange" class="form-control text-sm px-0">
        <option v-for="n in perPageOptions" :key="n" :value="n">{{ n }}</option>
      </select>
      <span class="text-sm text-gray-500 whitespace-nowrap">items</span>
      <span class="text-sm text-gray-500 whitespace-nowrap">
        Showing {{ from }} - {{ to }} of {{ total }}
      </span>
    </div>

    <!-- Right: pagination buttons -->
    <div class="flex items-center gap-1">
      <!-- First page (<<) -->
      <button
        class="w-8 h-8 flex items-center justify-center border border-gray-300 rounded-md text-gray-600 hover:bg-gray-100"
        :disabled="!links?.[1]?.url" :class="{ 'opacity-50 cursor-not-allowed': !links?.[1]?.url }"
        @click.prevent="$emit('change-page', links?.[1]?.url)" v-html="'&laquo;'"></button>

      <!-- Previous page (<) -->
      <button class="px-3 py-1 border rounded-md text-sm" :disabled="!prev_page_url"
        :class="{ 'opacity-50 cursor-not-allowed': !prev_page_url }"
        @click.prevent="$emit('change-page', prev_page_url)">
        &lt;
      </button>

      <!-- Numbered pages -->
      <button v-for="(link, i) in links.slice(1, links.length - 1)" :key="i"
        @click.prevent="link.url && $emit('change-page', link.url)" :disabled="!link.url"
        class="px-3 py-1 border rounded-md text-sm" :class="{
          'bg-gray-200 text-gray-700 font-semibold': link.active,
          'text-gray-500 hover:bg-gray-100': !link.active && link.url,
          'opacity-50 cursor-not-allowed': !link.url,
        }">
        {{ link.label }}
      </button>

      <!-- Next page (>) -->
      <button class="px-3 py-1 border rounded-md text-sm" :disabled="!next_page_url"
        :class="{ 'opacity-50 cursor-not-allowed': !next_page_url }"
        @click.prevent="$emit('change-page', next_page_url)">
        &gt;
      </button>

      <!-- Last page (>>) -->
      <button
        class="w-8 h-8 flex items-center justify-center border border-gray-300 rounded-md text-gray-600 hover:bg-gray-100"
        :disabled="!links?.[links.length - 2]?.url"
        :class="{ 'opacity-50 cursor-not-allowed': !links?.[links.length - 2]?.url }"
        @click.prevent="$emit('change-page', links?.[links.length - 2]?.url)" v-html="'&raquo;'"></button>
    </div>
  </div>
</template>

<script>
export default {
  name: "Pagination",
  props: {
    links: { type: Array, required: true },
    from: { type: Number, default: 0 },
    to: { type: Number, default: 0 },
    total: { type: Number, default: 0 },
    prev_page_url: { type: String, default: null },
    next_page_url: { type: String, default: null },
    perPage: { type: Number, default: 10 }, // default per-page from parent
    perPageOptions: { type: Array, default: () => [1, 5, 10, 50, 100, 200] },
  },
  data() {
    return {
      perPageLocal: this.perPage, // internal reactive copy
    };
  },
  watch: {
    perPage(newVal) {
      this.perPageLocal = newVal;
    },
  },
  methods: {
    onPerPageChange() {
      this.$emit("change-per-page", this.perPageLocal);
    },
  },
};
</script>
