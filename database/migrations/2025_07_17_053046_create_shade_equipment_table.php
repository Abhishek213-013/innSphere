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
        Schema::create('shade_equipment', function (Blueprint $table) {
            $table->id();
            $table->string('shade_equipment_number', 7);
            $table->string('shade_equipment_name', 127);
            $table->dateTime('shade_equipment_add_date');
            $table->tinyInteger('shade_equipment_warenty')->nullable();
            $table->tinyInteger('shade_equipment_gauranty')->nullable();
            $table->dateTime('shade_equipment_expirity_date')->nullable();
            $table->unsignedBigInteger('created_by')->nullable();
            $table->unsignedBigInteger('updated_by')->nullable();
            $table->tinyInteger('status')->default(1)->comment('0=inactive | 1=active | 2=expire | 9=deleted');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('shade_equipment');
    }
};
