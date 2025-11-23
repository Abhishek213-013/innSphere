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
        Schema::create('feed_reports', function (Blueprint $table) {
            $table->id();
            $table->foreignId('feed_parameter_id')->nullable()->constrained('feed_report_parameters')->onDelete('set null');
            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('cascade');
            $table->foreignId('field_officer_id')->nullable()->constrained('field_officers')->onDelete('cascade');
            $table->float('feed_report_consume')->default(0.00);
            $table->float('feed_report_consume_actual')->default(0.00);
            $table->float('feed_report_weight_actual')->default(0.00);
            $table->integer('feed_report_deth_count')->default(0);
            $table->dateTime('feed_report_time');

            $table->unsignedTinyInteger('status')->default(1)->comment('0=inactive | 1=active | 9=deleted');
            $table->foreignId('created_by')->nullable()->constrained('users')->onDelete('set null');
            $table->foreignId('updated_by')->nullable()->constrained('users')->onDelete('set null');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('feed_reports');
    }
};
