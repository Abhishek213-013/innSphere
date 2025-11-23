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
        Schema::create('damage_record_items', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('damage_record_id')->nullable();
            $table->unsignedBigInteger('product_id')->nullable();
            $table->integer('damage_return_product_quantity')->nullable();
            $table->double('damage_return_product_price')->nullable();
            $table->double('damage_return_item_discount')->nullable();
            $table->unsignedBigInteger('created_by')->nullable();
            $table->unsignedBigInteger('updated_by')->nullable();
            $table->tinyInteger('status')->default(1)->comment('0=created | 1=approved | 9=deleted');

            $table->foreign('damage_record_id')->references('id')->on('damage_records')->onDelete('cascade');
            $table->foreign('created_by')->references('id')->on('users');
            $table->foreign('updated_by')->references('id')->on('users');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('damage_record_items');
    }
};
