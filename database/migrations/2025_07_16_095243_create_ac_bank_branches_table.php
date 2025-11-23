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
        Schema::create('ac_bank_branches', function (Blueprint $table) {
            $table->id();

            $table->foreignId('bank_id')->nullable()->constrained('ac_banks')->onDelete('set null');

            $table->string('bank_branch_name', 127);



            $table->foreignId('division_id')->nullable()->constrained('divisions')->onDelete('set null');
            $table->foreignId('district_id')->nullable()->constrained('districts')->onDelete('set null');
            $table->foreignId('upazila_id')->nullable()->constrained('upazilas')->onDelete('set null');

            $table->string('branch_address', 127)->nullable();
            $table->string('branch_swift_code', 55)->nullable();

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
        Schema::dropIfExists('ac_bank_branches');
    }
};
