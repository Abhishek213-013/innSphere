<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class SalarySetupDesignationWise extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'designition_id',
        'sal_desig_basic',
        'sal_desig_medical',
        'sal_desig_house_rent',
        'sal_desig_transport_allowence',
        'sal_desig_dining_allowance',
        'sal_desig_attendence_bounus',
        'sal_desig_other_pay',
        'sal_desig_effective_from',
        'sal_desig_effective_to',
        'sal_desig_note',
        'created_by',
        'updated_by',
        'status',
    ];

    public function designation()
    {
        return $this->belongsTo(Designation::class, 'designition_id');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by', 'id');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by', 'id');
    }
}
