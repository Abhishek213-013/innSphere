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
        Schema::create('ac_fixed_asset_lists', function (Blueprint $table) {
            $table->id();
            $table->foreignId('fixed_asset_id')->constrained('ac_fixed_assets')->onDelete('cascade');
            $table->foreignId('fixed_asset_type')->nullable()->constrained('ac_fixed_asset_types')->onDelete('set null');
            $table->string('fixed_asset_name')->nullable();
            $table->double('fixed_asset_list_price')->nullable();
            $table->float('fixed_asset_life_year')->nullable();
            $table->float('fixed_asset_yearly_depriciation_percent')->nullable();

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
        Schema::dropIfExists('ac_fixed_asset_lists');
    }
};
