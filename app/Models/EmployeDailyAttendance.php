<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class EmployeDailyAttendance extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'party_id',
        'emp_att_date',
        'attendence_type_id',
        'created_by',
        'updated_by',
        'status',
    ];

    public function party()
    {
        return $this->belongsTo(Party::class, 'party_id', 'id');
    }

    public function attendanceType()
    {
        return $this->belongsTo(AttendanceType::class, 'attendence_type_id');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
}
