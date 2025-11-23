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
        Schema::create('batches', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('shade_id');
            $table->foreign('shade_id')->nullable()->references('id')->on('shades')->onDelete('cascade');
            $table->string('batch_number', 55);
            $table->string('batch_title', 127);
            $table->string('batch_note', 256)->nullable();
            $table->string('production_item_type', 55)->comment('broiler | layer');
            $table->integer('batch_standard_quantity')->comment('How many chicks should be placed');
            $table->float('batch_processing_fee')->default(0);

            $table->float('batch_fixed_production_cost')->default(0);
            $table->float('batch_fixed_cost_for_meat')->default(0);

            $table->float('batch_khamari_incentive')->default(0);
            $table->float('batch_khamari_profit_share')->default(0);
            $table->float('batch_khamari_processing_fee_share')->default(0)->comments('Processing fee will configure in % of total processing fee');
            $table->float('batch_khamari_loss_share')->default(0)->comments('Loss share will configure in %');
            $table->dateTime('batch_start_date');
            $table->dateTime('batch_end_date')->nullable();
            $table->integer('batch_duration')->default(30)->comment('Batch duration in days');
            $table->unsignedBigInteger('created_by')->nullable();
            $table->unsignedBigInteger('updated_by')->nullable();
            $table->tinyInteger('status')->default(1)->comment('0=inactive | 1=active | 2=ready for sale | 3=sold | 4=delivered and close batch | 9=deleted');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('batches');
    }
};
