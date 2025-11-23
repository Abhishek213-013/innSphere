<?php

namespace App\Http\Controllers;

use App\Events\NewNotificationEvent;
use Illuminate\Http\Request;

class NotificationController extends Controller
{
    public function send(Request $request)
    {
        $message = $request->message ?? 'Hello from Laravel!';
        broadcast(new NewNotificationEvent($message));
        return response()->json(['status' => 'Notification sent!']);
    }
}
