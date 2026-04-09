@extends('admin.layouts.master')

@section('main_content')
    @include('admin.layouts.nav')
    @include('admin.layouts.sidebar')

    <div class="main-content">
        <section class="section">
            <div class="section-header d-flex justify-content-between">
                <h1>{{ __('Create Handyman') }}</h1>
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
                                <form action="{{ route('admin_handymen_store') }}" method="post"
                                    enctype="multipart/form-data">
                                    @csrf
                                    <div class="row">
                                        <div class="col-md-3">
                                            <img src="" id="showImage" alt="Profile Photo"
                                                class="profile-photo w_100_p h_300">
                                            <input type="file" class="mt_10" name="photo" id="image">
                                        </div>
                                        <div class="col-md-9">
                                            <div class="mb-4">
                                                <label class="form-label">Name</label>
                                                <input type="text" class="form-control" name="name"
                                                    value="{{ old('name') }}">
                                            </div>
                                            <div class="mb-4">
                                                <label class="form-label">Email</label>
                                                <input type="text" class="form-control" name="email"
                                                    value="{{ old('email') }}">
                                            </div>
                                            <div class="mb-3">
                                                <label for="">{{ __('Category') }} *</label>
                                                <select name="handyman_category_id" class="form-select">
                                                    @foreach ($handymen_category as $handyman_category)
                                                        <option value="{{ $handyman_category->id }}"
                                                            {{ old('handyman_category_id') == $handyman_category->id ? 'selected' : '' }}>
                                                            {{ $handyman_category->name }}</option>
                                                    @endforeach
                                                </select>
                                            </div>
                                            <div class="mb-4">
                                                <label class="form-label"></label>
                                                <button type="submit" class="btn btn-primary">Create</button>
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
