# Laravel Authentication with Multi-tenancy using ZStream

## 1. Overview

This documentation covers the implementation of multi-tenant authentication in Laravel using ZStream, specifically designed for the Poultry Ecosystem Automation system.

## 2. Database Structure

### 2.1 Tenant Table
```php
/**
 * @table tenants
 * @description Stores tenant (farm) information
 */
Schema::create('tenants', function (Blueprint $table) {
    $table->id();
    $table->string('name');
    $table->string('domain')->unique();
    $table->string('database')->unique();
    $table->boolean('is_active')->default(true);
    $table->timestamps();
    $table->softDeletes();
});
```

### 2.2 Users Table
```php
/**
 * @table users
 * @description Stores user information with tenant relationship
 */
Schema::create('users', function (Blueprint $table) {
    $table->id();
    $table->foreignId('tenant_id')->constrained();
    $table->string('name');
    $table->string('email')->unique();
    $table->string('password');
    $table->string('role')->default('user');
    $table->boolean('is_active')->default(true);
    $table->timestamp('email_verified_at')->nullable();
    $table->rememberToken();
    $table->timestamps();
    $table->softDeletes();
});
```

## 3. Models

### 3.1 Tenant Model
```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

/**
 * @model Tenant
 * @description Represents a tenant (farm) in the system
 */
class Tenant extends Model
{
    use SoftDeletes;

    protected $fillable = [
        'name',
        'domain',
        'database',
        'is_active'
    ];

    /**
     * Get the users for the tenant
     * @return \Illuminate\Database\Eloquent\Relations\HasMany
     */
    public function users()
    {
        return $this->hasMany(User::class);
    }
}
```

### 3.2 User Model
```php
<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

/**
 * @model User
 * @description Represents a user in the system
 */
class User extends Authenticatable
{
    use HasApiTokens, Notifiable;

    protected $fillable = [
        'tenant_id',
        'name',
        'email',
        'password',
        'role',
        'is_active'
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    protected $casts = [
        'email_verified_at' => 'datetime',
        'is_active' => 'boolean',
    ];

    /**
     * Get the tenant that owns the user
     * @return \Illuminate\Database\Eloquent\Relations\BelongsTo
     */
    public function tenant()
    {
        return $this->belongsTo(Tenant::class);
    }
}
```

## 4. Middleware

### 4.1 Tenant Middleware
```php
<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use App\Models\Tenant;

/**
 * @middleware TenantMiddleware
 * @description Handles tenant identification and database switching
 */
class TenantMiddleware
{
    /**
     * Handle an incoming request
     * @param Request $request
     * @param Closure $next
     * @return mixed
     */
    public function handle(Request $request, Closure $next)
    {
        $host = $request->getHost();
        $tenant = Tenant::where('domain', $host)->first();

        if (!$tenant) {
            abort(404, 'Tenant not found');
        }

        if (!$tenant->is_active) {
            abort(403, 'Tenant is inactive');
        }

        // Set tenant in config
        config(['tenant' => $tenant]);

        // Switch database connection
        config(['database.default' => 'tenant']);
        config(['database.connections.tenant.database' => $tenant->database]);

        return $next($request);
    }
}
```

## 5. Authentication Controllers

### 5.1 Login Controller
```php
<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

/**
 * @controller LoginController
 * @description Handles user authentication
 */
class LoginController extends Controller
{
    /**
     * Handle user login
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function login(Request $request)
    {
        $credentials = $request->validate([
            'email' => 'required|email',
            'password' => 'required'
        ]);

        if (Auth::attempt($credentials)) {
            $user = Auth::user();
            
            if (!$user->is_active) {
                Auth::logout();
                return response()->json([
                    'message' => 'Account is inactive'
                ], 403);
            }

            $token = $user->createToken('auth-token')->plainTextToken;

            return response()->json([
                'token' => $token,
                'user' => $user
            ]);
        }

        return response()->json([
            'message' => 'Invalid credentials'
        ], 401);
    }

    /**
     * Handle user logout
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();
        
        return response()->json([
            'message' => 'Logged out successfully'
        ]);
    }
}
```

## 6. Routes

### 6.1 API Routes
```php
<?php

use App\Http\Controllers\Auth\LoginController;
use Illuminate\Support\Facades\Route;

Route::prefix('api')->group(function () {
    Route::post('/login', [LoginController::class, 'login']);
    
    Route::middleware('auth:sanctum')->group(function () {
        Route::post('/logout', [LoginController::class, 'logout']);
    });
});
```

