<template>
  <Head title="User Management" />
  <CustomLayout>
    <div class="block justify-between page-header md:flex">
      <div>
        <h3 class="!text-defaulttextcolor dark:!text-defaulttextcolor/70 dark:text-white dark:hover:text-white text-[1.125rem] font-semibold">
          User Management
        </h3>
      </div>
      <ol class="flex items-center whitespace-nowrap min-w-0">
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/dashboard">
            Dashboard
            <i class="ti flex-shrink-0 text-[#8c9097] dark:text-white/50 px-[0.5rem] overflow-visible">|</i>
          </a>
        </li>
        <li class="text-[0.813rem] ps-[0.5rem]">
          <a class="flex items-center text-primary hover:text-primary dark:text-primary truncate" href="/damage">
            User Management
          </a>
        </li>
      </ol>
    </div>

    <div class="box">
      <div class="box-header justify-between items-center flex">
        <div class="box-title text-lg font-semibold">User List</div>
        <div class="prism-toggle flex gap-2">
          <button v-if="can('user-add')" @click.prevent="openCreateModal" type="button"
            class="ti-btn py-2 px-3 ti-btn-primary-full font-medium text-sm">
            <i class="ti ti-plus text-[0.8rem]"></i> Add User
          </button>
        </div>
      </div>
      <div class="box-body">
        <div class="table-responsive">
          <table class="table whitespace-nowrap min-w-full table-hover table-striped table-bordered">
            <thead class="bg-primary/10 dark:bg-primary/20 dark:text-white">
              <tr class="border-b border-defaultborder">
                <th>SN</th>
                <th>Profile</th>
                <th>Name</th>
                <th>Email</th>
                <th>Current Role</th>
                <th class="flex justify-end">Actions</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(user,index) in allUsers" :key="index" class="border-b hover:bg-gray-50">
                <td>{{ index + 1 }}</td>
                <td>
                  <img 
                    :src="user.photo ? `/storage/${user.photo}` : '/default-avatar.png'" 
                    alt="Profile" 
                    class="w-10 h-10 rounded-full object-cover"
                  >
                </td>
                <td>{{ user.name }}</td>
                <td>{{ user.email }}</td>
                <td>{{ user.role }}</td>
                <td class="flex justify-end gap-2 no-print">
                  <button v-if="can('user-edit')" @click="openChangeRoleModal(user)" class="ti-btn ti-btn-sm ti-btn-info">
                    <i class="ri-edit-line"></i>
                  </button>
                </td>
              </tr>
              <tr v-if="allUsers.length === 0">
                <td colspan="6" class="text-center py-4">No users found.</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Change Role Modal -->
    <MyModal v-model="showChangeRoleModal" title="Change Role" :submit="submitChangeRole" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit">
      <div class="mb-3">
        <label class="form-label">Select Role</label>
        <div class="space-y-2">
          <div v-for="role in allRoles" :key="role.id" class="flex items-center">
            <input v-model="selectedRole" :value="role.name" type="radio" :id="'role-' + role.id" class="form-radio" />
            <label :for="'role-' + role.id" class="ml-2">{{ role.name }}</label>
          </div>
        </div>
        <span v-if="errors.role" class="text-red-500 text-sm">{{ errors.role }}</span>
      </div>
    </MyModal>

    <!-- Create User Modal -->
    <MyModal v-model="showCreateModal" title="Add New User" :submit="submitCreateForm" :submitBtn="true"
      :closeBtn="true" :loading="isSubmit" size="lg">
      <!-- Profile Picture Upload Section -->
      <div class="mb-6">
        <label class="form-label block mb-3">Profile Picture</label>
        
        <!-- Image Preview and Upload Area -->
        <div class="flex flex-col items-center space-y-4">
          <!-- Preview -->
          <div class="relative">
            <img 
              :src="imagePreview || '/default-avatar.png'" 
              alt="Profile Preview" 
              class="w-32 h-32 rounded-full object-cover border-2 border-gray-300"
            >
            <button 
              v-if="imagePreview" 
              @click="removeImage"
              type="button"
              class="absolute -top-2 -right-2 bg-red-500 text-white rounded-full w-6 h-6 flex items-center justify-center text-xs hover:bg-red-600"
            >
              ×
            </button>
          </div>

          <!-- Upload Button -->
          <div class="flex space-x-2">
            <input 
              type="file" 
              ref="fileInput"
              @change="handleFileSelect"
              accept="image/*"
              class="hidden"
            >
            <button 
              type="button"
              @click="$refs.fileInput.click()"
              class="ti-btn ti-btn-primary ti-btn-sm"
            >
              <i class="ri-upload-line mr-1"></i> Choose Image
            </button>
            
            <button 
              v-if="selectedFile && !showCropper"
              type="button"
              @click="initCropper"
              class="ti-btn ti-btn-success ti-btn-sm"
            >
              <i class="ri-crop-line mr-1"></i> Crop Image
            </button>
          </div>
        </div>

        <!-- Image Cropper Modal -->
        <div v-if="showCropper" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
          <div class="bg-white rounded-lg p-6 w-full max-w-4xl">
            <div class="flex justify-between items-center mb-4">
              <h3 class="text-lg font-semibold">Crop Image - Drag to select area</h3>
              <button @click="cancelCropper" class="text-gray-500 hover:text-gray-700">
                <i class="ri-close-line text-xl"></i>
              </button>
            </div>
            
            <div class="mb-4 flex justify-center bg-gray-100 p-4 rounded-lg">
              <div class="relative inline-block">
                <img 
                  ref="imageElement" 
                  :src="imageSrc" 
                  class="max-w-full max-h-96 cursor-crosshair"
                  alt="Image to crop"
                  @mousedown="startCrop"
                  @touchstart="startCropTouch"
                />
                <div 
                  v-if="cropArea.width > 0"
                  ref="cropBox"
                  class="absolute border-2 border-white shadow-lg bg-blue-500 bg-opacity-20"
                  :style="{
                    left: cropArea.x + 'px',
                    top: cropArea.y + 'px',
                    width: cropArea.width + 'px',
                    height: cropArea.height + 'px',
                    cursor: isMoving ? 'grabbing' : 'grab'
                  }"
                  @mousedown="startMove"
                  @touchstart="startMoveTouch"
                >
                  <div class="absolute -top-1 -left-1 w-3 h-3 bg-white border-2 border-blue-500 cursor-nw-resize"
                    @mousedown="startResize($event, 'nw')" @touchstart="startResizeTouch($event, 'nw')"></div>
                  <div class="absolute -top-1 -right-1 w-3 h-3 bg-white border-2 border-blue-500 cursor-ne-resize"
                    @mousedown="startResize($event, 'ne')" @touchstart="startResizeTouch($event, 'ne')"></div>
                  <div class="absolute -bottom-1 -left-1 w-3 h-3 bg-white border-2 border-blue-500 cursor-sw-resize"
                    @mousedown="startResize($event, 'sw')" @touchstart="startResizeTouch($event, 'sw')"></div>
                  <div class="absolute -bottom-1 -right-1 w-3 h-3 bg-white border-2 border-blue-500 cursor-se-resize"
                    @mousedown="startResize($event, 'se')" @touchstart="startResizeTouch($event, 'se')"></div>
                </div>
              </div>
            </div>

            <div class="flex justify-between items-center mb-4">
              <div class="flex space-x-2">
                <button @click="resetCrop" class="ti-btn ti-btn-light ti-btn-sm">
                  <i class="ri-refresh-line mr-1"></i> Reset
                </button>
                <button @click="setSquareCrop" class="ti-btn ti-btn-light ti-btn-sm">
                  <i class="ri-crop-line mr-1"></i> Square
                </button>
              </div>
              <div class="text-sm text-gray-600">
                Drag to select area • Drag corners to resize • Drag box to move
              </div>
            </div>
            
            <div class="flex justify-end space-x-2">
              <button 
                @click="cancelCropper" 
                class="ti-btn ti-btn-light ti-btn-sm"
              >
                Cancel
              </button>
              <button 
                @click="applyCrop" 
                class="ti-btn ti-btn-primary ti-btn-sm"
                :disabled="!cropArea.width"
              >
                <i class="ri-check-line mr-1"></i> Apply Crop
              </button>
            </div>
          </div>
        </div>

        <span v-if="errors.profile_picture" class="text-red-500 text-sm">{{ errors.profile_picture }}</span>
      </div>

      <!-- Form Fields -->
      <div class="mb-3">
        <label class="form-label">Name <span class="text-red-500">*</span></label>
        <input v-model="createForm.name" type="text" class="form-control" :class="{ 'border-red-500': errors.name }" />
        <span v-if="errors.name" class="text-red-500 text-sm">{{ errors.name }}</span>
      </div>
      <div class="mb-3">
        <label class="form-label">Branch <span class="text-red-500">*</span></label>
        <select 
          v-model="selectedBranchId" 
          class="form-control" 
          :class="{ 'border-red-500': errors.branch_id }"
        >
          <option value="" disabled>Select Branch</option>
          <option v-for="branchOption in branch" :key="branchOption.id" :value="branchOption.id">
            {{ branchOption.branch_name }}
          </option>
        </select>
        <span v-if="errors.branch_id" class="text-red-500 text-sm">{{ errors.branch_id }}</span>
      </div>
      <div class="mb-3">
        <label class="form-label">Email <span class="text-red-500">*</span></label>
        <input v-model="createForm.email" type="email" class="form-control"
          :class="{ 'border-red-500': errors.email }" />
        <span v-if="errors.email" class="text-red-500 text-sm">{{ errors.email }}</span>
      </div>
      <div class="mb-3">
        <label class="form-label">Password <span class="text-red-500">*</span></label>
        <input v-model="createForm.password" type="password" class="form-control"
          :class="{ 'border-red-500': errors.password }" />
        <span v-if="errors.password" class="text-red-500 text-sm">{{ errors.password }}</span>
      </div>
      <div class="mb-3">
        <label class="form-label">Role <span class="text-red-500">*</span></label>
        <select v-model="createForm.role" class="form-control" :class="{ 'border-red-500': errors.role }">
          <option value="" disabled>Select Role</option>
          <option v-for="role in allRoles" :key="role.id" :value="role.name">{{ role.name }}</option>
        </select>
        <span v-if="errors.role" class="text-red-500 text-sm">{{ errors.role }}</span>
      </div>

      <!-- Display general errors -->
      <div v-if="errors.general" class="mb-3 p-3 bg-red-100 border border-red-400 text-red-700 rounded">
        {{ errors.general }}
      </div>
    </MyModal>
  </CustomLayout>
