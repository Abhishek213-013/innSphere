<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;
use App\Traits\ConnectionSetup;

class TenantInfo extends Model
{



    protected $fillable = [
        'user_id',
        'name',
        'domain',
        'database',
        'db_username',
        'db_password',
        'created_by_id',
        'updated_by_id'
    ];
    protected $db_name;

    public function __construct($db_name = null)
    {
        $this->db_name = $db_name;
    }

    protected static function booted()
    {
        static::creating(fn(TenantInfo $model) => $model->createDatabase());
    }

    public function createDatabase()
    {
        DB::statement("CREATE DATABASE {$this->db_name}");
    }
}
