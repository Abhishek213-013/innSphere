<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class ModuleSetup extends Model
{
    use HasFactory,ConnectionSetup;

    protected $fillable = [
        'title',
        'description',
        'status',
        'created_by_id',
        'updated_by_id',
    ];

    public function creator()
    {
        return $this->belongsTo(User::class, 'created_by_id');
    }

    public function updater()
    {
        return $this->belongsTo(User::class, 'updated_by_id');
    }

    public function submodules()
    {
        return $this->hasMany(SubModuleSetup::class, 'module_id');
    }
}
