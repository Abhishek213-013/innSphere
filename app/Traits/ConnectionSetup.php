<?php

namespace App\Traits;

use App\Models\Tenant;
use Illuminate\Http\Request;
use Illuminate\Contracts\Session\Session;
use Illuminate\Support\Facades\DB;

trait ConnectionSetup
{
    // This method is automatically called when the trait is used in a model
    public static function bootConnectionSetup()
    {

    }

    public function initializeConnectionSetup()
    {
        if (session('connection') == 'tenant') {
            config(['database.connections.tenant.database' => session('database')]);
            DB::purge('tenant');
            DB::reconnect('tenant');
            $this->setConnection('tenant');
        }
    }
}
