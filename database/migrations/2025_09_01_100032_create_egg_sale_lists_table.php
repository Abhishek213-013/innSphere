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
        Schema::create('egg_sale_lists', function (Blueprint $table) {
            $table->id();

            $table->foreignId('egg_sale_inv_id')->constrained('egg_sales')->onDelete('cascade');
            $table->string('category')->nullable();
            $table->float('quantity')->nullable();
            $table->float('rate')->nullable();
            $table->float('total')->nullable();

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
        Schema::dropIfExists('egg_sale_lists');
    }
};
