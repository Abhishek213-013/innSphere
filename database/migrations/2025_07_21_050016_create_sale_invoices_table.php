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
        Schema::create('sale_invoices', function (Blueprint $table) {
            $table->id();
            $table->foreignId('branch_id')->nullable()->constrained()->onDelete('cascade');
            $table->foreignId('party_id')->nullable()->constrained('parties')->onDelete('cascade')->comment('only customer type party will allowed in sale');
            $table->foreignId('shade_id')->nullable('shades')->constrained()->onDelete('set null')->comment('If product for any shade or CBF customer it not be null');
            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('set null');
            $table->string('sale_inv_memo_no', 12)->nullable()->comment('X manual memo or receipt number if have');
            $table->integer('sale_inv_quantity');
            $table->dateTime('sale_inv_date');
            $table->double('sale_inv_gross_amount')->nullable();
            $table->float('sale_inv_discount_percent')->nullable();
            $table->float('sale_inv_discount_amount')->nullable();
            $table->float('slae_inv_vat_amount')->nullable();
            $table->float('slae_inv_gst_amount')->nullable();
            $table->float('sale_inv_adjustment_up_amount')->nullable();
            $table->float('sale_inv_adjustment_down_amount')->nullable();
            $table->double('sale_inv_neet_amount');
            $table->double('sale_inv_paid_amount')->nullable();
            $table->double('sale_inv_due_amount')->nullable();
            $table->double('sale_inv_return_amount')->nullable();
            $table->foreignId('note_id')->nullable()->constrained()->onDelete('set null');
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
        Schema::dropIfExists('sale_invoices');
    }
};
