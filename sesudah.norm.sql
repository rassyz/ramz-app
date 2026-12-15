/*M!999999\- enable the sandbox mode */ 
DROP TABLE IF EXISTS `aturan_validasis`;
CREATE TABLE `aturan_validasis` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `kode` varchar(255) NOT NULL,
 `nama` varchar(255) NOT NULL,
 `kategori` enum('kelengkapan','pencocokan') NOT NULL,
 `field` varchar(255) DEFAULT NULL,
 `jenis_dokumen` varchar(255) DEFAULT NULL,
 `referensi` varchar(255) DEFAULT NULL,
 `keterangan` text DEFAULT NULL,
 `is_active` tinyint(1) NOT NULL DEFAULT 1,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 UNIQUE KEY `aturan_validasis_kode_unique` (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
 `key` varchar(255) NOT NULL,
 `value` mediumtext NOT NULL,
 `expiration` bigint(20) NOT NULL,
 PRIMARY KEY (`key`),
 KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
 `key` varchar(255) NOT NULL,
 `owner` varchar(255) NOT NULL,
 `expiration` bigint(20) NOT NULL,
 PRIMARY KEY (`key`),
 KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `detail_pemeriksaans`;
CREATE TABLE `detail_pemeriksaans` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `hasil_pemeriksaan_id` bigint(20) unsigned NOT NULL,
 `aturan_id` bigint(20) unsigned DEFAULT NULL,
 `kategori` enum('kelengkapan','pencocokan') NOT NULL,
 `nama_pemeriksaan` varchar(255) NOT NULL,
 `nilai_pengajuan` text DEFAULT NULL,
 `nilai_dokumen` text DEFAULT NULL,
 `hasil` enum('sesuai','tidak_sesuai','tidak_dapat_diperiksa') NOT NULL,
 `keterangan` text DEFAULT NULL,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 KEY `detail_pemeriksaans_hasil_pemeriksaan_id_foreign` (`hasil_pemeriksaan_id`),
 KEY `detail_pemeriksaans_aturan_id_foreign` (`aturan_id`),
 CONSTRAINT `detail_pemeriksaans_aturan_id_foreign` FOREIGN KEY (`aturan_id`) REFERENCES `aturan_validasis` (`id`) ON DELETE SET NULL,
 CONSTRAINT `detail_pemeriksaans_hasil_pemeriksaan_id_foreign` FOREIGN KEY (`hasil_pemeriksaan_id`) REFERENCES `hasil_pemeriksaans` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `dokumens`;
CREATE TABLE `dokumens` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `pengajuan_id` bigint(20) unsigned NOT NULL,
 `jenis_dokumen` varchar(255) NOT NULL,
 `nama_file_asli` varchar(255) NOT NULL,
 `path_file` varchar(255) NOT NULL,
 `mime` varchar(255) DEFAULT NULL,
 `ukuran_file` bigint(20) unsigned DEFAULT NULL,
 `diupload_oleh` bigint(20) unsigned NOT NULL,
 `doc_nomor_invoice` varchar(255) DEFAULT NULL,
 `doc_identitas_nasabah` varchar(255) DEFAULT NULL,
 `doc_nominal` decimal(15,2) DEFAULT NULL,
 `doc_mata_uang` enum('IDR','USD','SGD','EUR','JPY','CNY','AUD','GBP') DEFAULT NULL,
 `doc_jenis_layanan` varchar(255) DEFAULT NULL,
 `doc_nomor_dokumen` varchar(255) DEFAULT NULL,
 `doc_tanggal_dokumen` date DEFAULT NULL,
 `doc_nomor_lc` varchar(255) DEFAULT NULL,
 `doc_nomor_po` varchar(255) DEFAULT NULL,
 `doc_kuantitas` decimal(18,3) DEFAULT NULL,
 `doc_satuan` varchar(255) DEFAULT NULL,
 `doc_identitas_pengirim` varchar(255) DEFAULT NULL,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 UNIQUE KEY `dokumens_pengajuan_id_jenis_dokumen_unique` (`pengajuan_id`,`jenis_dokumen`),
 KEY `dokumens_diupload_oleh_foreign` (`diupload_oleh`),
 CONSTRAINT `dokumens_diupload_oleh_foreign` FOREIGN KEY (`diupload_oleh`) REFERENCES `users` (`id`) ON DELETE CASCADE,
 CONSTRAINT `dokumens_pengajuan_id_foreign` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuans` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `uuid` varchar(255) NOT NULL,
 `connection` varchar(255) NOT NULL,
 `queue` varchar(255) NOT NULL,
 `payload` longtext NOT NULL,
 `exception` longtext NOT NULL,
 `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
 PRIMARY KEY (`id`),
 UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
 KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `hasil_pemeriksaans`;
CREATE TABLE `hasil_pemeriksaans` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `pengajuan_id` bigint(20) unsigned NOT NULL,
 `status` enum('sesuai','tidak_sesuai','belum_dapat_diperiksa') NOT NULL,
 `total_pemeriksaan` int(10) unsigned NOT NULL DEFAULT 0,
 `total_sesuai` int(10) unsigned NOT NULL DEFAULT 0,
 `total_tidak_sesuai` int(10) unsigned NOT NULL DEFAULT 0,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 KEY `hasil_pemeriksaans_pengajuan_id_foreign` (`pengajuan_id`),
 CONSTRAINT `hasil_pemeriksaans_pengajuan_id_foreign` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuans` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
 `id` varchar(255) NOT NULL,
 `name` varchar(255) NOT NULL,
 `total_jobs` int(11) NOT NULL,
 `pending_jobs` int(11) NOT NULL,
 `failed_jobs` int(11) NOT NULL,
 `failed_job_ids` longtext NOT NULL,
 `options` mediumtext DEFAULT NULL,
 `cancelled_at` int(11) DEFAULT NULL,
 `created_at` int(11) NOT NULL,
 `finished_at` int(11) DEFAULT NULL,
 PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `queue` varchar(255) NOT NULL,
 `payload` longtext NOT NULL,
 `attempts` smallint(5) unsigned NOT NULL,
 `reserved_at` int(10) unsigned DEFAULT NULL,
 `available_at` int(10) unsigned NOT NULL,
 `created_at` int(10) unsigned NOT NULL,
 PRIMARY KEY (`id`),
 KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `layanans`;
CREATE TABLE `layanans` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `kode` varchar(255) NOT NULL,
 `nama` varchar(255) NOT NULL,
 `deskripsi` text DEFAULT NULL,
 `persyaratan_dokumen` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`persyaratan_dokumen`)),
 `is_active` tinyint(1) NOT NULL DEFAULT 1,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 UNIQUE KEY `layanans_kode_unique` (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `log_aktivitas`;
CREATE TABLE `log_aktivitas` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `user_id` bigint(20) unsigned DEFAULT NULL,
 `pengajuan_id` bigint(20) unsigned DEFAULT NULL,
 `aktivitas` varchar(255) NOT NULL,
 `deskripsi` text NOT NULL,
 `konteks` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`konteks`)),
 `created_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 KEY `log_aktivitas_user_id_foreign` (`user_id`),
 KEY `log_aktivitas_pengajuan_id_foreign` (`pengajuan_id`),
 KEY `log_aktivitas_aktivitas_index` (`aktivitas`),
 CONSTRAINT `log_aktivitas_pengajuan_id_foreign` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuans` (`id`) ON DELETE SET NULL,
 CONSTRAINT `log_aktivitas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
 `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
 `migration` varchar(255) NOT NULL,
 `batch` int(11) NOT NULL,
 PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `notifikasis`;
CREATE TABLE `notifikasis` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `user_id` bigint(20) unsigned NOT NULL,
 `pengajuan_id` bigint(20) unsigned DEFAULT NULL,
 `kanal` enum('email','whatsapp') NOT NULL,
 `kejadian` varchar(255) NOT NULL,
 `judul` varchar(255) NOT NULL,
 `isi` text NOT NULL,
 `status` enum('menunggu','terkirim','gagal') NOT NULL DEFAULT 'menunggu',
 `jumlah_percobaan` int(10) unsigned NOT NULL DEFAULT 0,
 `terkirim_at` timestamp NULL DEFAULT NULL,
 `keterangan` text DEFAULT NULL,
 `dibaca_at` timestamp NULL DEFAULT NULL,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 KEY `notifikasis_user_id_foreign` (`user_id`),
 KEY `notifikasis_pengajuan_id_foreign` (`pengajuan_id`),
 CONSTRAINT `notifikasis_pengajuan_id_foreign` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuans` (`id`) ON DELETE SET NULL,
 CONSTRAINT `notifikasis_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `passkeys`;
CREATE TABLE `passkeys` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `user_id` bigint(20) unsigned NOT NULL,
 `name` varchar(255) NOT NULL,
 `credential_id` varchar(255) NOT NULL,
 `credential` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`credential`)),
 `last_used_at` timestamp NULL DEFAULT NULL,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 UNIQUE KEY `passkeys_credential_id_unique` (`credential_id`),
 KEY `passkeys_user_id_index` (`user_id`),
 CONSTRAINT `passkeys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
 `email` varchar(255) NOT NULL,
 `token` varchar(255) NOT NULL,
 `created_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `pembayarans`;
CREATE TABLE `pembayarans` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `pengajuan_id` bigint(20) unsigned NOT NULL,
 `nominal` decimal(15,2) NOT NULL,
 `mata_uang` enum('IDR','USD','SGD','EUR','JPY','CNY','AUD','GBP') NOT NULL DEFAULT 'USD',
 `tanggal_pembayaran` date DEFAULT NULL,
 `status` enum('menunggu_pembayaran','sudah_bayar','terverifikasi') NOT NULL DEFAULT 'menunggu_pembayaran',
 `diubah_oleh` bigint(20) unsigned DEFAULT NULL,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 UNIQUE KEY `pembayarans_pengajuan_id_unique` (`pengajuan_id`),
 KEY `pembayarans_diubah_oleh_foreign` (`diubah_oleh`),
 CONSTRAINT `pembayarans_diubah_oleh_foreign` FOREIGN KEY (`diubah_oleh`) REFERENCES `users` (`id`) ON DELETE SET NULL,
 CONSTRAINT `pembayarans_pengajuan_id_foreign` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuans` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `pengajuans`;
CREATE TABLE `pengajuans` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `nomor_pengajuan` varchar(255) NOT NULL,
 `user_id` bigint(20) unsigned NOT NULL,
 `layanan_id` bigint(20) unsigned NOT NULL,
 `nomor_invoice` varchar(255) DEFAULT NULL,
 `nomor_lc` varchar(255) DEFAULT NULL,
 `nama_applicant` varchar(255) DEFAULT NULL,
 `nomor_po` varchar(255) DEFAULT NULL,
 `nominal_acuan` decimal(18,2) DEFAULT NULL,
 `mata_uang_acuan` varchar(3) DEFAULT NULL,
 `toleransi_persen` decimal(5,2) DEFAULT NULL,
 `kuantitas_acuan` decimal(18,3) DEFAULT NULL,
 `satuan_acuan` varchar(255) DEFAULT NULL,
 `tanggal_terbit_lc` date DEFAULT NULL,
 `tanggal_kedaluwarsa_lc` date DEFAULT NULL,
 `path_file_lc` varchar(255) DEFAULT NULL,
 `nama_file_lc` varchar(255) DEFAULT NULL,
 `persyaratan_dokumen` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`persyaratan_dokumen`)),
 `status` enum('menunggu_verifikasi','perlu_perbaikan','terverifikasi','diproses','selesai','dibatalkan') NOT NULL DEFAULT 'menunggu_verifikasi',
 `catatan` text DEFAULT NULL,
 `dokumen_fisik_diterima_at` timestamp NULL DEFAULT NULL,
 `disetarakan_oleh` bigint(20) unsigned DEFAULT NULL,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 UNIQUE KEY `pengajuans_nomor_pengajuan_unique` (`nomor_pengajuan`),
 KEY `pengajuans_user_id_foreign` (`user_id`),
 KEY `pengajuans_layanan_id_foreign` (`layanan_id`),
 KEY `pengajuans_disetarakan_oleh_foreign` (`disetarakan_oleh`),
 CONSTRAINT `pengajuans_disetarakan_oleh_foreign` FOREIGN KEY (`disetarakan_oleh`) REFERENCES `users` (`id`) ON DELETE SET NULL,
 CONSTRAINT `pengajuans_layanan_id_foreign` FOREIGN KEY (`layanan_id`) REFERENCES `layanans` (`id`),
 CONSTRAINT `pengajuans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `preferensi_dashboards`;
CREATE TABLE `preferensi_dashboards` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `user_id` bigint(20) unsigned NOT NULL,
 `tampilkan_tren` tinyint(1) NOT NULL DEFAULT 1,
 `tampilkan_distribusi_status` tinyint(1) NOT NULL DEFAULT 1,
 `tampilkan_per_layanan` tinyint(1) NOT NULL DEFAULT 1,
 `tampilkan_pemeriksaan` tinyint(1) NOT NULL DEFAULT 1,
 `tampilkan_antrean` tinyint(1) NOT NULL DEFAULT 1,
 `periode_default` enum('7_hari','30_hari','bulan_ini','bulan_lalu','semua') NOT NULL DEFAULT '30_hari',
 `batas_terbaru` int(10) unsigned NOT NULL DEFAULT 5,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 UNIQUE KEY `preferensi_dashboards_user_id_unique` (`user_id`),
 CONSTRAINT `preferensi_dashboards_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `riwayat_statuses`;
