<script setup>
import { ref, onMounted } from 'vue'
import ApplicationLogo from '@/Components/ApplicationLogo.vue';
import { Link, usePage } from '@inertiajs/vue3';

const page = usePage()
const currentUrl = page.url

const isDark = ref(localStorage.getItem('layout-theme') === 'dark');

function toggleDarkMode() {
    isDark.value = !isDark.value;
    const html = document.documentElement;

    if (isDark.value) {
        html.classList.add('dark');
        html.setAttribute('data-menu-styles', 'dark');

        // Save dark mode settings
        localStorage.setItem('layout-theme', 'dark');
        localStorage.setItem('ynexdarktheme', 'true');
        localStorage.setItem('ynexMenu', 'dark');
        localStorage.setItem('ynexHeader', 'dark');
        localStorage.setItem('hs_theme', 'dark');
    } else {
        html.classList.remove('dark');
        html.setAttribute('data-menu-styles', 'light');

        // Remove or reset light mode settings
        localStorage.removeItem('layout-theme');
        localStorage.removeItem('ynexdarktheme');
        localStorage.setItem('ynexMenu', 'light');
        localStorage.setItem('ynexHeader', 'light');
        localStorage.setItem('hs_theme', 'light');
    }
}

function toggleFullscreen() {
    if (!document.fullscreenElement) {
        document.documentElement.requestFullscreen()
    } else {
        document.exitFullscreen()
    }
}


</script>

<template>
    <div class="">
        
        <div class="">
            <slot />
        </div>
    </div>
</template>
