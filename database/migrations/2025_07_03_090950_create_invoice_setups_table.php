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
        Schema::create('invoice_setups', function (Blueprint $table) {
            $table->id();
            $table->string('header_type')->nullable();
            $table->string('title')->nullable();
            $table->string('subtitle')->nullable();
            $table->string('brief')->nullable();
            $table->string('logo')->nullable();
            $table->string('header_banner')->nullable();
            $table->string('footer_type')->nullable();
            $table->boolean('show_date')->default(false);
            $table->boolean('show_time')->default(false);
            $table->boolean('show_page_number')->default(false);
            $table->boolean('show_printed_by')->default(false);
            $table->string('org_mail')->nullable();
            $table->string('org_phone')->nullable();
            $table->string('org_website')->nullable();
            $table->string('org_address')->nullable();
            $table->string('footer_banner')->nullable();
            $table->string('watermark_type')->nullable();
            $table->string('watermark_text')->nullable();
            $table->string('watermark_image')->nullable();
            $table->boolean('white_print')->default(false);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('invoice_setups');
    }
};
