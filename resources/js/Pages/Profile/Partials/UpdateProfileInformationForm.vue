<script setup>
import { Head } from '@inertiajs/vue3';
import InputError from '@/Components/InputError.vue';
import InputLabel from '@/Components/InputLabel.vue';
import PrimaryButton from '@/Components/PrimaryButton.vue';
import SecondaryButton from '@/Components/SecondaryButton.vue';
import TextInput from '@/Components/TextInput.vue';
import { Link, useForm, usePage } from '@inertiajs/vue3';
import { ref } from 'vue';

defineProps({
    mustVerifyEmail: {
        type: Boolean,
    },
    status: {
        type: String,
    },
});

const user = usePage().props.auth.user;

const form = useForm({
    name: user.name,
    email: user.email,
});

const photoPreview = ref(null);
const photoInput = ref(null);

// Profile photo form
const photoForm = useForm({
    photo: null,
});

// Select new photo
const selectNewPhoto = () => {
    photoInput.value.click();
};

// Update photo preview
const updatePhotoPreview = () => {
    const photo = photoInput.value.files[0];

    if (!photo) return;

    const reader = new FileReader();

    reader.onload = (e) => {
        photoPreview.value = e.target.result;
    };

    reader.readAsDataURL(photo);
    photoForm.photo = photo;
};

// Save photo
const savePhoto = () => {
    if (photoInput.value.files.length === 0) {
        return;
    }

    photoForm.post(route('profile.photo.update'), {
        preserveScroll: true,
        onSuccess: () => {
            photoPreview.value = null;
            photoInput.value.value = null;
            photoForm.photo = null;
        },
    });
};

// Cancel photo upload
const cancelPhotoUpload = () => {
    photoPreview.value = null;
    photoInput.value.value = null;
    photoForm.photo = null;
    photoForm.clearErrors();
};

// Delete current photo
const deletePhoto = () => {
    if (confirm('Are you sure you want to delete your profile photo?')) {
        photoForm.delete(route('profile.photo.delete'), {
            preserveScroll: true,
        });
    }
};
</script>

<template>
    <Head title="Profile Information" />
    <section>
        <header>
            <h2 class="text-lg font-medium text-gray-900">
                Profile Information
            </h2>

            <p class="mt-1 text-sm text-gray-600">
                Update your account's profile information and email address.
            </p>
        </header>

        <!-- Profile Photo Section -->
        <div class="mt-6">
            <InputLabel for="photo" value="Profile Photo" />

            <!-- Current Profile Photo -->
            <div v-if="!photoPreview" class="mt-2">
                <img 
                    :src="user.photo_url" 
                    :alt="user.name"
                    class="h-20 w-20 rounded-full object-cover border-2 border-gray-300"
                >
            </div>

            <!-- New Profile Photo Preview -->
            <div v-if="photoPreview" class="mt-2">
                <span
                    class="block h-20 w-20 rounded-full bg-cover bg-center border-2 border-gray-300"
                    :style="'background-image: url(\'' + photoPreview + '\');'"
                />
            </div>

            <input
                ref="photoInput"
                type="file"
                class="hidden"
                @change="updatePhotoPreview"
                accept="image/*"
            >

            <div class="mt-4 flex flex-wrap gap-3">
                <!-- Select Photo Button -->
                <PrimaryButton
                    type="button"
                    @click="selectNewPhoto"
                    :disabled="photoForm.processing"
                >
                    Select New Photo
                </PrimaryButton>

                <!-- Save Photo Button (shown when new photo selected) -->
                <PrimaryButton
                    v-if="photoPreview"
                    type="button"
                    @click="savePhoto"
                    :disabled="photoForm.processing"
                    class="!bg-green-600 hover:!bg-green-700 focus:!ring-green-500"
                >
                    Save Photo
                </PrimaryButton>

                <!-- Cancel Photo Button (shown when new photo selected) -->
                <SecondaryButton
                    v-if="photoPreview"
                    type="button"
                    @click="cancelPhotoUpload"
                    :disabled="photoForm.processing"
                >
                    Cancel
                </SecondaryButton>

                <!-- Delete Photo Button (shown when user has existing photo) -->
                <SecondaryButton
                    v-if="user.photo && !photoPreview"
                    type="button"
                    @click="deletePhoto"
                    :disabled="photoForm.processing"
                    class="!text-red-600 !border-red-300 hover:!bg-red-50 focus:!ring-red-200"
                >
                    Remove Photo
                </SecondaryButton>
            </div>

            <!-- Photo Upload Progress -->
            <div v-if="photoForm.progress" class="mt-4">
                <div class="w-full bg-gray-200 rounded-full h-2">
                    <div 
                        class="bg-blue-600 h-2 rounded-full transition-all duration-300"
                        :style="{ width: `${photoForm.progress.percentage}%` }"
                    ></div>
                </div>
                <p class="text-xs text-gray-600 mt-1">
                    Uploading: {{ photoForm.progress.percentage }}%
                </p>
            </div>

            <InputError class="mt-2" :message="photoForm.errors.photo" />
            
            <p class="text-xs text-gray-500 mt-2">
                Supported formats: JPG, JPEG, PNG, GIF. Maximum file size: 2MB.
            </p>
        </div>

        <!-- Profile Information Form -->
        <form
            @submit.prevent="form.patch(route('profile.update'))"
            class="mt-8 space-y-6 border-t pt-6"
        >
            <div>
                <InputLabel for="name" value="Name" />

                <TextInput
                    id="name"
                    type="text"
                    class="mt-1 block w-full"
                    v-model="form.name"
                    required
                    autofocus
                    autocomplete="name"
                />

                <InputError class="mt-2" :message="form.errors.name" />
            </div>

            <div>
                <InputLabel for="email" value="Email" />

                <TextInput
                    id="email"
                    type="email"
                    class="mt-1 block w-full"
                    v-model="form.email"
                    required
                    autocomplete="username"
                />

                <InputError class="mt-2" :message="form.errors.email" />
            </div>

            <div v-if="mustVerifyEmail && user.email_verified_at === null">
                <p class="mt-2 text-sm text-gray-800">
                    Your email address is unverified.
                    <Link
                        :href="route('verification.send')"
                        method="post"
                        as="button"
                        class="rounded-md text-sm text-gray-600 underline hover:text-gray-900 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2"
                    >
                        Click here to re-send the verification email.
                    </Link>
                </p>

                <div
                    v-show="status === 'verification-link-sent'"
                    class="mt-2 text-sm font-medium text-green-600"
                >
                    A new verification link has been sent to your email address.
                </div>
            </div>

            <div class="flex items-center gap-4">
                <PrimaryButton :disabled="form.processing">Save Changes</PrimaryButton>

                <Transition
                    enter-active-class="transition ease-in-out"
                    enter-from-class="opacity-0"
                    leave-active-class="transition ease-in-out"
                    leave-to-class="opacity-0"
                >
                    <p
                        v-if="form.recentlySuccessful"
                        class="text-sm text-gray-600"
                    >
                        Saved.
                    </p>
                </Transition>
            </div>
        </form>
    </section>
</template>