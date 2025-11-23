<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <title inertia>{{ config('app.name', 'Laravel') }}</title>
        <link rel="icon" type="image/svg+xml" href="{{ asset('vite2.svg') }}">

        <!-- Fonts -->
        <link rel="preconnect" href="https://fonts.bunny.net">
        <link href="https://fonts.bunny.net/css?family=figtree:400,500,600&display=swap" rel="stylesheet" />

        <!-- Scripts -->
        @routes
        @vite(['resources/js/app.js', "resources/js/Pages/{$page['component']}.vue"])
        @inertiaHead
    </head>
    <body class="font-sans antialiased">
        @inertia




<!-- Switch JS -->
<script src="{{ asset('assets/js/switch.js') }}"></script>

<!-- Preline JS -->
{{--<script src="{{ asset('assets/libs/preline/preline.js') }}"></script>--}}
{{--<script src="{{ asset('assets/libs/preline/preline2.js') }}"></script>--}}



<!-- popperjs -->
<script src="{{ asset('assets/libs/@popperjs/core/umd/popper.min.js') }}"></script>

<!-- Color Picker JS -->
{{--<script src="{{ asset('assets/libs/@simonwep/pickr/pickr.es5.min.js') }}"></script>--}}

<!-- sidebar JS -->
{{--<script src="{{ asset('assets/js/defaultmenu.js') }}"></script>--}}

<!-- sticky JS -->
{{--<script src="{{ asset('assets/js/sticky.js') }}"></script>--}}

<!-- Simplebar JS -->
{{--<script src="{{ asset('assets/libs/simplebar/simplebar.min.js') }}"></script>--}}



    <!-- JSVector Maps JS -->
    <script src="{{ asset('assets\libs\jsvectormap\js\jsvectormap.min.js') }}"></script>

    <!-- JSVector Maps MapsJS -->
    {{--<script src="{{ asset('assets\libs\jsvectormap\maps\world-merc.js') }}"></script>--}}

    <!-- Apex Charts JS -->
    {{--<script src="{{ asset('assets\libs\apexcharts\apexcharts.min.js') }}"></script>--}}

    <!-- Chartjs Chart JS -->
    {{--<script src="{{ asset('assets\libs\chart.js\chart.min.js') }}"></script>--}}

    <!-- CRM-Dashboard -->
    {{--<script src="{{ asset('assets/js/crm-dashboard.js') }}"></script>--}}

    
    <!-- Custom-Switcher JS -->
    {{--<script src="{{ asset('assets/js/custom-switcher.js') }}"></script>--}}

    <!-- Custom JS -->
    {{--<script src="{{ asset('assets/js/custom.js') }}"></script>--}}

    </body>
</html>