</template>

<script setup>
import { Head } from '@inertiajs/vue3';
import { ref, onMounted, watch, nextTick } from 'vue'
import { useForm, usePage } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue'
import MyModal from '@/Components/MyModal.vue'
import axios from 'axios'
import Multiselect from 'vue-multiselect'
import 'vue-multiselect/dist/vue-multiselect.css'

const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions?.includes(perm)

const props = defineProps({
  allUsers: Array,
  branch: Array,
})

const allRoles = ref([])
const showCreateModal = ref(false)
const showChangeRoleModal = ref(false)
const isSubmit = ref(false)
const errors = ref({})
const selectedUser = ref(null)
const selectedBranchId = ref('') // Changed from selectedBranch to selectedBranchId
const selectedRole = ref('')

// Image upload and cropping refs
const fileInput = ref(null)
const imageElement = ref(null)
const cropBox = ref(null)
const selectedFile = ref(null)
const imageSrc = ref('')
const imagePreview = ref('')
const showCropper = ref(false)
const croppedImageBlob = ref(null)

// Cropping state
const cropping = ref(false)
const cropArea = ref({
  x: 0,
  y: 0,
  width: 0,
  height: 0
})
let isResizing = false
let resizeDirection = ''
let isMoving = false
let startX = 0
let startY = 0
let startCropX = 0
let startCropY = 0

