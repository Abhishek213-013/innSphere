<?php

namespace App\Events;

use Illuminate\Broadcasting\Channel;
use Illuminate\Contracts\Broadcasting\ShouldBroadcast;
use Illuminate\Queue\SerializesModels;

class NewNotificationEvent implements ShouldBroadcast
{
    use SerializesModels;

    public $message;

    public function __construct($message)
    {
        $this->message = $message;
    }

    // 👇 Public channel that Vue listens to
    public function broadcastOn(): Channel
    {
        return new Channel('notifications');
    }

    // 👇 Event name in the frontend listener
    public function broadcastAs(): string
    {
        return 'new-notification';
    }
}