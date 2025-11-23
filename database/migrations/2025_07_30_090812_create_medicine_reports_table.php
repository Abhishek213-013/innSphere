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
        Schema::create('medicine_reports', function (Blueprint $table) {
            $table->id();

            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('cascade');
            $table->foreignId('field_officer_id')->nullable()->constrained('parties')->onDelete('cascade');

            $table->unsignedBigInteger('medicine_report_at_six_eleven_id')->nullable();
            $table->float('medicine_report_at_six_eleven_quantity')->default(0);

            $table->unsignedBigInteger('medicine_report_at_twelve_four_id')->nullable();
            $table->float('medicine_report_at_twelve_four_quantity')->default(0);

            $table->unsignedBigInteger('medicine_report_at_five_ten_id')->nullable();
            $table->float('medicine_report_at_five_ten_quantity')->default(0);

            $table->unsignedBigInteger('medicine_report_with_food_id')->nullable();
            $table->float('medicine_report_with_food_quantity')->default(0);

            $table->foreignId('medicine_report_fided_by')->nullable()->constrained('parties')->onDelete('cascade');

            $table->dateTime('medicine_report_time');

            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('updated_by')->nullable()->constrained('users')->nullOnDelete();

            $table->tinyInteger('status')->default(1)->comment('0=created, 1=approved, 9=deleted');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('medicine_reports');
    }
};
