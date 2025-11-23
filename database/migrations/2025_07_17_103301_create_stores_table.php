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
        Schema::create('stores', function (Blueprint $table) {
            $table->id();
            $table->foreignId('branch_id')->nullable()->constrained('branches')->onDelete('cascade');
            $table->foreignId('shade_id')->nullable()->constrained('shades')->onDelete('restrict');
            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('set null');
            $table->foreignId('product_id')->constrained('products')->onDelete('restrict');
            $table->double('minimum_stock_quantity')->nullable();
            $table->float('average_buy_price')->nullable();
            $table->float('average_sale_price')->nullable();
            $table->float('average_mrp')->nullable();
            $table->float('average_whole_sale_price')->nullable();
            $table->float('last_buy_price')->nullable();
            $table->float('last_mrp')->nullable();
            $table->float('last_sale_price')->nullable();
            $table->float('last_whole_sale_price')->nullable();
            $table->double('stock_quantity')->nullable();
            $table->integer('status')->default(1)->comment('0=inactive | [default]1=active | 9=deleted');
            $table->timestamps();

        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('stores');
    }
};
