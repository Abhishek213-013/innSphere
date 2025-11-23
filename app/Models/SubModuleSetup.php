<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class SubModuleSetup extends Model
{

    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'title',
        'module_id',
        'description',
        'status',
        'created_by_id',
        'updated_by_id',
    ];
    public function permissions()
    {
        return $this->hasMany(\Spatie\Permission\Models\Permission::class, 'submodule_id');
    }
}
