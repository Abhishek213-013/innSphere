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
        Schema::create('expense_vouchers', function (Blueprint $table) {
            $table->id();
            $table->foreignId('party_id')->constrained('parties')->onDelete('cascade');
            $table->foreignId('head_id')->constrained('ac_heads')->onDelete('cascade');
            $table->bigInteger('shade_id')->nullable();
            $table->bigInteger('batch_id')->nullable();
            $table->dateTime('exp_voucher_date');
            $table->string('exp_voucehr_note', 512);
            $table->double('exp_voucerh_amount');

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
        Schema::dropIfExists('expense_vouchers');
    }
};
