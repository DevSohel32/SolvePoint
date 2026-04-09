<div class="main-sidebar">
    <aside id="sidebar-wrapper">
        <div class="sidebar-brand">
            <a href="{{ route('admin_dashboard') }}">
                <img src="{{ asset('uploads/' . $global_setting->logo) }}" alt="Logo">
            </a>
        </div>
        <div class="sidebar-brand sidebar-brand-sm">
            <a href="{{ route('admin_dashboard') }}">
                <img src="{{ asset('uploads/' . $global_setting->favicon) }}" alt="Logo">
            </a>
        </div>

        <ul class="sidebar-menu">

            <li class="{{ Request::is('admin/dashboard') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_dashboard') }}"> <i class="fas fa-home"></i>
                    <span>{{ __('Dashboard') }}</span></a> </li>

            <li class="{{ Request::is('admin/setting/index') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_setting_index') }}"><i class="fas fa-cog"></i>
                    <span>{{ __('Website Setting') }}</span></a></li>

            <li class="{{ Request::is('admin/page-item/index') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_page_item_index') }}"><i class="fas fa-wrench"></i>
                    <span>{{ __('Page Setting') }}</span></a></li>

            <li class="{{ Request::is('admin/translation/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_translation_index') }}"><i class="fas fa-language"></i>
                    <span>{{ __('Translation') }}</span></a></li>

            <li class="{{ Request::is('admin/menu/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_menu_index') }}"><i class="fas fa-bars"></i>
                    <span>{{ __('Menu') }}</span></a></li>

            <li class="{{ Request::is('admin/slider/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_slider_index') }}"><i class="fas fa-sliders-h"></i>
                    <span>{{ __('Sliders') }}</span></a></li>

            <li
                class="nav-item dropdown {{ Request::is('admin/post/*') || Request::is('admin/post-category/*') ? 'active' : '' }}">
                <a href="#" class="nav-link gap-1 has-dropdown"><i class="fa-regular fa-paste"></i><span>{{ __('Post
                        Section') }}</span></a>
                <ul class="dropdown-menu">

                    <li class="{{ Request::is('admin/post/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                            href="{{ route('admin_post_index') }}"><i class="fa-solid fa-clone"></i>
                            <span>{{ __('Posts') }}</span></a></li>

                    <li class="{{ Request::is('admin/post-category/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                            href="{{ route('admin_post_category_index') }}"><i class="fa-solid fa-cube"></i>
                            <span>{{ __('Category') }}</span></a></li>

                </ul>
            </li>

            <li class="{{ Request::is('admin/comments') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_comment') }}"><i class="far fa-comment"></i>
                    <span>{{ __('Comments') }}</span></a></li>

            <li class="{{ Request::is('admin/replies') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_reply') }}"><i class="fas fa-reply"></i>
                    <span>{{ __('Replies') }}</span></a></li>

            <li
                class="nav-item dropdown {{ Request::is('admin/service-category/*') || Request::is('admin/service/*') ? 'active' : '' }}">
                <a href="#" class="nav-link gap-1 has-dropdown"><i class="fa-solid fa-headset"></i><span>{{ __('Service
                        Section') }}</span></a>
                <ul class="dropdown-menu">
                    <li class="{{ Request::is('admin/service/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                            href="{{ route('admin_service_index') }}"><i class="fas fa-window-restore"></i>
                            <span>{{ __('Services') }}</span></a></li>
                    <li class="{{ Request::is('admin/service-category/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                            href="{{ route('admin_service_category_index') }}"><i class="fa-solid fa-cube"></i>
                            <span>{{ __('Category') }}</span></a></li>
                </ul>
            </li>

            <li class="{{ Request::is('admin/project/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_project_index') }}"><i class="fas fa-th-large"></i>
                    <span>{{ __('Projects') }}</span></a></li>

            <li class="nav-item dropdown {{ Request::is('admin/handymen/*')||Request::is('admin/handyman-category/*') ? 'active' : '' }}">
                <a href="#" class="nav-link gap-1 has-dropdown"><i
                        class="fa-solid fa-people-group"></i><span>{{ __('Handyman Section') }}</span></a>
                <ul class="dropdown-menu">
                    <li class="{{ Request::is('admin/handymen/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                            href="{{ route('admin_handymen_index') }}"><i class="fas fa-users"></i>
                            <span>{{ __('Handymen') }}</span></a></li>

                    <li class="{{ Request::is('admin/handyman-category/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                            href="{{ route('admin_handyman_category_index') }}"><i class="fa-solid fa-cube"></i>
                            <span>{{ __('Category') }}</span></a></li>
                </ul>
            </li>

















            <li class="{{ Request::is('admin/feature/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_feature_index') }}"><i class="fas fa-share-alt"></i>
                    <span>{{ __('Features') }}</span></a></li>

            <li class="{{ Request::is('admin/testimonial/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_testimonial_index') }}"><i class="fas fa-table"></i>
                    <span>{{ __('Testimonials') }}</span></a></li>

            <li class="{{ Request::is('admin/faq/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_faq_index') }}"><i class="fas fa-random"></i>
                    <span>{{ __('FAQ') }}</span></a></li>

            <li class="{{ Request::is('admin/package/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_package_index') }}"><i class="fas fa-network-wired"></i>
                    <span>{{ __('Packages') }}</span></a></li>


            <li class="{{ Request::is('admin/subscriber/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_subscriber_index') }}"><i class="fas fa-user-cog"></i>
                    <span>{{ __('Subscribers') }}</span></a></li>

            <li class="{{ Request::is('admin/photo/*') ? 'active' : '' }}"><a class="nav-link gap-1"
                    href="{{ route('admin_photo_index') }}"><i class="fas fa-image"></i>
                    <span>{{ __('Photo Gallery') }}</span></a></li>


        </ul>
    </aside>
</div>
