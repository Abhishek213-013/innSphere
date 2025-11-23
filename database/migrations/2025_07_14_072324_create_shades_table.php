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
        Schema::create('shades', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('khamari_id')->nullable(); // party id
            $table->string('shade_name', 155);
            $table->string('shade_address', 227)->nullable();
            $table->unsignedBigInteger('active_batch_id')->nullable();
            $table->unsignedBigInteger('shade_upazila_id')->nullable();
            $table->unsignedBigInteger('shade_district_id')->nullable();
            $table->integer('shade_width')->comment('in feet')->nullable();
            $table->integer('shade_length')->comment('in feet')->nullable();
            $table->integer('shade_height')->comment('in feet')->nullable();
            $table->integer('shade_capacity')->comment('in feet')->nullable();
            $table->string('shade_condition', 127)->nullable()->comment('Note about shade current condition. Like: Chicks batch is running, it over heating and need to update heating system');


            $table->timestamps();

            $table->unsignedBigInteger('created_by')->nullable();
            $table->unsignedBigInteger('updated_by')->nullable();

            $table->tinyInteger('status')->default(1)->comment('1=active | 0=inactive | 2=production running | 3=need to clean | 4=ready for new batch');

            // Optional foreign keys (if needed, uncomment below)
             $table->foreign('khamari_id')->references('id')->on('parties')->onDelete('set null');
             $table->foreign('shade_upazila_id')->references('id')->on('upazilas')->onDelete('set null');
             $table->foreign('shade_district_id')->references('id')->on('districts')->onDelete('set null');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('shades');
    }
};
