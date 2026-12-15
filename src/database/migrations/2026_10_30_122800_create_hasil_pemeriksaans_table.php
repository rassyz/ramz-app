<?php

use App\Enums\StatusHasilPemeriksaan;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Hasil satu kali menjalankan Rule-Based Evidence Checker atas
     * sebuah pengajuan (KF-06). Setiap pemeriksaan membuat snapshot
     * baru; hasil bersifat pendukung dan tidak pernah mengubah
     * status pengajuan — keputusan akhir tetap pada Operator.
     */
    public function up(): void
    {
        Schema::create('hasil_pemeriksaans', function (Blueprint $table) {
            $table->id();
            $table->foreignId('pengajuan_id')->constrained('pengajuans')->cascadeOnDelete();
            $table->enum('status', StatusHasilPemeriksaan::values());
            $table->unsignedInteger('total_pemeriksaan')->default(0);
            $table->unsignedInteger('total_sesuai')->default(0);
            $table->unsignedInteger('total_tidak_sesuai')->default(0);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('hasil_pemeriksaans');
    }
};
