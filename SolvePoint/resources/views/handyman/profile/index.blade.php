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

               <div class="col-md-9 handyman_profile">
                        <ul class="nav nav-tabs mb-4" id="profileTab" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="info-tab" data-bs-toggle="tab"
                                    data-bs-target="#info" type="button" role="tab">Information</button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="photo-tab" data-bs-toggle="tab" data-bs-target="#photo"
                                    type="button" role="tab">Photo</button>
                            </li>
                               <li class="nav-item" role="presentation">
                                <button class="nav-link" id="password-tab" data-bs-toggle="tab"
                                    data-bs-target="#password" type="button" role="tab">Password</button>
                            </li>
                        </ul>

                        <div class="tab-content card p-4 shadow-sm">
                            <div class="tab-pane fade show active" id="info" role="tabpanel">
                                <form action="{{ route('profile_submit') }}" method="post" accept-charset="utf-8">
                                    @csrf
                                    <div class="mb-3">
                                        <label class="form-label fw-bold">Name</label>
                                        <input type="text" class="form-control" name="name"
                                            value="{{Auth::guard('handyman')->user()->name}}">
                                    </div>

                                    <div class="row">
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label">Hourly Rate</label>
                                            <input type="text" class="form-control" name="rate_per_hour"
                                                value="{{Auth::guard('handyman')->user()->rate_per_hour ?? 0 }}">
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label">Age</label>
                                            <input type="text" class="form-control" name="age"
                                                value="{{Auth::guard('handyman')->user()->age ?? "N/A" }}">
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label">Years of Experience</label>
                                            <input type="text" class="form-control"
                                                name="year_of_experience" value="{{Auth::guard('handyman')->user()->year_of_experience ?? "N/A" }}">
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Start Date</label>
                                            <input type="text" class="form-control" name="handyman_start_date"
                                                value="{{ Auth::guard('handyman')->user()->created_at->format('d M, Y') }}" disabled>
                                                  <small class="text-danger">( You cannot change it )</small>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Projects Completed</label>
                                            <input type="text" class="form-control"
                                                name="project_completed" value="{{Auth::guard('handyman')->user()->project_completed ?? "N/A" }}">
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">Address</label>
                                        <textarea name="address" class="form-control" rows="3">{{Auth::guard('handyman')->user()->address ?? "N/A" }}</textarea>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label">Email Address</label>
                                            <input type="email" class="form-control" value="{{ Auth::guard('handyman')->user()->email}}"
                                                disabled>
                                            <small class="text-danger">( You cannot change it )</small>
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label">Phone</label>
                                            <input type="text" class="form-control" name="phone"
                                                value="{{ Auth::guard('handyman')->user()->phone}}">
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label">Instagram</label>
                                            <input type="text" class="form-control" name="instagram"
                                                value="{{ Auth::guard('handyman')->user()->instagram}}">
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label">Facebook</label>
                                            <input type="text" class="form-control" name="facebook"
                                                value="{{ Auth::guard('handyman')->user()->facebook}}">
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label">Linkedin</label>
                                            <input type="text" class="form-control" name="linkedin"
                                                value="{{ Auth::guard('handyman')->user()->linkedin}}">
                                        </div>
                                        <div class="col-md-4 mb-3">
                                            <label class="form-label">Twitter</label>
                                            <input type="text" class="form-control" name="twitter"
                                                value="{{ Auth::guard('handyman')->user()->twitter}}">
                                        </div>

                                    </div>

                                    <div class="col-md-12 mb-4">
                                    <label for="">{{ __('Category') }}</label>
                                    <select name="handyman_category_id" class="form-select">
                                        @foreach ($handymen_category as $handyman_category)
                                            <option value="{{ $handyman_category->id }}"
                                                {{Auth::guard('handyman')->user()->handyman_category_id == $handyman_category->id ? 'selected' : '' }}>
                                                {{ $handyman_category->name }}</option>
                                        @endforeach
                                    </select>
                                </div>
                                    <button class="btn btn-primary" name="form1" type="submit">Update
                                        Information</button>
                                </form>
                            </div>
                            <div class="tab-pane fade" id="photo" role="tabpanel">
                                <form action="{{ route('profile_photo') }}" enctype="multipart/form-data" method="post">
                                    @csrf
                                    <div class="mb-3">
                                        <label class="form-label d-block">Existing Photo</label>
                                        <img  src="{{ asset('uploads/' . Auth::guard('handyman')->user()->photo) }}"
                                            alt="{{ Auth::guard('handyman')->user()->name }}" class="img-thumbnail"
                                            style="width: 150px;">
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">New Photo *</label>
                                        <input type="file" class="form-control" name="photo">
                                        <div class="form-text text-danger">[ NB: 400 x 400 pixels recommended ]</div>
                                    </div>
                                    <button class="btn btn-primary" name="form3" type="submit">Update
                                        Photo</button>
                                </form>
                            </div>
                             <div class="tab-pane fade" id="password" role="tabpanel">
                                <form action="{{ route('handyman_password_update') }}" method="post">
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">New Password *</label>
                                            <input type="password" class="form-control" name="handyman_password"
                                                required>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Retype New Password *</label>
                                            <input type="password" class="form-control" name="handyman_re_password"
                                                required>
                                        </div>
                                    </div>
                                    <button class="btn btn-primary" name="form2" type="submit">Update
                                        Password</button>
                                </form>
                            </div>
                        </div>
                    </div>
            </div>
        </div>
    </section>
    <!--======== / Handyman Dashboard Section ========-->
@endsection
