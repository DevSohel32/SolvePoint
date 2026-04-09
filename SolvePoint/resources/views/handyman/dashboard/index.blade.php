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
                        <h3 class="title">Handyman Dashboard</h3>
                    </div>
                </div>
                <div class="col-xl-12 d-flex justify-content-center">
                    <div class="breadcrumb-wrap">
                        <nav class="breadcrumb">
                            <span property="itemListElement" typeof="ListItem">
                                <a href="{{ url('/') }}">{{ __('Home') }}</a>
                            </span>
                            <span class="breadcrumb-separator">/</span>
                            <span property="itemListElement" typeof="ListItem"><a>Handyman Dashboard</a></span>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- breadcrumb-area-end -->


    <!--==============================
        Handyman Dashboard user Area
        ==============================-->
    <section class="page-content py-5">
        <div class="container">
            <div class="row handy-dashboard g-4">
                <div class="col-md-3">
                    <div class="handy-sidebar card shadow-sm">
                        @include('handyman.sidebar.index')
                    </div>
                </div>

                <div class="col-md-9">
                    <h3 class="mb-4">Welcome to Dashboard</h3>
                    <div class="table-responsive mb-4">
                        <table class="table table-bordered align-middle">
                            <tr>
                                <td style="width: 200px;"><strong>Listing Status</strong></td>
                                <td>

                                    @if (Auth::guard('handyman')->user()->status == 0)
                                        <span class="text-success fw-bold">Pending</span>
                                    @elseif (Auth::guard('handyman')->user()->status == 1)
                                        <span class="text-success fw-bold">Active</span>
                                    @else
                                        <span class="text-success fw-bold">Suspended</span>
                                    @endif
                                </td>
                            </tr>
                        </table>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-bordered align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th style="width: 200px;">Field</th>
                                    <th>Details</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>Photo</td>
                                    <td>
                                        <img src="{{ asset('uploads/' . Auth::guard('handyman')->user()->photo) }}"
                                            alt="{{ Auth::guard('handyman')->user()->name }}" class="img-thumbnail"
                                            style="max-width: 200px;">
                                    </td>
                                </tr>
                                <tr>
                                    <td>Name</td>
                                    <td>{{ Auth::guard('handyman')->user()->name }}</td>
                                </tr>
                                <tr>
                                    <td>Hourly Rate</td>
                                    <td>$ {{ Auth::guard('handyman')->user()->rate_per_hour ?? 0 }}</td>
                                </tr>
                                <tr>
                                    <td>Age</td>
                                    <td>{{ Auth::guard('handyman')->user()->age ?? "N/A" }}</td>
                                </tr>
                                <tr>
                                    <td>Years of Experience</td>
                                    <td>{{ Auth::guard('handyman')->user()->year_of_experience ?? "N/A" }}</td>
                                </tr>
                                <tr>
                                    <td>Start Date</td>
                                    <td>{{ Auth::guard('handyman')->user()->created_at->format('d M, Y')}}</td>
                                </tr>
                                <tr>
                                    <td>Projects Completed</td>
                                    <td>{{ Auth::guard('handyman')->user()->project_completed ?? "N/A" }}</td>
                                </tr>
                                <tr>
                                    <td>Address</td>
                                    <td>{{ Auth::guard('handyman')->user()->address ?? "N/A" }}</td>
                                </tr>
                                <tr>
                                    <td>Email Address</td>
                                    <td>{{ Auth::guard('handyman')->user()->email}}</td>
                                </tr>
                                <tr>
                                    <td>Phone</td>
                                    <td>{{ Auth::guard('handyman')->user()->phone ?? "N/A" }}</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!--======== / Handyman Dashboard Section ========-->
@endsection
