<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class MedicineReport extends Model
{
    use HasFactory, ConnectionSetup;
    protected $fillable = [
        'batch_id',
        'field_officer_id',
        'medicine_report_at_six_eleven_id',
        'medicine_report_at_six_eleven_quantity',
        'medicine_report_at_twelve_four_id',
        'medicine_report_at_twelve_four_quantity',
        'medicine_report_at_five_ten_id',
        'medicine_report_at_five_ten_quantity',
        'medicine_report_with_food_id',
        'medicine_report_with_food_quantity',
        'medicine_report_fided_by',
        'medicine_report_time',
        'created_by',
        'updated_by',
        'status',
    ];

     public function batch()
    {
        return $this->belongsTo(Batch::class, 'batch_id');
    }

    public function fieldOfficer()
    {
        return $this->belongsTo(Party::class, 'field_officer_id');
    }

    public function at_six_eleven()
    {
        return $this->belongsTo(Product::class, 'medicine_report_at_six_eleven_id');
    }

    public function at_twelve_four()
    {
        return $this->belongsTo(Product::class, 'medicine_report_at_twelve_four_id');
    }

    public function at_five_ten()
    {
        return $this->belongsTo(Product::class, 'medicine_report_at_five_ten_id');
    }

    public function with_food()
    {
        return $this->belongsTo(Product::class, 'medicine_report_with_food_id');
    }

    public function fided_by()
    {
        return $this->belongsTo(Party::class, 'medicine_report_fided_by');
    }
}