## 7. Configuration

### 7.1 Database Configuration
```php
<?php
// config/database.php

return [
    'default' => env('DB_CONNECTION', 'mysql'),

    'connections' => [
        'mysql' => [
            'driver' => 'mysql',
            'host' => env('DB_HOST', '127.0.0.1'),
            'port' => env('DB_PORT', '3306'),
            'database' => env('DB_DATABASE', 'forge'),
            'username' => env('DB_USERNAME', 'forge'),
            'password' => env('DB_PASSWORD', ''),
            'charset' => 'utf8mb4',
            'collation' => 'utf8mb4_unicode_ci',
            'prefix' => '',
            'strict' => true,
            'engine' => null,
        ],

        'tenant' => [
            'driver' => 'mysql',
            'host' => env('DB_HOST', '127.0.0.1'),
            'port' => env('DB_PORT', '3306'),
            'database' => null, // Will be set dynamically
            'username' => env('DB_USERNAME', 'forge'),
            'password' => env('DB_PASSWORD', ''),
            'charset' => 'utf8mb4',
            'collation' => 'utf8mb4_unicode_ci',
            'prefix' => '',
            'strict' => true,
            'engine' => null,
        ],
    ],
];
```

## 8. Usage Examples

### 8.1 Creating a New Tenant
```php
<?php

use App\Models\Tenant;
use Illuminate\Support\Facades\DB;

/**
 * Create a new tenant with its database
 * @param array $data
 * @return Tenant
 */
function createTenant(array $data)
{
    DB::beginTransaction();
    
    try {
        // Create tenant record
        $tenant = Tenant::create([
            'name' => $data['name'],
            'domain' => $data['domain'],
            'database' => 'tenant_' . strtolower($data['domain']),
            'is_active' => true
        ]);

        // Create tenant database
        DB::statement("CREATE DATABASE IF NOT EXISTS {$tenant->database}");
        
        // Switch to tenant database
        config(['database.connections.tenant.database' => $tenant->database]);
        
        // Run migrations for tenant
        Artisan::call('migrate', [
            '--database' => 'tenant',
            '--path' => 'database/migrations/tenant'
        ]);

        DB::commit();
        return $tenant;
    } catch (\Exception $e) {
        DB::rollBack();
        throw $e;
    }
}
```

### 8.2 Creating a Tenant User
```php
<?php

use App\Models\User;
use Illuminate\Support\Facades\Hash;

/**
 * Create a new user for a tenant
 * @param Tenant $tenant
 * @param array $data
 * @return User
 */
function createTenantUser(Tenant $tenant, array $data)
{
    return User::create([
        'tenant_id' => $tenant->id,
        'name' => $data['name'],
        'email' => $data['email'],
        'password' => Hash::make($data['password']),
        'role' => $data['role'] ?? 'user',
        'is_active' => true
    ]);
}
```

## 9. Best Practices

### 9.1 Security
1. Always validate tenant access
2. Use HTTPS for all communications
3. Implement rate limiting
4. Use secure password hashing
5. Implement proper session management

### 9.2 Performance
1. Cache tenant information
2. Use database indexes
3. Implement query optimization
4. Use connection pooling
5. Monitor database performance

### 9.3 Maintenance
1. Regular database backups
2. Monitor tenant databases
3. Implement cleanup procedures
4. Regular security audits
5. Keep dependencies updated

## 10. Error Handling

### 10.1 Common Exceptions
```php
<?php

namespace App\Exceptions;

use Exception;

class TenantNotFoundException extends Exception
{
    protected $message = 'Tenant not found';
    protected $code = 404;
}

class TenantInactiveException extends Exception
{
    protected $message = 'Tenant is inactive';
    protected $code = 403;
}

class InvalidTenantDatabaseException extends Exception
{
    protected $message = 'Invalid tenant database configuration';
    protected $code = 500;
}
```

### 10.2 Exception Handler
```php
<?php

namespace App\Exceptions;

use Illuminate\Foundation\Exceptions\Handler as ExceptionHandler;
use Throwable;

class Handler extends ExceptionHandler
{
    public function register()
    {
        $this->reportable(function (Throwable $e) {
            if ($e instanceof TenantNotFoundException ||
                $e instanceof TenantInactiveException ||
                $e instanceof InvalidTenantDatabaseException) {
                return false;
            }
        });
    }
}
``` 