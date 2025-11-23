import '../css/app.css';
import './bootstrap';
import '../css/style.css';
import '../css/custom.css';
import '../../node_modules/preline/preline.js';

import { router } from '@inertiajs/vue3';
import { createInertiaApp } from '@inertiajs/vue3';
import { resolvePageComponent } from 'laravel-vite-plugin/inertia-helpers';
import { createApp, h } from 'vue';
import { ZiggyVue } from '../../vendor/tightenco/ziggy';
import $ from 'jquery';

// ✅ Import vue-i18n
import { createI18n } from 'vue-i18n'
import en from './lang/en.json'
import bn from './lang/bn.json'
import VueApexCharts from 'vue3-apexcharts';
//import 'preline'
import Echo from 'laravel-echo'
import Pusher from 'pusher-js'

window.Pusher = Pusher
window.Echo = new Echo({
    broadcaster: 'pusher',
    key: '21dbf382a18cd31660eb',
    cluster: 'mt1',
    forceTLS: true,
})

const appName =
    import.meta.env.VITE_APP_NAME || 'Laravel';

/**
 * ✅ Apply dark mode BEFORE mounting app
 */
const html = document.documentElement;
const savedTheme = localStorage.getItem('layout-theme');
if (savedTheme === 'dark') {
    html.classList.add('dark');
    html.setAttribute('data-menu-styles', 'dark');
} else {
    html.classList.remove('dark');
    html.setAttribute('data-menu-styles', 'light');
}

// ✅ Setup i18n instance
const savedLocale = localStorage.getItem('locale') || 'en'
const i18n = createI18n({
    legacy: false,
    locale: savedLocale,
    fallbackLocale: 'en',
    messages: {
        en,
        bn
    }
})

createInertiaApp({
    title: (title) => `${appName} | ${title} `,
    resolve: (name) =>
        resolvePageComponent(`./Pages/${name}.vue`,
            import.meta.glob('./Pages/**/*.vue')),
    setup({ el, App, props, plugin }) {
        return createApp({ render: () => h(App, props) })
            .use(plugin)
            .use(ZiggyVue)
            .use(i18n) // ✅ use i18n
            .use(VueApexCharts)
            .mount(el)
    },
    progress: {
        color: '#4B5563',
    },
});