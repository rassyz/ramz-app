<?php

use App\Enums\HasilDetail;
use App\Enums\KategoriAturan;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Rincian per aturan dari satu hasil pemeriksaan checker:
     * nilai pada pengajuan/dokumen yang dibandingkan, hasil
     * penilaiannya, dan keterangan penjelasnya.
     */
    public function up(): void
    {
        Schema::create('detail_pemeriksaans', function (Blueprint $table) {
            $table->id();
            $table->foreignId('hasil_pemeriksaan_id')->constrained('hasil_pemeriksaans')->cascadeOnDelete();
            $table->foreignId('aturan_id')->nullable()->constrained('aturan_validasis')->nullOnDelete();
            $table->enum('kategori', KategoriAturan::values());
            $table->string('nama_pemeriksaan');
            $table->text('nilai_pengajuan')->nullable();
            $table->text('nilai_dokumen')->nullable();
            $table->enum('hasil', HasilDetail::values());
            $table->text('keterangan')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('detail_pemeriksaans');
    }
};
