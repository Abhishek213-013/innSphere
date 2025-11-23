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
        Schema::create('parties', function (Blueprint $table) {
            $table->id();

            // Foreign Keys
            $table->foreignId('user_id')->nullable()->constrained()->nullOnDelete();
            $table->foreignId('party_type_id')->nullable()->constrained('party_types')->nullOnDelete();
            $table->unsignedBigInteger('designation_id')->nullable();
            $table->foreignId('party_img_id')->nullable()->constrained('images')->nullOnDelete();
            $table->double('initial_balance')->nullable();

            // Party Info
            $table->string('party_name');
            $table->string('party_mobile')->nullable();
            $table->string('party_email')->nullable();

            // Present Address
            $table->text('party_present_address')->nullable();
            $table->string('party_present_ps')->nullable();
            $table->string('party_present_district')->nullable();
            $table->unsignedBigInteger('present_division')->nullable();
            $table->unsignedBigInteger('present_union')->nullable();

            // Permanent Address
            $table->text('party_parmanent_address')->nullable();
            $table->string('party_parmanent_ps')->nullable();
            $table->string('party_parmanent_district')->nullable();
            $table->unsignedBigInteger('permanent_division')->nullable();
            $table->unsignedBigInteger('permanent_union')->nullable();

            // Audit Fields
            $table->foreignId('created_by_id')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('updated_by_id')->nullable()->constrained('users')->nullOnDelete();

            // Status
            $table->boolean('status')->default(true);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('parties');
    }
};
