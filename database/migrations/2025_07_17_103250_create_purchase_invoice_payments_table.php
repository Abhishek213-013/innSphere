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
        Schema::create('purchase_invoice_payments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('branch_id')->nullable()->constrained('branches')->onDelete('cascade');
            $table->foreignId('purchase_inv_id')->nullable()->constrained('purchase_invoices')->onDelete('cascade');
            $table->dateTime('purchase_inv_payment_date');
            $table->double('purchase_inv_payment_amount');

            $table->foreignId('party_id')->nullable()->constrained('parties')->onDelete('set null');
            $table->foreignId('cash_book_id')->nullable()->constrained('ac_cash_books')->onDelete('set null');
            $table->foreignId('bank_book_id')->nullable()->constrained('ac_bank_books')->onDelete('set null');
            $table->integer('collection_method')->comment('1=cash | 2=bank | 3=mfs');

            $table->foreignId('note_id')->nullable()->constrained('notes')->onDelete('set null');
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
        Schema::dropIfExists('purchase_invoice_payments');
    }
};
