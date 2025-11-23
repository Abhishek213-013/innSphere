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
        Schema::create('salary_setup_employee_extra_benefits', function (Blueprint $table) {
            $table->id();

            $table->foreignId('employee_id')->nullable()->constrained('parties')->onDelete('set null');
            $table->float('sal_emp_ext_benifit_transport_allowence')->default(0.00);
            $table->float('sal_emp_ext_benifit_dining_allowance')->default(0.00);
            $table->float('sal_emp_ext_benifit_attendence_bonus')->default(0.00);
            $table->float('sal_emp_ext_benifit_other_pay')->default(0.00);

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
        Schema::dropIfExists('salary_setup_employee_extra_benefits');
    }
};
