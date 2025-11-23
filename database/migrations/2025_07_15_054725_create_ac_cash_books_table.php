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
        Schema::create('ac_cash_books', function (Blueprint $table) {
            $table->id();
            $table->foreignId('branch_id')->nullable()->constrained('branches')->onDelete('set null');
            $table->foreignId('cash_ac_id')->nullable()->constrained('ac_cash_accounts', 'id')->onDelete('set null');

            $table->string('cash_reference', 55)->nullable();
            $table->unsignedBigInteger('cash_reference_id')->nullable();

            $table->string('cash_transaction_for', 55)->nullable();
            $table->unsignedBigInteger('cash_transaction_for_id')->nullable();

            $table->string('cash_transaction_event', 55)->nullable();
            $table->unsignedBigInteger('cash_transaction_event_id')->nullable();

            $table->dateTime('cash_transaction_date');
            $table->double('cash_transaction_amount_in')->default(0);
            $table->double('cash_transaction_amount_out')->default(0);

            $table->unsignedBigInteger('note_id')->nullable(); // optional: add foreign key if note table exists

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
        Schema::dropIfExists('ac_cash_books');
    }
};
