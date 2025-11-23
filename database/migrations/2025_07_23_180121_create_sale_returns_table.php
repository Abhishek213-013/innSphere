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
        Schema::create('sale_returns', function (Blueprint $table) {
            $table->id('id');
            $table->foreignId('branch_id')->nullable()->constrained('branches')->onDelete('cascade');
            $table->foreignId('shade_id')->nullable()->constrained('shades')->onDelete('cascade');
            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('set null');
            $table->foreignId('sale_inv_id')->nullable()->constrained('sale_invoices')->onDelete('cascade');
            $table->foreignId('party_id')->constrained('parties')->onDelete('cascade');
            $table->dateTime('sale_return_date');
            $table->double('sale_return_amount');
            $table->float('sale_return_discount_amount')->nullable();
            $table->double('sale_return_paid_amount')->nullable();
            $table->double('sale_return_due_amount')->nullable();
            $table->double('sale_return_return_amount')->nullable();
            $table->double('sale_return_adj_amount')->nullable();
            $table->foreignId('note_id')->nullable()->constrained('notes')->onDelete('cascade');
            $table->timestamps();
            $table->foreignId('created_by')->constrained('users')->onDelete('cascade');
            $table->foreignId('updated_by')->constrained('users')->onDelete('cascade');
            $table->unsignedTinyInteger('status')->default(1)->comment('0=created | 1=approved | 9=deleted');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('sale_returns');
    }
};
