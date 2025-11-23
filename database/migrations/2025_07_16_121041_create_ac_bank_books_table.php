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
        Schema::create('ac_bank_books', function (Blueprint $table) {
            $table->id();

            $table->foreignId('branch_id')->nullable()->constrained('branches')->onDelete('set null');
            $table->foreignId('bank_ac_id')->nullable()->constrained('ac_bank_accounts')->onDelete('set null');

            $table->string('bank_reference', 55)->nullable();
            $table->unsignedBigInteger('bank_reference_id')->nullable();

            $table->string('bank_transaction_for', 55)->nullable();
            $table->foreignId('bank_transaction_for_id')->nullable()->constrained('parties')->onDelete('set null');

            $table->string('bank_transaction_event', 55)->nullable();
            $table->unsignedBigInteger('bank_transaction_event_id')->nullable();

            $table->dateTime('bank_transaction_date')->nullable();
            $table->string('bank_transaction_type', 55)->nullable();

            //$table->foreignId('client_bank_id')->nullable()->constrained('ac_banks')->onDelete('set null');
            $table->string('client_bank_account', 55)->nullable();
            $table->string('client_bank_name', 55)->nullable();
            $table->string('client_cheque_no', 55)->nullable();
            $table->date('client_cheque_date')->nullable();

            $table->string('bank_cheque_action', 55)->nullable();
            $table->dateTime('bank_cheque_action_date')->nullable();

            $table->string('bank_transaction_number', 127)->nullable();
            $table->double('bank_transaction_amount_in')->nullable()->default(0);
            $table->double('bank_transaction_amount_out')->nullable()->default(0);

            $table->unsignedBigInteger('note_id')->nullable(); 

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
        Schema::dropIfExists('ac_bank_books');
    }
};
