<template>
     <header class="app-header">
      <nav class="main-header !h-[3.75rem]" aria-label="Global">
        <div class="main-header-container ps-[0.725rem] pe-[1rem] ">

          <div class="header-content-left">
            <!-- Start::header-element -->
            <div class="header-element">
              <div class="horizontal-logo">
                <a href="index.html" class="header-logo">
                  <img src="" alt="logo" class="desktop-logo">

                </a>
              </div>
            </div>
            <!-- End::header-element -->
            <!-- Start::header-element -->
            <div class="header-element md:px-[0.325rem] !items-center">

              <a aria-label="Hide Sidebar"
                class="sidemenu-toggle animated-arrow  hor-toggle horizontal-navtoggle inline-flex items-center"
                href="javascript:void(0);"><span></span></a>

            </div>
            <!-- End::header-element -->
          </div>



          <div class="header-content-right">

            <!--<div class="header-element py-[1rem] md:px-[0.65rem] px-2 header-search">
              <button aria-label="button" type="button" data-hs-overlay="#search-modal"
                class="inline-flex flex-shrink-0 justify-center items-center gap-2  rounded-full font-medium focus:ring-offset-0 focus:ring-offset-white transition-all text-xs dark:bg-bgdark dark:hover:bg-black/20 dark:text-[#8c9097] dark:text-white/50 dark:hover:text-white dark:focus:ring-white/10 dark:focus:ring-offset-white/10">
                <i class="bx bx-search-alt-2 header-link-icon"></i>
              </button>
            </div>-->
            <!--<div
              class="header-element py-[1rem] md:px-[0.65rem] px-2  header-country hs-dropdown ti-dropdown  hidden sm:block [--placement:bottom-right] rtl:[--placement:bottom-left]">
              <button id="dropdown-flag" type="button"
                class="hs-dropdown-toggle ti-dropdown-toggle !p-0 flex-shrink-0  !border-0 !rounded-full !shadow-none">
                <img src="" alt="flag-img" class="h-[1.25rem] w-[1.25rem] rounded-full">
              </button>

              <div class="hs-dropdown-menu ti-dropdown-menu min-w-[10rem] hidden !-mt-3"
                aria-labelledby="dropdown-flag">
                <div class="ti-dropdown-divider divide-y divide-gray-200 dark:divide-white/10">
                  <div class="py-2 first:pt-0 last:pb-0">
                    <div class="ti-dropdown-item !p-[0.65rem] ">
                      <div class="flex items-center space-x-2 rtl:space-x-reverse w-full">
                        <div class="h-[1.375rem] flex items-center w-[1.375rem] rounded-full">
                          <img src="" alt="flag-img" class="h-[1rem] w-[1rem] rounded-full">
                        </div>
                        <div>
                          <p class="!text-[0.8125rem] font-medium">
                            English
                          </p>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>-->
            <!-- end header country -->
            <!--<div class="header-element header-fullscreen py-[1rem] md:px-[0.65rem] px-2">
              <MyDropdown align="right" width="48">
                <template #trigger>
                  <span class="inline-flex rounded-md">
                    <button type="button"
                      class="inline-flex items-center rounded-md border border-transparent bg-white px-3 py-2 text-sm font-medium leading-4 text-gray-500 transition duration-150 ease-in-out hover:text-gray-700 focus:outline-none">
                      iiiii

                    </button>
                  </span>
                </template>

<template #content>
                  <div class="box">

                    srg,ps[kgposdkjfols;mdf;lsdjpof]
                  </div>
                </template>
