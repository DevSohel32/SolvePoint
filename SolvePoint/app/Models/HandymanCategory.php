<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class HandymanCategory extends Model
{
    public function handymen(){
        return $this->hasMany(Handyman::class);
    }
}
