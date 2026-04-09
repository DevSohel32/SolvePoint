<ul class="list-unstyled mb-0">
    <li class="border-bottom {{ Request::is('handyman/handyman-dashboard') ? 'active' : ''}}">
        <a href="{{ route('handyman_dashboard') }}" class="d-block p-3 text-decoration-none">Dashboard</a>
    </li>
    <li class="border-bottom {{ Request::is('handyman/handyman-profile') ? 'active' : ''}}">
        <a href="{{ route('handyman_profile') }}" class="d-block p-3 text-decoration-none">My
           Profile</a>
    </li>
    <li class="border-bottom">
        <a href="handyman-profile-photos.html" class="d-block p-3 text-decoration-none">Photos</a>
    </li>
    <li class="border-bottom">
        <a href="handyman-profile-videos.html" class="d-block p-3 text-decoration-none">Videos</a>
    </li>
    <li class="border-bottom">
        <a href="handyman-profile-payment-history.html" class="d-block p-3 text-decoration-none">Payment History</a>
    </li>
    <li class="border-bottom">
        <a href="handyman-profile-make-payment.html" class="d-block p-3 text-decoration-none">Make a
            Payment</a>
    </li>
    <li>
        <a href="login.html" class="d-block p-3 text-decoration-none text-danger">Logout</a>
    </li>
</ul>
