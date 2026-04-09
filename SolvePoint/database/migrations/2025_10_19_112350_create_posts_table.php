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
    Schema::create('posts', function (Blueprint $table) {
        $table->id();
        $table->foreignId('post_category_id')
              ->nullable()
              ->constrained('post_categories')
              ->OnDelete('cascade');
        $table->string('photo')->nullable();
        $table->string('title')->nullable();
        $table->string('slug')->nullable();
        $table->text('short_description')->nullable();
        $table->text('description')->nullable();
        $table->string('tags')->nullable();
        $table->string('seo_title')->nullable();
        $table->string('seo_meta_description')->nullable();
        $table->timestamps();
    });
}

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('posts');
    }
};
