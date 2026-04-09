@extends('front.layouts.master')
@section('main_content')
    <!--==============================
        Breadcrumb Area
        ==============================-->
    <section class="breadcrumb__area fix" data-background="{{ asset('uploads/' . $global_setting->banner) }}">
        <div class="breadcrumb__bg-shape"></div>
        <div class="container">
            <div class="row">
                <div class="col-xl-12 d-flex justify-content-center">
                    <div class="breadcrumb__content">
                        <h3 class="title">Handyman registration</h3>
                    </div>
                </div>
                <div class="col-xl-12 d-flex justify-content-center">
                    <div class="breadcrumb-wrap">
                        <nav class="breadcrumb">
                            <span property="itemListElement" typeof="ListItem">
                                <a href="{{ url('/') }}">{{ __('Home') }}</a>
                            </span>
                            <span class="breadcrumb-separator">/</span>
                            <span property="itemListElement" typeof="ListItem"><a>Handyman registration</a></span>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- breadcrumb-area-end -->


    <!--==============================
        Handyman registration Area
        ==============================-->
    <div class="page-content py-5 pb-0 bg-light-soft">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-xl-6 col-lg-8 col-md-10 col-sm-12">
                    <div class="registration-card">
                        <div class="text-center mb-4">
                            <h2 class="fw-bold text-dark">Create Account</h2>
                            <p class="text-muted">Join our network of professional Handyman's</p>
                        </div>

                        <form action="{{ route('handyman_registration') }}" method="post" enctype="multipart/form-data">
                            @csrf
                            <div class="row">
                                <div class="col-md-12 mb-4">
                                    <label class="form-label fw-semibold">Full Name</label>
                                    <input type="text" name="name" class="form-control custom-input"
                                        placeholder="e.g. John Doe">
                                </div>

                                <div class="col-md-12 mb-4">
                                    <label class="form-label fw-semibold">Email Address</label>
                                    <input type="email" name="email" class="form-control custom-input"
                                        placeholder="name@company.com">
                                </div>

                                <div class="col-md-12 mb-4">
                                    <label for="">{{ __('Category') }}</label>
                                    <select name="handyman_category_id" class="form-select">
                                        @foreach ($handymen_category as $handyman_category)
                                            <option value="{{ $handyman_category->id }}"
                                                {{ old('handyman_category_id') == $handyman_category->id ? 'selected' : '' }}>
                                                {{ $handyman_category->name }}</option>
                                        @endforeach
                                    </select>
                                </div>
                                <div class="col-md-6 mb-4">
                                    <label class="form-label fw-semibold">Password</label>
                                    <input type="password" name="password" class="form-control custom-input"
                                        placeholder="••••••••">
                                </div>
                                <div class="col-md-6 mb-4">
                                    <label class="form-label fw-semibold">Confirm Password</label>
                                    <input type="password" name="confirm_password" class="form-control custom-input"
                                        placeholder="••••••••">
                                </div>

                                <div class="col-md-12 mt-2 mb-4">
                                    <button type="submit" class="btn btn-primary w-100 py-3 fw-bold shadow-sm">
                                        Create Account
                                    </button>
                                </div>

                                <div class="col-md-12 text-center">
                                    <span class="text-muted">Existing Agent?</span>
                                    <a href="{{ route('handyman_login') }}" class="login-link-modern ms-1">
                                        Login Now
                                    </a>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <style>

    </style>
    <!--======== / Handyman registration Section ========-->
@endsection
