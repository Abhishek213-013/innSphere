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
        Schema::create('sale_invoice_payments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('branch_id')->nullable()->constrained()->onDelete('cascade');
            $table->foreignId('sale_inv_id')->nullable()->constrained('sale_invoices')->onDelete('cascade');
            $table->dateTime('sale_payment_date');
            $table->double('sale_payment_amount');
            $table->string('collection_method')->nullable();

            $table->foreignId('party_id')->nullable()->constrained('parties')->onDelete('set null');
            $table->foreignId('cash_book_id')->nullable()->constrained('ac_cash_books')->onDelete('cascade');
            $table->foreignId('bank_book_id')->nullable()->constrained('ac_bank_books')->onDelete('cascade');


            $table->foreignId('note_id')->nullable()->constrained()->onDelete('set null');
            $table->timestamps();
            $table->foreignId('created_by')->constrained('users')->onDelete('cascade');
            $table->foreignId('updated_by')->constrained('users')->onDelete('cascade');
            $table->integer('status')->default(1)->comment('0=created | [default] 1=approved | 9=deleted');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('sale_invoice_payments');
    }
};
