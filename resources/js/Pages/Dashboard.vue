<script setup>
import { Head } from '@inertiajs/vue3';
import AuthenticatedLayout from '@/Layouts/AuthenticatedLayout.vue';
import { Link } from '@inertiajs/vue3'
import CustomLayout from '@/Layouts/CustomLayout.vue';

</script>

<template>
    <Head title="Dashboard" />

    <AuthenticatedLayout>
        <template #header>
            <div class="flex items-center justify-between space-x-4">
                <h2 class="text-xl font-semibold leading-tight text-gray-800">
                    Dashboard
                </h2>
                <div class="flex space-x-2">
                    <Link href="/roles" class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">
                    Manage Roles
                    </Link>
                    <Link href="/role-permissions"
                        class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">
                    Assign Permissions
                    </Link>
                    <Link href="/modules" class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">
                    Module Setup
                    </Link>
                    <Link href="/currency"
                        class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">
                    currency Setup
                    </Link>
                    <Link href="/languages"
                        class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">
                    language Setup
                    </Link>
                </div>
            </div>

        </template>

        <div class="py-12">
            <div class="mx-auto max-w-7xl sm:px-6 lg:px-8">
                <div class="overflow-hidden bg-white shadow-sm sm:rounded-lg">
                    <div class="p-6 text-gray-900">
                        You're logged in!
                    </div>
                </div>
            </div>
        </div>
    </AuthenticatedLayout>

</template>
