<script setup>
import GuestLayout from '@/Layouts/GuestLayout.vue';
import InputError from '@/Components/InputError.vue';
import InputLabel from '@/Components/InputLabel.vue';
import PrimaryButton from '@/Components/PrimaryButton.vue';
import TextInput from '@/Components/TextInput.vue';
import { Head, Link, useForm, router } from '@inertiajs/vue3';
import { ref, computed, onMounted, onUnmounted, nextTick } from 'vue';

const props = defineProps({
    hcaptchaSiteKey: {
        type: String,
        default: '852e53ca-79cc-4a68-bafc-4c4a62e4f57c'
    },
    errors: {
        type: Object,
        default: () => ({})
    }
});

const form = useForm({
    name: '',
    email: '',
    password: '',
    password_confirmation: '',
    domain: '',
    'h-captcha-response': '', // Make sure this is in the initial form
});

// hCaptcha state
const hcaptchaVerified = ref(false);
const hcaptchaLoaded = ref(false);
const hcaptchaError = ref('');
const hcaptchaWidgetId = ref(null);
const hcaptchaContainer = ref(null);

// Progress state
const showProgress = ref(false);
const isProcessing = ref(false);
const progressValue = ref(0);
const progressInterval = ref(null);

const loadHcaptcha = () => {
    if (window.hcaptcha && hcaptchaWidgetId.value !== null) {
        try {
            window.hcaptcha.reset(hcaptchaWidgetId.value);
        } catch (error) {
            console.error('Error cleaning up hCaptcha:', error);
        }
    }

    if (window.hcaptcha) {
        initializeHcaptcha();
        return;
    }

    if (document.getElementById('hcaptcha-script')) {
        const checkInterval = setInterval(() => {
            if (window.hcaptcha) {
                clearInterval(checkInterval);
                initializeHcaptcha();
            }
        }, 100);
        return;
    }

    const script = document.createElement('script');
    script.id = 'hcaptcha-script';
    script.src = `https://js.hcaptcha.com/1/api.js?render=explicit&onload=onHcaptchaLoad`;
    script.async = true;
    script.defer = true;
    
    window.onHcaptchaLoad = () => {
        hcaptchaLoaded.value = true;
        nextTick(() => {
            initializeHcaptcha();
        });
    };
    
    script.onerror = () => {
        console.error('Failed to load hCaptcha script');
        hcaptchaError.value = 'Failed to load security verification. Please refresh the page.';
        form.setError('h-captcha-response', hcaptchaError.value);
    };
    
    document.head.appendChild(script);
};

const initializeHcaptcha = () => {
    if (!window.hcaptcha) {
        console.error('hcaptcha not available');
        hcaptchaError.value = 'Security verification not available. Please refresh the page.';
        form.setError('h-captcha-response', hcaptchaError.value);
        return;
    }

    try {
        nextTick(() => {
            if (!hcaptchaContainer.value) {
                console.error('hCaptcha container not found');
                hcaptchaError.value = 'Security verification container not found. Please refresh the page.';
                return;
            }

            if (hcaptchaContainer.value) {
                hcaptchaContainer.value.innerHTML = '';
            }

            hcaptchaWidgetId.value = window.hcaptcha.render(hcaptchaContainer.value, {
                sitekey: props.hcaptchaSiteKey,
                theme: 'light',
                size: 'normal',
                callback: (response) => {
                    console.log('hCaptcha verified successfully, response:', response);
                    // FIX: Directly update the form property, not form.data
                    form['h-captcha-response'] = response;
                    hcaptchaVerified.value = true;
                    hcaptchaError.value = '';
                    form.clearErrors('h-captcha-response');
                    console.log('Form h-captcha-response after callback:', form['h-captcha-response']);
                },
                'expired-callback': () => {
                    console.log('hCaptcha expired');
                    hcaptchaVerified.value = false;
                    form['h-captcha-response'] = '';
                    hcaptchaError.value = 'Security verification expired. Please verify again.';
                    form.setError('h-captcha-response', hcaptchaError.value);
                },
                'error-callback': () => {
                    console.log('hCaptcha error');
                    hcaptchaVerified.value = false;
                    form['h-captcha-response'] = '';
                    hcaptchaError.value = 'Error during security verification. Please try again.';
                    form.setError('h-captcha-response', hcaptchaError.value);
                }
            });

            console.log('hCaptcha initialized successfully');
            hcaptchaError.value = '';
            form.clearErrors('h-captcha-response');
        });
        
    } catch (error) {
        console.error('Error initializing hCaptcha:', error);
        hcaptchaError.value = 'Error initializing security verification. Please refresh the page.';
        form.setError('h-captcha-response', hcaptchaError.value);
    }
};

