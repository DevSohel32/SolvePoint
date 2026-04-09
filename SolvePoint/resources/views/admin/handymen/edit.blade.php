@extends('admin.layouts.master')

@section('main_content')
    @include('admin.layouts.nav')
    @include('admin.layouts.sidebar')

    <div class="main-content">
        <section class="section">
            <div class="section-header d-flex justify-content-between">
                <h1>{{ __('Edit Handyman') }}</h1>
                <div class="ml-auto">
                    <a href="{{ route('admin_handymen_index') }}" class="btn btn-primary"><i class="fas fa-plus"></i>
                        {{ __('View All') }}</a>
                </div>
            </div>
            <div class="section-body">
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-body">
                                <form action="{{ route('admin_handymen_update') }}" method="post"
                                    enctype="multipart/form-data">
                                    @csrf
                                    @method('PUT')
                                    <input type="hidden" name="id" value="{{ $handymen->id }}">
                                    <div class="row">
                                        <div class="col-md-3">
                                            <img src="{{ $handymen->photo ? asset('uploads/' . $handymen->photo) : asset('uploads/default.png') }}"
                                                id="showImage" alt="Profile Photo" class="profile-photo w_100_p h_300">
                                            <input type="file" class="mt_10" name="photo" id="image">
                                        </div>
                                        <div class="col-md-9">
                                            <div class="mb-4">
                                                <label class="form-label">Name</label>
                                                <input type="text" class="form-control" name="name"
                                                    value="{{ $handymen->name }}">
                                            </div>
                                            <div class="mb-4">
                                                <label class="form-label">Email</label>
                                                <input type="text" class="form-control" name="email"
                                                    value="{{ $handymen->email }}">
                                            </div>
                                            <div class="mb-3">
                                                <label for="">{{ __('Status') }} *</label>
                                                <select name="status" class="form-select">
                                                    <option value="0" {{ $handymen->status == 0 ? 'selected' : '' }}>
                                                        {{ __('Pending') }}</option>
                                                    <option value="1" {{ $handymen->status == 1 ? 'selected' : '' }}>
                                                        {{ __('Active') }}</option>
                                                    <option value="2" {{ $handymen->status == 2 ? 'selected' : '' }}>
                                                        {{ __('Suspended') }}</option>
                                                </select>
                                            </div>
                                            <div class="col-lg-12 mb-3">
                                                <button type="submit" class="btn btn-primary">{{ __('Update') }}</button>
                                            </div>
                                        </div>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>
    <script>
        $(document).ready(function() {
            $('#image').change(function(e) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    $('#showImage').attr('src', e.target.result);
                }
                reader.readAsDataURL(e.target.files['0']);
            });
        });
    </script>
@endsection
