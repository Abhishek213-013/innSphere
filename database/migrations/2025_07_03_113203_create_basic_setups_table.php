<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('basic_setups', function (Blueprint $table) {

            $table->id();

            // Foreign keys
            //$table->foreignId('language_id')->constrained('languages')->cascadeOnDelete();
            //$table->foreignId('timezone_id')->constrained('timezones')->cascadeOnDelete();
            //$table->foreignId('dateformat_id')->constrained('date_formats')->cascadeOnDelete();
            //$table->foreignId('currency_id')->constrained('currencies')->cascadeOnDelete();
            //$table->foreignId('theme_color_id')->constrained('theme_colors')->cascadeOnDelete();
            //$table->foreignId('print_setup_id')->constrained('print_setups')->cascadeOnDelete();
            //$table->foreignId('invoice_setup_id')->constrained('invoice_setups')->cascadeOnDelete();

            $table->foreignId('language_id')->nullable()->constrained('languages')->cascadeOnDelete();
            $table->foreignId('timezone_id')->nullable()->constrained('timezones')->cascadeOnDelete();
            $table->foreignId('dateformat_id')->nullable()->constrained('date_formats')->cascadeOnDelete();
            $table->foreignId('currency_id')->nullable()->constrained('currencies')->cascadeOnDelete();
            $table->foreignId('theme_color_id')->nullable()->constrained('theme_colors')->cascadeOnDelete();
            $table->foreignId('print_setup_id')->nullable()->constrained('print_setups')->cascadeOnDelete();
            $table->foreignId('invoice_setup_id')->nullable()->constrained('invoice_setups')->cascadeOnDelete();

            // Other setup fields
            $table->unsignedTinyInteger('decimal_point_length')->nullable();
            $table->unsignedTinyInteger('working_day')->nullable();
            $table->unsignedTinyInteger('number_of_week')->nullable();
            $table->unsignedTinyInteger('number_of_day_of_year')->nullable();
            $table->unsignedTinyInteger('number_of_month')->nullable();

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('basic_setups');
    }
};
