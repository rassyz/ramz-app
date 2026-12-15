<?php

use App\Enums\KategoriAturan;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Aturan validasi Rule-Based Evidence Checker (KF-06), berbentuk
     * kaidah IF-THEN: kategori kelengkapan memeriksa keberadaan
     * dokumen wajib, kategori pencocokan membandingkan field
     * terstruktur dokumen (kolom field) terhadap data acuan LC
     * (kolom referensi) untuk jenis dokumen tertentu.
     */
    public function up(): void
    {
        Schema::create('aturan_validasis', function (Blueprint $table) {
            $table->id();
            $table->string('kode')->unique();
            $table->string('nama');
            $table->enum('kategori', KategoriAturan::values());
            $table->string('field')->nullable();
            $table->string('jenis_dokumen')->nullable();
            $table->string('referensi')->nullable();
            $table->text('keterangan')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('aturan_validasis');
    }
};
