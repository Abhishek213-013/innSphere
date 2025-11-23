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
        Schema::create('ac_transactions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('branch_id')->nullable()->constrained('branches')->onDelete('set null');
            $table->foreignId('cash_book_id')->nullable()->constrained('ac_cash_books')->onDelete('set null');
            $table->foreignId('bank_book_id')->nullable()->constrained('ac_bank_books')->onDelete('set null');

            $table->string('transaction_reference', 55)->nullable();
            $table->unsignedBigInteger('transaction_reference_id')->nullable();

            $table->string('transaction_for', 55)->nullable();
            $table->foreignId('transaction_for_id')->nullable()->constrained('parties')->onDelete('set null');

            $table->string('transaction_event', 55)->nullable();
            $table->unsignedBigInteger('transaction_event_id')->nullable();

            $table->dateTime('transaction_date');

            $table->foreignId('head_id')->nullable()->constrained('ac_heads')->onDelete('set null');

            $table->double('transaction_amount_dr')->default(0);
            $table->double('transaction_amount_cr')->default(0);

            $table->foreignId('note_id')->nullable()->constrained('notes')->onDelete('set null');
            $table->foreignId('created_by')->nullable()->constrained('users')->onDelete('set null');
            $table->foreignId('updated_by')->nullable()->constrained('users')->onDelete('set null');

            $table->tinyInteger('status')->default(1)->comment('0=inactive | 1=active | 9=deleted');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('ac_transactions');
    }
};
