<?php

use App\Enums\MataUang;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Dokumen pendukung pengajuan (KF-05): satu dokumen aktif per
     * jenis untuk setiap pengajuan, berkasnya disimpan pada disk
     * privat.
     *
     * Kolom doc_* adalah data terstruktur yang tertera pada dokumen,
     * diisi saat dokumen diunggah — bahan pencocokan Rule-Based
     * Evidence Checker terhadap data acuan LC, karena sistem tidak
     * memakai OCR.
     */
    public function up(): void
    {
        Schema::create('dokumens', function (Blueprint $table) {
            $table->id();
            $table->foreignId('pengajuan_id')->constrained('pengajuans')->cascadeOnDelete();
            $table->string('jenis_dokumen');
            $table->string('nama_file_asli');
            $table->string('path_file');
            $table->string('mime')->nullable();
            $table->unsignedBigInteger('ukuran_file')->nullable();
            $table->foreignId('diupload_oleh')->constrained('users')->cascadeOnDelete();
            $table->string('doc_nomor_invoice')->nullable();
            $table->string('doc_identitas_nasabah')->nullable();
            $table->decimal('doc_nominal', 15, 2)->nullable();
            $table->enum('doc_mata_uang', MataUang::values())->nullable();
            $table->string('doc_jenis_layanan')->nullable();
            $table->string('doc_nomor_dokumen')->nullable();
            $table->date('doc_tanggal_dokumen')->nullable();
            $table->string('doc_nomor_lc')->nullable();
            $table->string('doc_nomor_po')->nullable();
            $table->decimal('doc_kuantitas', 18, 3)->nullable();
            $table->string('doc_satuan')->nullable();
            $table->string('doc_identitas_pengirim')->nullable();
            $table->timestamps();

            // Satu dokumen aktif per jenis untuk setiap pengajuan.
            $table->unique(['pengajuan_id', 'jenis_dokumen']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('dokumens');
    }
};
