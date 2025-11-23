<script setup>
import { ref, onBeforeUnmount } from 'vue'
import { useForm } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'

// FilePond setup
import vueFilePond from 'vue-filepond'
import 'filepond/dist/filepond.min.css'
import 'filepond-plugin-image-preview/dist/filepond-plugin-image-preview.css'
import FilePondPluginImagePreview from 'filepond-plugin-image-preview'
import FilePondPluginFileValidateType from 'filepond-plugin-file-validate-type'

// Register FilePond plugins
const FilePond = vueFilePond(FilePondPluginImagePreview, FilePondPluginFileValidateType)

const props = defineProps({
  setup: Object
})

// Preview refs
const logoPreview = ref(props.setup?.logo_url || null)
const headerBannerPreview = ref(props.setup?.header_banner_url || null)
const footerBannerPreview = ref(props.setup?.footer_banner_url || null)
const watermarkImagePreview = ref(props.setup?.watermark_image_url || null)

// Form
const form = useForm({
  //header_type: props.setup?.header_type || '',
  header_type:  'Image',
  title: props.setup?.title || '',
  subtitle: props.setup?.subtitle || '',
  brief: props.setup?.brief || '',
  //footer_type: props.setup?.footer_type || '',
  footer_type: 'Image',
  show_date: props.setup?.show_date || false,
  show_time: props.setup?.show_time || false,
  show_page_number: props.setup?.show_page_number || false,
  show_printed_by: props.setup?.show_printed_by || false,
  org_mail: props.setup?.org_mail || '',
  org_phone: props.setup?.org_phone || '',
  org_website: props.setup?.org_website || '',
  org_address: props.setup?.org_address || '',
  watermark_type: props.setup?.watermark_type || '',
  watermark_text: props.setup?.watermark_text || '',
  white_print: props.setup?.white_print || false,
  logo: null,
  header_banner: null,
  footer_banner: null,
  watermark_image: null,
})

const submit = () => {
  form.post(route('print.setup.save'), {
    forceFormData: true,
    preserveScroll: true,
  })
}

// Cleanup object URLs if created
onBeforeUnmount(() => {
  [logoPreview, headerBannerPreview, footerBannerPreview, watermarkImagePreview].forEach(refVal => {
    if (typeof refVal.value === 'string' && refVal.value.startsWith('blob:')) {
      URL.revokeObjectURL(refVal.value)
    }
  })
})
</script>

<template>
  <CustomLayout>
    <div class="page-header mb-4">
      <h3 class="text-xl font-semibold">Print Setup</h3>
    </div>

    <div class="box">
      <div class="box-body">
        <form @submit.prevent="submit" class="grid grid-cols-12 gap-4">
          <!-- Text Fields -->
          <div class="md:col-span-4" v-for="(label, field) in {
              title: 'Title', subtitle: 'Subtitle', brief: 'Brief',
              org_mail: 'Org Email', org_phone: 'Org Phone',
              org_website: 'Org Website', org_address: 'Org Address'
            }" :key="field">
            <label class="form-label">{{ label }}</label>
            <input v-model="form[field]" type="text" class="form-control" />
          </div>

          <!-- Watermark -->
          <!--<div class="md:col-span-4">
            <label class="form-label">Watermark Type</label>
            <select v-model="form.watermark_type" class="form-select">
              <option value="" disabled>Select Watermark Type</option>
              <option value="image">Image</option>
              <option value="text">Text</option>
            </select>
          </div>-->

          <!--<div class="md:col-span-4">
            <label class="form-label">Watermark Text</label>
            <input v-model="form.watermark_text" type="text" class="form-control" />
          </div>-->

          <!-- Checkboxes -->
          <!--<div class="col-span-12">
            <label class="flex items-center gap-2">
              <input type="checkbox" v-model="form.show_date" /> Show Date
            </label>
            <label class="flex items-center gap-2">
              <input type="checkbox" v-model="form.show_time" /> Show Time
            </label>
            <label class="flex items-center gap-2">
              <input type="checkbox" v-model="form.show_page_number" /> Show Page #
            </label>
            <label class="flex items-center gap-2">
              <input type="checkbox" v-model="form.show_printed_by" /> Show Printed By
            </label>
            <label class="flex items-center gap-2">
              <input type="checkbox" v-model="form.white_print" /> White Print
            </label>
          </div>-->
          <div class="md:col-span-6">

          </div>

          <!-- File Uploads with Preview -->
          <div class="md:col-span-6">
            <label class="form-label">Logo</label>
            <FilePond name="logo" :allow-multiple="false" accepted-file-types="image/*"
              @updatefiles="files => {
                form.logo = files[0]?.file
                logoPreview = files[0] ? URL.createObjectURL(files[0].file) : null
              }" />
            <img v-if="logoPreview" :src="logoPreview" class="mt-2 h-20 object-contain" alt="Logo Preview" />
          </div>


          <div class="md:col-span-6">
            <label class="form-label">Header Banner</label>
            <FilePond name="header_banner" :allow-multiple="false" accepted-file-types="image/*"
              @updatefiles="files => {
                form.header_banner = files[0]?.file
                headerBannerPreview = files[0] ? URL.createObjectURL(files[0].file) : null
              }" />
            <img v-if="headerBannerPreview" :src="headerBannerPreview" class="mt-2 h-20 object-contain" alt="Header Banner Preview" />
          </div>

          <div class="md:col-span-6">
            <label class="form-label">Footer Banner</label>
            <FilePond name="footer_banner" :allow-multiple="false" accepted-file-types="image/*"
              @updatefiles="files => {
                form.footer_banner = files[0]?.file
                footerBannerPreview = files[0] ? URL.createObjectURL(files[0].file) : null
              }" />
            <img v-if="footerBannerPreview" :src="footerBannerPreview" class="mt-2 h-20 object-contain" alt="Footer Banner Preview" />
          </div>

          <div class="md:col-span-6">
            <label class="form-label">Watermark Image</label>
            <FilePond name="watermark_image" :allow-multiple="false" accepted-file-types="image/*"
              @updatefiles="files => {
                form.watermark_image = files[0]?.file
                watermarkImagePreview = files[0] ? URL.createObjectURL(files[0].file) : null
              }" />
            <img v-if="watermarkImagePreview" :src="watermarkImagePreview" class="mt-2 h-20 object-contain" alt="Watermark Preview" />
          </div>

          <!-- Submit -->
          <div class="col-span-12 mt-6 text-end">
            <button type="submit" class="ti-btn ti-btn-primary-full">Save</button>
          </div>
        </form>
      </div>
    </div>
  </CustomLayout>
</template>

<style scoped>
</style>
