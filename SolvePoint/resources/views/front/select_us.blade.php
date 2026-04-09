@extends('front.layouts.master')
@section('main_content')
<!--==============================
Breadcrumb Area
==============================-->
<section class="breadcrumb__area fix" data-background="{{ asset('uploads/'.$global_setting->banner) }}">
    <div class="breadcrumb__bg-shape"></div>
    <div class="container">
        <div class="row">
            <div class="col-xl-12 d-flex justify-content-center">
                <div class="breadcrumb__content">
                    <h3 class="title">Select user</h3>
                </div>
            </div>
            <div class="col-xl-12 d-flex justify-content-center">
                <div class="breadcrumb-wrap">
                    <nav class="breadcrumb">
                        <span property="itemListElement" typeof="ListItem">
                            <a href="{{ url('/') }}">{{ __('Home') }}</a>
                        </span>
                        <span class="breadcrumb-separator">/</span>
                        <span property="itemListElement" typeof="ListItem"><a>Select user</a></span>
                    </nav>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- breadcrumb-area-end -->


<!--==============================
Select user Area
==============================-->
   <div class="page-content py-5">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="fw-bold">Welcome to Our Platform</h2>
            <p class="text-muted">Choose your path to get started</p>
        </div>

        <div class="row justify-content-center">
            <div class="col-md-5 mb-4">
                <div class="card modern-card border-0 h-100">
                    <div class="card-body p-5 text-center">
                        <div class="icon-wrapper mb-4 customer-icon">
                            <i class="fas fa-user-circle fa-3x"></i>
                        </div>
                        <h3 class="fw-bold mb-2">Customer</h3>
                        <p class="text-muted mb-4">I want to find and hire professional handymen.</p>

                        <div class="d-grid gap-3">
                            <a href="" class="btn btn-primary btn-lg shadow-sm">Login</a>
                            <a href="" class="btn btn-light btn-lg border">Create Account</a>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-5 mb-4">
                <div class="card modern-card border-0 h-100">
                    <div class="card-body p-5 text-center">
                        <div class="icon-wrapper mb-4 handyman-icon">
                            <i class="fas fa-briefcase fa-3x"></i>
                        </div>
                        <h3 class="fw-bold mb-2">Handyman</h3>
                        <p class="text-muted mb-4">I want to offer my services and find new jobs.</p>

                        <div class="d-grid gap-3">
                            <a href="{{ route('handyman_login') }}" class="btn btn-success btn-lg shadow-sm">Login</a>
                            <a href="{{ route('handyman_registration') }}" class="btn btn-light btn-lg border">Join as Pro</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!--======== / Select user Section ========-->

@endsection
