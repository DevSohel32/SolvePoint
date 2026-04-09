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
                        <h3 class="title">Handyman Login</h3>
                    </div>
                </div>
                <div class="col-xl-12 d-flex justify-content-center">
                    <div class="breadcrumb-wrap">
                        <nav class="breadcrumb">
                            <span property="itemListElement" typeof="ListItem">
                                <a href="{{ url('/') }}">{{ __('Home') }}</a>
                            </span>
                            <span class="breadcrumb-separator">/</span>
                            <span property="itemListElement" typeof="ListItem"><a>Handyman Login</a></span>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- breadcrumb-area-end -->


    <!--==============================
    Handyman Login Area
    ==============================-->
    <div class="login-content pt-5 mb-0 bg-light-soft">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-xl-5 col-lg-6 col-md-8 col-sm-10 mb-5">
                <div class="registration-card shadow-lg border-0">
                    <div class="text-center mb-4">
                        <h2 class="fw-bold text-dark">Login</h2>
                        <p class="text-muted">Welcome back! Please login to your account.</p>
                    </div>

                    <form action="{{ route('handyman_login_submit') }}" method="post">
                        @csrf
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Email Address</label>
                            <input type="email" name="email" class="form-control custom-input" placeholder="name@company.com">
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-semibold">Password</label>
                            <input type="password" name="password" class="form-control custom-input" placeholder="••••••••">
                        </div>

                        <div class="mb-4">
                            <button type="submit" class="btn btn-primary w-100 py-3 fw-bold">
                                Login Now
                            </button>
                        </div>

                        <div class="text-center">
                            <span class="text-muted">Do not have an account?</span>
                            <a href="{{ route('handyman_registration') }}" class="text-success fw-bold text-decoration-none ms-1">
                               Register Now
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
    <!--======== / Handyman Login Section ========-->
@endsection
