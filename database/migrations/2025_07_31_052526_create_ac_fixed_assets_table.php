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
        Schema::create('ac_fixed_assets', function (Blueprint $table) {
            $table->id();
            $table->integer('fixed_asset_source_type')->length(2)->nullable()->comment('Opening time asset = 1 | purchase asset = 2 | valuation = 3');
            $table->integer('fixed_asset_source_id')->length(12)->nullable();
            //$table->foreignId('fixed_asset_type')->nullable()->constrained('ac_fixed_asset_types')->onDelete('set null');

            $table->dateTime('fixed_asset_date')->nullable();
            $table->double('fixed_asset_price')->nullable();
            //$table->float('fixed_asset_life_year')->nullable();
            //$table->float('fixed_asset_yearly_depriciation_percent')->nullable();
            //$table->float('fixed_asset_yearly_depriciation_amount')->nullable();
            $table->string('fixed_asset_note', 256)->nullable();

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
        Schema::dropIfExists('ac_fixed_assets');
    }
};
