<script setup>
import Checkbox from '@/Components/Checkbox.vue';
import GuestLayoutLogin from '@/Layouts/GuestLayoutLogin.vue';
import InputError from '@/Components/InputError.vue';
import InputLabel from '@/Components/InputLabel.vue';
import PrimaryButton from '@/Components/PrimaryButton.vue';
import TextInput from '@/Components/TextInput.vue';
import { Head, Link, useForm } from '@inertiajs/vue3';
import { ref, onMounted, onUnmounted, nextTick } from 'vue';

const props = defineProps({
    canResetPassword: {
        type: Boolean,
    },
    status: {
        type: String,
    },
    hcaptchaSiteKey: {
        type: String,
        default: '852e53ca-79cc-4a68-bafc-4c4a62e4f57c'
    },
});

const form = useForm({
    email: '',
    password: '',
    remember: false,
    'h-captcha-response': '',
});

const hcaptchaVerified = ref(false);
const hcaptchaLoaded = ref(false);
const hcaptchaError = ref('');
const hcaptchaWidgetId = ref(null);
const hcaptchaContainer = ref(null);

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
                    console.log('hCaptcha verified successfully');
                    // IMPORTANT: Update the form data correctly
                    form['h-captcha-response'] = response;
                    hcaptchaVerified.value = true;
                    hcaptchaError.value = '';
                    form.clearErrors('h-captcha-response');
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
        alert('✓ Verification successful! You can now sign in.');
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
});

const submit = () => {
    if (!hcaptchaVerified.value) {
        form.setError('h-captcha-response', 'Please complete the security verification.');
        return;
    }
    
    // Ensure the h-captcha-response is properly set
    if (!form['h-captcha-response']) {
        form.setError('h-captcha-response', 'Security verification is required.');
        return;
    }
    
    form.post(route('login'), {
        onFinish: () => {
            form.reset('password');
            resetHcaptcha();
        },
        onError: (errors) => {
            console.log('Login errors:', errors);
            if (errors['h-captcha-response']) {
                resetHcaptcha();
            }
        }
    });
};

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
</script>

