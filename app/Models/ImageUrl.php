<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class ImageUrl extends Model
{
    use HasFactory,ConnectionSetup;

    protected $fillable = [
        'img_base_url',
        'img_folder_url',
    ];
}
