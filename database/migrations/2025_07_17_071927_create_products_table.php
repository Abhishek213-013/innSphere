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
        Schema::create('products', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('branch_id')->nullable();
            $table->foreign('branch_id')->references('id')->on('branches')->nullOnDelete();

            $table->unsignedBigInteger('product_type_id')->nullable();
            $table->foreign('product_type_id')->references('id')->on('product_categories')->nullOnDelete();

            $table->unsignedBigInteger('product_manuf_id')->nullable();
            $table->foreign('product_manuf_id')->references('id')->on('manufacturers')->nullOnDelete();

            $table->unsignedBigInteger('product_unit_id')->nullable();
            $table->foreign('product_unit_id')->references('id')->on('units')->nullOnDelete();

            $table->string('product_name', 127);
            $table->string('product_detail', 256)->nullable();
            $table->double('product_weight')->nullable();
            $table->string('product_color', 255)->nullable();
            $table->boolean('product_warranty')->default(0)->comment('0=no warranty | 1=have warranty');
            $table->string('product_warranty_duration', 55)->nullable();
            $table->unsignedBigInteger('created_by')->nullable();
            $table->foreign('created_by')->references('id')->on('users')->nullOnDelete();

            $table->unsignedBigInteger('updated_by')->nullable();
            $table->foreign('updated_by')->references('id')->on('users')->nullOnDelete();

            $table->unsignedTinyInteger('status')->default(1)->comment('0=inactive | 1=active | 9=deleted');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('products');
    }
};