<template>
    <Head title="Login" />
    <GuestLayoutLogin>
        <div class="min-h-screen w-full bg-white dark:bg-gray-900 transition-all duration-300">
            <div class="grid grid-cols-12 authentication mx-0 h-screen">
                <!-- Left Side - Login Form -->
                <div class="xxl:col-span-7 xl:col-span-7 lg:col-span-12 col-span-12 bg-white dark:bg-gray-900">
                    <div class="grid grid-cols-12 items-center h-full">
                        <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-3 md:col-span-3 sm:col-span-2"></div>
                        <div class="xxl:col-span-6 xl:col-span-6 lg:col-span-6 md:col-span-6 sm:col-span-8 col-span-12">
                            <div class="p-[3rem] bg-white dark:bg-gray-900 rounded-xl shadow-sm dark:shadow-gray-800/50">
                                <div class="mb-4">
                                    <a aria-label="anchor" href="index.html">
                                    </a>
                                </div>
                                <p class="h5 font-semibold mb-2 text-gray-900 dark:text-white">Sign In</p>
                                <p class="mb-4 text-[#8c9097] dark:text-gray-300 opacity-[0.7] font-normal">Welcome back</p>
                                
                                <!-- Social Login Buttons -->
                                <div class="btn-list flex justify-between mb-6">
                                    <button type="button"
                                        class="ti-btn ti-btn-lg ti-btn-light !font-medium me-[0.365rem] border border-gray-300 dark:border-gray-600 text-gray-700 dark:text-gray-300 bg-white dark:bg-gray-800 hover:bg-gray-50 dark:hover:bg-gray-750 flex-1 transition-all duration-200 hover:shadow-md dark:hover:shadow-gray-900 flex items-center justify-center gap-3 py-3">
                                        <svg
                                            class="google-svg w-5 h-5" xmlns="http://www.w3.org/2000/svg" width="2443" height="2500"
                                            preserveAspectRatio="xMidYMid" viewBox="0 0 256 262">
                                            <path fill="#4285F4"
                                                d="M255.878 133.451c0-10.734-.871-18.567-2.756-26.69H130.55v48.448h71.947c-1.45 12.04-9.283 30.172-26.69 42.356l-.244 1.622 38.755 30.023 2.685.268c24.659-22.774 38.875-56.282 38.875-96.027" />
                                            <path fill="#34A853"
                                                d="M130.55 261.1c35.248 0 64.839-11.605 86.453-31.622l-41.196-31.913c-11.024 7.688-25.82 13.055-45.257 13.055-34.523 0-63.824-22.773-74.269-54.25l-1.531.13-40.298 31.187-.527 1.465C35.393 231.798 79.49 261.1 130.55 261.1" />
                                            <path fill="#FBBC05"
                                                d="M56.281 156.37c-2.756-8.123-4.351-16.827-4.351-25.82 0-8.994 1.595-17.697 4.206-25.82l-.073-1.73L15.26 71.312l-1.335.635C5.077 89.644 0 109.517 0 130.55s5.077 40.905 13.925 58.602l42.356-32.782" />
                                            <path fill="#EB4335"
                                                d="M130.55 50.479c24.514 0 41.05 10.589 50.479 19.438l36.844-35.974C195.245 12.91 165.798 0 130.55 0 79.49 0 35.393 29.301 13.925 71.947l42.211 32.783c10.59-31.477 39.891-54.251 74.414-54.251" />
                                        </svg>
                                        Sign In with Google
                                    </button>
                                    <span class="flex gap-2 ml-3">
                                        <button aria-label="button" type="button"
                                            class="ti-btn ti-btn-icon ti-btn-primary bg-blue-600 hover:bg-blue-700 border-blue-600 text-white transition-all duration-200 hover:shadow-md flex items-center justify-center w-12 h-12"
                                            style="padding: 0;">
                                            <i class="ri-facebook-fill text-white text-lg"></i>
                                        </button>
                                        <button aria-label="button" type="button" 
                                            class="ti-btn ti-btn-icon ti-btn-info bg-cyan-500 hover:bg-cyan-600 border-cyan-500 text-white transition-all duration-200 hover:shadow-md flex items-center justify-center w-12 h-12"
                                            style="padding: 0;">
                                            <i class="ri-twitter-fill text-white text-lg"></i>
                                        </button>
                                    </span>
                                </div>

                                <!-- Divider -->
                                <div class="text-center my-6">
                                    <div class="relative">
                                        <div class="absolute inset-0 flex items-center">
                                            <div class="w-full border-t border-gray-300 dark:border-gray-600"></div>
                                        </div>
                                        <div class="relative flex justify-center text-sm">
                                            <span class="px-3 bg-white dark:bg-gray-900 text-gray-500 dark:text-gray-400 font-medium">OR</span>
                                        </div>
                                    </div>
                                </div>

                                <!-- Login Form -->
                                <form @submit.prevent="submit">
                                    <div class="mb-4">
                                        <InputLabel for="email" value="Email" class="dark:text-gray-300 font-medium" />

                                        <TextInput 
                                            id="email" 
                                            type="email" 
                                            class="mt-2 block w-full dark:bg-gray-800 dark:text-white dark:border-gray-600 dark:placeholder-gray-400 focus:ring-2 focus:ring-purple-500 focus:border-transparent transition-all duration-200" 
                                            v-model="form.email"
                                            required 
                                            autofocus 
                                            autocomplete="username"
                                            placeholder="Enter your email"
                                        />

                                        <InputError class="mt-2 dark:text-red-400" :message="form.errors.email" />
                                    </div>

                                    <div class="mt-6">
                                        <div class="flex justify-between items-center">
                                            <InputLabel for="password" class="form-label text-default block dark:text-gray-300 font-medium" value="Password" />
                                            <Link v-if="canResetPassword" :href="route('password.request')"
                                                class="text-sm text-purple-600 dark:text-purple-400 hover:text-purple-800 dark:hover:text-purple-300 transition-colors duration-200 font-medium">
                                                Forgot password?
                                            </Link>
                                        </div>

                                        <TextInput 
                                            id="password" 
                                            type="password" 
                                            class="mt-2 block w-full dark:bg-gray-800 dark:text-white dark:border-gray-600 dark:placeholder-gray-400 focus:ring-2 focus:ring-purple-500 focus:border-transparent transition-all duration-200"
                                            v-model="form.password" 
                                            required 
                                            autocomplete="current-password"
                                            placeholder="Enter your password"
                                        />
                                        <InputError class="mt-2 dark:text-red-400" :message="form.errors.password" />
                                    </div>

                                    <div class="mt-6 flex items-center justify-between">
                                        <label class="flex items-center">
                                            <Checkbox name="remember" v-model:checked="form.remember" 
                                                class="dark:bg-gray-800 dark:border-gray-600 dark:checked:bg-purple-600" />
                                            <span class="ms-2 text-sm text-gray-600 dark:text-gray-400 font-medium">
                                                Remember me
                                            </span>
                                        </label>
                                    </div>

                                    <!-- hCaptcha Section -->
                                    <div class="mt-6 p-4 bg-gray-50 dark:bg-gray-800 rounded-lg border border-gray-200 dark:border-gray-700">
                                        <div class="flex items-center justify-between mb-3">
                                            <span class="text-sm font-medium text-gray-700 dark:text-gray-300">Security Verification</span>
                                            <div>
                                                <span v-if="hcaptchaVerified" class="text-xs text-green-600 dark:text-green-400 font-medium flex items-center gap-1">
                                                    <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 20 20">
                                                        <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                                                    </svg>
                                                    Verified
                                                </span>
                                                <button v-else-if="hcaptchaLoaded" type="button" @click="resetHcaptcha" 
                                                    class="text-xs text-purple-600 dark:text-purple-400 hover:text-purple-800 dark:hover:text-purple-300 transition-colors duration-200">
                                                    Reset
                                                </button>
                                                <span v-else class="text-xs text-gray-500 dark:text-gray-400">
                                                    Loading...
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
                                                <button type="button" @click="loadHcaptcha" 
                                                    class="ml-2 text-purple-600 dark:text-purple-400 hover:underline font-medium">
                                                    Retry
                                                </button>
                                            </div>

                                            <!-- Alternative CAPTCHA Options -->
                                            <div v-if="hcaptchaLoaded" class="flex flex-col gap-2 w-full max-w-sm">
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
                                            <a href="https://www.hcaptcha.com/privacy" target="_blank" class="text-purple-600 dark:text-purple-400 hover:underline">Privacy</a> & 
                                            <a href="https://www.hcaptcha.com/terms" target="_blank" class="text-purple-600 dark:text-purple-400 hover:underline">Terms</a>
                                        </p>
                                    </div>

                                    <!-- Sign In Button -->
                                    <button
                                        type="submit"
                                        class="w-full ti-btn ti-btn-lg bg-purple-600 hover:bg-purple-700 text-white dark:text-black !font-medium dark:bg-purple-400 dark:hover:bg-purple-300 border-purple-600 dark:border-purple-400 hover:shadow-lg transition-all duration-300 mt-6 py-3 font-semibold"
                                        :class="{ 
                                            'opacity-50 cursor-not-allowed': form.processing || !hcaptchaVerified,
                                            'hover:shadow-xl transform hover:scale-105': hcaptchaVerified && !form.processing
                                        }" 
                                        :disabled="form.processing || !hcaptchaVerified">
                                        <span v-if="form.processing" class="flex items-center justify-center">
                                            <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white dark:text-black" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                                                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                                                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                                            </svg>
                                            Signing In...
                                        </span>
                                        <span v-else class="font-semibold">
                                            {{ hcaptchaVerified ? 'Sign In' : 'Complete Security Verification' }}
                                        </span>
                                    </button>

                                    <div class="text-center mt-6">
                                        <p class="text-[0.875rem] text-[#8c9097] dark:text-gray-400">
                                            Don't have a subscription?
                                            <Link href="/register" class="text-purple-600 dark:text-purple-400 hover:text-purple-800 dark:hover:text-purple-300 font-semibold transition-colors duration-200 ml-1">
                                                Subscribe now
                                            </Link>
                                        </p>
                                    </div>
                                </form>
                            </div>
                        </div>
                        <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-3 md:col-span-3 sm:col-span-2"></div>
                    </div>
                </div>

                <!-- Right Side - Banner -->
                <div class="xxl:col-span-5 xl:col-span-5 lg:col-span-12 col-span-12 xl:block hidden px-0 bg-gradient-to-br from-blue-50 to-indigo-100 dark:from-gray-800 dark:to-gray-900">
                    <div class="authentication-cover reg-cover h-full">
                        <div class="aunthentication-cover-content rounded h-full flex items-center justify-center">
                            <div class="text-center p-[3rem]">
                                <div class="mb-[3rem]">
                                    <div class="w-32 h-32 mx-auto bg-purple-100 dark:bg-purple-900 rounded-full flex items-center justify-center">
                                        <svg class="w-16 h-16 text-purple-600 dark:text-purple-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"/>
                                        </svg>
                                    </div>
                                </div>
                                <h6 class="font-semibold text-[1.5rem] text-gray-800 dark:text-white mb-4">Welcome Back!</h6>
                                <p class="font-normal text-[1rem] text-gray-600 dark:text-gray-300 opacity-[0.8] max-w-md mx-auto">
                                    Sign in to access your account and continue managing your subscription with ease and security.
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </GuestLayoutLogin>
</template>

