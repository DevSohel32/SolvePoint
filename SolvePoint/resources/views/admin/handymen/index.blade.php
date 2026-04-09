@extends('admin.layouts.master')

@section('main_content')
@include('admin.layouts.nav')
@include('admin.layouts.sidebar')

<div class="main-content">
    <section class="section">
        <div class="section-header d-flex justify-content-between">
            <h1>{{ __('Handymen') }}</h1>
            <div class="ml-auto">
                <a href="{{ route('admin_handymen_create') }}" class="btn btn-primary"><i class="fas fa-plus"></i> {{ __('Add New') }}</a>
            </div>
        </div>
        <div class="section-body">
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-bordered" id="example1">
                                    <thead>
                                        <tr>
                                            <th>{{ __('SL') }}</th>
                                            <th>{{ __('Photo') }}</th>
                                            <th>{{ __('Name') }}</th>
                                            <th>{{ __('email') }}</th>
                                            <th>{{ __('status') }}</th>
                                            <th>{{ __('Action') }}</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        @foreach($handymen as $handyman)
                                        <tr>
                                            <td>{{ $loop->iteration }}</td>
                                            <td>
                                                <img src="{{ asset('uploads/'.$handyman->photo) }}" alt="" class="w_100">
                                            </td>
                                            <td>{{ $handyman->name }}</td>
                                            <td>{{ $handyman->email }}</td>


                                            @if ($handyman->status == 0)
                                               <td><span class="badge bg-warning text-dark">Pending</span></td>
                                               @elseif($handyman->status == 1)
                                                <td><span class="badge bg-success">Active</span></td>
                                                @else
                                                 <td><span class="badge bg-danger">Suspended</span></td>
                                            @endif


                                            <td class="pt_10 pb_10">
                                                <a href="{{ route('admin_handymen_edit', $handyman->id) }}" class="btn btn-warning btn-sm"><i class="fas fa-edit"></i></a>
                                               <form action="{{ route('admin_handymen_destroy', $handyman->id) }}" method="POST" class="d-inline delete-form">
                                                    @csrf
                                                    @method("DELETE")
                                                      <button type="submit" class="btn btn-danger btn-sm show_confirm"><i class="fas fa-trash"></i></button>
                                                </form>
                                            </td>
                                        </tr>
                                        @endforeach
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</div>
<script>
document.querySelectorAll('.show_confirm').forEach(function(button){
    button.addEventListener('click', function(e){
        e.preventDefault();
        let form = this.closest("form");

        Swal.fire({
            title: "Are you sure?",
            text: "You want to delete this data!",
            icon: "warning",
            showCancelButton: true,
            confirmButtonColor: "#d33",
            cancelButtonColor: "#3085d6",
            confirmButtonText: "Yes, delete it!"
        }).then((result) => {
            if(result.isConfirmed){
                form.submit();
            }
        });
    });
});
</script>
@endsection
