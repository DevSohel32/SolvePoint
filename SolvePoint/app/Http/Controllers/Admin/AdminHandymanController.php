<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Mail\Websitemail;
use App\Models\Handyman;
use App\Models\HandymanCategory;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;

class AdminHandymanController extends Controller
{
    public function index()
    {
        $handymen = Handyman::get();
        return view('admin.handymen.index', compact('handymen'));
    }

    public function create()
    {
        $handymen_category = HandymanCategory::orderBy('id', 'desc')->get();
        return view('admin.handymen.create', compact('handymen_category'));
    }

    public function store(Request $request)
    {
        if (env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }

        $request->validate([
            'name' => 'required',
            'photo' => 'required|image|mimes:jpeg,png,jpg|max:2048',
            'email' => 'required|unique:handymen',
        ]);
        dd($request->name);
        $obj = new Handyman();
        $obj->name = $request->name;
        $obj->email = $request->email;
        $obj->handyman_category_id = $request->handyman_category_id;
        $obj->password = Hash::make('123456');
        $token = hash('sha256', time());
        $obj->token = $token;

        if ($request->hasFile('photo')) {
            $final_name = 'handyman_' . time() . '.' . $request->photo->extension();
            $request->photo->move(public_path('uploads'), $final_name);
            $obj->photo = $final_name;
        }

        $obj->seo_title = $request->name;
        $obj->seo_meta_description = $request->name;
        $obj->save();

        return redirect()->route('admin_handymen_index')->with('success', __('Handyman is created successfully'));
    }

    public function edit($id)
    {
        $handymen = Handyman::find($id);
        return view('admin.handymen.edit', compact('handymen'));
    }
    public function update(Request $request)
    {
        $obj = Handyman::findOrFail($request->id);
        $request->validate([
            'name' => 'required|max:255|unique:handymen,name,' . $obj->id,
            'email' => 'required|email|unique:handymen,email,' . $obj->id,
            'photo' => 'nullable|image|mimes:jpeg,png,jpg|max:2048',
            'status' => 'required',
        ]);

        $obj->name = $request->name;
        $obj->email = $request->email;
        $obj->status = $request->status;
        if ($request->status == 0 || $request->status == 2) {
            $token = hash('sha256', time());
            $obj->token = $token;

            $link = route('agent_registration_verify', ['token' => $token, 'email' => $request->email]);
            $subject = 'Action Required: Please Secure Your HandyPro Account';
            $message = "<div style='font-family: Arial, sans-serif; color: #333; line-height: 1.6; max-width: 600px; margin: auto; border: 1px solid #eee; padding: 20px;'>";
            $message .= "<h2 style='color: #2c3e50;'>Hello " . $obj->name . ',</h2>';
            $message .= 'We’ve recently updated your account status at <strong>HandyPro Real Estate</strong>. To ensure the security of your information and restore full access to our platform, we need you to quickly re-verify your email address.<br><br>';
            $message .= "<div style='background-color: #f4f7f6; padding: 20px; border-radius: 8px; margin-bottom: 25px;'>";
            $message .= "<span style='text-transform: uppercase; font-size: 12px; color: #7f8c8d; font-weight: bold;'>Account Snapshot</span><br>";
            $message .= "<div style='margin-top: 10px;'><strong>Email Address:</strong> " . $obj->email . '</div>';
            $message .= "<div><strong>Current Status:</strong> <span style='color: #e67e22;'>" . ($request->status == 0 ? 'Pending Verification' : 'Temporarily Suspended') . '</span></div>';
            $message .= '</div>';

            $message .= "<div style='text-align: center;'>";
            $message .= "<a href='" . $link . "' style='background-color: #1a73e8; color: #ffffff; padding: 14px 30px; text-decoration: none; border-radius: 4px; font-weight: 600; font-size: 16px; display: inline-block;'>Complete Verification</a>";
            $message .= '</div>';

            $message .= "<p style='margin-top: 30px; font-size: 14px; color: #7f8c8d;'>If you didn't request this change, please ignore this email or contact our support team immediately.</p>";
            $message .= "<hr style='border: 0; border-top: 1px solid #eee; margin: 20px 0;'>";
            $message .= 'Best regards,<br><strong>The HandyPro Team</strong>';
            $message .= '</div>';

            Mail::to($obj->email)->send(new Websitemail($subject, $message));
        }else{
            $obj->token = '';
        }

        if ($request->hasFile('photo')) {
            if ($obj->photo && file_exists(public_path('uploads/' . $obj->photo))) {
                unlink(public_path('uploads/' . $obj->photo));
            }

            $final_name = 'handyman_' . time() . '.' . $request->photo->extension();
            $request->photo->move(public_path('uploads'), $final_name);
            $obj->photo = $final_name;
        }

        $obj->save();

        return redirect()->route('admin_handymen_index')->with('success', __('Status is updated successfully'));
    }

    public function destroy($id)
    {
        if (env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }

        $obj = Handyman::where('id', $id)->first();
        if ($obj->photo != '') {
            unlink(public_path('uploads/' . $obj->photo));
        }
        $obj->delete();

        return redirect()->route('admin_handymen_index')->with('success', __('Handyman is deleted successfully'));
    }
}
