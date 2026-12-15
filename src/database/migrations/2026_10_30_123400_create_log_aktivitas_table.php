<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Log aktivitas (KF-14): catatan append-only setiap kejadian
     * penting aplikasi — barisnya tidak pernah diubah, karena itu
     * hanya ada created_at. Kolom konteks menyimpan rincian kejadian
     * dalam bentuk JSON, misalnya status dari dan ke pada perubahan
     * status pembayaran.
     */
    public function up(): void
    {
        Schema::create('log_aktivitas', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->nullable()->constrained('users')->nullOnDelete();
            $table->foreignId('pengajuan_id')->nullable()->constrained('pengajuans')->nullOnDelete();
            $table->string('aktivitas')->index();
            $table->text('deskripsi');
            $table->json('konteks')->nullable();
            $table->timestamp('created_at')->nullable();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('log_aktivitas');
    }
};
