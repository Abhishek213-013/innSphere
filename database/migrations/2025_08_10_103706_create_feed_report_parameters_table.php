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
        Schema::create('feed_report_parameters', function (Blueprint $table) {
            $table->id();

            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('cascade');
            $table->integer('feed_param_age');
            $table->float('feed_param_standard_feed')->default(0.00);
            $table->float('feed_param_standard_weight')->default(0.00);
            $table->string('feed_param_work_schedule', 512)->nullable();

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
        Schema::dropIfExists('feed_report_parameters');
    }
};
