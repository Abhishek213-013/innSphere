<template>
  <MyModal
    v-model="showModal"
    title="Add Party"
    :submit="storeParty"
    :submitBtn="true"
    :closeBtn="true"
    :loading="isSubmit"
    size="lg"
  >
    <div class="grid grid-cols-12 gap-3">

      <div class="xl:col-span-6 col-span-12">
        <label class="form-label required">Party Name</label>
        <input required v-model="form.party_name" type="text" class="form-control" />
      </div>

      <div class="xl:col-span-6 col-span-12">
        <label class="form-label">Initial Balance</label>
        <input type="number" v-model="form.initial_balance" class="form-control" />
      </div>

      <!-- Cascading Location Selects -->
      <div class="xl:col-span-3 col-span-12">
        <label class="form-label">Division</label>
        <Multiselect v-model="selectedDivision" :options="divisions" label="name" track-by="id" placeholder="Select Division" />
      </div>

      <div class="xl:col-span-3 col-span-12">
        <label class="form-label">District</label>
        <Multiselect v-model="selectedDistrict" :options="districts" label="name" track-by="id" placeholder="Select District" />
      </div>

      <div class="xl:col-span-3 col-span-12">
        <label class="form-label">Upazila</label>
        <Multiselect v-model="selectedUpazila" :options="upazilas" label="name" track-by="id" placeholder="Select Upazila" />
      </div>

      <div class="xl:col-span-3 col-span-12">
        <label class="form-label">Union</label>
        <Multiselect v-model="selectedUnion" :options="unions" label="name" track-by="id" placeholder="Select Union" />
      </div>

      <div class="xl:col-span-12 col-span-12">
        <label class="form-label">Address</label>
        <input type="text" v-model="form.party_present_address" class="form-control" />
      </div>
      
    </div>
  </MyModal>
</template>

<script setup>
import { ref, reactive, watch, onMounted } from 'vue'
import axios from 'axios'
import MyModal from '@/Components/MyModal.vue'
import Multiselect from 'vue-multiselect'

const emit = defineEmits(['party-created'])
const showModal = ref(false)
const isSubmit = ref(false)

const form = reactive({
  party_name: '',
  initial_balance: 0,
  party_type_id: 1,
  present_division: null,
  party_present_district: null,
  party_present_ps: null,
  present_union: null,
  party_present_address: '',
  isJson: 'json'
})

const divisions = ref([])
const districts = ref([])
const upazilas = ref([])
const unions = ref([])

const selectedDivision = ref(null)
const selectedDistrict = ref(null)
const selectedUpazila = ref(null)
const selectedUnion = ref(null)

// Load divisions on mount
onMounted(async () => {
  const res = await axios.get('/locations')
  divisions.value = res.data.divisions
})

// Watchers for cascading selects
watch(selectedDivision, async val => {
  form.present_division = val?.id ?? null
  selectedDistrict.value = null
  selectedUpazila.value = null
  selectedUnion.value = null
  if (val) {
    const res = await axios.get('/locations', { params: { division_id: val.id } })
    districts.value = res.data.districts
  } else {
    districts.value = []
    upazilas.value = []
    unions.value = []
  }
})

watch(selectedDistrict, async val => {
  form.party_present_district = val?.id ?? null
  selectedUpazila.value = null
  selectedUnion.value = null
  if (val) {
    const res = await axios.get('/locations', { params: { district_id: val.id } })
    upazilas.value = res.data.upazilas
  } else {
    upazilas.value = []
    unions.value = []
  }
})

watch(selectedUpazila, async val => {
  form.party_present_ps = val?.id ?? null
  selectedUnion.value = null
  if (val) {
    const res = await axios.get('/locations', { params: { upazila_id: val.id } })
    unions.value = res.data.unions
  } else {
    unions.value = []
  }
})

watch(selectedUnion, val => {
  form.present_union = val?.id ?? null
})

const openModal = () => showModal.value = true
defineExpose({ openModal })

const storeParty = async () => {
  isSubmit.value = true
  try {
    const formData = new FormData()
    for (const key in form) formData.append(key, form[key] ?? '')
    const res = await axios.post('/parties', formData)
    showModal.value = false
    emit('party-created', res.data)
  } finally {
    isSubmit.value = false
  }
}
</script>
