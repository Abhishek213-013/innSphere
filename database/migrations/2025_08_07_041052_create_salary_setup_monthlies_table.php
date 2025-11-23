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
        Schema::create('salary_setup_monthlies', function (Blueprint $table) {
            $table->id();

            $table->foreignId('employee_id')->nullable()->constrained('parties')->onDelete('set null');
            $table->tinyInteger('sal_setup_monthly_for_month');
            $table->smallInteger('sal_setup_monthly_for_year');
            $table->float('sal_setup_monthly_basic')->default(0.00);
            $table->float('sal_setup_monthly_medical')->default(0.00);
            $table->float('sal_setup_monthly_house_rent')->default(0.00);
            $table->float('sal_setup_monthly_transport_allowence')->default(0.00);
            $table->float('sal_setup_monthly_dining_allowance')->default(0.00);
            $table->float('sal_setup_monthly_attendence_bonus')->default(0.00);
            $table->float('sal_setup_monthly_other_pay')->default(0.00);
            $table->float('sal_setup_monthly_absent_deduction')->default(0.00);
            $table->float('sal_setup_monthly_other_deduction')->default(0.00);
            $table->float('sal_setup_monthly_advance_deduction')->default(0.00);
            $table->float('salary_pay_pf_deduction')->default(0.00);
            $table->float('salary_pay_gratuity_deduction')->default(0.00);
            $table->string('sal_setup_monthly_note', 256)->nullable();
            $table->datetime('sal_setup_date');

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
        Schema::dropIfExists('salary_setup_monthlies');
    }
};