const createForm = useForm({
  name: '',
  email: '',
  password: '',
  role: '',
  branch_id: '', // This will be set from selectedBranchId
  profile_picture: null,
})

const getAllRoles = async () => {
  try {
    const res = await axios.get('/all-role')
    allRoles.value = res.data.roles
  } catch (error) {
    console.error('Error fetching roles:', error)
  }
}

// Image handling methods
const handleFileSelect = (event) => {
  const file = event.target.files[0]
  if (!file) return

  // Validate file type
  if (!file.type.startsWith('image/')) {
    errors.value = { profile_picture: 'Please select a valid image file' }
    return
  }

  // Validate file size (max 5MB)
  if (file.size > 5 * 1024 * 1024) {
    errors.value = { profile_picture: 'Image size should be less than 5MB' }
    return
  }

  selectedFile.value = file
  errors.value = {}

  // Create preview
  const reader = new FileReader()
  reader.onload = (e) => {
    imagePreview.value = e.target.result
    imageSrc.value = e.target.result
  }
  reader.readAsDataURL(file)
}

const removeImage = () => {
  selectedFile.value = null
  imagePreview.value = ''
  imageSrc.value = ''
  croppedImageBlob.value = null
  resetCrop()
  if (fileInput.value) {
    fileInput.value.value = ''
  }
}