// Math CAPTCHA fallback
const useMathCaptcha = () => {
    const num1 = Math.floor(Math.random() * 10) + 1;
    const num2 = Math.floor(Math.random() * 10) + 1;
    const answer = num1 + num2;
    
    const userAnswer = prompt(`Security Check: Please solve this math problem:\n\nWhat is ${num1} + ${num2}?`);
    
    if (userAnswer && parseInt(userAnswer) === answer) {
        hcaptchaVerified.value = true;
        form['h-captcha-response'] = 'math-captcha-verified';
        form.clearErrors('h-captcha-response');
        hcaptchaError.value = '';
        alert('✓ Verification successful! You can now register.');
    } else {
        hcaptchaVerified.value = false;
        form.setError('h-captcha-response', 'Incorrect answer. Please try again.');
    }
};

onMounted(() => {
    nextTick(() => {
        loadHcaptcha();
    });
});

onUnmounted(() => {
    if (window.hcaptcha && hcaptchaWidgetId.value !== null) {
        try {
            window.hcaptcha.reset(hcaptchaWidgetId.value);
        } catch (error) {
            console.error('Error cleaning up hCaptcha:', error);
        }
    }
    if (progressInterval.value) {
        clearInterval(progressInterval.value);
    }
});

const resetHcaptcha = () => {
    if (window.hcaptcha && hcaptchaWidgetId.value !== null) {
        try {
            window.hcaptcha.reset(hcaptchaWidgetId.value);
            hcaptchaVerified.value = false;
            form['h-captcha-response'] = '';
            form.clearErrors('h-captcha-response');
            hcaptchaError.value = '';
        } catch (error) {
            console.error('Error resetting hCaptcha:', error);
        }
    }
};

// Simulate registration progress
const simulateProgress = () => {
    progressValue.value = 0;
    showProgress.value = true;
    isProcessing.value = true;

    progressInterval.value = setInterval(() => {
        if (progressValue.value < 90) {
            progressValue.value += Math.random() * 15;
            if (progressValue.value > 90) progressValue.value = 90;
        }
    }, 300);

    return progressInterval.value;
};

const completeProgress = () => {
    if (progressInterval.value) {
        clearInterval(progressInterval.value);
    }
    progressValue.value = 100;
    
    // Wait a moment to show 100% completion, then redirect
    setTimeout(() => {
        router.visit(route('dashboard'));
    }, 1000);
};

const submit = () => {
    if (!hcaptchaVerified.value) {
        form.setError('h-captcha-response', 'Please complete the security verification.');
        return;
    }

    // Debug: Check what's in the form before submission
    console.log('Form data before submission:', {
        name: form.name,
        email: form.email,
        hasPassword: !!form.password,
        hasPasswordConfirmation: !!form.password_confirmation,
        domain: form.domain,
        hCaptchaResponse: form['h-captcha-response'],
        hasHCaptcha: !!form['h-captcha-response'],
        hCaptchaLength: form['h-captcha-response'] ? form['h-captcha-response'].length : 0
    });

    // Double check that h-captcha-response is set
    if (!form['h-captcha-response']) {
        console.error('h-captcha-response is empty before submission!');
        form.setError('h-captcha-response', 'Security verification is missing. Please verify again.');
        resetHcaptcha();
        return;
    }

    console.log('Submitting form with hCaptcha:', form['h-captcha-response'] ? 'Present' : 'Missing');

    // Start progress simulation
    simulateProgress();

    form.post(route('register'), {
        onFinish: () => {
            if (progressInterval.value) {
                clearInterval(progressInterval.value);
            }
            form.reset('password', 'password_confirmation');
            resetHcaptcha();
            showProgress.value = false;
            isProcessing.value = false;
        },
        onError: (errors) => {
            console.log('Registration errors:', errors);
            if (progressInterval.value) {
                clearInterval(progressInterval.value);
            }
            showProgress.value = false;
            isProcessing.value = false;
            
            if (errors['h-captcha-response']) {
                console.error('hCaptcha error from server:', errors['h-captcha-response']);
                resetHcaptcha();
            }
        },
        onSuccess: () => {
            console.log('Registration successful, completing progress...');
            completeProgress();
        }
    });
};

