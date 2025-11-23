<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;

class PrintSetup extends Model
{
    use HasFactory, ConnectionSetup;


    protected $fillable = [
        'header_type',
        'title',
        'subtitle',
        'brief',
        'logo',
        'header_banner',
        'footer_type',
        'show_date',
        'show_time',
        'show_page_number',
        'show_printed_by',
        'org_mail',
        'org_phone',
        'org_website',
        'org_address',
        'footer_banner',
        'watermark_type',
        'watermark_text',
        'watermark_image',
        'white_print',
        'created_by',
        'updated_by',
    ];

    protected $casts = [
        'show_date' => 'boolean',
        'show_time' => 'boolean',
        'show_page_number' => 'boolean',
        'show_printed_by' => 'boolean',
        'white_print' => 'boolean',
    ];

    /**
     * Get the user who created the record.
     */
    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    /**
     * Get the user who last updated the record.
     */
    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by');
    }
}
