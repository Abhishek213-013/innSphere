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
        Schema::create('egg_collections', function (Blueprint $table) {
            $table->id();

            $table->foreignId('shade_id')->nullable()->constrained('shades')->onDelete('set null');
            $table->foreignId('batch_id')->nullable()->constrained('batches')->onDelete('set null');
            $table->bigInteger('field_officer_id')->nullable();
            $table->foreignId('product_id')->nullable()->constrained('products')->onDelete('set null');


            $table->dateTime('egg_collection_date');
            $table->string('egg_category', 7)->comment('A,B,C,D,E,F')->nullable();
            $table->integer('egg_collection_quantity')->length(7);
            $table->integer('egg_collection_on_live_chicken')->length(7)->comment('How many chicken live in this stock')->nullable();
            $table->float('meat_weight')->nullable();
            $table->foreignId('egg_collection_by')->nullable()->constrained('parties')->onDelete('set null')->comment('Who collect the egg from shade. Ex: Khamari id');;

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
        Schema::dropIfExists('egg_collections');
    }
};