// Progress bar color based on completion
const progressColor = computed(() => {
    if (progressValue.value <= 30) return 'bg-red-500';
    if (progressValue.value <= 70) return 'bg-yellow-500';
    return 'bg-green-500';
});

// Progress message based on completion
const progressMessage = computed(() => {
    if (!showProgress.value) return 'Fill out all fields and complete security verification to register';
    
    if (progressValue.value < 30) return 'Starting registration process...';
    if (progressValue.value < 60) return 'Creating your account...';
    if (progressValue.value < 90) return 'Setting up your subscription...';
    if (progressValue.value < 100) return 'Finalizing registration...';
    return 'Registration complete! Redirecting to dashboard...';
});

// Check if form is ready for submission
const isFormReady = computed(() => {
    return form.name && 
           form.email && 
           form.password && 
           form.password_confirmation && 
           form.domain && 
           hcaptchaVerified.value;
});

// Clear errors when user starts typing
const clearFieldError = (field) => {
    if (form.errors[field]) {
        form.clearErrors(field);
    }
};
</script>

<template>
    <Head title="Register" />
    <GuestLayout>

        <div class="grid grid-cols-12 authentication mx-0">

            <div class="xxl:col-span-7 xl:col-span-7 lg:col-span-12 col-span-12">
                <div class="grid grid-cols-12 items-center h-full ">
                    <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-3 md:col-span-3 sm:col-span-2"></div>
                    <div class="xxl:col-span-6 xl:col-span-6 lg:col-span-6 md:col-span-6 sm:col-span-8 col-span-12">
                        <div class="">
                            <div class="mb-4">
                                <a aria-label="anchor" href="index.html">
                                </a>
                            </div>
                            <p class="h5 font-semibold mb-2">Create New Subscription</p>
                            <p class="mb-4 text-[#8c9097] dark:text-white/50 opacity-[0.7] font-normal mb-[3rem]">Welcome back </p>

                            <!-- Form Completion Hint - Only shown before submission -->
                            <div v-if="!showProgress" class="mb-6 p-4 bg-blue-50 dark:bg-blue-900/20 rounded-lg border border-blue-200 dark:border-blue-800">
                                <div class="flex items-start">
                                    <svg class="w-5 h-5 text-blue-600 dark:text-blue-400 mt-0.5 mr-2 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                                        <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd" />
                                    </svg>
                                    <div>
                                        <p class="text-sm font-medium text-blue-800 dark:text-blue-300 mb-1">
                                            Ready to Register?
                                        </p>
                                        <p class="text-xs text-blue-700 dark:text-blue-400">
                                            {{ progressMessage }}
                                        </p>
                                    </div>
                                </div>
                            </div>

                            <form @submit.prevent="submit">
                                <div class="mb-4">
                                    <div class="flex">
                                        <InputLabel for="name" value="Subscriber Name" /> 
                                        <span class="text-red-600 ml-1">*</span>
                                    </div>

                                    <TextInput 
                                        id="name" 
                                        type="text" 
                                        class="mt-1 block w-full dark:bg-gray-700 dark:text-white dark:placeholder-gray-400" 
                                        v-model="form.name"
                                        @input="clearFieldError('name')"
                                        required 
                                        autofocus 
                                        autocomplete="name"
                                        placeholder="Enter your full name"
                                        :disabled="isProcessing"
                                    />

                                    <InputError class="mt-2" :message="form.errors.name" />
                                </div>

                                <div class="mb-4">
                                    <div class="flex">
                                        <InputLabel for="email" value="Subscriber Email" /> 
                                        <span class="text-red-600 ml-1">*</span>
                                    </div>

                                    <TextInput 
                                        id="email" 
                                        type="email" 
                                        class="mt-1 block w-full dark:bg-gray-700 dark:text-white dark:placeholder-gray-400" 
                                        v-model="form.email"
                                        @input="clearFieldError('email')"
                                        required 
                                        autocomplete="username"
                                        placeholder="Enter your email address"
                                        :disabled="isProcessing"
                                    />

                                    <InputError class="mt-2" :message="form.errors.email" />
                                </div>

                                <div class="mb-4">
                                    <div class="flex">
                                        <InputLabel for="password" value="Subscriber Password" /> 
                                        <span class="text-red-600 ml-1">*</span>
                                    </div>

                                    <TextInput 
                                        id="password" 
                                        type="password" 
                                        class="mt-1 block w-full dark:bg-gray-700 dark:text-white dark:placeholder-gray-400"
                                        v-model="form.password" 
                                        @input="clearFieldError('password')"
                                        required 
                                        autocomplete="new-password"
                                        placeholder="Create a secure password"
                                        :disabled="isProcessing"
                                    />

                                    <InputError class="mt-2" :message="form.errors.password" />
                                </div>

                                <div class="mb-4">
                                    <div class="flex">
                                        <InputLabel for="password_confirmation" value="Confirm Password" /> 
                                        <span class="text-red-600 ml-1">*</span>
                                    </div>

                                    <TextInput 
                                        id="password_confirmation" 
                                        type="password" 
                                        class="mt-1 block w-full dark:bg-gray-700 dark:text-white dark:placeholder-gray-400"
                                        v-model="form.password_confirmation" 
                                        @input="clearFieldError('password_confirmation')"
                                        required 
                                        autocomplete="new-password"
                                        placeholder="Confirm your password"
                                        :disabled="isProcessing"
                                    />

                                    <InputError class="mt-2" :message="form.errors.password_confirmation" />
                                </div>

                                <div class="mb-4">
                                    <div class="flex mb-0 pb-0">
                                        <InputLabel for="domain" value="Subscriber Domain Name" />   
                                        <span class="text-red-600 ml-1">*</span>
                                    </div>

                                    <TextInput 
                                        id="domain" 
                                        type="text" 
                                        class="mt-1 block w-full dark:bg-gray-700 dark:text-white dark:placeholder-gray-400" 
                                        v-model="form.domain"
                                        @input="clearFieldError('domain')"
                                        required 
                                        autocomplete="off"
                                        placeholder="Enter your domain name"
                                        :disabled="isProcessing"
                                    />

                                    <InputError class="mt-2" :message="form.errors.domain" />
                                </div>

                                <!-- hCaptcha Section -->
                                <div class="mb-6 p-4 bg-gray-50 dark:bg-gray-800 rounded-lg border border-gray-200 dark:border-gray-700">
                                    <div class="flex items-center justify-between mb-3">
                                        <span class="text-sm font-medium text-gray-700 dark:text-gray-300">Security Verification</span>
                                        <div>
                                            <span v-if="hcaptchaVerified" class="text-xs text-green-600 dark:text-green-400 font-medium flex items-center gap-1">
                                                <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 20 20">
                                                    <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                                                </svg>
                                                Verified
                                            </span>
                                            <button v-else-if="hcaptchaLoaded && !isProcessing" type="button" @click="resetHcaptcha" 
                                                class="text-xs text-primary hover:text-primary-dark transition-colors duration-200">
                                                Reset
                                            </button>
                                            <span v-else class="text-xs text-gray-500 dark:text-gray-400">
                                                {{ isProcessing ? 'Processing...' : 'Loading...' }}
                                            </span>
                                        </div>
                                    </div>
                                    
                                    <!-- hCaptcha Container -->
                                    <div class="flex flex-col items-center space-y-4">
                                        <div ref="hcaptchaContainer" class="flex justify-center py-2 min-h-[78px] w-full">
                                            <div v-if="!hcaptchaLoaded && !hcaptchaError" class="flex items-center justify-center text-gray-500 dark:text-gray-400 py-4">
                                                <svg class="animate-spin h-5 w-5 mr-2" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                                                    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                                                    <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                                                </svg>
                                                Loading security verification...
                                            </div>
                                        </div>

                                        <!-- Error State -->
                                        <div v-if="hcaptchaError" class="text-center text-red-500 dark:text-red-400 text-sm p-2 bg-red-50 dark:bg-red-900/20 rounded">
                                            {{ hcaptchaError }}
                                            <button v-if="!isProcessing" type="button" @click="loadHcaptcha" 
                                                class="ml-2 text-primary hover:text-primary-dark hover:underline font-medium">
                                                Retry
                                            </button>
                                        </div>

                                        <!-- Alternative CAPTCHA Options -->
                                        <div v-if="hcaptchaLoaded && !isProcessing && !hcaptchaVerified" class="flex flex-col gap-2 w-full max-w-sm">
                                            <button type="button" @click="useMathCaptcha"
                                                class="w-full py-2 px-4 bg-yellow-500 hover:bg-yellow-600 text-white text-sm font-medium rounded transition-colors duration-200 flex items-center justify-center gap-2">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                                                </svg>
                                                Use Math CAPTCHA (Fallback)
                                            </button>
                                        </div>
                                    </div>

                                    <InputError class="mt-2 dark:text-red-400 text-center" :message="form.errors['h-captcha-response']" />
                                    
                                    <p class="text-xs text-gray-500 dark:text-gray-400 mt-3 text-center">
                                        Protected by hCaptcha - 
                                        <a href="https://www.hcaptcha.com/privacy" target="_blank" class="text-primary hover:text-primary-dark hover:underline">Privacy</a> & 
                                        <a href="https://www.hcaptcha.com/terms" target="_blank" class="text-primary hover:text-primary-dark hover:underline">Terms</a>
                                    </p>
                                </div>

                                <!-- Progress Bar Section - MOVED RIGHT ABOVE THE REGISTRATION BUTTON -->
                                <div v-if="showProgress" class="mb-4 p-4 bg-white dark:bg-gray-800 rounded-lg border border-gray-200 dark:border-gray-700 shadow-sm">
                                    <div class="flex justify-between items-center mb-2">
                                        <span class="text-sm font-medium text-gray-700 dark:text-gray-300">Registration Progress</span>
                                        <span class="text-sm font-semibold text-gray-900 dark:text-white">{{ Math.round(progressValue) }}%</span>
                                    </div>
                                    <div class="w-full bg-gray-200 rounded-full h-3 dark:bg-gray-700 mb-2">
                                        <div 
                                            class="h-3 rounded-full transition-all duration-500 ease-out" 
                                            :class="progressColor"
                                            :style="{ width: progressValue + '%' }"
                                        ></div>
                                    </div>
                                    <p class="text-xs text-gray-600 dark:text-gray-400 mt-1 italic">
                                        {{ progressMessage }}
                                    </p>
                                </div>

                                <PrimaryButton
                                    class="w-full ti-btn mt-4 ti-btn-lg bg-primary text-white !font-medium dark:border-defaultborder/10 hover:bg-primary-dark focus:ring-2 focus:ring-primary focus:ring-opacity-50 transition-all duration-200"
                                    :class="{ 
                                        'opacity-25 cursor-not-allowed': form.processing || !hcaptchaVerified || isProcessing,
                                        'hover:shadow-lg': isFormReady && !isProcessing,
                                        'bg-gray-400 hover:bg-gray-400': isProcessing
                                    }" 
                                    :disabled="form.processing || !hcaptchaVerified || isProcessing">
                                    <span v-if="isProcessing">
                                        <svg class="animate-spin -ml-1 mr-2 h-4 w-4 text-white inline" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                                            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                                            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                                        </svg>
                                        Processing Registration...
                                    </span>
                                    <span v-else>{{ hcaptchaVerified ? 'Complete Registration' : 'Complete Security Verification' }}</span>
                                </PrimaryButton>

                                <div class="text-center mt-6">
                                    <p class="text-[0.75rem] text-[#8c9097] dark:text-white/50">
                                        Already subscribed?
                                        <Link href="/login" class="text-primary hover:text-primary-dark font-medium underline transition-colors duration-200">
                                            Sign In
                                        </Link>
                                    </p>
                                </div>
                            </form>
                        </div>
                    </div>
                    <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-3 md:col-span-3 sm:col-span-2"></div>
                </div>
            </div>

            <div class="xxl:col-span-5 xl:col-span-5 lg:col-span-5 col-span-12 xl:block hidden px-0">
                <div class="authentication-cover reg-cover">
                    <div class="aunthentication-cover-content rounded">
                        <div class="swiper keyboard-control">
                            <div class="swiper-wrapper">
                                <div class="swiper-slide">
                                    <div class="text-white text-center p-[3rem] flex items-center justify-center">
                                        <div>
                                            <div class="mb-[3rem]">
                                                <!-- You can add an image here if needed -->
                                            </div>
                                            <h6 class="font-semibold text-[1.5rem] mb-4">Create Your Account</h6>
                                            <p class="font-normal text-[1rem] opacity-[0.9]">
                                                Join our platform and unlock all features tailored for your business needs.
                                            </p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </GuestLayout>
