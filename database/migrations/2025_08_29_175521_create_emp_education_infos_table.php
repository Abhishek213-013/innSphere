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
        Schema::create('emp_education_infos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('employee_id')->constrained('parties')->onDelete('cascade');
            $table->string('examination', 100);
            $table->integer('year');
            $table->decimal('gpa', 3, 2);
            $table->string('institution', 255)->nullable();
            $table->string('board', 100)->nullable();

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
        Schema::dropIfExists('emp_education_infos');
    }
};
