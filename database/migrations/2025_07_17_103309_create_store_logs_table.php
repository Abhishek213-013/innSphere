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
        Schema::create('store_logs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('branch_id')->nullable()->constrained('branches')->onDelete('cascade');
            $table->foreignId('shade_id')->nullable()->constrained('shades')->onDelete('restrict');
            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('set null');
            $table->foreignId('product_id')->nullable()->constrained('products')->onDelete('restrict');
            $table->string('store_log_reference', 55)->nullable();
            $table->unsignedBigInteger('store_log_reference_id')->nullable();
            $table->string('store_log_event', 55)->nullable();
            $table->unsignedBigInteger('store_log_event_id')->nullable();
            $table->double('store_log_in_quantity')->nullable();
            $table->double('store_log_out_quantity')->nullable();
            $table->float('average_buy_price')->nullable();
            $table->float('product_mrp')->nullable();
            $table->float('sale_inv_item_price')->nullable();
            $table->float('whole_sale_price')->nullable();
            $table->double('shade_log_in_quantity')->nullable();
            $table->double('shade_log_out_quantity')->nullable();
            $table->foreignId('note_id')->nullable()->constrained('notes')->onDelete('set null');
            $table->foreignId('created_by')->nullable()->constrained('users')->onDelete('set null');
            $table->foreignId('updated_by')->nullable()->constrained('users')->onDelete('set null');
            $table->integer('status')->default(2)->comment('0=created | 1=delivered | [default]2=received by shade | 9=deleted');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('store_logs');
    }
};
