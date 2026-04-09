<?php

namespace App\Models;


use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

class Handyman extends Authenticatable
{
    use Notifiable;

    protected $table = 'handymen';

    public function handyman_category(){
        return $this->belongsTo(HandymanCategory::class);
    }
}
