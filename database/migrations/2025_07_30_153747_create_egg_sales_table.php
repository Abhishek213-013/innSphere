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
        Schema::create('egg_sales', function (Blueprint $table) {
            $table->id();
            $table->foreignId('shade_id')->nullable()->constrained('shades')->onDelete('set null');
            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('set null');
            $table->foreignId('party_id')->nullable()->constrained('parties')->onDelete('set null');
            $table->foreignId('product_id')->nullable()->constrained('products')->onDelete('set null');


            $table->dateTime('egg_sale_date');
            $table->string('egg_sale_category', 7)->nullable();
            $table->integer('egg_sale_quantity')->length(7)->nullable();
            $table->float('meat_weight')->nullable();
            $table->float('egg_sale_rate');
            $table->double('egg_sale_collection_amount');
            $table->integer('egg_sale_by')->length(12)->comment('Who sale this')->nullable();
            $table->foreignId('egg_sale_delivery_by')->nullable()->constrained('users')->onDelete('set null')->comment('Who deliver from shade this');

            $table->integer('egg_sale_delivery_quantity')->length(7)->nullable();
            $table->dateTime('egg_sale_delivery_date')->nullable();
            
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
        Schema::dropIfExists('egg_sales');
    }
};