const initCropper = async () => {
  showCropper.value = true
  await nextTick()
  resetCrop()
  
  // Add event listeners
  document.addEventListener('mousemove', handleMouseMove)
  document.addEventListener('mouseup', handleMouseUp)
  document.addEventListener('touchmove', handleTouchMove, { passive: false })
  document.addEventListener('touchend', handleTouchEnd)
}

const resetCrop = () => {
  cropArea.value = { x: 0, y: 0, width: 0, height: 0 }
  cropping.value = false
  isResizing = false
  isMoving = false
}

const setSquareCrop = () => {
  if (!imageElement.value) return
  
  const img = imageElement.value
  const size = Math.min(img.offsetWidth, img.offsetHeight) * 0.8
  cropArea.value = {
    x: (img.offsetWidth - size) / 2,
    y: (img.offsetHeight - size) / 2,
    width: size,
    height: size
  }
}

const startCrop = (e) => {
  if (isResizing || isMoving) return
  
  const rect = imageElement.value.getBoundingClientRect()
  const x = e.clientX - rect.left
  const y = e.clientY - rect.top
  
  cropArea.value = { x, y, width: 0, height: 0 }
  cropping.value = true
  startCropX = x
  startCropY = y
}

const startCropTouch = (e) => {
  if (isResizing || isMoving) return
  
  const rect = imageElement.value.getBoundingClientRect()
  const x = e.touches[0].clientX - rect.left
  const y = e.touches[0].clientY - rect.top
  
  cropArea.value = { x, y, width: 0, height: 0 }
  cropping.value = true
  startCropX = x
  startCropY = y
}

const startMove = (e) => {
  e.preventDefault()
  e.stopPropagation()
  isMoving = true
  startX = e.clientX - cropArea.value.x
  startY = e.clientY - cropArea.value.y
}

const startMoveTouch = (e) => {
  e.preventDefault()
  e.stopPropagation()
  isMoving = true
  startX = e.touches[0].clientX - cropArea.value.x
  startY = e.touches[0].clientY - cropArea.value.y
}

// Fixed: Added event parameter
const startResize = (e, direction) => {
  e.preventDefault()
  e.stopPropagation()
  isResizing = true
  resizeDirection = direction
  startX = cropArea.value.x
  startY = cropArea.value.y
}

// Fixed: Added event parameter
const startResizeTouch = (e, direction) => {
  e.preventDefault()
  e.stopPropagation()
  isResizing = true
  resizeDirection = direction
  startX = cropArea.value.x
  startY = cropArea.value.y
}

const handleMouseMove = (e) => {
  handleMove(e.clientX, e.clientY)
}

const handleTouchMove = (e) => {
  if (e.touches.length > 0) {
    handleMove(e.touches[0].clientX, e.touches[0].clientY)
    e.preventDefault()
  }
}

