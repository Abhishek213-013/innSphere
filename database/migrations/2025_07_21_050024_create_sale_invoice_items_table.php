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
        Schema::create('sale_invoice_items', function (Blueprint $table) {
            $table->id();
            $table->foreignId('sale_inv_id')->constrained('sale_invoices')->onDelete('cascade');
            $table->foreignId('product_id')->constrained()->onDelete('cascade');
            $table->foreignId('product_unit')->nullable()->constrained('units')->onDelete('cascade');
            $table->double('product_quantity');
            $table->float('meat_weight')->nullable();
            $table->float('sale_inv_item_price');
            $table->float('sale_inv_item_setup_discount');
            $table->float('sale_inv_item_sale_discount');
            $table->timestamps();
            $table->foreignId('created_by')->constrained('users')->onDelete('cascade');
            $table->foreignId('updated_by')->constrained('users')->onDelete('cascade');
            $table->integer('status')->default(1)->comment('0=created | [default] 1=delivered | 9=deleted');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('sale_invoice_items');
    }
};
