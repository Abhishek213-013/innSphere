<?php

namespace App\Rules;

use Illuminate\Contracts\Validation\Rule;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class HCaptcha implements Rule
{
    public function passes($attribute, $value)
    {
        if (empty($value)) {
            return false;
        }

        try {
            $response = Http::asForm()->timeout(10)->post('https://hcaptcha.com/siteverify', [
                'secret' => config('services.hcaptcha.secret'),
                'response' => $value,
                'remoteip' => request()->ip(),
            ]);

            $data = $response->json();

            if (!$response->successful()) {
                Log::error('hCaptcha API request failed', [
                    'status' => $response->status(),
                    'body' => $response->body(),
                ]);
                return false;
            }

            return $data['success'] ?? false;

        } catch (\Exception $e) {
            Log::error('hCaptcha validation exception: ' . $e->getMessage());
            return false;
        }
    }

    public function message()
    {
        return 'The hCaptcha verification failed. Please try again.';
    }
}