const handleMove = (clientX, clientY) => {
  if (!imageElement.value) return
  
  const rect = imageElement.value.getBoundingClientRect()
  const x = clientX - rect.left
  const y = clientY - rect.top
  
  if (cropping.value && !isResizing && !isMoving) {
    // Creating new crop area
    const newX = Math.min(startCropX, x)
    const newY = Math.min(startCropY, y)
    const newWidth = Math.abs(x - startCropX)
    const newHeight = Math.abs(y - startCropY)
    
    // Ensure within bounds
    cropArea.value = {
      x: Math.max(0, newX),
      y: Math.max(0, newY),
      width: Math.min(rect.width - newX, newWidth),
      height: Math.min(rect.height - newY, newHeight)
    }
  } else if (isMoving) {
    // Moving existing crop area
    const newX = x - startX
    const newY = y - startY
    
    // Keep within image bounds
    cropArea.value.x = Math.max(0, Math.min(rect.width - cropArea.value.width, newX))
    cropArea.value.y = Math.max(0, Math.min(rect.height - cropArea.value.height, newY))
  } else if (isResizing) {
    // Resizing crop area
    let newX = cropArea.value.x
    let newY = cropArea.value.y
    let newWidth = cropArea.value.width
    let newHeight = cropArea.value.height
    
    switch (resizeDirection) {
      case 'se':
        newWidth = x - newX
        newHeight = y - newY
        break
      case 'sw':
        newWidth = cropArea.value.x + cropArea.value.width - x
        newX = x
        newHeight = y - newY
        break
      case 'ne':
        newWidth = x - newX
        newHeight = cropArea.value.y + cropArea.value.height - y
        newY = y
        break
      case 'nw':
        newWidth = cropArea.value.x + cropArea.value.width - x
        newHeight = cropArea.value.y + cropArea.value.height - y
        newX = x
        newY = y
        break
    }
    
    // Ensure minimum size and keep within bounds
    const minSize = 20
    cropArea.value = {
      x: Math.max(0, newX),
      y: Math.max(0, newY),
      width: Math.max(minSize, Math.min(rect.width - newX, newWidth)),
      height: Math.max(minSize, Math.min(rect.height - newY, newHeight))
    }
  }
}

const handleMouseUp = () => {
  cropping.value = false
  isResizing = false
  isMoving = false
}

const handleTouchEnd = () => {
  cropping.value = false
  isResizing = false
  isMoving = false
}

const applyCrop = () => {
  if (!imageElement.value || !cropArea.value.width) {
    alert('Please select an area to crop')
    return
  }

  const canvas = document.createElement('canvas')
  const ctx = canvas.getContext('2d')
  
  // Set canvas size for the cropped area (300x300 for profile picture)
  const outputSize = 300
  canvas.width = outputSize
  canvas.height = outputSize

  const img = imageElement.value
  
  // Calculate scale factors between displayed image and original image
  const scaleX = img.naturalWidth / img.offsetWidth
  const scaleY = img.naturalHeight / img.offsetHeight

  // Calculate the actual pixel coordinates in the original image
  const sourceX = cropArea.value.x * scaleX
  const sourceY = cropArea.value.y * scaleY
  const sourceWidth = cropArea.value.width * scaleX
  const sourceHeight = cropArea.value.height * scaleY

  // Clear canvas
  ctx.clearRect(0, 0, outputSize, outputSize)
  
  // Draw the cropped area onto the canvas, scaled to output size
  ctx.drawImage(
    img,
    sourceX, sourceY, sourceWidth, sourceHeight, // Source rectangle (from original image)
    0, 0, outputSize, outputSize // Destination rectangle (to canvas)
  )

  // Convert canvas to blob
  canvas.toBlob((blob) => {
    if (!blob) {
      alert('Error creating cropped image')
      return
    }
    
    croppedImageBlob.value = blob
    
    // Update preview with cropped image
    imagePreview.value = canvas.toDataURL()
    showCropper.value = false
    
    // Clean up event listeners
    removeEventListeners()
  }, 'image/jpeg', 0.9)
}

const removeEventListeners = () => {
  document.removeEventListener('mousemove', handleMouseMove)
  document.removeEventListener('mouseup', handleMouseUp)
  document.removeEventListener('touchmove', handleTouchMove)
  document.removeEventListener('touchend', handleTouchEnd)
}

const cancelCropper = () => {
  showCropper.value = false
  resetCrop()
  removeEventListeners()
}

