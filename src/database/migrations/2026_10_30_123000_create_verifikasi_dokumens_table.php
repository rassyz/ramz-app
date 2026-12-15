<?php

use App\Enums\KeputusanVerifikasi;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Keputusan verifikasi Operator atas dokumen pengajuan (KF-07):
     * terverifikasi atau perlu perbaikan, beserta catatannya dan
     * hasil pemeriksaan checker yang menjadi acuannya saat itu.
     */
    public function up(): void
    {
        Schema::create('verifikasi_dokumens', function (Blueprint $table) {
            $table->id();
            $table->foreignId('pengajuan_id')->constrained('pengajuans')->cascadeOnDelete();
            $table->foreignId('operator_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('hasil_pemeriksaan_id')->nullable()->constrained('hasil_pemeriksaans')->nullOnDelete();
            $table->enum('keputusan', KeputusanVerifikasi::values());
            $table->text('catatan')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('verifikasi_dokumens');
    }
};
