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
        Schema::create('ac_bank_accounts', function (Blueprint $table) {
            $table->id();
            $table->foreignId('branch_id')->nullable()->constrained('ac_bank_branches')->onDelete('set null');
            $table->foreignId('bank_id')->nullable()->constrained('ac_banks')->onDelete('set null');
            $table->string('bank_account_title', 127);
            $table->string('bank_account_number', 127);
            $table->tinyInteger('bank_account_type')->comment('1=Personal, 2=Company, 3=Current, 4=Savings, 5=Salary, 6=MFS');
            $table->dateTime('bank_account_opening_date');
            $table->double('bank_account_opening_amount')->default(0);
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
        Schema::dropIfExists('ac_bank_accounts');
    }
};
