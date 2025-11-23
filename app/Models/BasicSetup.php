<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use App\Traits\ConnectionSetup;


class BasicSetup extends Model
{
    use HasFactory, ConnectionSetup;

    protected $fillable = [
        'language_id',
        'timezone_id',
        'dateformat_id',
        'currency_id',
        'theme_color_id',
        'print_setup_id',
        'invoice_setup_id',
        'decimal_point_length',
        'working_day',
        'number_of_week',
        'number_of_day_of_year',
        'number_of_month',
    ];

    public function language()
    {
        return $this->belongsTo(Language::class);
    }
    public function timezone()
    {
        return $this->belongsTo(Timezone::class);
    }
    public function dateformat()
    {
        return $this->belongsTo(DateFormat::class);
    }
    public function currency()
    {
        return $this->belongsTo(Currency::class);
    }
    public function themeColor()
    {
        return $this->belongsTo(ThemeColor::class);
    }
    public function printSetup()
    {
        return $this->belongsTo(PrintSetup::class);
    }
    public function invoiceSetup()
    {
        return $this->belongsTo(InvoiceSetup::class);
    }
}
