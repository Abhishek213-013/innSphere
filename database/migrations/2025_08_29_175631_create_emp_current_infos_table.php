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
        Schema::create('emp_current_infos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('employee_id')->constrained('parties')->onDelete('cascade');
             $table->foreignId('designation_id')->nullable()->constrained('designations')->onDelete('set null');
            $table->float('sal_desig_basic')->default(0.00);
            $table->float('sal_desig_medical')->default(0.00);
            $table->float('sal_desig_house_rent')->default(0.00);
            $table->float('sal_desig_transport_allowance')->default(0.00);
            $table->float('sal_desig_dining_allowance')->default(0.00);
            $table->float('sal_desig_attendance_bonus')->default(0.00);
            $table->float('sal_desig_other_pay')->default(0.00);
            $table->date('sal_desig_effective_from');
            $table->date('sal_desig_effective_to')->nullable();
            $table->string('sal_desig_note', 256)->nullable();
            $table->float('performance_score')->default(0.00);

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
        Schema::dropIfExists('emp_current_infos');
    }
};
