<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ServiceCategory;
use Illuminate\Http\Request;

class AdminServiceCategoryController extends Controller
{
    public function index()
    {
        $service_categories = ServiceCategory::get();
        return view('admin.service_category.index', compact('service_categories'));

    }
    public function create(){
        return view('admin.service_category.create');
    }
    public function store(Request $request)
    {
         if(env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }
        $request->validate([
           'name' => 'required|unique:service_categories',
           'slug' => 'required|regex:/^[a-z0-9-]+$/|unique:service_categories',
           'icon_code' => 'required',
        ]);
        $obj = new ServiceCategory();
        $obj->name = $request->name;
        $obj->slug = $request->slug;
        $obj->icon_code = $request->icon_code;
        $obj->save();

     return redirect()->route('admin_service_category_index')->with('success', __('Data is created successfully'));

    }

    public function edit($id){
        $service_category = ServiceCategory::find($id);
        return view('admin.service_category.edit', compact('service_category'));
    }
   public function update(Request $request,$id)
    {
           if(env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }
        $request->validate([
           'name' => 'required',
           'slug' => 'required|regex:/^[a-z0-9-]+$/',
           'icon_code' => 'required',
        ]);
        $obj = ServiceCategory::where('id',$id)->first();
        $obj->name = $request->name;
        $obj->slug = $request->slug;
        $obj->icon_code = $request->icon_code;
        $obj->save();

        return redirect()->route('admin_service_category_index')->with('success', __('Data is created successfully'));


    }

    public function destroy($id)
    {
        if(env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }

        $obj = ServiceCategory::where('id',$id)->first();
        $obj->delete();

        return redirect()->route('admin_service_category_index')->with('success', __('Data is deleted successfully'));
    }
}
