<?php

namespace App\Http\Controllers\Front;

use App\Http\Controllers\Controller;
use App\Mail\Websitemail;
use App\Models\Admin;
use App\Models\Comment;
use App\Models\Faq;
use App\Models\Feature;
use App\Models\Package;
use App\Models\PageItem;
use App\Models\Photo;
use App\Models\Post;
use App\Models\PostCategory;
use App\Models\Project;
use App\Models\Reply;
use App\Models\Service;
use App\Models\ServiceCategory;
use App\Models\Setting;
use App\Models\Slider;
use App\Models\Subscriber;
use App\Models\Handyman;
use App\Models\Testimonial;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Validator;

class FrontController extends Controller
{
    public function index()
    {
        $testimonials = Testimonial::get();
        $page_item = PageItem::where('id', 1)->first();
        $posts = Post::orderBy('id','desc')->take($page_item->home_blog_total)->get();
        $features = Feature::get();
        $sliders = Slider::get();
        $handymen = Handyman::with('handyman_category')->take($page_item->home_handymen_total)->get();
        $service_categories = ServiceCategory::get();
        $testimonials = Testimonial::get();
        $admin_data = Admin::where('id', 1)->first();
        return view('front.home', compact('testimonials','posts','features','sliders','handymen','testimonials','admin_data','service_categories'));
    }

    public function about()
    {
        $page_item = PageItem::where('id', 1)->first();
        $handymen = Handyman::with('handyman_category')->take($page_item->about_handymen_total)->get();
        return view('front.about', compact('handymen'));
    }

    public function services()
    {
        $page_item = PageItem::where('id', 1)->first();
        $services = Service::paginate($page_item->services_per_page);
        return view('front.services', compact('services'));
    }

    public function service($slug)
    {
        $service = Service::where('slug', $slug)->first();
        $services = Service::orderBy('name','asc')->get();
        return view('front.service', compact('service', 'services'));
    }




     public function service_category($slug)
    {
        $page_item = PageItem::where('id', 1)->first();
      $service_category = ServiceCategory::where('slug', $slug)->first();
      $services = Service::where('service_category_id', $service_category->id)->paginate($page_item->services_per_page);
     return view('front.service_category', compact('services', 'service_category'));

    }








    public function projects()
    {
        $page_item = PageItem::where('id', 1)->first();
        $projects = Project::paginate($page_item->projects_per_page);
        return view('front.projects', compact('projects'));
    }

    public function project($slug)
    {
        $project = Project::where('slug', $slug)->first();
        return view('front.project', compact('project'));
    }


    public function handymen()
    {
        $page_item = PageItem::where('id', 1)->first();
        $handymen = Handyman::with('handyman_category')->paginate($page_item->handymen_per_page);
        return view('front.handymen', compact('handymen'));
    }

    public function handymen_details($id)
    {
       $handyman = Handyman::findOrFail($id);
        return view('front.handyman', compact('handyman'));
    }

    public function pricing()
    {
        $packages = Package::get();
        return view('front.pricing', compact('packages'));
    }

    public function blog()
    {
        $page_item = PageItem::where('id', 1)->first();
        $posts = Post::orderBy('id','desc')->paginate($page_item->blog_per_page);
        $admin_data = Admin::where('id', 1)->first();
        return view('front.blog', compact('posts', 'admin_data'));
    }

    public function post($slug)
    {
        $post = Post::where('slug', $slug)->first();
        if($post->tags!='') {
            $post_tags = explode(',', $post->tags);
        } else {
            $post_tags = [];
        }
        $admin_data = Admin::where('id', 1)->first();
        $total_comments = Comment::where('status', 'Active')->where('post_id',$post->id)->count();
        $comments = Comment::orderBy('id','asc')->where('status','Active')->where('post_id',$post->id)->get();
        return view('front.post', compact('post', 'admin_data', 'post_tags', 'total_comments', 'comments'));
    }

    public function comment_submit(Request $request)
    {
        if(env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }

        $request->validate([
            'name' => 'required',
            'email' => 'required|email',
            'comment' => 'required',
        ]);

        $comment = new Comment();
        $comment->post_id = $request->post_id;
        $comment->comment = $request->comment;
        $comment->name = $request->name;
        $comment->email = $request->email;
        $comment->status = 'Pending';
        $comment->save();

        // Send Email to Admin
        $subject = 'New Comment Submitted';
        $message = 'A new comment has been submitted on your blog post. Please login to your admin panel to approve it.<br>';
        $message .= '<a href="'.route('admin_comment').'">Click Here</a>';

        $admin_email = Admin::where('id',1)->first()->email;

        Mail::to($admin_email)->send(new Websitemail($subject,$message));

        return redirect()->back()->with('success','Comment submitted successfully');
    }

