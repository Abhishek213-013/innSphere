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
        Schema::create('journal_invoice_items', function (Blueprint $table) {
            $table->id();
            $table->foreignId('journal_inv_id')->nullable()->constrained('purchase_invoice_items')->onDelete('cascade');
            $table->foreignId('party_type_id')->nullable()->constrained('party_types')->onDelete('set null');
            $table->foreignId('party_id')->nullable()->constrained('parties')->onDelete('set null');
            $table->foreignId('head_id')->nullable()->constrained('ac_heads')->onDelete('set null');
            $table->float('dr')->nullable();
            $table->float('cr')->nullable();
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
        Schema::dropIfExists('journal_invoice_items');
    }
};