<style scoped>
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
    background: linear-gradient(135deg, rgba(147, 51, 234, 0.1) 0%, rgba(168, 85, 247, 0.1) 100%);
}

/* Dark mode overlay */
.dark .reg-cover::before {
    background: linear-gradient(135deg, rgba(30, 41, 59, 0.4) 0%, rgba(15, 23, 42, 0.6) 100%);
}

/* Smooth transitions */
.transition-all {
    transition-property: all;
    transition-timing-function: cubic-bezier(0.4, 0, 0.2, 1);
}

.duration-300 {
    transition-duration: 300ms;
}

.duration-200 {
    transition-duration: 200ms;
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

/* Shadow utilities */
.hover\:shadow-md:hover {
    box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
}

.hover\:shadow-lg:hover {
    box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
}

.hover\:shadow-xl:hover {
    box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
}

.dark .hover\:shadow-md:hover {
    box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.3), 0 2px 4px -1px rgba(0, 0, 0, 0.2);
}

/* Focus rings */
.focus\:ring-2:focus {
    box-shadow: 0 0 0 2px rgba(147, 51, 234, 0.5);
}

.focus\:ring-purple-500:focus {
    --tw-ring-color: rgba(147, 51, 234, 0.5);
}

.focus\:border-transparent:focus {
    border-color: transparent;
}

