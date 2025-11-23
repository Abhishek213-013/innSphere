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
        Schema::create('internal_transfers', function (Blueprint $table) {
            $table->id();
            $table->string('manual_voucher')->nullable();
            $table->datetime('manual_voucher_date')->nullable();
            $table->datetime('internal_trf_date')->nullable();
            $table->unsignedBigInteger('from_acc_id');
            $table->string('from_type');
            $table->unsignedBigInteger('to_acc_id');
            $table->string('to_type');
            $table->float('amount');
            $table->longText('note')->nullable();
            $table->unsignedTinyInteger('status')->default(1)->comment('0=inactive | 1=active | 2=inactive | 9=deleted');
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
        Schema::dropIfExists('internal_transfers');
    }
};
