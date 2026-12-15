<?php

use App\Enums\MataUang;
use App\Enums\StatusPembayaran;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Pembayaran atas sebuah pengajuan (satu pengajuan, satu record
     * pembayaran). Kolom diubah_oleh mencatat operator terakhir yang
     * mengubah status pembayaran, untuk akuntabilitas.
     */
    public function up(): void
    {
        Schema::create('pembayarans', function (Blueprint $table) {
            $table->id();
            $table->foreignId('pengajuan_id')->unique()->constrained('pengajuans')->cascadeOnDelete();
            $table->decimal('nominal', 15, 2);
            $table->enum('mata_uang', MataUang::values())->default(MataUang::USD->value);
            $table->date('tanggal_pembayaran')->nullable();
            $table->enum('status', StatusPembayaran::values())->default(StatusPembayaran::MenungguPembayaran->value);
            $table->foreignId('diubah_oleh')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('pembayarans');
    }
};
