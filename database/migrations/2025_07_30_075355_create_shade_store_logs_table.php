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
        Schema::create('shade_store_logs', function (Blueprint $table) {
            $table->id();

            $table->foreignId('branch_id')->nullable()->constrained('branches')->onDelete('set null');
            $table->foreignId('shade_id')->nullable()->constrained('shades')->onDelete('set null');
            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('set null');
            $table->foreignId('product_id')->nullable()->constrained('products')->onDelete('set null');
            $table->string('product_type', 55)->nullable();
            //product_type varchar(7) [note: "A,B,C,D,E,F"]
            $table->foreignId('note_id')->nullable()->constrained('notes')->onDelete('set null');
            $table->unsignedBigInteger('shade_store_log_event_id')->nullable();
            $table->unsignedBigInteger('store_log_reference_id')->nullable();

            $table->string('shade_store_log_reference', 55)->nullable();
            $table->string('shade_store_log_event', 55)->nullable();

            $table->float('shade_average_buy_price')->nullable();
            $table->float('shade_product_mrp')->nullable();
            $table->float('shade_sale_inv_item_price')->nullable();
            $table->float('shade_whole_sale_price')->nullable();

            $table->double('shade_store_log_in_quantity')->nullable();
            $table->double('shade_store_log_out_quantity')->nullable();

            $table->unsignedTinyInteger('status')->default(2)->comment('0=created | 1=delivered | 2=received by shade | 9=deleted');

            $table->timestamps();

            $table->foreignId('created_by')->nullable()->constrained('users')->onDelete('set null');
            $table->foreignId('updated_by')->nullable()->constrained('users')->onDelete('set null');

        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('shade_store_logs');
    }
};
