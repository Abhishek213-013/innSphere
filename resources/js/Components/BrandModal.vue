<template>
  <MyModal v-model="showModal" title="Add Brand" :submit="saveBrand" :submitBtn="true" :closeBtn="true"
    :loading="isSubmit" size="md">
    <div class="grid grid-cols-12 gap-3">
      <div class="col-span-12">
        <label class="form-label required">Brand Name</label>
        <input v-model="form.name" type="text" class="form-control" required />
      </div>
    </div>
  </MyModal>
</template>

<script setup>
import { ref, reactive } from 'vue'
import axios from 'axios'
import MyModal from '@/Components/MyModal.vue'
import Swal from 'sweetalert2'

const emit = defineEmits(['saved'])

const showModal = ref(false)
const isSubmit = ref(false)

const form = reactive({
  name: '',
  isJson: 'json',
})

const openModal = () => {
  form.name = ''
  showModal.value = true
}

defineExpose({ openModal })

const saveBrand = async () => {
  if (!form.name) {
    Swal.fire('Warning', 'Brand name is required!', 'warning')
    return
  }

  isSubmit.value = true
  try {
    //const  data  = await axios.post('/brands', form)
    //emit('saved', data)
    const { data } = await axios.post('/brands', form)
    emit('saved', data.brand) 
      showModal.value = false

    Swal.fire('Success', 'Brand created successfully!', 'success')
  } catch (error) {
    console.log(error)
  } finally {
    isSubmit.value = false
  }
}
</script>