CREATE TABLE `riwayat_statuses` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `pengajuan_id` bigint(20) unsigned NOT NULL,
 `status_dari` enum('menunggu_verifikasi','perlu_perbaikan','terverifikasi','diproses','selesai','dibatalkan') DEFAULT NULL,
 `status_ke` enum('menunggu_verifikasi','perlu_perbaikan','terverifikasi','diproses','selesai','dibatalkan') NOT NULL,
 `catatan` text DEFAULT NULL,
 `changed_by` bigint(20) unsigned DEFAULT NULL,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 KEY `riwayat_statuses_pengajuan_id_foreign` (`pengajuan_id`),
 KEY `riwayat_statuses_changed_by_foreign` (`changed_by`),
 CONSTRAINT `riwayat_statuses_changed_by_foreign` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
 CONSTRAINT `riwayat_statuses_pengajuan_id_foreign` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuans` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
 `id` varchar(255) NOT NULL,
 `user_id` bigint(20) unsigned DEFAULT NULL,
 `ip_address` varchar(45) DEFAULT NULL,
 `user_agent` text DEFAULT NULL,
 `payload` longtext NOT NULL,
 `last_activity` int(11) NOT NULL,
 PRIMARY KEY (`id`),
 KEY `sessions_user_id_index` (`user_id`),
 KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `name` varchar(255) NOT NULL,
 `email` varchar(255) NOT NULL,
 `nomor_hp` varchar(20) DEFAULT NULL,
 `role` enum('admin','operator','nasabah') NOT NULL DEFAULT 'nasabah',
 `email_verified_at` timestamp NULL DEFAULT NULL,
 `password` varchar(255) NOT NULL,
 `two_factor_secret` text DEFAULT NULL,
 `two_factor_recovery_codes` text DEFAULT NULL,
 `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
 `remember_token` varchar(100) DEFAULT NULL,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
