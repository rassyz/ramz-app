<?php

use App\Enums\StatusPengajuan;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Pengajuan layanan — entitas pusat aplikasi.
     *
     * Blok kolom setelah nomor_invoice adalah data acuan LC (Letter of
     * Credit) yang menjadi patokan Rule-Based Evidence Checker:
     * nomor LC, applicant, nomor PO, nominal dan kuantitas beserta
     * toleransinya, masa berlaku, serta lampiran berkas LC asli.
     * Kolom persyaratan_dokumen adalah snapshot syarat dokumen khusus
     * pengajuan ini (wujud klausul 46A pada LC), disalin dari templat
     * layanan lalu dapat disesuaikan operator mengikuti LC sebenarnya.
     *
     * Kolom dokumen_fisik_diterima_at dan disetarakan_oleh adalah
     * penanda tahap penyetaraan dokumen fisik dengan data masukan —
     * informatif, bukan gerbang verifikasi.
     */
    public function up(): void
    {
        Schema::create('pengajuans', function (Blueprint $table) {
            $table->id();
            $table->string('nomor_pengajuan')->unique();
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('layanan_id')->constrained('layanans')->restrictOnDelete();
            $table->string('nomor_invoice')->nullable();
            $table->string('nomor_lc')->nullable();
            $table->string('nama_applicant')->nullable();
            $table->string('nomor_po')->nullable();
            $table->decimal('nominal_acuan', 18, 2)->nullable();
            $table->string('mata_uang_acuan', 3)->nullable();
            $table->decimal('toleransi_persen', 5, 2)->nullable();
            $table->decimal('kuantitas_acuan', 18, 3)->nullable();
            $table->string('satuan_acuan')->nullable();
            $table->date('tanggal_terbit_lc')->nullable();
            $table->date('tanggal_kedaluwarsa_lc')->nullable();
            $table->string('path_file_lc')->nullable();
            $table->string('nama_file_lc')->nullable();
            $table->json('persyaratan_dokumen')->nullable();
            $table->enum('status', StatusPengajuan::values())->default(StatusPengajuan::MenungguVerifikasi->value);
            $table->text('catatan')->nullable();
            $table->timestamp('dokumen_fisik_diterima_at')->nullable();
            $table->foreignId('disetarakan_oleh')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('pengajuans');
    }
};
