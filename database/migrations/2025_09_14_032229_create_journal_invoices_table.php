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
        Schema::create('journal_invoices', function (Blueprint $table) {
            $table->id();
            $table->string('entry_type');
            $table->string('series')->nullable();
            $table->string('company_settings')->nullable();
            $table->datetime('posting_date')->nullable();
            $table->string('reference_number')->nullable();
            $table->datetime('reference_date')->nullable();
            $table->float('total_dr')->nullable();
            $table->float('total_cr')->nullable();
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
        Schema::dropIfExists('journal_invoices');
    }
};
