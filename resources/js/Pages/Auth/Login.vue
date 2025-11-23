<script setup>
import Checkbox from '@/Components/Checkbox.vue';
import GuestLayoutLogin from '@/Layouts/GuestLayoutLogin.vue';
import InputError from '@/Components/InputError.vue';
import InputLabel from '@/Components/InputLabel.vue';
import PrimaryButton from '@/Components/PrimaryButton.vue';
import TextInput from '@/Components/TextInput.vue';
import { Head, Link, useForm } from '@inertiajs/vue3';

defineProps({
    canResetPassword: {
        type: Boolean,
    },
    status: {
        type: String,
    },
});

const form = useForm({
    email: '',
    password: '',
    remember: false,
});

const submit = () => {
    form.post(route('login'), {
        onFinish: () => form.reset('password'),
    });
};
</script>

<template>
    <Head title="Login" />
    <GuestLayoutLogin>
        <div class="grid grid-cols-12 authentication mx-0" style="background: white;">
            <div class="xxl:col-span-7 xl:col-span-7 lg:col-span-12 col-span-12">
                <div class="grid grid-cols-12 items-center h-full ">
                    <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-3 md:col-span-3 sm:col-span-2"></div>
                    <div class="xxl:col-span-6 xl:col-span-6 lg:col-span-6 md:col-span-6 sm:col-span-8 col-span-12">
                        <div class="p-[3rem]">
                            <div class="mb-4">
                                <a aria-label="anchor" href="index.html">
                                </a>
                            </div>
                            <p class="h5 font-semibold mb-2">Sign In</p>
                            <p class="mb-4 text-[#8c9097] dark:text-white/50 opacity-[0.7] font-normal">Welcome back</p>
                            <div class="btn-list flex justify-between">
                                <button type="button "
                                    class="ti-btn ti-btn-lg ti-btn-light !font-medium me-[0.365rem] dark:border-defaultborder/10 flex-1"><svg
                                        class="google-svg" xmlns="http://www.w3.org/2000/svg" width="2443" height="2500"
                                        preserveAspectRatio="xMidYMid" viewBox="0 0 256 262">
                                        <path fill="#4285F4"
                                            d="M255.878 133.451c0-10.734-.871-18.567-2.756-26.69H130.55v48.448h71.947c-1.45 12.04-9.283 30.172-26.69 42.356l-.244 1.622 38.755 30.023 2.685.268c24.659-22.774 38.875-56.282 38.875-96.027" />
                                        <path fill="#34A853"
                                            d="M130.55 261.1c35.248 0 64.839-11.605 86.453-31.622l-41.196-31.913c-11.024 7.688-25.82 13.055-45.257 13.055-34.523 0-63.824-22.773-74.269-54.25l-1.531.13-40.298 31.187-.527 1.465C35.393 231.798 79.49 261.1 130.55 261.1" />
                                        <path fill="#FBBC05"
                                            d="M56.281 156.37c-2.756-8.123-4.351-16.827-4.351-25.82 0-8.994 1.595-17.697 4.206-25.82l-.073-1.73L15.26 71.312l-1.335.635C5.077 89.644 0 109.517 0 130.55s5.077 40.905 13.925 58.602l42.356-32.782" />
                                        <path fill="#EB4335"
                                            d="M130.55 50.479c24.514 0 41.05 10.589 50.479 19.438l36.844-35.974C195.245 12.91 165.798 0 130.55 0 79.49 0 35.393 29.301 13.925 71.947l42.211 32.783c10.59-31.477 39.891-54.251 74.414-54.251" />
                                    </svg>Sign In with google</button>
                                    <span>
                                        <button aria-label="button" type="button"
                                            class="ti-btn ti-btn-icon ti-btn-primary me-[0.365rem]" style="margin: 0 1rem 0 1rem !important; padding:1.25rem;"><i
                                                class="ri-facebook-fill"></i></button>
                                        <button aria-label="button" type="button" class="ti-btn ti-btn-icon ti-btn-info" style=" padding:1.25rem;"><i
                                                class="ri-twitter-fill"></i></button>
                                    </span>
                            </div>
                            <div class="text-center my-[3rem] authentication-barrier">
                                <span>OR</span>
                            </div>
                            <form @submit.prevent="submit">
                                <div>
                                    <InputLabel for="email" value="Email" />

                                    <TextInput id="email" type="email" class="mt-1 block w-full" v-model="form.email"
                                        required autofocus autocomplete="username" />

                                    <InputError class="mt-2" :message="form.errors.email" />
                                </div>

                                <div class="mt-4">
                                    <div class="flex justify-between">
                                        <InputLabel for="password" class="form-label text-default block"
                                            value="Password" />
                                        <Link v-if="canResetPassword" :href="route('password.request')"
                                            class="ltr:float-right rtl:float-left text-danger">
                                        Forgot password
                                        </Link>
                                    </div>


                                    <TextInput id="password" type="password" class="mt-1 block w-full"
                                        v-model="form.password" required autocomplete="current-password" />
                                    <InputError class="mt-2" :message="form.errors.password" />
                                </div>

                                <div class="mt-4 block">
                                    <label class="flex items-center">
                                        <!--<Checkbox name="remember" v-model:checked="form.remember" />-->
                                        <span class="ms-2 text-sm text-gray-600">
                                            <!--Remember me-->
                                        </span>
                                    </label>
                                </div>


                                <PrimaryButton
                                    class="w-full ti-btn ti-btn-lg bg-primary text-white !font-medium dark:border-defaultborder/10"
                                    :class="{ 'opacity-25': form.processing }" :disabled="form.processing">
                                    Sign In
                                </PrimaryButton>
                                <div class="text-center">
                                    <p class="text-[0.75rem] text-[#8c9097] dark:text-white/50 mt-4">Dont have an
                                        subscription?
                                        <Link href="/register" class="text-primary">Subscribe now</Link>
                                    </p>
                                </div>

                            </form>
                        </div>
                    </div>
                    <div class="xxl:col-span-3 xl:col-span-3 lg:col-span-3 md:col-span-3 sm:col-span-2"></div>
                </div>
            </div>
            <div class="xxl:col-span-5 xl:col-span-5 lg:col-span-12 col-span-12 xl:block hidden px-0" style="background: #0000ff05;">
                <div class="authentication-cover reg-cover">
                    <!-- <div class="aunthentication-cover-content rounded">
                        <div class="swiper keyboard-control">
                            <div class="swiper-wrapper">
                                <div class="swiper-slide">
                                    <div class="text-white text-center p-[3rem] flex items-center justify-center">
                                        <div>
                                            <div class="mb-[3rem]">
                                                <img src="../../../../public/assets/css/signInAvt.png"
                                                    class="authentication-image" alt="">
                                            </div>
                                            <h6 class="font-semibold text-[1rem]">Sign In</h6>
                                            <p class="font-normal text-[.875rem] opacity-[0.7]"> Welcome back!
                                                Please sign in to access your account and manage your data securely</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div> -->
                </div>
            </div>
        </div>
    </GuestLayoutLogin>
</template>




<style scoped>
.reg-cover {
    /* background-image: url('../images/authentication/1.jpg'); */
    background-image: url('../../../../public/assets/css/auth_imgs.png');
    /* background-image: url('../../../../public/assets/css/custom/login_cover.png'); */
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    opacity: .2;
}

.reg-cover::before {
    content: "";
    position: absolute;
    width: 100%;
    height: 100%;
    top: 0;
    left: 0;
    /* background-color: rgba(var(--primary), 0.1); */
    background-color: rgba(242, 239, 248, 0.1);
}
</style>
