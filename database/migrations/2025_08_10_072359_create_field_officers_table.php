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
        Schema::create('field_officers', function (Blueprint $table) {
            $table->id();
            $table->foreignId('officer_id')->nullable()->constrained('parties')->onDelete('set null');
            $table->foreignId('shade_id')->nullable()->constrained('shades')->onDelete('set null');
            $table->datetime('assigned_date')->nullable();
            $table->unsignedTinyInteger('status')->default(1)->comment('0=inactive | 1=active | 2=inactive | 9=deleted');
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
        Schema::dropIfExists('field_officers');
    }
};
