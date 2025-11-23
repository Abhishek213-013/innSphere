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
        Schema::create('company_setups', function (Blueprint $table) {
            $table->id();
            $table->string('company_name');
            $table->string('moto')->nullable();
            $table->text('address')->nullable();
            $table->string('mobile')->nullable();
            $table->string('email')->nullable();
            $table->string('owner_name')->nullable();
            $table->date('opening_date')->nullable();
            $table->string('company_reg_no')->nullable();
            $table->dateTime('company_reg_date')->nullable();
            $table->dateTime('company_last_reg_date')->nullable();
            $table->dateTime('company_next_renewal_date')->nullable();

            $table->string('domain')->nullable();
            $table->string('logo')->nullable();

            $table->bigInteger('bkash_acc')->nullable();
            $table->bigInteger('nagad_acc')->nullable();
            $table->bigInteger('rocket_acc')->nullable();
            $table->bigInteger('tap_acc')->nullable();


            $table->foreignId('created_by_id')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('updated_by_id')->nullable()->constrained('users')->nullOnDelete();
            $table->tinyInteger('status')->default(1);

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('company_setups');
    }
};