/* Custom gray shades for dark mode */
.dark .dark\:bg-gray-750 {
    background-color: #374151;
}

/* hCaptcha container styling */
.hcaptcha-container {
    display: flex;
    align-items: center;
    justify-content: center;
    min-width: 304px;
    min-height: 78px;
}

/* Ensure hCaptcha iframe is visible */
div[data-hcaptcha-widget] {
    transform: scale(0.9);
    transform-origin: 0 0;
}

/* Button visibility fixes */
.ti-btn-light {
    background-color: white;
    color: #374151;
    border: 1px solid #d1d5db;
}

.ti-btn-light:hover {
    background-color: #f9fafb;
    border-color: #9ca3af;
}

.ti-btn-primary {
    background-color: #2563eb;
    border-color: #2563eb;
}

.ti-btn-info {
    background-color: #06b6d4;
    border-color: #06b6d4;
}

/* Purple button styles */
.bg-purple-600 {
    background-color: #7c3aed;
}

.hover\:bg-purple-700:hover {
    background-color: #6d28d9;
}

.dark .dark\:bg-purple-400 {
    background-color: #a78bfa;
}

.dark .dark\:hover\:bg-purple-300:hover {
    background-color: #c4b5fd;
}

/* Transform effects */
.transform {
    transform: translate(var(--tw-translate-x), var(--tw-translate-y)) rotate(var(--tw-rotate)) skewX(var(--tw-skew-x)) skewY(var(--tw-skew-y)) scaleX(var(--tw-scale-x)) scaleY(var(--tw-scale-y));
}

.hover\:scale-105:hover {
    --tw-scale-x: 1.05;
    --tw-scale-y: 1.05;
}

/* Responsive design */
@media (max-width: 1024px) {
    .reg-cover {
        min-height: 300px;
    }
    
    .btn-list {
        flex-direction: column;
        gap: 1rem;
    }
    
    .btn-list span {
        justify-content: center;
        width: 100%;
    }
    
    .hcaptcha-container {
        transform: scale(0.8);
    }
}

/* Print styles */
@media print {
    .reg-cover {
        display: none;
    }
    
    .hcaptcha-container {
        display: none;
    }
}

/* Ensure hCaptcha displays properly */
.hcaptcha-wrapper {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 78px;
}

/* Responsive adjustments for hCaptcha */
@media (max-width: 640px) {
    .hcaptcha-wrapper {
        transform: scale(0.85);
        transform-origin: 0 0;
    }
}
</style>