    public function reply_submit(Request $request)
    {
        if(env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }

        $request->validate([
            'name' => 'required',
            'email' => 'required|email',
            'reply' => 'required',
        ]);

        $comment = new Reply();
        $comment->comment_id = $request->comment_id;
        $comment->reply = $request->reply;
        $comment->name = $request->name;
        $comment->email = $request->email;
        $comment->user_type = 'Visitor';
        $comment->status = 'Pending';
        $comment->save();

        // Send Email to Admin
        $subject = 'New Reply Submitted';
        $message = 'A new reply has been submitted on your blog post. Please login to your admin panel to approve it.<br>';
        $message .= '<a href="'.route('admin_reply').'">Click Here</a>';

        $admin_email = Admin::where('id',1)->first()->email;

        Mail::to($admin_email)->send(new Websitemail($subject,$message));

        return redirect()->back()->with('success','Reply submitted successfully');
    }

    public function category($slug)
    {
        $page_item = PageItem::where('id', 1)->first();
        $category = PostCategory::where('slug', $slug)->first();
        $posts = Post::where('post_category_id', $category->id)->orderBy('id','desc')->paginate($page_item->blog_category_page_page);
        $admin_data = Admin::where('id', 1)->first();
        return view('front.category', compact('posts', 'admin_data', 'category'));
    }

    public function tag($name)
    {
        $page_item = PageItem::where('id', 1)->first();
        $posts = Post::where('tags', 'like', '%'.$name.'%')->orderBy('id','desc')->paginate($page_item->blog_tag_page_page);
        $admin_data = Admin::where('id', 1)->first();
        return view('front.tag', compact('posts', 'admin_data', 'name'));
    }

    public function search(Request $request)
    {
        $page_item = PageItem::where('id', 1)->first();
        $search_text = $request->text;
        $posts = Post::where('title', 'like', '%' . $search_text . '%')
                ->orWhere('short_description', 'like', '%' . $search_text . '%')
                ->orWhere('description', 'like', '%' . $search_text . '%')
                ->paginate($page_item->blog_search_page_page);
        $search_by = $search_text;
        $admin_data = Admin::where('id', 1)->first();
        return view('front.search', compact('posts', 'search_by', 'admin_data'));
    }

    public function contact()
    {
        return view('front.contact');
    }


    public function faq()
    {
        $faqs = Faq::get();
        return view('front.faq', compact('faqs'));
    }

    public function photo_gallery()
    {
        $photos = Photo::paginate(9);
        return view('front.photo_gallery', compact('photos'));
    }


    public function terms()
    {
        return view('front.terms');
    }
    public function privacy()
    {
        return view('front.privacy');
    }

    public function subscriber_send_email(Request $request)
    {
        if(env('PROJECT_MODE') == 0) {
            return response()->json(['code'=>0,'error_message'=>env('PROJECT_NOTIFICATION')]);
        }

        $validator = Validator::make($request->all(),[
            'email' => 'required|email|unique:subscribers,email'
        ]);

        if(!$validator->passes()) {
            return response()->json(['code'=>0,'error_message'=>$validator->errors()->toArray()]);
        } else {

            $token = hash('sha256', time());

            $obj = new Subscriber();
            $obj->email = $request->email;
            $obj->token = $token;
            $obj->status = 0;
            $obj->save();

            $verification_link = url('subscriber/verify/'.$request->email.'/'.$token);

            // Send email
            $subject = 'Subscriber Verification';
            $message = 'Please click on the link below to confirm subscription:<br>';
            $message .= '<a href="'.$verification_link.'">';
            $message .= $verification_link;
            $message .= '</a>';

            Mail::to($request->email)->send(new Websitemail($subject,$message));

            return response()->json(['code'=>1,'success_message'=>'Please check your email to confirm subscription']);
        }
    }

    public function subscriber_verify($email,$token)
    {
        $subscriber_data = Subscriber::where('email',$email)->where('token',$token)->first();

        if($subscriber_data) {

            $subscriber_data->token = '';
            $subscriber_data->status = 1;
            $subscriber_data->update();

            return redirect()->route('home')->with('success', __('Your subscription is verified successfully!'));

        } else {
            return redirect()->route('home');
        }
    }

    public function contact_send_email(Request $request)
    {
        if(env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }

        $setting = Setting::where('id',1)->first();
        $captcha_status = $setting->captcha_status;

        $request->validate([
            'name' => 'required',
            'email' => 'required|email',
            'phone' => 'required',
            'message' => 'required',
            'captcha' => $captcha_status == 'Show' ? 'required|captcha' : ''
        ]);

        $admin_data = Admin::where('id',1)->first();
        $admin_email = $admin_data->email;

        $subject = 'Contact Page Message';
        $message = '<h3>Visitor Information:</h3>';
        $message .= '<b>Name:</b><br>'.$request->name.'<br><br>';
        $message .= '<b>Email:</b><br>'.$request->email.'<br><br>';
        $message .= '<b>Phone:</b><br>'.$request->phone.'<br><br>';
        $message .= '<b>Message:</b><br>'.$request->message.'<br><br>';

        Mail::to($admin_email)->send(new Websitemail($subject, $message));

        return redirect()->back()->with('success', __('Your message sent successfully'));
    }
    public function select_us(){
        return view('front.select_us');

    }

}
