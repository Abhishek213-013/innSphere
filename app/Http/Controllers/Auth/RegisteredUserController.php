<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Models\CompanySetup;
use App\Models\Branch;
use App\Models\User;
use Illuminate\Auth\Events\Registered;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Http;
use Illuminate\Validation\Rules;
use Inertia\Inertia;
use Inertia\Response;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Artisan;
use Spatie\Permission\Models\Role;
use Spatie\Permission\Models\Permission;

use App\Models\SubscriptionRequest;
use App\Models\TenantInfo;
use App\Jobs\SetupTenantDatabase;

class RegisteredUserController extends Controller
{
    /**
     * Display the registration view.
     */
    public function create(): Response
    {
        return Inertia::render('Auth/Register', [
            'hcaptchaSiteKey' => config('services.hcaptcha.sitekey'),
        ]);
    }

    /**
     * Handle an incoming registration request.
     *
     * @throws \Illuminate\Validation\ValidationException
     */
    public function store(Request $request): RedirectResponse
    {
        // Step 1: Validate input including hCaptcha
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|string|lowercase|email|max:255|unique:users,email',
            'password' => ['required', 'confirmed', Rules\Password::defaults()],
            'domain' => 'required|string|alpha_dash|max:50|unique:subscription_requests,domain',
            'h-captcha-response' => 'required|string',
        ]);

        // Step 2: Validate hCaptcha
        $hcaptchaValid = $this->validateHcaptcha($validated['h-captcha-response'], $request->ip());
        
        if (!$hcaptchaValid) {
            return back()->withErrors([
                'h-captcha-response' => 'hCaptcha verification failed. Please try again.',
            ])->withInput();
        }

        try {
            // Step 3: Create Subscription Request
            $subscription = SubscriptionRequest::create([
                'subscriber_name' => $validated['name'],
                'email' => $validated['email'],
                'password' => Hash::make($validated['password']),
                'domain' => $validated['domain'],
                'status' => 'Processing', // Changed to Processing
            ]);

            // Step 4: Create global user
            $user = User::create([
                'name'     => $subscription->subscriber_name,
                'email'    => $subscription->email,
                'password' => $subscription->password,
            ]);

            event(new Registered($user));

            // Step 5: Generate domain & DB name
            $domainSlug = Str::slug($subscription->domain);
            $databaseName = 'tenant_' . $domainSlug . '_' . Str::random(6);

            // Step 6: Save tenant info
            $tenant = TenantInfo::create([
                'user_id' => $user->id,
                'name' => $user->name,
                'domain' => $domainSlug,
                'database' => strtolower($databaseName),
            ]);

            // Step 7: Dispatch the job to handle tenant setup
            SetupTenantDatabase::dispatch($tenant, $subscription, $validated);

            // Step 8: Log the user in immediately
            Auth::login($user);

            // Step 9: Redirect with success message
            return redirect()->route('dashboard')->with([
                'message' => 'Your subscription is being processed. Your tenant environment will be ready shortly.',
                'type' => 'success',
                'processing' => true
            ]);

        } catch (\Exception $e) {
            // Cleanup on failure
            if (isset($subscription)) {
                $subscription->update(['status' => 9]);
            }
            if (isset($user)) {
                $user->delete();
            }
            if (isset($tenant)) {
                $tenant->delete();
            }

            Log::error('Registration failed: ' . $e->getMessage());

            return back()->withErrors([
                'email' => 'Registration failed. Please try again.',
                'error' => $e->getMessage(),
            ])->withInput();
        }
    }

    /**
     * Validate hCaptcha response.
     *
     * @param string $hcaptchaResponse
     * @param string $remoteIp
     * @return bool
     */
    private function validateHcaptcha(string $hcaptchaResponse, string $remoteIp): bool
    {
        // Debug logging
        Log::info('hCaptcha validation attempt', [
            'has_response' => !empty($hcaptchaResponse),
            'response_length' => strlen($hcaptchaResponse),
            'ip' => $remoteIp,
        ]);

        if (empty($hcaptchaResponse)) {
            Log::warning('hCaptcha response is empty');
            return false;
        }

        try {
            $response = Http::asForm()->timeout(10)->post('https://hcaptcha.com/siteverify', [
                'secret' => config('services.hcaptcha.secret'),
                'response' => $hcaptchaResponse,
                'remoteip' => $remoteIp,
            ]);

            $data = $response->json();

            // Debug logging
            Log::info('hCaptcha API response', [
                'success' => $data['success'] ?? false,
                'error_codes' => $data['error-codes'] ?? [],
                'hostname' => $data['hostname'] ?? null,
                'challenge_ts' => $data['challenge_ts'] ?? null,
                'credit' => $data['credit'] ?? false,
            ]);

            if (!$response->successful()) {
                Log::error('hCaptcha API request failed', [
                    'status' => $response->status(),
                    'body' => $response->body(),
                ]);
                return false;
            }

            if (!($data['success'] ?? false)) {
                $errorCodes = $data['error-codes'] ?? ['unknown-error'];
                Log::warning('hCaptcha verification failed', [
                    'error_codes' => $errorCodes,
                ]);
                return false;
            }

            Log::info('hCaptcha verification successful');
            return true;

        } catch (\Exception $e) {
            Log::error('hCaptcha validation exception: ' . $e->getMessage());
            return false;
        }
    }

    /**
     * Alternative method using validation rule (optional)
     */
    public function storeWithRule(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|string|lowercase|email|max:255|unique:users,email',
            'password' => ['required', 'confirmed', Rules\Password::defaults()],
            'domain' => 'required|string|alpha_dash|max:50|unique:subscription_requests,domain',
            'h-captcha-response' => ['required', 'string', new \App\Rules\HCaptcha],
        ]);

        // Continue with registration logic...
        return $this->completeRegistration($validated);
    }
}