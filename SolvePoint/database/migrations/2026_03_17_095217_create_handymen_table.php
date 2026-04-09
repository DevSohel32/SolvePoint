<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('handymen', function (Blueprint $table) {
    $table->id();
    $table->string('name');
    $table->string('email')->unique();
    $table->string('password');
    $table->string('photo')->nullable();
    $table->string('phone')->nullable();
    $table->string('rate_per_hour')->nullable();
    $table->text('biography')->nullable();
    $table->text('experience_details')->nullable();
    $table->string('address')->nullable();
    $table->integer('age')->nullable();
    $table->foreignId('handyman_category_id')->constrained('handyman_categories')->onDelete('cascade');
    $table->string('year_of_experience')->nullable();
    $table->string('project_completed')->nullable();
    $table->text('service_details')->nullable();
    $table->string('facebook')->nullable();
    $table->string('linkedin')->nullable();
    $table->string('twitter')->nullable();
    $table->string('instagram')->nullable();
    $table->text('seo_title')->nullable();
    $table->text('seo_meta_description')->nullable();
    $table->string('token')->nullable();
    $table->tinyInteger('status')->default(0)->comment('0=pending, 1=active, 2=suspended');
    $table->timestamps();
});
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('handymen');
    }
};
