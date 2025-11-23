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
        Schema::create('income_voucher_payments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('party_id')->constrained('parties')->onDelete('cascade');
            $table->foreignId('inc_vou_id')->constrained('income_vouchers')->onDelete('cascade');
            $table->dateTime('inc_vou_pay_date');
            $table->double('inc_vou_pay_amount');
            $table->string('inc_vou_pay_note', 512);
            $table->timestamps();
            $table->foreignId('created_by')->constrained('users')->onDelete('cascade');
            $table->foreignId('updated_by')->constrained('users')->onDelete('cascade');
            $table->tinyInteger('status')->default(1)->comment('0=created | 1=approved | 9=deleted');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('income_voucher_payments');
    }
};
