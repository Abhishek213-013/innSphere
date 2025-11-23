<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class Image extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'img_url_id',
        'img_name',
        'status'
    ];
    public function imageUrl()
    {
        return $this->belongsTo(ImageUrl::class, 'img_url_id');
    }
}
