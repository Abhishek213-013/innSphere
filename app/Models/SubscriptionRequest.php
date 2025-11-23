<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SubscriptionRequest extends Model
{
    protected $fillable = [
        'subscriber_name',
        'name',
        'domain',
        'database',
        'email',
        'password',
    ];
}