</MyDropdown>
</div>-->
            <!-- light and dark theme -->
            <div
              class="header-element header-theme-mode hidden !items-center sm:block !py-[1rem] md:!px-[0.65rem] px-2">
              <a aria-label="anchor" @click="toggleDarkMode"
                class="flex hs-dark-mode group flex-shrink-0 justify-center items-center gap-2  rounded-full font-medium transition-all text-xs dark:bg-bgdark dark:hover:bg-black/20 dark:text-[#8c9097] dark:text-white/50 dark:hover:text-white dark:focus:ring-white/10 dark:focus:ring-offset-white/10"
                href="javascript:void(0);">
                <i v-if="isDark" class="bx bx-moon header-link-icon"></i>
                <i v-if="!isDark" class="bx bx-sun header-link-icon"></i>
              </a>
            </div>
            <!-- End light and dark theme -->

            <!--End Header cart item  -->


            <!-- Fullscreen -->
            <div class="header-element header-fullscreen py-[1rem] md:px-[0.65rem] px-2">
              <!-- Start::header-link -->
              <a aria-label="anchor" @click="toggleFullscreen" href="javascript:void(0);"
                class="inline-flex flex-shrink-0 justify-center items-center gap-2  !rounded-full font-medium dark:hover:bg-black/20 dark:text-[#8c9097] dark:text-white/50 dark:hover:text-white dark:focus:ring-white/10 dark:focus:ring-offset-white/10">
                <i class="bx bx-fullscreen full-screen-open header-link-icon"></i>
                <i class="bx bx-exit-fullscreen full-screen-close header-link-icon hidden"></i>
              </a>
              <!-- End::header-link -->
            </div>
            <!-- End Full screen -->

            <!-- Header Profile -->
            <!--<div
              class="header-element md:!px-[0.65rem] px-2 hs-dropdown !items-center ti-dropdown [--placement:bottom-left]">

              <button id="dropdown-profile" type="button"
                class="hs-dropdown-toggle ti-dropdown-toggle !gap-2 !p-0 flex-shrink-0 sm:me-2 me-0 !rounded-full !shadow-none text-xs align-middle !border-0 !shadow-transparent ">
                <img class="inline-block rounded-full " src="" width="32" height="32">
              </button>
              <div class="md:block hidden dropdown-profile">
                <p class="font-semibold mb-0 leading-none text-[#536485] text-[0.813rem] ">Json Taylor</p>
                <span class="opacity-[0.7] font-normal text-[#536485] block text-[0.6875rem] ">Web Designer</span>
              </div>

              <div
                class="hs-dropdown-menu ti-dropdown-menu !-mt-3 border-0 w-[11rem] !p-0 border-defaultborder hidden main-header-dropdown  pt-0 overflow-hidden header-profile-dropdown dropdown-menu-end"
                aria-labelledby="dropdown-profile">

                <ul class="text-defaulttextcolor font-medium dark:text-[#8c9097] dark:text-white/50">
                  <li>
                    <a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0  !p-[0.65rem] !inline-flex"
                      href="profile.html">
                      <i class="ti ti-user-circle text-[1.125rem] me-2 opacity-[0.7]"></i>Profile
                    </a>
                  </li>
                  <li>
                    <a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0  !p-[0.65rem] !inline-flex"
                      href="mail.html"><i class="ti ti-inbox text-[1.125rem] me-2 opacity-[0.7]"></i>Inbox <span
                        class="!py-1 !px-[0.45rem] !font-semibold !rounded-sm text-success text-[0.75em] bg-success/10 ms-auto">25</span>
                    </a>
                  </li>
                  <li><a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0 !p-[0.65rem] !inline-flex"
                      href="todo.html"><i class="ti ti-clipboard-check text-[1.125rem] me-2 opacity-[0.7]"></i>Task
                      Manager</a></li>
                  <li><a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0 !p-[0.65rem] !inline-flex"
                      href="mail-settings.html"><i
                        class="ti ti-adjustments-horizontal text-[1.125rem] me-2 opacity-[0.7]"></i>Settings</a></li>
                  <li><a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0 !p-[0.65rem] !inline-flex "
                      href="javascript:void(0);"><i class="ti ti-wallet text-[1.125rem] me-2 opacity-[0.7]"></i>Bal:
                      $7,12,950</a></li>
                  <li><a class="w-full ti-dropdown-item !text-[0.8125rem] !p-[0.65rem] !gap-x-0 !inline-flex"
                      href="chat.html"><i class="ti ti-headset text-[1.125rem] me-2 opacity-[0.7]"></i>Support</a></li>
                  <li><a class="w-full ti-dropdown-item !text-[0.8125rem] !p-[0.65rem] !gap-x-0 !inline-flex"
                      href="sign-in-cover.html"><i class="ti ti-logout text-[1.125rem] me-2 opacity-[0.7]"></i>Log
                      Out</a></li>
                </ul>
              </div>
            </div>-->
            <div
              class="header-element md:!px-[0.65rem] px-2 hs-dropdown !items-center ti-dropdown [--placement:bottom-left]">
              <MyDropdown align="right" width="48">
                <template #trigger>
                  <div
                    class="header-element md:!px-[0.65rem] px-2 hs-dropdown !items-center ti-dropdown [--placement:bottom-left]">
                    <button id="dropdown-profile" type="button"
                      class="hs-dropdown-toggle ti-dropdown-toggle !gap-2 !p-0 flex-shrink-0 sm:me-2 me-0 !rounded-full !shadow-none text-xs align-middle !border-0 !shadow-transparent ">
                      <img class="inline-block rounded-full " src="" width="32" height="32">
                    </button>
                    <div class="md:block hidden dropdown-profile">
                      <p class="font-semibold mb-0 leading-none text-[#536485] text-[0.813rem] "> {{ $page.props.auth.user.name }}</p>
                      <span class="opacity-[0.7] font-normal text-[#536485] block text-[0.6875rem] ">Role</span>
                    </div>
                  </div>
                </template>

                <template #content>
                  <div class="box">

                    <div class="ti-dropdown-divider divide-y divide-gray-200 dark:divide-white/10">
                      <ul class="text-defaulttextcolor font-medium dark:text-[#8c9097] dark:text-white/50">
                        <li>
                          <a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0  !p-[0.65rem] !inline-flex"
                            href="profile.html">
                            <i class="ti ti-user-circle text-[1.125rem] me-2 opacity-[0.7]"></i>Profile
                          </a>
                        </li>
                        <li>
                          <a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0  !p-[0.65rem] !inline-flex"
                            href="mail.html"><i class="ti ti-inbox text-[1.125rem] me-2 opacity-[0.7]"></i>Inbox <span
                              class="!py-1 !px-[0.45rem] !font-semibold !rounded-sm text-success text-[0.75em] bg-success/10 ms-auto">25</span>
                          </a>
                        </li>
                        <li><a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0 !p-[0.65rem] !inline-flex"
                            href="todo.html"><i
                              class="ti ti-clipboard-check text-[1.125rem] me-2 opacity-[0.7]"></i>Task
                            Manager</a></li>
                        <li><a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0 !p-[0.65rem] !inline-flex"
                            href="mail-settings.html"><i
                              class="ti ti-adjustments-horizontal text-[1.125rem] me-2 opacity-[0.7]"></i>Settings</a>
                        </li>
                        <li><a class="w-full ti-dropdown-item !text-[0.8125rem] !gap-x-0 !p-[0.65rem] !inline-flex "
                            href="javascript:void(0);"><i
                              class="ti ti-wallet text-[1.125rem] me-2 opacity-[0.7]"></i>Bal:
                            $7,12,950</a></li>
                        <li><a class="w-full ti-dropdown-item !text-[0.8125rem] !p-[0.65rem] !gap-x-0 !inline-flex"
                            href="chat.html"><i class="ti ti-headset text-[1.125rem] me-2 opacity-[0.7]"></i>Support</a>
                        </li>
                        <li>
                          <a href="#" @click.prevent="logout"
                            class="w-full ti-dropdown-item !text-[0.8125rem] !p-[0.65rem] !gap-x-0 !inline-flex">
                            <i class="ti ti-logout text-[1.125rem] me-2 opacity-[0.7]"></i>
                            Log Out
                          </a>
                        </li>
                      </ul>
                    </div>

                  </div>
                </template>
              </MyDropdown>
            </div>
            <!-- End Header Profile -->

            <!-- End::header-element -->
          </div>
        </div>
      </nav>
    </header>

</template>

<script setup>
import { ref } from 'vue'
import { Link } from '@inertiajs/vue3'

</script>

<style scoped>

</style>