const openChangeRoleModal = (user) => {
  selectedUser.value = user
  selectedRole.value = user.role
  errors.value = {}
  showChangeRoleModal.value = true
}

const submitChangeRole = async () => {
  if (!selectedRole.value) {
    errors.value = { role: 'Please select a role' }
    return
  }

  isSubmit.value = true
  errors.value = {}

  try {
    const res = await axios.put(`/users/${selectedUser.value.id}/role`, { role: selectedRole.value })
    const userToUpdate = props.allUsers.find(u => u.id === selectedUser.value.id)
    if (userToUpdate) {
      userToUpdate.role = selectedRole.value
    }
    showChangeRoleModal.value = false
  } catch (error) {
    if (error.response?.status === 422) {
      errors.value = error.response.data.errors
    } else {
      errors.value = { role: 'Failed to update role' }
    }
  } finally {
    isSubmit.value = false
  }
}

const submitCreateForm = async () => {
  isSubmit.value = true
  errors.value = {}

  // Validate required fields before submitting
  if (!createForm.name || !createForm.email || !createForm.password || !createForm.role || !selectedBranchId.value) {
    errors.value = { general: 'Please fill all required fields' }
    isSubmit.value = false
    return
  }

  try {
    // Create FormData to handle file upload
    const formData = new FormData()
    formData.append('name', createForm.name)
    formData.append('email', createForm.email)
    formData.append('password', createForm.password)
    formData.append('role', createForm.role)
    formData.append('branch_id', selectedBranchId.value) // Use selectedBranchId directly

    // Debug: Log form data
    console.log('Form Data:', {
      name: createForm.name,
      email: createForm.email,
      role: createForm.role,
      branch_id: selectedBranchId.value,
      has_original_image: !!selectedFile.value,
      has_cropped_image: !!croppedImageBlob.value
    })

    // Append original image if exists
    if (selectedFile.value) {
      formData.append('original_image', selectedFile.value)
      console.log('Original image appended')
    }

    // Append cropped image if exists
    if (croppedImageBlob.value) {
      formData.append('cropped_image', croppedImageBlob.value, 'profile-picture.jpg')
      console.log('Cropped image appended')
    }

    const res = await axios.post('/users', formData, {
      headers: {
        'Content-Type': 'multipart/form-data'
      },
      timeout: 30000 // 30 seconds timeout
    })
    
    props.allUsers.push(res.data.user)
    showCreateModal.value = false
    resetCreateForm()
    
    // Show success message
    alert('User created successfully!')
  } catch (error) {
    console.error('Error creating user:', error)
    
    if (error.response?.status === 422) {
      // Handle validation errors
      errors.value = error.response.data.errors
      console.log('Validation errors:', error.response.data.errors)
    } else if (error.response?.status === 500) {
      errors.value = { general: 'Server error: ' + (error.response.data.error || 'Please try again later') }
    } else if (error.code === 'NETWORK_ERROR' || error.code === 'ECONNABORTED') {
      errors.value = { general: 'Network error: Please check your connection and try again' }
    } else {
      errors.value = { general: 'Failed to create user: ' + (error.message || 'Unknown error') }
    }
  } finally {
    isSubmit.value = false
  }
}

const resetCreateForm = () => {
  createForm.reset()
  removeImage()
  selectedBranchId.value = '' // Reset to empty string
  errors.value = {}
}

const openCreateModal = () => {
  resetCreateForm()
  showCreateModal.value = true
}

// Remove the watch since we're using selectedBranchId directly
onMounted(() => {
  getAllRoles()
})
</script>

<style scoped>
.resize-handle {
  position: absolute;
  background: white;
  border: 2px solid #3b82f6;
  width: 12px;
  height: 12px;
}

.resize-nw { top: -6px; left: -6px; cursor: nw-resize; }
.resize-ne { top: -6px; right: -6px; cursor: ne-resize; }
.resize-sw { bottom: -6px; left: -6px; cursor: sw-resize; }
.resize-se { bottom: -6px; right: -6px; cursor: se-resize; }

/* Style for required field asterisk */
.text-red-500 {
  color: #ef4444;
}
</style>