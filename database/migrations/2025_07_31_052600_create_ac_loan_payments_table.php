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
        Schema::create('ac_loan_payments', function (Blueprint $table) {
            $table->id();

            $table->foreignId('loan_id')->nullable()->constrained('ac_loans')->onDelete('set null');
            $table->foreignId('party_id')->nullable()->constrained('parties')->onDelete('set null');

            $table->dateTime('loan_payment_date')->nullable();
            $table->double('loan_payment_amount')->nullable();
            $table->double('loan_interest_amount')->nullable();
            $table->longText('loan_payment_note')->nullable();
            //$table->foreignId('loan_payment_note')->nullable()->constrained('notes')->onDelete('set null');

            $table->unsignedTinyInteger('status')->default(1)->comment('0=inactive | 1=active | 9=deleted');
            $table->foreignId('created_by')->nullable()->constrained('users')->onDelete('set null');
            $table->foreignId('updated_by')->nullable()->constrained('users')->onDelete('set null');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('ac_loan_payments');
    }
};