DROP TABLE IF EXISTS `verifikasi_dokumens`;
CREATE TABLE `verifikasi_dokumens` (
 `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
 `pengajuan_id` bigint(20) unsigned NOT NULL,
 `operator_id` bigint(20) unsigned NOT NULL,
 `hasil_pemeriksaan_id` bigint(20) unsigned DEFAULT NULL,
 `keputusan` enum('terverifikasi','perlu_perbaikan') NOT NULL,
 `catatan` text DEFAULT NULL,
 `created_at` timestamp NULL DEFAULT NULL,
 `updated_at` timestamp NULL DEFAULT NULL,
 PRIMARY KEY (`id`),
 KEY `verifikasi_dokumens_pengajuan_id_foreign` (`pengajuan_id`),
 KEY `verifikasi_dokumens_operator_id_foreign` (`operator_id`),
 KEY `verifikasi_dokumens_hasil_pemeriksaan_id_foreign` (`hasil_pemeriksaan_id`),
 CONSTRAINT `verifikasi_dokumens_hasil_pemeriksaan_id_foreign` FOREIGN KEY (`hasil_pemeriksaan_id`) REFERENCES `hasil_pemeriksaans` (`id`) ON DELETE SET NULL,
 CONSTRAINT `verifikasi_dokumens_operator_id_foreign` FOREIGN KEY (`operator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
 CONSTRAINT `verifikasi_dokumens_pengajuan_id_foreign` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuans` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
