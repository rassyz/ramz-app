<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Layanan perdagangan dan pembayaran internasional (Ekspor/Impor).
     * Kolom persyaratan_dokumen menyimpan templat daftar syarat dokumen
     * layanan: [{"nama": "Invoice", "wajib": true}, ...] — disalin
     * menjadi snapshot per pengajuan saat pengajuan dibuat.
     */
    public function up(): void
    {
        Schema::create('layanans', function (Blueprint $table) {
            $table->id();
            $table->string('kode')->unique();
            $table->string('nama');
            $table->text('deskripsi')->nullable();
            $table->json('persyaratan_dokumen')->nullable();
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('layanans');
    }
};
