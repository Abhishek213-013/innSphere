<template>
    <div class="page overbody">
        <!-- Start::Header -->
        <header class="app-header no-print ">
            <nav class="main-header !h-[3.75rem]" aria-label="Global">
                <div class="main-header-container ps-[0.725rem] pe-[1rem]">
                    <div class="header-content-left">
                        <!-- Start::header-element -->
                        <div class="header-element">
                            <div class="horizontal-logo">
                                <a href="/dashboard" class="header-logo">
                                    <img src="../../../public/assets/default/logo.png" alt="logo" class="desktop-logo">
                                </a>
                            </div>
                        </div>
                        <!-- End::header-element -->
                        <!-- Start::header-element -->
                        <div class="header-element md:px-[0.325rem] !items-center">
                            <a aria-label="Hide Sidebar"
                                class="inline-flex items-center sidemenu-toggle animated-arrow hor-toggle horizontal-navtoggle"
                                href="javascript:void(0);"><span></span></a>
                        </div>
                        <!-- End::header-element -->
                    </div>
                    <div class="header-content-right">
                        <div
                            class="header-element md:!px-[0.65rem] px-2 hs-dropdown !items-center ti-dropdown [--placement:bottom-left]">
                            <MyDropdown align="right" width="48">
                                <template #trigger>
                                    <div
                                        class="header-element md:!px-[0.65rem] px-2 hs-dropdown !items-center ti-dropdown [--placement:bottom-left]">
                                        <button id="dropdown-flag" type="button"
                                            class="hs-dropdown-toggle ti-dropdown-toggle !p-0 flex-shrink-0 !border-0 !rounded-full !shadow-none">
                                            <img src="../../../public/assets/images/flags/us_flag.jpg" alt="flag-img"
                                                class="h-[1.25rem] w-[1.25rem] rounded-full">
                                        </button>
                                    </div>
                                </template>

                                <template #content>
                                    <div class="box">
                                        <div class="divide-y divide-gray-200 ti-dropdown-divider dark:divide-white/10">
                                            <ul
                                                class="text-defaulttextcolor font-medium dark:text-[#8c9097] dark:text-white/50">
                                                <li>
                                                    <a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0 !p-[0.65rem] !inline-flex"
                                                        @click="changeLang('en')">English</a>
                                                </li>
                                                <li>
                                                    <a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0 !p-[0.65rem] !inline-flex"
                                                        @click="changeLang('bn')">বাংলা</a>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </template>
                            </MyDropdown>
                        </div>
                        <!-- light and dark theme -->
                        <div
                            class="header-element header-theme-mode hidden !items-center sm:block !py-[1rem] md:!px-[0.65rem] px-2">
                            <a aria-label="anchor" @click="toggleDarkMode"
                                class="flex hs-dark-mode group flex-shrink-0 justify-center items-center gap-2 rounded-full font-medium transition-all text-xs dark:bg-bgdark dark:hover:bg-black/20 dark:text-[#8c9097] dark:text-white/50 dark:hover:text-white dark:focus:ring-white/10 dark:focus:ring-offset-white/10"
                                href="javascript:void(0);">
                                <i v-if="isDark" class="bx bx-moon header-link-icon"></i>
                                <i v-if="!isDark" class="bx bx-sun header-link-icon"></i>
                            </a>
                        </div>
                        <!-- End light and dark theme -->

                        <!-- Fullscreen -->
                        <div class="header-element header-fullscreen py-[1rem] md:px-[0.65rem] px-2">
                            <a aria-label="anchor" @click="toggleFullscreen" href="javascript:void(0);"
                                class="inline-flex flex-shrink-0 justify-center items-center gap-2 !rounded-full font-medium dark:hover:bg-black/20 dark:text-[#8c9097] dark:text-white/50 dark:hover:text-white dark:focus:ring-white/10 dark:focus:ring-offset-white/10">
                                <i class="bx bx-fullscreen full-screen-open header-link-icon"></i>
                                <i class="hidden bx bx-exit-fullscreen full-screen-close header-link-icon"></i>
                            </a>
                        </div>
                        <!-- End Full screen -->

                        <!-- Header Profile -->
                        <div
                            class="header-element md:!px-[0.65rem] px-2 hs-dropdown !items-center ti-dropdown [--placement:bottom-left]">
                            <MyDropdown align="right" width="48">
                                <template #trigger>
                                    <div
                                        class="header-element md:!px-[0.65rem] px-2 hs-dropdown !items-center ti-dropdown [--placement:bottom-left]">
                                        <button id="dropdown-profile" type="button"
                                            class="hs-dropdown-toggle ti-dropdown-toggle !gap-2 !p-0 flex-shrink-0 sm:me-2 me-0 !rounded-full !shadow-none text-xs align-middle !border-0 !shadow-transparent">
                                            <img class="inline-block mr-1 rounded-full ring-1 ring-gray-500/50"
                                                :src="$page.props.auth.user.photo || '/assets/images/users/user_avata.png'"
                                                width="32" height="32"
                                                onerror="this.onerror=null;this.src='/assets/images/flags/us_flag.jpg';" />

                                        </button>
                                        <div class="hidden md:block dropdown-profile">
                                            <p class="font-semibold mb-0 leading-none text-[#536485] text-[0.813rem]">
                                                {{ $page.props.auth.user.name }}
                                            </p>
                                            <span
                                                class="opacity-[0.7] font-normal text-[#536485] block text-[0.6875rem]">{{
                                                    $page.props.auth.user.role }}</span>

                                        </div>
                                    </div>
                                </template>

                                <template #content>
                                    <div class="box">
                                        <div class="divide-y divide-gray-200 ti-dropdown-divider dark:divide-white/10">
                                            <ul
                                                class="text-defaulttextcolor font-medium dark:text-[#8c9097] dark:text-white/50">
                                                <li>
                                                    <Link href="/profile"
                                                        class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0 !p-[0.65rem] !inline-flex">
                                                    <i
                                                        class="ti ti-user-circle text-[1.125rem] me-2 opacity-[0.7]"></i>{{
                                                            $t('profile') }}
                                                    </Link>
                                                </li>
                                                <li>
                                                    <a @click.prevent="logout"
                                                        class="w-full ti-dropdown-item !text-[0.8125rem] !p-[0.65rem] !gap-x-0 !inline-flex">
                                                        <i class="ti ti-logout text-[1.125rem] me-2 opacity-[0.7]"></i>
                                                        {{ $t('logout') }}
                                                    </a>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </template>
                            </MyDropdown>
                        </div>
                        <!-- End Header Profile -->
                    </div>
                </div>
            </nav>
        </header>

        <aside class="app-sidebar no-print" id="sidebar">
            <!-- Start::main-sidebar-header -->
            <div class="main-sidebar-header">
                <a href="/dashboard" class="flex items-center header-logo">
                    <img src="../../../public/assets/default/logo.png" alt="logo" class="desktop-logo">
                    <span class="desktop-logo">InnSphere</span>
                </a>
            </div>
            <!-- End::main-sidebar-header -->

            <!-- Start::main-sidebar -->
            <div class="main-sidebar" id="sidebar-scroll">
                <!-- Start::nav -->
                <nav class="main-menu-container nav nav-pills flex-column sub-open">
                    <div class="slide-left" id="slide-left">
                        <svg xmlns="http://www.w3.org/2000/svg" fill="#7b8191" width="24" height="24"
                            viewBox="0 0 24 24">
                            <path d="M13.293 6.293 7.586 12l5.707 5.707 1.414-1.414L10.414 12l4.293-4.293z"></path>
                        </svg>
                    </div>
                    <ul class="main-menu main-menu-background">
                        <!-- Dashboard -->
                        <li class="slide">
                            <Link href="/dashboard" class="side-menu__item" :class="{ active: isActive('/dashboard') }">
                            <i class="bx bx-store-alt side-menu__icon"></i>
                            <span class="side-menu__label">{{ $t('dashboard') }}</span>
                            </Link>
                        </li>

                        <!-- Basic Setup -->
                        <li class="slide has-sub" :class="{ open: isBasicSetupOpen }" v-if="canBasicSetup">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isBasicSetupOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('basicSetup') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/currency" class="side-menu__item"
                                        :class="{ active: isActive('/currency') }">{{
                                            $t('currencySetup') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/dateformats" class="side-menu__item"
                                        :class="{ active: isActive('/dateformats') }">{{
                                            $t('dateformatSetup') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/languages" class="side-menu__item"
                                        :class="{ active: isActive('/languages') }">
                                    {{
                                        $t('languageSetup') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/timezones" class="side-menu__item"
                                        :class="{ active: isActive('/timezones') }">
                                    {{
                                        $t('timezoneSetup') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/company-setup" class="side-menu__item"
                                        :class="{ active: isActive('/company-setup') }">{{
                                            $t('companySetup') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/batches" class="side-menu__item"
                                        :class="{ active: isActive('/batches') }">{{
                                            $t('batchSetup') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/brands" class="side-menu__item"
                                        :class="{ active: isActive('/brands') }">{{
                                            $t('brand') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/manufacturers" class="side-menu__item"
                                        :class="{ active: isActive('/manufacturers') }">{{
                                            $t('manufacturer') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/units" class="side-menu__item" :class="{ active: isActive('/units') }">
                                    {{
                                        $t('unit') }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/product-category" class="side-menu__item"
                                        :class="{ active: isActive('/product-category') }">
                                    {{ $t('productCategory') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/products" class="side-menu__item"
                                        :class="{ active: isActive('/products') }">{{
                                            $t('product')
                                        }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/print-setup" class="side-menu__item"
                                        :class="{ active: isActive('/print-setup') }">{{
                                            $t('printSetup') }}</Link>
                                </li>
                            </ul>
                        </li>
                        <li class="slide">
                            <Link href="/users" class="side-menu__item">
                            <i class="bx bx-store-alt side-menu__icon"></i>
                            <span class="side-menu__label">{{ $t('user') }}</span>
                            </Link>
                        </li>

                        <!-- Party -->
                        <!--<li class="slide has-sub" :class="{ open: isPartyOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isPartyOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('party') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/party-types" class="side-menu__item"
                                        :class="{ active: isActive('/party-types') }">{{
                                            $t('partyTypeSetup') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/parties" class="side-menu__item"
                                        :class="{ active: isActive('/parties') }">{{
                                            $t('party')
                                        }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/party-ledger" class="side-menu__item"
                                        :class="{ active: isActive('/party-ledger') }">{{
                                            $t('partyLedger') }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isPartyOpen }" v-if="canPartyMenu">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isPartyOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('party') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>

                            <ul class="slide-menu child1">

                                <li class="slide" v-if="canPartyType">
                                    <Link href="/party-types" class="side-menu__item"
                                        :class="{ active: isActive('/party-types') }">
                                    {{ $t('partyTypeSetup') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canParty">
                                    <Link href="/parties" class="side-menu__item"
                                        :class="{ active: isActive('/parties') }">
                                    {{ $t('party') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canParty">
                                    <Link href="/party-ledger" class="side-menu__item"
                                        :class="{ active: isActive('/party-ledger') }">
                                    {{ $t('partyLedger') }}
                                    </Link>
                                </li>

                            </ul>
                        </li>
                        <!-- Purchase -->
                        <!--<li class="slide has-sub" :class="{ open: isPurchaseOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isPurchaseOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('purchase') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/purchase_invoices" class="side-menu__item"
                                        :class="{ active: isActive('/purchase_invoices') }">{{ $t('purchaseInvoice') }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/purchase-returns" class="side-menu__item"
                                        :class="{ active: isActive('/purchase-returns') }">
                                    {{ $t('purchaseReturn') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/due-payment" class="side-menu__item"
                                        :class="{ active: isActive('/due-payment') }">{{
                                            $t('duePayment') }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" v-if="canPurchaseMenu" :class="{ open: isPurchaseOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isPurchaseOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('purchase') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>

                            <ul class="slide-menu child1">

                                <!-- PURCHASE INVOICE -->
                                <li class="slide" v-if="canPurchaseInvoice">
                                    <Link href="/purchase_invoices" class="side-menu__item"
                                        :class="{ active: isActive('/purchase_invoices') }">
                                    {{ $t('purchaseInvoice') }}
                                    </Link>
                                </li>

                                <!-- PURCHASE RETURN -->
                                <li class="slide" v-if="canPurchaseReturn">
                                    <Link href="/purchase-returns" class="side-menu__item"
                                        :class="{ active: isActive('/purchase-returns') }">
                                    {{ $t('purchaseReturn') }}
                                    </Link>
                                </li>

                                <!-- DUE PAYMENT -->
                                <li class="slide" v-if="canDuePayment">
                                    <Link href="/due-payment" class="side-menu__item"
                                        :class="{ active: isActive('/due-payment') }">
                                    {{ $t('duePayment') }}
                                    </Link>
                                </li>

                            </ul>
                        </li>


                        <!-- Sale -->
                        <!--<li class="slide has-sub" :class="{ open: isSaleOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isSaleOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('sale') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/sale_invoices" class="side-menu__item"
                                        :class="{ active: isActive('/sale_invoices') }">{{
                                            $t('saleInvoice') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/sale-returns" class="side-menu__item"
                                        :class="{ active: isActive('/sale-returns') }">{{
                                            $t('saleReturn') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/due-collection" class="side-menu__item"
                                        :class="{ active: isActive('/due-collection') }">
                                    {{
                                        $t('dueCollection') }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" v-if="canSaleMenu" :class="{ open: isSaleOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isSaleOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('sale') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>

                            <ul class="slide-menu child1">

                                <!-- SALE INVOICE -->
                                <li class="slide" v-if="canSaleInvoice">
                                    <Link href="/sale_invoices" class="side-menu__item"
                                        :class="{ active: isActive('/sale_invoices') }">
                                    {{ $t('saleInvoice') }}
                                    </Link>
                                </li>

                                <!-- SALE RETURN -->
                                <li class="slide" v-if="canSaleReturn">
                                    <Link href="/sale-returns" class="side-menu__item"
                                        :class="{ active: isActive('/sale-returns') }">
                                    {{ $t('saleReturn') }}
                                    </Link>
                                </li>

                                <!-- DUE COLLECTION -->
                                <li class="slide" v-if="canDueCollection">
                                    <Link href="/due-collection" class="side-menu__item"
                                        :class="{ active: isActive('/due-collection') }">
                                    {{ $t('dueCollection') }}
                                    </Link>
                                </li>

                            </ul>
                        </li>

                        <li class="slide">
                            <Link href="/upcomming-payments" class="side-menu__item">
                            <i class="bx bx-store-alt side-menu__icon"></i>
                            <span class="side-menu__label">{{ $t('upcomingPayment') }}</span>
                            </Link>
                        </li>


                        <!-- Income -->
                        <!--<li class="slide has-sub" :class="{ open: isIncomeOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isIncomeOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('income') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/income-vouchers" class="side-menu__item"
                                        :class="{ active: isActive('/income-vouchers') }">{{
                                            $t('incomeVoucher') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/income-collection" class="side-menu__item"
                                        :class="{ active: isActive('/income-collection') }">{{
                                            $t('incomeVoucherCollection') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" v-if="canIncomeMenu" :class="{ open: isIncomeOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isIncomeOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('income') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>

                            <ul class="slide-menu child1">
                                <li class="slide" v-if="canIncomeVoucher">
                                    <Link href="/income-vouchers" class="side-menu__item"
                                        :class="{ active: isActive('/income-vouchers') }">
                                    {{ $t('incomeVoucher') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canIncomeCollection">
                                    <Link href="/income-collection" class="side-menu__item"
                                        :class="{ active: isActive('/income-collection') }">
                                    {{ $t('incomeVoucherCollection') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>


                        <!-- Expense -->
                        <!--<li class="slide has-sub" :class="{ open: isExpenseOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isExpenseOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('expense') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/expense-voucher" class="side-menu__item"
                                        :class="{ active: isActive('/expense-voucher') }">{{
                                            $t('expenseVoucher') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/expense-payment" class="side-menu__item"
                                        :class="{ active: isActive('/expense-payment') }">{{
                                            $t('expenseVoucherPayment') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/expense-report" class="side-menu__item"
                                        :class="{ active: isActive('/expense-report') }">
                                    {{
                                        $t('expenseReport') }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" v-if="canExpenseMenu" :class="{ open: isExpenseOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isExpenseOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('expense') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>

                            <ul class="slide-menu child1">

                                <li class="slide" v-if="canExpenseVoucher">
                                    <Link href="/expense-voucher" class="side-menu__item"
                                        :class="{ active: isActive('/expense-voucher') }">
                                    {{ $t('expenseVoucher') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canExpensePayment">
                                    <Link href="/expense-payment" class="side-menu__item"
                                        :class="{ active: isActive('/expense-payment') }">
                                    {{ $t('expenseVoucherPayment') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canExpenseReport">
                                    <Link href="/expense-report" class="side-menu__item"
                                        :class="{ active: isActive('/expense-report') }">
                                    {{ $t('expenseReport') }}
                                    </Link>
                                </li>

                            </ul>
                        </li>


                        <!-- Damage -->
                        <!--<li class="slide has-sub" :class="{ open: isDamageOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isDamageOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('damage') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/damage" class="side-menu__item"
                                        :class="{ active: isActive('/damage') }">{{
                                            $t('damageRecord') }}</Link>
                                </li>
                            </ul>
                        </li>-->

                        <li class="slide has-sub" v-if="canDamage" :class="{ open: isDamageOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isDamageOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('damage') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>

                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/damage" class="side-menu__item"
                                        :class="{ active: isActive('/damage') }">
                                    {{ $t('damageRecord') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>

                        <!-- Account -->
                        <!--<li class="slide has-sub" :class="{ open: isAccountOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isAccountOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('account') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/ac-heads" class="side-menu__item"
                                        :class="{ active: isActive('/ac-heads') }">{{
                                            $t('head') }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/ac-cash-account" class="side-menu__item"
                                        :class="{ active: isActive('/ac-cash-account') }">{{
                                            $t('cashAccount') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/ac-cash-book" class="side-menu__item"
                                        :class="{ active: isActive('/ac-cash-book') }">{{
                                            $t('cashBook') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/banks" class="side-menu__item" :class="{ active: isActive('/banks') }">
                                    {{
                                        $t('bank') }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/bank-accounts" class="side-menu__item"
                                        :class="{ active: isActive('/bank-accounts') }">{{
                                            $t('bankAccount') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/bank-books" class="side-menu__item"
                                        :class="{ active: isActive('/bank-books') }">{{
                                            $t('bankBook') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/transaction" class="side-menu__item"
                                        :class="{ active: isActive('/transaction') }">{{
                                            $t('transactionReport') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/journal" class="side-menu__item"
                                        :class="{ active: isActive('/journal') }">{{
                                            $t('journal')
                                        }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/internal-transfers" class="side-menu__item">
                                    Internal Transfer
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/trial" class="side-menu__item" :class="{ active: isActive('/trial') }">
                                    {{
                                        $t('trialBalance')
                                    }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/cash-flow" class="side-menu__item"
                                        :class="{ active: isActive('/cash-flow') }">
                                    Cash Flow
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/profit-loss-statement" class="side-menu__item"
                                        :class="{ active: isActive('/profit-loss-statement') }">Profit Loss Statement
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/balance-sheet" class="side-menu__item"
                                        :class="{ active: isActive('/balance-sheet') }">
                                    Balance Sheet</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isAccountOpen }" v-if="canAccountMenu">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isAccountOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('account') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>

                            <ul class="slide-menu child1">

                                <li class="slide" v-if="canHead">
                                    <Link href="/ac-heads" class="side-menu__item"
                                        :class="{ active: isActive('/ac-heads') }">
                                    {{ $t('head') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canCashAccount">
                                    <Link href="/ac-cash-account" class="side-menu__item"
                                        :class="{ active: isActive('/ac-cash-account') }">
                                    {{ $t('cashAccount') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canCashBook">
                                    <Link href="/ac-cash-book" class="side-menu__item"
                                        :class="{ active: isActive('/ac-cash-book') }">
                                    {{ $t('cashBook') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canBank">
                                    <Link href="/banks" class="side-menu__item" :class="{ active: isActive('/banks') }">
                                    {{ $t('bank') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canBankAccount">
                                    <Link href="/bank-accounts" class="side-menu__item"
                                        :class="{ active: isActive('/bank-accounts') }">
                                    {{ $t('bankAccount') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canBankBook">
                                    <Link href="/bank-books" class="side-menu__item"
                                        :class="{ active: isActive('/bank-books') }">
                                    {{ $t('bankBook') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canJournal">
                                    <Link href="/transaction" class="side-menu__item"
                                        :class="{ active: isActive('/transaction') }">
                                    {{ $t('transactionReport') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canJournal">
                                    <Link href="/journal" class="side-menu__item"
                                        :class="{ active: isActive('/journal') }">
                                    {{ $t('journal') }}
                                    </Link>
                                </li>

                                <li class="slide">
                                    <Link href="/internal-transfers" class="side-menu__item">
                                    Internal Transfer
                                    </Link>
                                </li>

                                <li class="slide" v-if="canTrialBalance">
                                    <Link href="/trial" class="side-menu__item" :class="{ active: isActive('/trial') }">
                                    {{ $t('trialBalance') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canCashFlow">
                                    <Link href="/cash-flow" class="side-menu__item"
                                        :class="{ active: isActive('/cash-flow') }">
                                    Cash Flow
                                    </Link>
                                </li>

                                <li class="slide" v-if="canProfitLoss">
                                    <Link href="/profit-loss-statement" class="side-menu__item"
                                        :class="{ active: isActive('/profit-loss-statement') }">
                                    Profit Loss Statement
                                    </Link>
                                </li>

                                <li class="slide" v-if="canBalanceSheet">
                                    <Link href="/balance-sheet" class="side-menu__item"
                                        :class="{ active: isActive('/balance-sheet') }">
                                    Balance Sheet
                                    </Link>
                                </li>

                            </ul>
                        </li>
                        <!-- Shade -->
                        <!--<li class="slide has-sub" :class="{ open: isShadeOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isShadeOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('shade') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/shades" class="side-menu__item"
                                        :class="{ active: isActive('/shades') }">{{
                                            $t('shadeSetup')
                                        }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/shade-equipments" class="side-menu__item"
                                        :class="{ active: isActive('/shade-equipments') }">
                                    {{ $t('shadeEquipment') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/field_officers" class="side-menu__item"
                                        :class="{ active: isActive('/field_officers') }">
                                    {{
                                        $t('fieldOfficer') }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isShadeOpen }" v-if="canShadeMenu">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isShadeOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('shade') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>

                            <ul class="slide-menu child1">

                                <li class="slide" v-if="canShade">
                                    <Link href="/shades" class="side-menu__item"
                                        :class="{ active: isActive('/shades') }">
                                    {{ $t('shadeSetup') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canShadeEquipment">
                                    <Link href="/shade-equipments" class="side-menu__item"
                                        :class="{ active: isActive('/shade-equipments') }">
                                    {{ $t('shadeEquipment') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="canFieldOfficer">
                                    <Link href="/field_officers" class="side-menu__item"
                                        :class="{ active: isActive('/field_officers') }">
                                    {{ $t('fieldOfficer') }}
                                    </Link>
                                </li>

                            </ul>
                        </li>
                        <!-- HR -->
                        <!--<li class="slide has-sub" :class="{ open: isHrOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isHrOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('hr') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/hr/employees" class="side-menu__item"
                                        :class="{ active: isActive('/hr/employees') }">{{
                                            $t('employee') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/designations" class="side-menu__item"
                                        :class="{ active: isActive('/designations') }">{{
                                            $t('designation') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/salary_setup/pay_advance" class="side-menu__item"
                                        :class="{ active: isActive('/salary_setup/pay_advance') }">{{
                                            $t('salaryAdvance') }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/salary_setup/monthly" class="side-menu__item"
                                        :class="{ active: isActive('/salary_setup/monthly') }">{{ $t('monthlySalary') }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/transportation-cost-setup" class="side-menu__item"
                                        :class="{ active: isActive('/transportation-cost-setup') }">{{
                                            $t('transportationAllowance')
                                        }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isHrOpen }" v-if="canHrMenu">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isHrOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('hr') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>

                            <ul class="slide-menu child1">
                                <li class="slide" v-if="can('employee-view')">
                                    <Link href="/hr/employees" class="side-menu__item"
                                        :class="{ active: isActive('/hr/employees') }">
                                    {{ $t('employee') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="can('designation-view')">
                                    <Link href="/designations" class="side-menu__item"
                                        :class="{ active: isActive('/designations') }">
                                    {{ $t('designation') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="can('salary-advance-view')">
                                    <Link href="/salary_setup/pay_advance" class="side-menu__item"
                                        :class="{ active: isActive('/salary_setup/pay_advance') }">
                                    {{ $t('salaryAdvance') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="can('salary-monthly-view')">
                                    <Link href="/salary_setup/monthly" class="side-menu__item"
                                        :class="{ active: isActive('/salary_setup/monthly') }">
                                    {{ $t('monthlySalary') }}
                                    </Link>
                                </li>

                                <li class="slide">
                                    <Link href="/transportation-cost-setup" class="side-menu__item"
                                        :class="{ active: isActive('/transportation-cost-setup') }">
                                    {{ $t('transportationAllowance') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>
                        <!-- Attendance -->
                        <!--<li class="slide has-sub" :class="{ open: isAttendanceOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isAttendanceOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('attendence') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/attendence-types" class="side-menu__item"
                                        :class="{ active: isActive('/attendence-types') }">
                                    {{ $t('attendenceType') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/employee-daily-attendences" class="side-menu__item"
                                        :class="{ active: isActive('/employee-daily-attendences') }">{{
                                            $t('employeeDailyAttendence') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isAttendanceOpen }" v-if="canAttendanceMenu">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isAttendanceOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('attendence') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>

                            <ul class="slide-menu child1">
                                <li class="slide" v-if="can('attendance-type-view')">
                                    <Link href="/attendence-types" class="side-menu__item"
                                        :class="{ active: isActive('/attendence-types') }">
                                    {{ $t('attendenceType') }}
                                    </Link>
                                </li>

                                <li class="slide" v-if="can('daily-attendance-view')">
                                    <Link href="/employee-daily-attendences" class="side-menu__item"
                                        :class="{ active: isActive('/employee-daily-attendences') }">
                                    {{ $t('employeeDailyAttendence') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>

                        <!-- Store -->
                        <!--<li class="slide has-sub" :class="{ open: isStoreOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isStoreOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('store') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/stores" class="side-menu__item"
                                        :class="{ active: isActive('/stores') }">{{
                                            $t('storeSetup')
                                        }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/store-logs" class="side-menu__item"
                                        :class="{ active: isActive('/store-logs') }">{{
                                            $t('storeLog') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/shade-store" class="side-menu__item"
                                        :class="{ active: isActive('/shade-store') }">{{
                                            $t('shadeStore') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/shade-store-log" class="side-menu__item"
                                        :class="{ active: isActive('/shade-store-log') }">{{
                                            $t('shadeStoreLog') }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isStoreOpen }" v-if="canStoreMenu">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isStoreOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('store') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide" v-if="canStore">
                                    <Link href="/stores" class="side-menu__item"
                                        :class="{ active: isActive('/stores') }">
                                    {{ $t('storeSetup') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canStoreLog">
                                    <Link href="/store-logs" class="side-menu__item"
                                        :class="{ active: isActive('/store-logs') }">
                                    {{ $t('storeLog') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canShadeStore">
                                    <Link href="/shade-store" class="side-menu__item"
                                        :class="{ active: isActive('/shade-store') }">
                                    {{ $t('shadeStore') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canShadeStoreLog">
                                    <Link href="/shade-store-log" class="side-menu__item"
                                        :class="{ active: isActive('/shade-store-log') }">
                                    {{ $t('shadeStoreLog') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>

                        <!-- Investment -->
                        <!--<li class="slide has-sub" :class="{ open: isInvestmentOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isInvestmentOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('investment') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/investments" class="side-menu__item"
                                        :class="{ active: isActive('/investments') }">{{
                                            $t('investment') }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isInvestmentOpen }" v-if="canInvestmentMenu">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isInvestmentOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('investment') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide" v-if="canInvestment">
                                    <Link href="/investments" class="side-menu__item"
                                        :class="{ active: isActive('/investments') }">
                                    {{ $t('investment') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>

                        <!-- Fixed Asset -->
                        <!--<li class="slide has-sub" :class="{ open: isFixedAssetOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isFixedAssetOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('fixedAsset') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/fixed-asset-types" class="side-menu__item"
                                        :class="{ active: isActive('/fixed-asset-types') }">{{ $t('fixedAssetType') }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/fixed-assets" class="side-menu__item"
                                        :class="{ active: isActive('/fixed-assets') }">{{
                                            $t('fixedAsset') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/fixed-asset-list" class="side-menu__item"
                                        :class="{ active: isActive('/fixed-asset-list') }">
                                    {{ $t('fixedAssetList') }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isFixedAssetOpen }" v-if="canFixedAssetMenu">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isFixedAssetOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('fixedAsset') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide" v-if="canFixedAssetType">
                                    <Link href="/fixed-asset-types" class="side-menu__item"
                                        :class="{ active: isActive('/fixed-asset-types') }">
                                    {{ $t('fixedAssetType') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canFixedAssetInvoice">
                                    <Link href="/fixed-assets" class="side-menu__item"
                                        :class="{ active: isActive('/fixed-assets') }">
                                    {{ $t('fixedAsset') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canFixedAssetList">
                                    <Link href="/fixed-asset-list" class="side-menu__item"
                                        :class="{ active: isActive('/fixed-asset-list') }">
                                    {{ $t('fixedAssetList') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>

                        <!-- Loan -->
                        <li class="slide has-sub" v-if="canSeeLoan || canSeeLoanPayment" :class="{ open: isLoanOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isLoanOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('loan') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li v-if="canSeeLoan" class="slide">
                                    <Link href="/loans" class="side-menu__item" :class="{ active: isActive('/loans') }">
                                    {{
                                        $t('loan') }}
                                    </Link>
                                </li>
                                <li v-if="canSeeLoanPayment" class="slide">
                                    <Link href="/loan-payments" class="side-menu__item"
                                        :class="{ active: isActive('/loan-payments') }">{{
                                            $t('loanPayment') }}</Link>
                                </li>
                                <li v-if="canSeeLoan || canSeeLoanPayment" class="slide">
                                    <Link href="/loan-ledger" class="side-menu__item"
                                        :class="{ active: isActive('/loan-ledger') }">{{
                                            $t('loanLadger') }}</Link>
                                </li>
                            </ul>
                        </li>

                        <!-- Daily Report -->
                        <!--<li class="slide has-sub" :class="{ open: isDailyReportOpen }">
                            <a href="javascript:void(0);" class="side-menu__item"
                                :class="{ active: isDailyReportOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('dailyReport') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/medicine-reports" class="side-menu__item"
                                        :class="{ active: isActive('/medicine-reports') }">
                                    {{ $t('medicineReport') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/feed-report-parameters" class="side-menu__item"
                                        :class="{ active: isActive('/feed-report-parameters') }">{{
                                            $t('feedReportParameter') }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/feed-reports" class="side-menu__item"
                                        :class="{ active: isActive('/feed-reports') }">{{
                                            $t('feedReport') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/feed-combine-reports" class="side-menu__item"
                                        :class="{ active: isActive('/feed-combine-reports') }">{{
                                            $t('feedCombineReport') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isDailyReportOpen }" v-if="canDailyReportMenu">
                            <a href="javascript:void(0);" class="side-menu__item"
                                :class="{ active: isDailyReportOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('dailyReport') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide" v-if="canMedicineReport">
                                    <Link href="/medicine-reports" class="side-menu__item"
                                        :class="{ active: isActive('/medicine-reports') }">
                                    {{ $t('medicineReport') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canFeedReportParameter">
                                    <Link href="/feed-report-parameters" class="side-menu__item"
                                        :class="{ active: isActive('/feed-report-parameters') }">
                                    {{ $t('feedReportParameter') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canFeedReportCollection">
                                    <Link href="/feed-reports" class="side-menu__item"
                                        :class="{ active: isActive('/feed-reports') }">
                                    {{ $t('feedReport') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canFeedReport">
                                    <Link href="/feed-combine-reports" class="side-menu__item"
                                        :class="{ active: isActive('/feed-combine-reports') }">
                                    {{ $t('feedCombineReport') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>

                        <!-- Report -->
                        <!--<li class="slide has-sub" :class="{ open: isReportOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isReportOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('report') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/stock-reports" class="side-menu__item"
                                        :class="{ active: isActive('/stock-reports') }">{{
                                            $t('stockReport') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/batch-costing-sheet" class="side-menu__item"
                                        :class="{ active: isActive('/batch-costing-sheet') }">{{ $t('batchCostingSheet')
                                        }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/gross-profit" class="side-menu__item"
                                        :class="{ active: isActive('/gross-profit') }">{{
                                            $t('grossProfit') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/day-book" class="side-menu__item"
                                        :class="{ active: isActive('/day-book') }">{{
                                            $t('dayBook')
                                        }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/cbf-report" class="side-menu__item"
                                        :class="{ active: isActive('/cbf-report') }">{{
                                            $t('cbfReport') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/custom-report" class="side-menu__item"
                                        :class="{ active: isActive('/custom-report') }">{{
                                            $t('customReport') }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isReportOpen }" v-if="canReportMenu">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isReportOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('report') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide" v-if="canStockReport">
                                    <Link href="/stock-reports" class="side-menu__item"
                                        :class="{ active: isActive('/stock-reports') }">
                                    {{ $t('stockReport') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canBatchCostingSheet">
                                    <Link href="/batch-costing-sheet" class="side-menu__item"
                                        :class="{ active: isActive('/batch-costing-sheet') }">
                                    {{ $t('batchCostingSheet') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canGrossProfit">
                                    <Link href="/gross-profit" class="side-menu__item"
                                        :class="{ active: isActive('/gross-profit') }">
                                    {{ $t('grossProfit') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canDayBook">
                                    <Link href="/day-book" class="side-menu__item"
                                        :class="{ active: isActive('/day-book') }">
                                    {{ $t('dayBook') }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/cbf-report" class="side-menu__item"
                                        :class="{ active: isActive('/cbf-report') }">
                                    {{ $t('cbfReport') }}
                                    </Link>
                                </li>
                                <li class="slide">
                                    <Link href="/custom-report" class="side-menu__item"
                                        :class="{ active: isActive('/custom-report') }">
                                    {{ $t('customReport') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>
                        <!-- Harvest -->
                        <!--<li class="slide has-sub" :class="{ open: isHarvestOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isHarvestOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('harvest') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/egg-collections" class="side-menu__item"
                                        :class="{ active: isActive('/egg-collections') }">{{
                                            $t('harvestCollection') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/egg-sales" class="side-menu__item"
                                        :class="{ active: isActive('/egg-sales') }">
                                    {{
                                        $t('harvestSale') }}</Link>
                                </li>
                            </ul>
                        </li>-->
                        <li class="slide has-sub" :class="{ open: isHarvestOpen }" v-if="canHarvestMenu">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isHarvestOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('harvest') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide" v-if="canHarvest">
                                    <Link href="/egg-collections" class="side-menu__item"
                                        :class="{ active: isActive('/egg-collections') }">
                                    {{ $t('harvestCollection') }}
                                    </Link>
                                </li>
                                <li class="slide" v-if="canHarvestProductSale">
                                    <Link href="/egg-sales" class="side-menu__item"
                                        :class="{ active: isActive('/egg-sales') }">
                                    {{ $t('harvestSale') }}
                                    </Link>
                                </li>
                            </ul>
                        </li>
                        <!-- Settings -->
                        <li class="slide has-sub" :class="{ open: isSettingsOpen }">
                            <a href="javascript:void(0);" class="side-menu__item" :class="{ active: isSettingsOpen }">
                                <i class="bx bx-map side-menu__icon"></i>
                                <span class="side-menu__label">{{ $t('settings') }}</span>
                                <i class="fe fe-chevron-right side-menu__angle"></i>
                            </a>
                            <ul class="slide-menu child1">
                                <li class="slide">
                                    <Link href="/roles" class="side-menu__item" :class="{ active: isActive('/roles') }">
                                    {{
                                        $t('manageRole') }}
                                    </Link>
                                </li>
                                <li v-if="$page.props.auth.user.role?.toLowerCase() == 'admin'" class="slide">
                                    <Link href="/role-permissions" class="side-menu__item"
                                        :class="{ active: isActive('/role-permissions') }">
                                    {{ $t('assignPermission') }}</Link>
                                </li>
                                <li v-if="$page.props.auth.user.connection == 'master'" class="slide">
                                    <Link href="/modules" class="side-menu__item"
                                        :class="{ active: isActive('/modules') }">{{
                                            $t('ModuleSetup') }}</Link>
                                </li>
                                <li class="slide">
                                    <Link href="/dev-tools" class="side-menu__item"
                                        :class="{ active: isActive('/dev-tools') }">
                                    {{
                                        $t('Devloper Tool') }}</Link>
                                </li>
                            </ul>
                        </li>
                    </ul>
                    <div class="slide-right" id="slide-right">
                        <svg xmlns="http://www.w3.org/2000/svg" fill="#7b8191" width="24" height="24"
                            viewBox="0 0 24 24">
                            <path d="M10.707 17.707 16.414 12l-5.707-5.707-1.414 1.414L13.586 12l-4.293 4.293z"></path>
                        </svg>
                    </div>
                </nav>
                <!-- End::nav -->
            </div>
            <!-- End::main-sidebar -->
        </aside>
        <!-- End::app-sidebar -->

        <div style="margin-top: 0px;" class="content main-index">
            <!-- Start::main-content -->
            <div class="main-content ">
                <slot></slot>
            </div>
            <!-- end::main-content -->
        </div>

        <!-- Footer Start -->
        <footer
            class="no-print footer mt-auto xl:ps-[15rem] font-normal font-inter bg-white text-defaultsize leading-normal text-[0.813] shadow-[0_0_0.4rem_rgba(0,0,0,0.1)] dark:bg-bodybg py-4 text-center">
            <div class="container">
                <span class="text-gray dark:text-defaulttextcolor/50"> Copyright © <span id="year"></span>
                    <a href="https://itlab.solutions/" target="_blank"
                        class="font-semibold text-defaulttextcolor dark:text-defaulttextcolor"> IT Lab Solutions
                        Ltd.</a>
                    All rights reserved
                </span>
            </div>
        </footer>
        <!-- Footer End -->
    </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue';
import { Link, router, usePage } from '@inertiajs/vue3';
import MyDropdown from '../Components/MyDropdown.vue';
import { useI18n } from 'vue-i18n';
import $ from 'jquery';
import MenuManager from '../../../public/assets/js/defaultmenu.js';



const page = usePage()
const permissions = page.props.appSettings.permissions
const can = (perm) => permissions?.includes(perm)


const loanPerms = [
    'loan-view',
    'loan-add',
    'loan-edit',
    'loan-delete'
]

const loanPaymentPerms = [
    'loan-payment-view',
    'loan-payment-add',
    'loan-payment-edit',
    'loan-payment-delete'
]

const saleInvoicePerms = [
    'sale-invoice-view',
    'sale-invoice-add',
    'sale-invoice-edit',
    'sale-invoice-delete'
]

const saleReturnPerms = [
    'sale-return-view',
    'sale-return-add',
    'sale-return-edit',
    'sale-return-delete'
]

const dueCollectionPerms = [
    'due-collection-view',
    'due-collection-add',
    'due-collection-edit',
    'due-collection-delete'
]
const purchaseInvoicePerms = [
    'purchase-invoice-view',
    'purchase-invoice-add',
    'purchase-invoice-edit',
    'purchase-invoice-delete'
]

const purchaseReturnPerms = [
    'purchase-return-view',
    'purchase-return-add',
    'purchase-return-edit',
    'purchase-return-delete'
]

const duePaymentPerms = [
    'due-payment-view',
    'due-payment-add',
    'due-payment-edit',
    'due-payment-delete'
]

const incomePerms = [
    'income-view',
    'income-add',
    'income-edit',
    'income-delete'
]

const incomePaymentPerms = [
    'income-payment-view',
    'income-payment-add',
    'income-payment-edit',
    'income-payment-delete'
]
const expensePerms = [
    'expense-view',
    'expense-add',
    'expense-edit',
    'expense-delete'
]

const expensePaymentPerms = [
    'expense-payment-view',
    'expense-payment-add',
    'expense-payment-edit',
    'expense-payment-delete'
]

const damagePerms = [
    'damage-view',
    'damage-add',
    'damage-edit',
    'damage-delete'
]

const headPerms = [
    'head-view',
    'head-add',
    'head-edit',
    'head-delete'
]

const cashAccountPerms = [
    'cash-account-view',
    'cash-account-add',
    'cash-account-edit',
    'cash-account-delete'
]

const cashBookPerms = [
    'cash-book-view',
    'cash-book-add',
    'cash-book-edit',
    'cash-book-delete'
]

const bankPerms = [
    'bank-view',
    'bank-add',
    'bank-edit',
    'bank-delete'
]

const bankAccountPerms = [
    'bank-account-view',
    'bank-account-add',
    'bank-account-edit',
    'bank-account-delete'
]

const bankBookPerms = [
    'bank-book-view',
    'bank-book-add',
    'bank-book-edit',
    'bank-book-delete'
]

const journalPerms = [
    'journal-view',
    'journal-add',
    'journal-edit',
    'journal-delete'
]

const internalTransferPerms = [
    'internal-transfer-view',
    'internal-transfer-add',
    'internal-transfer-edit',
    'internal-transfer-delete'
]

const trialBalancePerms = [
    'trial-balance-view',
    'trial-balance-add',
    'trial-balance-edit',
    'trial-balance-delete'
]

const cashFlowPerms = [
    'cash-flow-view',
    'cash-flow-add',
    'cash-flow-edit',
    'cash-flow-delete'
]

const profitLossPerms = [
    'profit-loss-statement-view',
    'profit-loss-statement-add',
    'profit-loss-statement-edit',
    'profit-loss-statement-delete'
]

const balanceSheetPerms = [
    'balance-sheet-view',
    'balance-sheet-add',
    'balance-sheet-edit',
    'balance-sheet-delete'
]
const basicSetupPerms = [
    'basic-setup-view',
    'basic-setup-add',
    'basic-setup-edit',
    'basic-setup-delete'
]

const partyTypePerms = [
    'party-type-view',
    'party-type-add',
    'party-type-edit',
    'party-type-delete'
]

const partyPerms = [
    'party-view',
    'party-add',
    'party-edit',
    'party-delete'
]
const shadePerms = [
    'shade-view',
    'shade-add',
    'shade-edit',
    'shade-delete'
]

const shadeEquipmentPerms = [
    'shade-equipment-view',
    'shade-equipment-add',
    'shade-equipment-edit',
    'shade-equipment-delete'
]

const fieldOfficerPerms = [
    'field-officer-view',
    'field-officer-add',
    'field-officer-edit',
    'field-officer-delete'
]
// STORE
const storePerms = [
    'store-view',
    'store-add',
    'store-edit',
    'store-delete'
]

const storeLogPerms = [
    'store-log-view',
    'store-log-add',
    'store-log-edit',
    'store-log-delete'
]

const shadeStorePerms = [
    'shade-store-view',
    'shade-store-add',
    'shade-store-edit',
    'shade-store-delete'
]

const shadeStoreLogPerms = [
    'shade-store-log-view',
    'shade-store-log-add',
    'shade-store-log-edit',
    'shade-store-log-delete'
]

// INVESTMENT
const investmentPerms = [
    'investment-view',
    'investment-add',
    'investment-edit',
    'investment-delete'
]

// FIXED ASSET
const fixedAssetTypePerms = [
    'fixed-asset-type-view',
    'fixed-asset-type-add',
    'fixed-asset-type-edit',
    'fixed-asset-type-delete'
]

const fixedAssetInvoicePerms = [
    'fixed-asset-invoice-view',
    'fixed-asset-invoice-add',
    'fixed-asset-invoice-edit',
    'fixed-asset-invoice-delete'
]

const fixedAssetListPerms = [
    'fixed-asset-list-view',
    'fixed-asset-list-add',
    'fixed-asset-list-edit',
    'fixed-asset-list-delete'
]
// ATTENDANCE PERMISSIONS
const attendancePerms = [
    'attendance-type-view',
    'attendance-type-add',
    'attendance-type-edit',
    'attendance-type-delete',
    'daily-attendance-view',
    'daily-attendance-add',
    'daily-attendance-edit',
    'daily-attendance-delete'
]

// HR PERMISSIONS
const hrPerms = [
    'employee-view',
    'employee-add',
    'employee-edit',
    'employee-delete',
    'designation-view',
    'designation-add',
    'designation-edit',
    'designation-delete',
    'salary-advance-view',
    'salary-advance-add',
    'salary-advance-edit',
    'salary-advance-delete',
    'salary-monthly-view',
    'salary-monthly-add',
    'salary-monthly-edit',
    'salary-monthly-delete'
]
const harvestPerms = [
    'harvest-view',
    'harvest-add',
    'harvest-edit',
    'harvest-delete'
]
// HARVEST PRODUCT SALE
const harvestProductSalePerms = [
    'harvest-product-sale-view',
    'harvest-product-sale-add',
    'harvest-product-sale-edit',
    'harvest-product-sale-delete'
]
// MEDICINE REPORT
const medicineReportPerms = [
    'medicine-report-view',
    'medicine-report-add',
    'medicine-report-edit',
    'medicine-report-delete'
]

// FEED REPORT PARAMETER
const feedReportParameterPerms = [
    'feed-report-parameter-view',
    'feed-report-parameter-add',
    'feed-report-parameter-edit',
    'feed-report-parameter-delete'
]

// FEED REPORT COLLECTION
const feedReportCollectionPerms = [
    'feed-report-collection-view',
    'feed-report-collection-add',
    'feed-report-collection-edit',
    'feed-report-collection-delete'
]

// FEED REPORT
const feedReportPerms = [
    'feed-report-view',
    'feed-report-add',
    'feed-report-edit',
    'feed-report-delete'
]
const stockReportPerms = [
    'stock-report-view',
    'stock-report-add',
    'stock-report-edit',
    'stock-report-delete'
]

// BATCH COSTING SHEET
const batchCostingSheetPerms = [
    'batch-costing-sheet-view',
    'batch-costing-sheet-add',
    'batch-costing-sheet-edit',
    'batch-costing-sheet-delete'
]

// GROSS PROFIT
const grossProfitPerms = [
    'gross-profit-view',
    'gross-profit-add',
    'gross-profit-edit',
    'gross-profit-delete'
]

// DAY BOOK
const dayBookPerms = [
    'day-book-view',
    'day-book-add',
    'day-book-edit',
    'day-book-delete'
]

// INDIVIDUAL ACCESS CHECKS
const canStockReport = stockReportPerms.some(p => can(p))
const canBatchCostingSheet = batchCostingSheetPerms.some(p => can(p))
const canGrossProfit = grossProfitPerms.some(p => can(p))
const canDayBook = dayBookPerms.some(p => can(p))

// FINAL MENU ACCESS FLAG
const canReportMenu =
    canStockReport ||
    canBatchCostingSheet ||
    canGrossProfit ||
    canDayBook
// INDIVIDUAL ACCESS CHECKS
const canMedicineReport = medicineReportPerms.some(p => can(p))
const canFeedReportParameter = feedReportParameterPerms.some(p => can(p))
const canFeedReportCollection = feedReportCollectionPerms.some(p => can(p))
const canFeedReport = feedReportPerms.some(p => can(p))

// FINAL MENU ACCESS FLAG
const canDailyReportMenu =
    canMedicineReport ||
    canFeedReportParameter ||
    canFeedReportCollection ||
    canFeedReport


// INDIVIDUAL ACCESS CHECKS
const canHarvest = harvestPerms.some(p => can(p))
const canHarvestProductSale = harvestProductSalePerms.some(p => can(p))
// FINAL MENU ACCESS FLAG
const canHarvestMenu = canHarvest || canHarvestProductSale
const canSeeLoan = loanPerms.some(p => can(p))
const canSeeLoanPayment = loanPaymentPerms.some(p => can(p))
const canSaleInvoice = saleInvoicePerms.some(p => can(p))
const canSaleReturn = saleReturnPerms.some(p => can(p))
const canDueCollection = dueCollectionPerms.some(p => can(p))
const canSaleMenu = canSaleInvoice || canSaleReturn || canDueCollection
const canPurchaseInvoice = purchaseInvoicePerms.some(p => can(p))
const canPurchaseReturn = purchaseReturnPerms.some(p => can(p))
const canDuePayment = duePaymentPerms.some(p => can(p))
const canPurchaseMenu = canPurchaseInvoice || canPurchaseReturn || canDuePayment
const canIncomeVoucher = incomePerms.some(p => can(p))
const canIncomeCollection = incomePaymentPerms.some(p => can(p))
const canIncomeMenu = canIncomeVoucher || canIncomeCollection
const canExpenseVoucher = expensePerms.some(p => can(p))
const canExpensePayment = expensePaymentPerms.some(p => can(p))
const canExpenseReport = can('expense-view')
const canExpenseMenu = canExpenseVoucher || canExpensePayment || canExpenseReport
const canDamage = damagePerms.some(p => can(p))
const canHead = headPerms.some(p => can(p))
const canCashAccount = cashAccountPerms.some(p => can(p))
const canCashBook = cashBookPerms.some(p => can(p))
const canBank = bankPerms.some(p => can(p))
const canBankAccount = bankAccountPerms.some(p => can(p))
const canBankBook = bankBookPerms.some(p => can(p))
const canJournal = journalPerms.some(p => can(p))
const canInternalTransfer = internalTransferPerms.some(p => can(p))
const canTrialBalance = trialBalancePerms.some(p => can(p))
const canCashFlow = cashFlowPerms.some(p => can(p))
const canProfitLoss = profitLossPerms.some(p => can(p))
const canBalanceSheet = balanceSheetPerms.some(p => can(p))

// FINAL ACCOUNT MENU VISIBILITY
const canAccountMenu =
    canHead ||
    canCashAccount ||
    canCashBook ||
    canBank ||
    canBankAccount ||
    canBankBook ||
    canJournal ||
    canInternalTransfer ||
    canTrialBalance ||
    canCashFlow ||
    canProfitLoss ||
    canBalanceSheet

const canBasicSetup = basicSetupPerms.some(p => can(p))
const canPartyType = partyTypePerms.some(p => can(p))
const canParty = partyPerms.some(p => can(p))
const canPartyMenu = canPartyType || canParty;
// INDIVIDUAL ACCESS
const canShade = shadePerms.some(p => can(p))
const canShadeEquipment = shadeEquipmentPerms.some(p => can(p))
const canFieldOfficer = fieldOfficerPerms.some(p => can(p))
// FINAL MENU TO SHOW SHADE BLOCK
const canShadeMenu = canShade || canShadeEquipment || canFieldOfficer
const canHrMenu = hrPerms.some(p => can(p))
const canAttendanceMenu = attendancePerms.some(p => can(p))
// INDIVIDUAL ACCESS CHECKS
const canStore = storePerms.some(p => can(p))
const canStoreLog = storeLogPerms.some(p => can(p))
const canShadeStore = shadeStorePerms.some(p => can(p))
const canShadeStoreLog = shadeStoreLogPerms.some(p => can(p))
const canInvestment = investmentPerms.some(p => can(p))
const canFixedAssetType = fixedAssetTypePerms.some(p => can(p))
const canFixedAssetInvoice = fixedAssetInvoicePerms.some(p => can(p))
const canFixedAssetList = fixedAssetListPerms.some(p => can(p))
// FINAL MENU ACCESS FLAGS
const canStoreMenu = canStore || canStoreLog || canShadeStore || canShadeStoreLog
const canInvestmentMenu = canInvestment
const canFixedAssetMenu = canFixedAssetType || canFixedAssetInvoice || canFixedAssetList

// helper to check if current URL matches path
const isActive = (path) => page.url.startsWith(path)

// Purchase
const isPurchaseOpen = computed(() =>
    isActive('/purchase_invoices') ||
    isActive('/purchase-returns') ||
    isActive('/due-payment')
)

// Sale
const isSaleOpen = computed(() =>
    isActive('/sale_invoices') ||
    isActive('/sale-returns') ||
    isActive('/due-collection')
)

// Basic Setup
const isBasicSetupOpen = computed(() =>
    isActive('/currency') ||
    isActive('/dateformats') ||
    isActive('/languages') ||
    isActive('/timezones') ||
    isActive('/company-setup') ||
    isActive('/batches') ||
    isActive('/manufacturers') ||
    isActive('/units') ||
    isActive('/product-category') ||
    isActive('/products') ||
    isActive('/brands')
)

// Party
const isPartyOpen = computed(() =>
    isActive('/party-types') ||
    isActive('/parties') ||
    isActive('/party-ledger')
)

// Income
const isIncomeOpen = computed(() =>
    isActive('/income-vouchers') ||
    isActive('/income-collection')
)

// Expense
const isExpenseOpen = computed(() =>
    isActive('/expense-voucher') ||
    isActive('/expense-payment') ||
    isActive('/expense-report')
)

// Damage
const isDamageOpen = computed(() =>
    isActive('/damage')
)

// Settings
const isSettingsOpen = computed(() =>
    isActive('/roles') ||
    isActive('/role-permissions') ||
    isActive('/modules') ||
    isActive('/print-setup')
)

// Account
const isAccountOpen = computed(() =>
    isActive('/ac-heads') ||
    isActive('/ac-cash-account') ||
    isActive('/ac-cash-book') ||
    isActive('/banks') ||
    isActive('/bank-accounts') ||
    isActive('/bank-books') ||
    isActive('/transaction') ||
    isActive('/journal') ||
    isActive('/trial') ||
    isActive('/cash-flow') ||
    isActive('/profit-loss-statement') ||
    isActive('/balance-sheet')
)

// Shade
const isShadeOpen = computed(() =>
    isActive('/shades') ||
    isActive('/shade-equipments') ||
    isActive('/field_officers')
)

// HR
const isHrOpen = computed(() =>
    isActive('/hr/employees') ||
    isActive('/designations') ||
    isActive('/salary_setup/pay_advance') ||
    isActive('/salary_setup/monthly') ||
    isActive('/transportation-cost-setup')
)

// Attendance
const isAttendanceOpen = computed(() =>
    isActive('/attendence-types') ||
    isActive('/employee-daily-attendences')
)

// Store
const isStoreOpen = computed(() =>
    isActive('/stores') ||
    isActive('/store-logs') ||
    isActive('/shade-store') ||
    isActive('/shade-store-log')
)

// Investment
const isInvestmentOpen = computed(() =>
    isActive('/investments')
)

// Fixed Asset
const isFixedAssetOpen = computed(() =>
    isActive('/fixed-asset-types') ||
    isActive('/fixed-assets') ||
    isActive('/fixed-asset-list')
)

// Loan
const isLoanOpen = computed(() =>
    isActive('/loans') ||
    isActive('/loan-payments')
)

// Daily Report
const isDailyReportOpen = computed(() =>
    isActive('/medicine-reports') ||
    isActive('/feed-report-parameters') ||
    isActive('/feed-reports') ||
    isActive('/feed-combine-reports')
)

// Report
const isReportOpen = computed(() =>
    isActive('/stock-reports') ||
    isActive('/batch-costing-sheet') ||
    isActive('/gross-profit') ||
    isActive('/day-book') ||
    isActive('/cbf-report') ||
    isActive('/custom-report')
)

// Harvest
const isHarvestOpen = computed(() =>
    isActive('/egg-collections') ||
    isActive('/egg-sales')
)

const { locale } = useI18n();

function changeLang(lang) {
    locale.value = lang;
    localStorage.setItem('locale', lang);
}

function logout() {
    router.post(route('logout'));
}

let menuManager = null;

onMounted(() => {
    menuManager = new MenuManager();
    const html = document.documentElement;
    if (!html.getAttribute('data-nav-layout')) {
        html.setAttribute('data-nav-layout', 'vertical');
    }
    if (!html.getAttribute('data-nav-style')) {
        html.setAttribute('data-nav-style', 'menu-click');
    }
});

const isDark = ref(localStorage.getItem('layout-theme') === 'dark');

function toggleDarkMode() {
    isDark.value = !isDark.value;
    const html = document.documentElement;

    if (isDark.value) {
        html.classList.add('dark');
        html.setAttribute('data-menu-styles', 'dark');
        localStorage.setItem('layout-theme', 'dark');
        localStorage.setItem('ynexdarktheme', 'true');
        localStorage.setItem('ynexMenu', 'dark');
        localStorage.setItem('ynexHeader', 'dark');
        localStorage.setItem('hs_theme', 'dark');
    } else {
        html.classList.remove('dark');
        html.setAttribute('data-menu-styles', 'light');
        localStorage.removeItem('layout-theme');
        localStorage.removeItem('ynexdarktheme');
        localStorage.setItem('ynexMenu', 'light');
        localStorage.setItem('ynexHeader', 'light');
        localStorage.setItem('hs_theme', 'light');
    }
}

function toggleFullscreen() {
    if (!document.fullscreenElement) {
        document.documentElement.requestFullscreen();
    } else {
        document.exitFullscreen();
    }
}
</script>

<style scoped>
.app-header {
    /*flex-shrink: 0;*/
    position: sticky;
    top: 0;
    /*z-index: 50;*/
}

.overbody {
    overflow-y: auto;
    max-height: calc(100vh);
    scrollbar-width: thin;
    scrollbar-color: #a0aec0 #f1f1f1;
}



.overbody::-webkit-scrollbar {
    width: 8px;
}

.overbody::-webkit-scrollbar-track {
    background: #f1f1f1;
    border-radius: 10px;
}

.overbody::-webkit-scrollbar-thumb {
    background-color: #a0aec0;
    border-radius: 10px;
    transition: background-color 0.3s ease;
}

.overbody::-webkit-scrollbar-thumb:hover {
    background-color: #718096;
}


.dark .overbody::-webkit-scrollbar-track {
    background: #1e293b;
}

.dark .overbody::-webkit-scrollbar-thumb {
    background-color: #475569;
}

.dark .overbody::-webkit-scrollbar-thumb:hover {
    background-color: #64748b;
}

@media print {
    .overbody {
        overflow: visible !important;
        /* remove scroll */
        max-height: auto !important;
        /* allow full content */
    }

    /* Optional: hide any scrollbar styling */
    .overbody::-webkit-scrollbar {
        display: none !important;
    }
}

.main-menu-background {
    /* background-image: url('../../../public/assets/css/images/left_menu_bg.png'); path to your image */
    /* background: #F2EEFC; */
    /*background: #fff;*/
    background-size: cover;
    /* cover the entire area */
    background-repeat: no-repeat;
    /* prevent tiling */
    background-position: center;
    /* center the image */
    list-style: none;
    /* remove default bullets */
}

/* Reinforce no-print behavior for header, sidebar, and footer */
@media print {

    .no-print,
    .no-print * {
        display: none !important;
    }

    .app-header,
    .app-sidebar,
    .footer {
        display: none !important;
    }

    .main-content {
        margin: 0 !important;
        padding: 0 !important;
    }

    .content {
        margin-top: 0px !important;
    }
}

.main-sidebar {
    overflow-y: auto;
    /* enable scrolling */
    scrollbar-width: none;
    /* Firefox */
    -ms-overflow-style: none;
    /* IE and Edge */
}

.main-sidebar::-webkit-scrollbar {
    display: none;
    /* Chrome, Safari, Opera */
}



:is(.dark) {

    :deep(.multiselect__input),
    :deep(.multiselect__single),
    :deep(.multiselect__tags),
    :deep(.multiselect__content-wrapper) {
        background-color: #2B2E31 !important;
        border: 1px solid #333333 !important;
        color: white !important;
        height: 40px;
        border-radius: 0rem;
    }
}
</style>
