<?php

namespace App\Http\Controllers\Handyman;

use App\Http\Controllers\Controller;
use App\Mail\Websitemail;
use App\Models\Handyman;
use App\Models\HandymanCategory;
use App\Models\Order;
use App\Models\Package;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;

class HandymanController extends Controller
{
    public function dashboard()
    {
        return view('handyman.dashboard.index');
    }
    public function registration()
    {
        $handymen_category = HandymanCategory::get();
        return view('handyman.auth.registration', compact('handymen_category'));
    }

    public function registration_submit(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|max:255|email|unique:handymen,email',
            'password' => 'required|min:6',
            'confirm_password' => 'required|same:password',
            'handyman_category_id' => 'required|exists:handyman_categories,id',
        ]);
        $obj = new Handyman();
        $obj->name = $request->name;
        $obj->email = $request->email;
        $obj->password = Hash::make($request->password);
        $obj->handyman_category_id = $request->handyman_category_id;
        $obj->status = 0;
        $token = hash('sha256', time());
        $obj->token = $token;
        $link = route('handyman_registration_verify', ['token' => $token, 'email' => $request->email]);
        $subject = 'Action Required: Please Secure Your HandyPro Account';

        $message = "<div style='font-family: Arial, sans-serif; color: #333; line-height: 1.6; max-width: 600px; margin: auto; border: 1px solid #eee; padding: 20px;'>";
        $message .= "<h2 style='color: #2c3e50;'>Welcome, " . $obj->name . '!</h2>';
        $message .= 'Thank you for registering on the <strong>HandyPro</strong> website.<br><br>';
        $message .= 'We look forward to having you on our team and hope you will provide excellent service to our customers. We are excited to help you grow your business through our platform.<br><br>';

        $message .= "<div style='background-color: #f0f7ff; padding: 15px; border-left: 5px solid #1a73e8; margin-bottom: 25px;'>";
        $message .= '<strong>Action Required:</strong> To ensure the security of your information and restore full access to our platform, please click the button below to verify your email address.';
        $message .= '</div>';

        $message .= "<div style='text-align: center;'>";
        $message .= "<a href='" . $link . "' style='background-color: #1a73e8; color: #ffffff; padding: 14px 30px; text-decoration: none; border-radius: 4px; font-weight: 600; font-size: 16px; display: inline-block;'>Verify Email Address</a>";
        $message .= '</div>';

        $message .= "<p style='margin-top: 30px; font-size: 14px; color: #7f8c8d;'>If you did not create an account, no further action is required.</p>";
        $message .= "<hr style='border: 0; border-top: 1px solid #eee; margin: 20px 0;'>";
        $message .= 'Best regards,<br><strong>The HandyPro Team</strong>';
        $message .= '</div>';

        // Send the mail
        Mail::to($request->email)->send(new Websitemail($subject, $message));
        $obj->seo_title = $request->name;
        $obj->seo_meta_description = $request->name;
        $obj->save();

        return redirect()->back()->with('success', 'Registration successful. Please check your email to verify your account.');
    }
    public function registration_verify($token, $email)
    {
        $handyman = Handyman::where('email', $email)->where('token', $token)->first();
        if (!$handyman) {
            return redirect()->route('handyman_login')->with('error', 'Invalid token or email');
        }
        $handyman->token = '';
        $handyman->status = 1;
        $handyman->update();
        return redirect()->route('handyman_login')->with('success', 'Email verified successfully. You can now login.');
    }
    public function login()
    {
        return view('handyman.auth.login');
    }
    public function login_submit(Request $request)
    {
        $request->validate([
            'email' => 'required',
            'password' => 'required',
        ]);
        $check = $request->all();
        $data = [
            'email' => $check['email'],
            'password' => $check['password'],
            'status' => 1,
        ];
        if (Auth::guard('handyman')->attempt($data)) {
            return redirect()->route('handyman_dashboard');
        } else {
            return redirect()->back()->with('error', 'Invalid credentials');
        }
    }

    public function profile()
    {
        $handymen_category = HandymanCategory::get();
        return view('handyman.profile.index', compact('handymen_category'));
    }

    public function profile_submit(Request $request)
    {
        $handyman = Handyman::findOrFail(Auth::guard('handyman')->user()->id);

        $request->validate([
            'name' => 'required|string|max:255',
            'phone' => 'nullable|string|max:20',
            'rate_per_hour' => 'nullable|numeric',
            'age' => 'nullable|integer',
            'handyman_category_id' => 'required|exists:handyman_categories,id',
            'photo' => 'nullable|image|mimes:jpg,jpeg,png|max:2048',
        ]);

        $handyman->name = $request->name;
        $handyman->phone = $request->phone;
        $handyman->rate_per_hour = $request->rate_per_hour;
        $handyman->age = $request->age;
        $handyman->year_of_experience = $request->year_of_experience;
        $handyman->project_completed = $request->project_completed;
        $handyman->address = $request->address;
        $handyman->handyman_category_id = $request->handyman_category_id;

        $handyman->facebook = $request->facebook;
        $handyman->instagram = $request->instagram;
        $handyman->linkedin = $request->linkedin;
        $handyman->twitter = $request->twitter;

        $handyman->update();

        return redirect()->back()->with('success', 'Profile updated successfully!');
    }
    public function profile_photo(Request $request)
    {
        $request->validate([
            'photo' => 'required|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
        ]);

        $handyman = Handyman::findOrFail(Auth::guard('handyman')->user()->id);

        $final_name = 'handyman_' . time() . '.' . $request->photo->extension();

        if ($handyman->photo != '' && File::exists(public_path('uploads/' . $handyman->photo))) {
            File::delete(public_path('uploads/' . $handyman->photo));
        }

        $request->photo->move(public_path('uploads'), $final_name);
        $handyman->photo = $final_name;
        $handyman->update();

        return redirect()->back()->with('success', 'Profile photo updated successfully!');
    }

    public function handyman_password_update(Request $request)
    {
        $request->validate([
            'password' => 'required|min:6',
            'confirm_password' => 'required|same:password',
        ]);
        $handyman = Handyman::findOrFail(Auth::guard('handyman')->user()->id);
        $handyman->password = Hash::make($request->password);
        $handyman->update();

        return redirect()->back()->with('success', 'Password updated successfully!');
    }

     public function payment()
    {
        $agent_id = Auth::guard('agent')->user()->id;
        $current_order = Order::where('agent_id', $agent_id)
            ->where('currently_active', 1)
            ->first();

        $packages = Package::orderBy('id', 'asc')->get();

        $days_left = 0;
        if ($current_order) {
            $expiration = strtotime($current_order->expire_date);
            $today = strtotime(date('Y-m-d'));
            $days_left = ($expiration - $today) / (60 * 60 * 24);
        }
        return view('agent.payment.index', compact('packages', 'current_order', 'days_left'));
    }
}
