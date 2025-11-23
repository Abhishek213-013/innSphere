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
        Schema::create('salary_pay_monthlies', function (Blueprint $table) {
            $table->id();


            $table->foreignId('employee_id')->nullable()->constrained('parties')->onDelete('set null');
            $table->foreignId('sal_setup_monthly_id')->nullable()->constrained('salary_setup_monthlies')->onDelete('cascade');

            $table->tinyInteger('salary_pay_for_month');
            $table->smallInteger('salary_pay_for_year');
            $table->datetime('salary_pay_date');
            $table->float('salary_pay_amount')->default(0.00);
            $table->string('salary_pay_note', 256);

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
        Schema::dropIfExists('salary_pay_monthlies');
    }
};
