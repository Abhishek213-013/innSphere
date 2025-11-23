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
        Schema::create('purchase_invoices', function (Blueprint $table) {
            $table->id();
            $table->foreignId('branch_id')->nullable()->constrained('branches')->onDelete('cascade');
            $table->foreignId('supplier_id')->nullable()->constrained('parties')->onDelete('restrict')->comment('party type must be supplier');
            $table->foreignId('shade_id')->nullable()->constrained('shades')->onDelete('set null');
            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('set null');
            $table->string('purchase_chalan_number', 55)->nullable();
            $table->dateTime('purhcase_chalan_date')->nullable();
            $table->dateTime('purchase_inv_date');
            $table->double('purchase_inv_gross_amount')->nullable();
            $table->double('purchase_inv_vat_amount')->nullable();
            $table->double('purchase_inv_tax_amount')->nullable();
            $table->double('purchase_inv_gst_amount')->nullable();
            $table->float('purchase_inv_adjustment_up_amount')->nullable();
            $table->float('purchase_inv_adjustment_down_amount')->nullable();
            $table->float('purchase_inv_discount_percent')->nullable();
            $table->float('purchase_inv_discount_amount')->nullable();
            $table->double('purchase_inv_neet_amount');
            $table->double('purchase_inv_paid_amount')->nullable();
            $table->double('purchase_inv_due_amount')->nullable();
            $table->double('purchase_inv_return_amount')->nullable();
            $table->foreignId('note_id')->nullable()->constrained('notes')->onDelete('set null');
            $table->timestamps();
            $table->foreignId('created_by')->nullable()->constrained('users')->onDelete('set null');
            $table->foreignId('updated_by')->nullable()->constrained('users')->onDelete('set null');
            $table->integer('status')->default(1)->comment('0=inactive | [default]1=active | 9=deleted');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('purchase_invoices');
    }
};
