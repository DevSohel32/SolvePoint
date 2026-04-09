<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\HandymanCategory;
use Illuminate\Http\Request;

class AdminHandymanCategoryController extends Controller
{
     public function index()
    {
        $handyman_categories = HandymanCategory::orderBy('id','desc')->get();
        return view('admin.handymanCategory.index', compact('handyman_categories'));
    }

    public function create()
    {
        return view('admin.handymanCategory.create');
    }

    public function store(Request $request)
    {
        if(env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }

        $request->validate([
            'name' => 'required',
            'slug' => 'required|regex:/^[a-z0-9-]+$/|unique:handyman_categories',
        ]);

        $obj = new HandymanCategory();
        $obj->name = $request->name;
        $obj->slug = $request->slug;
        $obj->save();

        return redirect()->route('admin_handyman_category_index')->with('success', __('Data is created successfully'));
    }

    public function edit($id)
    {
        $handyman_category = HandymanCategory::find($id);
        return view('admin.handymanCategory.edit', compact('handyman_category'));
    }

    public function update(Request $request, $id)
    {
        if(env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }

        $request->validate([
            'name' => 'required',
            'slug' => 'required|regex:/^[a-z0-9-]+$/|unique:handyman_categories,slug,'.$id,
        ]);

        $obj = HandymanCategory::where('id',$id)->first();
        $obj->name = $request->name;
        $obj->slug = $request->slug;
        $obj->save();

        return redirect()->route('admin_handyman_category_index')->with('success', __('Data is updated successfully'));
    }

    public function destroy($id)
    {
        if(env('PROJECT_MODE') == 0) {
            return redirect()->back()->with('info', env('PROJECT_NOTIFICATION'));
        }

        $obj = HandymanCategory::where('id',$id)->first();
        $obj->delete();

        return redirect()->route('admin_handyman_category_index')->with('success', __('Data is deleted successfully'));
    }

}