</template>

<style scoped>
/* Your existing styles remain the same */
.reg-cover {
    background-image: url('../../../../public/assets/css/auth_imgs.png');
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
}

.reg-cover::before {
    content: "";
    position: absolute;
    width: 100%;
    height: 100%;
    top: 0;
    left: 0;
    background-color: rgba(var(--warning), 0.1);
}

/* Smooth transitions */
.transition-all {
    transition-property: all;
    transition-timing-function: cubic-bezier(0.4, 0, 0.2, 1);
}

/* Progress bar animation */
.duration-500 {
    transition-duration: 500ms;
}

.ease-out {
    transition-timing-function: cubic-bezier(0, 0, 0.2, 1);
}

/* Hover effects */
.hover\:bg-primary-dark:hover {
    background-color: #1e40af;
}

.hover\:shadow-lg:hover {
    box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
}

/* Focus styles */
.focus\:ring-2:focus {
    box-shadow: 0 0 0 2px rgba(59, 130, 246, 0.5);
}

.focus\:ring-primary:focus {
    --tw-ring-color: rgba(59, 130, 246, 1);
}

.focus\:ring-opacity-50:focus {
    --tw-ring-opacity: 0.5;
}

/* Progress bar colors */
.bg-red-500 {
    background-color: #ef4444;
}

.bg-yellow-500 {
    background-color: #eab308;
}

.bg-green-500 {
    background-color: #22c55e;
}

/* Loading animation */
@keyframes spin {
    from {
        transform: rotate(0deg);
    }
    to {
        transform: rotate(360deg);
    }
}

.animate-spin {
    animation: spin 1s linear infinite;
}

/* Dark mode support */
@media (prefers-color-scheme: dark) {
    .dark\:bg-gray-800 {
        background-color: #1f2937;
    }
    
    .dark\:border-gray-700 {
        border-color: #374151;
    }
    
    .dark\:text-white {
        color: #ffffff;
    }
    
    .dark\:text-gray-300 {
        color: #d1d5db;
    }
    
    .dark\:text-gray-400 {
        color: #9ca3af;
    }
    
    .dark\:bg-gray-700 {
        background-color: #374151;
    }
    
    .dark\:placeholder-gray-400::placeholder {
        color: #9ca3af;
    }
    
    .dark\:bg-red-900\/20 {
        background-color: rgba(127, 29, 29, 0.2);
    }
    
    .dark\:bg-blue-900\/20 {
        background-color: rgba(30, 58, 138, 0.2);
    }
    
    .dark\:border-blue-800 {
        border-color: #1e40af;
    }
}
</style>