<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Models\UpcommingPayment;

class NotifyUpcomingPayments extends Command
{
    protected $signature = 'notify:upcoming-payments';
    protected $description = 'Send Pusher notifications for payments due tomorrow';

    public function handle()
    {
        $tomorrow = now()->startOfDay();
        $nextDay = now()->endOfDay();

        $payments = UpcommingPayment::whereBetween('reminder_date', [$tomorrow, $nextDay])
            ->where('is_notified', 0)
            ->where('status', 1)
            ->with('party')
            ->get();

        foreach ($payments as $payment) {
            broadcast(new \App\Events\UpcomingPaymentEvent($payment));
            $payment->update(['is_notified' => true]);
        }

        $this->info("Notified " . $payments->count() . " upcoming payments.");
    }
}
