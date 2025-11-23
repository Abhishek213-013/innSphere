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
        Schema::create('purchase_invoice_items', function (Blueprint $table) {
            $table->id();
            $table->foreignId('purchase_inv_id')->nullable()->constrained('purchase_invoices')->onDelete('cascade');
            $table->foreignId('product_id')->nullable()->constrained('products')->onDelete('restrict');
            $table->unsignedInteger('purchase_prduct_quantity')->nullable();
            $table->float('meat_weight')->nullable();
            $table->float('purchase_price')->nullable();
            $table->float('product_mrp')->nullable();
            $table->float('product_sale_price')->nullable();
            $table->float('product_whole_sale_price')->nullable();
            $table->foreignId('created_by')->nullable()->constrained('users')->onDelete('set null');
            $table->foreignId('updated_by')->nullable()->constrained('users')->onDelete('set null');
            $table->integer('status')->default(1)->comment('0=inactive | [default]1=active | 9=deleted');
            $table->timestamps();

        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('purchase_invoice_items');
    }
};
