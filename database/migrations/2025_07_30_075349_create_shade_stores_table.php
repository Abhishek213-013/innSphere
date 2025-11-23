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
        Schema::create('shade_stores', function (Blueprint $table) {
            $table->id();

            $table->foreignId('branch_id')->nullable()->constrained('branches')->onDelete('set null');
            $table->foreignId('shade_id')->nullable()->constrained('shades')->onDelete('set null');
            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('set null');
            $table->foreignId('product_id')->nullable()->constrained('products')->onDelete('set null');
            $table->foreignId('note_id')->nullable()->constrained('notes')->onDelete('set null');


            // Other fields
            $table->double('shade_minimum_stock_quantity');
            $table->float('shade_average_buy_price');
            $table->float('shade_average_sale_price');
            $table->float('shade_average_mrp');
            $table->float('shade_average_whole_sale_price');
            $table->float('shade_last_buy_price')->nullable();
            $table->float('shade_last_mrp')->nullable();
            $table->float('shade_last_sale_price')->nullable();
            $table->float('shade_last_whole_sale_price')->nullable();
            $table->double('shade_stock_quantity');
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
        Schema::dropIfExists('shade_stores');
    }
};
