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
        Schema::create('emp_experience_infos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('employee_id')->constrained('parties')->onDelete('cascade');
            $table->string('company_name', 255);
            $table->string('position', 100);
            $table->date('start_date');
            $table->date('end_date')->nullable();
            $table->text('description')->nullable();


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
        Schema::dropIfExists('emp_experience_infos');
    }
};
