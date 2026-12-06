-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 19, 2026 at 02:03 PM
-- Server version: 8.0.30
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `find_found_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `aktivitas` varchar(150) NOT NULL,
  `keterangan` text,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `nama_kategori`, `created_at`) VALUES
(1, 'Dompet', '2026-11-13 14:23:25'),
(2, 'Ponsel', '2026-11-13 14:23:25'),
(3, 'Laptop', '2026-11-13 14:23:25'),
(4, 'Kartu mahasiswa', '2026-11-13 14:23:25'),
(5, 'Kunci', '2026-11-13 14:23:25'),
(6, 'Tas', '2026-11-13 14:23:25'),
(7, 'Aksesoris', '2026-11-13 14:23:25'),
(8, 'Dokumen', '2026-11-13 14:23:25'),
(9, 'Botol minum', '2026-11-13 14:23:25'),
(10, 'Lainnya', '2026-11-13 14:23:25');

-- --------------------------------------------------------

--
-- Table structure for table `claims`
--

CREATE TABLE `claims` (
  `id` bigint UNSIGNED NOT NULL,
  `kode_klaim` varchar(30) NOT NULL,
  `report_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `nama_pemilik` varchar(100) NOT NULL,
  `ciri_barang` text NOT NULL,
  `tanggal_klaim` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` enum('menunggu','disetujui','ditolak','dibatalkan','selesai') NOT NULL DEFAULT 'menunggu',
  `catatan_admin` text,
  `diperiksa_oleh` bigint UNSIGNED DEFAULT NULL,
  `diperiksa_pada` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `claims`
--

INSERT INTO `claims` (`id`, `kode_klaim`, `report_id`, `user_id`, `nama_pemilik`, `ciri_barang`, `tanggal_klaim`, `status`, `catatan_admin`, `diperiksa_oleh`, `diperiksa_pada`, `created_at`, `updated_at`) VALUES
(1, 'KLM-20261118-081D75', 6, 4, 'andriyansa', 'warnanya coklat dan ada stikernya', '2026-11-18 20:48:54', 'menunggu', NULL, NULL, NULL, '2026-11-18 13:48:54', '2026-11-18 13:48:54'),
(2, 'KLB-20261119-5C9DBE', 9, 4, 'rido', 'berwarna pink', '2026-11-19 00:00:00', 'selesai', 'ke admin sekarang', 2, '2026-11-19 20:52:16', '2026-11-19 13:37:57', '2026-11-19 13:55:08');

-- --------------------------------------------------------

--
-- Table structure for table `claim_evidences`
--

CREATE TABLE `claim_evidences` (
  `id` bigint UNSIGNED NOT NULL,
  `claim_id` bigint UNSIGNED NOT NULL,
  `nama_file` varchar(255) NOT NULL,
  `keterangan` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `claim_evidences`
--

INSERT INTO `claim_evidences` (`id`, `claim_id`, `nama_file`, `keterangan`, `created_at`) VALUES
(1, 1, 'afe9a0197b8d092c1ba5afbd18925f9b25837f61e6685fe3.jpg', 'Foto barang yang ditemukan', '2026-11-18 13:48:54');

-- --------------------------------------------------------

--
-- Table structure for table `email_verifications`
--

CREATE TABLE `email_verifications` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `token_hash` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `finding_claims`
--

CREATE TABLE `finding_claims` (
  `id` bigint UNSIGNED NOT NULL,
  `kode_klaim` varchar(30) NOT NULL,
  `report_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `detail_penemuan` text NOT NULL,
  `status` enum('menunggu','disetujui','ditolak','selesai') NOT NULL DEFAULT 'menunggu',
  `catatan_admin` text,
  `diperiksa_oleh` bigint UNSIGNED DEFAULT NULL,
  `diperiksa_pada` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `finding_claims`
--

INSERT INTO `finding_claims` (`id`, `kode_klaim`, `report_id`, `user_id`, `detail_penemuan`, `status`, `catatan_admin`, `diperiksa_oleh`, `diperiksa_pada`, `created_at`, `updated_at`) VALUES
(1, 'FND-20261118-79404B', 4, 4, 'ada caponya', 'selesai', 'ke admin sekarang', 2, '2026-11-18 22:45:18', '2026-11-18 14:05:52', '2026-11-18 15:55:11');

-- --------------------------------------------------------

--
-- Table structure for table `finding_claim_evidences`
--

CREATE TABLE `finding_claim_evidences` (
  `id` bigint UNSIGNED NOT NULL,
  `finding_claim_id` bigint UNSIGNED NOT NULL,
  `nama_file` varchar(255) NOT NULL,
  `keterangan` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `finding_claim_evidences`
--

INSERT INTO `finding_claim_evidences` (`id`, `finding_claim_id`, `nama_file`, `keterangan`, `created_at`) VALUES
(1, 1, '7d3cdff04884b9a837b6c545d148ca38b8080e28a01da7d4.jpg', 'Foto barang yang ditemukan', '2026-11-18 14:05:52');

-- --------------------------------------------------------

--
-- Table structure for table `handovers`
--

CREATE TABLE `handovers` (
  `id` bigint UNSIGNED NOT NULL,
  `claim_id` bigint UNSIGNED NOT NULL,
  `diserahkan_oleh` bigint UNSIGNED NOT NULL,
  `diterima_oleh` bigint UNSIGNED NOT NULL,
  `tanggal_serah_terima` datetime DEFAULT NULL,
  `catatan` text,
  `status` enum('dijadwalkan','selesai','dibatalkan') NOT NULL DEFAULT 'dijadwalkan',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_lokasi` varchar(150) NOT NULL,
  `keterangan` text,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`id`, `nama_lokasi`, `keterangan`, `status`, `created_at`) VALUES
(1, 'Gedung A', 'Area Gedung A kampus', 'aktif', '2026-11-14 02:37:49'),
(2, 'Gedung B', 'Area Gedung B kampus', 'aktif', '2026-11-14 02:37:49'),
(3, 'Perpustakaan', 'Area perpustakaan kampus', 'aktif', '2026-11-14 02:37:49'),
(4, 'Lobby Kampus', 'Area lobby utama', 'aktif', '2026-11-14 02:37:49'),
(5, 'Kantin', 'Area kantin kampus', 'aktif', '2026-11-14 02:37:49'),
(6, 'Parkiran', 'Area parkir kendaraan', 'aktif', '2026-11-14 02:37:49'),
(7, 'Laboratorium', 'Area laboratorium komputer', 'aktif', '2026-11-14 02:37:49'),
(8, 'Ruang Kelas', 'Area ruang kelas', 'aktif', '2026-11-14 02:37:49'),
(9, 'Mushola', 'Area mushola kampus', 'aktif', '2026-11-14 02:37:49'),
(10, 'Toilet', 'Area toilet kampus', 'aktif', '2026-11-14 02:37:49');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `judul` varchar(150) NOT NULL,
  `pesan` text NOT NULL,
  `jenis` varchar(50) DEFAULT 'informasi',
  `tautan` varchar(255) DEFAULT NULL,
  `sudah_dibaca` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `token_hash` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` bigint UNSIGNED NOT NULL,
  `kode_laporan` varchar(30) NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `referensi_laporan_id` int DEFAULT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `location_id` bigint UNSIGNED NOT NULL,
  `detail_lokasi` varchar(150) DEFAULT NULL,
  `jenis_laporan` enum('kehilangan','penemuan') NOT NULL,
  `nama_barang` varchar(150) NOT NULL,
  `deskripsi` text NOT NULL,
  `detail_rahasia` text,
  `tanggal_kejadian` date NOT NULL,
  `kontak` varchar(30) DEFAULT NULL,
  `status` enum('menunggu_verifikasi','aktif','ditolak','selesai','diarsipkan') NOT NULL DEFAULT 'menunggu_verifikasi',
  `catatan_admin` text,
  `diverifikasi_oleh` bigint UNSIGNED DEFAULT NULL,
  `diverifikasi_pada` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`id`, `kode_laporan`, `user_id`, `referensi_laporan_id`, `category_id`, `location_id`, `detail_lokasi`, `jenis_laporan`, `nama_barang`, `deskripsi`, `detail_rahasia`, `tanggal_kejadian`, `kontak`, `status`, `catatan_admin`, `diverifikasi_oleh`, `diverifikasi_pada`, `created_at`, `updated_at`) VALUES
(1, 'FF-20261114-7816D556', 1, NULL, 5, 6, 'pintu masuk parkiran', 'kehilangan', 'Kunci Motor', 'kunci motor dengan gantungan teddy bear', NULL, '2026-11-14', '081293849583', 'menunggu_verifikasi', NULL, NULL, NULL, '2026-11-14 03:05:24', '2026-11-14 03:05:24'),
(2, 'FF-20261114-49F4AF9A', 1, NULL, 9, 5, 'di depan jualan ketoprak', 'kehilangan', 'tumbler', 'tumbler hijau ukuran 1.5 L', NULL, '2026-11-11', '081133409876', 'aktif', NULL, 2, '2026-11-16 20:26:12', '2026-11-14 04:22:10', '2026-11-16 13:26:12'),
(3, 'FF-20261116-85F45365', 1, NULL, 1, 9, 'di deket mimbar', 'penemuan', 'dompet kulit', 'dompet kulit berwarna hitam, isinya terdapat duit sejumlah 129k', NULL, '2026-11-02', '089287348572', 'menunggu_verifikasi', NULL, NULL, NULL, '2026-11-16 07:48:30', '2026-11-16 07:48:30'),
(4, 'FF-20261116-5F55DE93', 1, NULL, 10, 2, 'lantai 1', 'kehilangan', 'gitar', 'berwarna coklat dan ada stikernya', NULL, '2026-11-10', '081387263826', 'selesai', NULL, 2, '2026-11-16 20:41:38', '2026-11-16 13:05:28', '2026-11-18 15:55:11'),
(5, 'FF-20261116-ED71AB41', 3, NULL, 7, 1, 'lantai 3', 'penemuan', 'headset', 'warna hijau', NULL, '2026-11-05', '08137456839', 'aktif', NULL, 2, '2026-11-16 20:47:52', '2026-11-16 13:47:21', '2026-11-16 13:47:52'),
(6, 'FF-20261116-E3190B04', 3, NULL, 10, 2, 'lantai 1', 'kehilangan', 'gitar', 'ada stikernya', NULL, '2026-10-11', '08137463829', 'aktif', NULL, 2, '2026-11-16 20:52:27', '2026-11-16 13:51:57', '2026-11-16 13:52:27'),
(7, 'FF-20261117-EE21145C', 3, 4, 7, 1, 'lantai 1', 'penemuan', 'gitar', 'berwarna coklat dan memiliki stiker', NULL, '2026-11-10', '081387263826', 'menunggu_verifikasi', NULL, NULL, NULL, '2026-11-17 14:49:38', '2026-11-17 14:49:38'),
(8, 'FF-20261117-6446F728', 3, 6, 7, 1, 'lantai 1', 'penemuan', 'gitar', 'berwarna coklat dan ada stikernya', NULL, '2026-11-10', '081387263826', 'menunggu_verifikasi', NULL, NULL, NULL, '2026-11-17 14:58:53', '2026-11-17 14:58:53'),
(9, 'FF-20261118-0050EA43', 3, 2, 9, 1, '1', 'penemuan', 'tumbler', 'warna hijau', NULL, '2026-11-10', '081387263826', 'selesai', NULL, 2, '2026-11-18 20:16:56', '2026-11-18 13:14:58', '2026-11-19 13:55:08'),
(10, 'FF-20261118-2D38A2DD', 4, NULL, 7, 9, '1', 'kehilangan', 'jam', 'berwarna silver', NULL, '2026-11-15', '08137463829', 'aktif', NULL, 2, '2026-11-18 22:25:31', '2026-11-18 15:25:03', '2026-11-18 15:25:31');

-- --------------------------------------------------------

--
-- Table structure for table `report_images`
--

CREATE TABLE `report_images` (
  `id` bigint UNSIGNED NOT NULL,
  `report_id` bigint UNSIGNED NOT NULL,
  `nama_file` varchar(255) NOT NULL,
  `urutan` tinyint UNSIGNED DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `report_images`
--

INSERT INTO `report_images` (`id`, `report_id`, `nama_file`, `urutan`, `created_at`) VALUES
(1, 1, '7b80d151bfc16df73dc63fb9d3be7312.png', 1, '2026-11-14 03:05:24'),
(2, 2, '4a610502f005836be7a7a45927690c3c.jpg', 1, '2026-11-14 04:22:10'),
(3, 3, 'd8afcb5b0868ffd07507c8da6fc6ddd5.jpg', 1, '2026-11-16 07:48:30'),
(4, 4, '843b70cb278f15a22fe5c5620cb94a35.jpg', 1, '2026-11-16 13:05:28');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nim` varchar(30) DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('mahasiswa','admin') NOT NULL DEFAULT 'mahasiswa',
  `status_akun` enum('pending','aktif','nonaktif') NOT NULL DEFAULT 'pending',
  `email_verified_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `nim`, `email`, `password`, `role`, `status_akun`, `email_verified_at`, `created_at`, `updated_at`) VALUES
(1, 'udin markudin', '17230000', '17230000@bsi.ac.id', '$2y$10$nEIiGKwCLaMbfUwn7CDSBu1ZEEuJWkfrw7rJ3dDd6miE2PzS/NO2C', 'mahasiswa', 'aktif', NULL, '2026-11-13 14:27:42', '2026-11-13 14:31:35'),
(2, 'Administrator', NULL, 'admin@bsi.ac.id', '$2y$10$opzLnVRFK4COzHkZ1YMki.VGZAwsrY9Qq8ARhRyo9SM949HBD2nVS', 'admin', 'aktif', NULL, '2026-11-13 14:29:40', '2026-11-13 14:29:40'),
(3, 'andriyansa', '17230420', 'andriyansa@bsi.ac.id', '$2y$10$NQC7I.c6xCxMDFDfwNK6JOg4Al0wwXnUop6MJ0JLRMAnsM6tqcbp6', 'mahasiswa', 'aktif', NULL, '2026-11-16 13:26:59', '2026-11-16 13:27:29'),
(4, 'rido', '17230490', 'rido@bsi.ac.id', '$2y$10$nxNn6VfHQ4TGpLxknsuaZOFDBr/3ckPp9NdRYtT3jE81Ae/yiDsG6', 'mahasiswa', 'aktif', NULL, '2026-11-18 13:36:26', '2026-11-18 13:36:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_user` (`user_id`),
  ADD KEY `idx_audit_date` (`created_at`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama_kategori` (`nama_kategori`);

--
-- Indexes for table `claims`
--
ALTER TABLE `claims`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_klaim` (`kode_klaim`),
  ADD KEY `idx_claim_status` (`status`),
  ADD KEY `fk_claim_report` (`report_id`),
  ADD KEY `fk_claim_user` (`user_id`),
  ADD KEY `fk_claim_admin` (`diperiksa_oleh`);

--
-- Indexes for table `claim_evidences`
--
ALTER TABLE `claim_evidences`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_evidence_claim` (`claim_id`);

--
-- Indexes for table `email_verifications`
--
ALTER TABLE `email_verifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_verification_user` (`user_id`);

--
-- Indexes for table `finding_claims`
--
ALTER TABLE `finding_claims`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_klaim` (`kode_klaim`),
  ADD KEY `idx_finding_report` (`report_id`),
  ADD KEY `idx_finding_user` (`user_id`),
  ADD KEY `idx_finding_status` (`status`);

--
-- Indexes for table `finding_claim_evidences`
--
ALTER TABLE `finding_claim_evidences`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_finding_evidence` (`finding_claim_id`);

--
-- Indexes for table `handovers`
--
ALTER TABLE `handovers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `claim_id` (`claim_id`),
  ADD KEY `fk_handover_sender` (`diserahkan_oleh`),
  ADD KEY `fk_handover_receiver` (`diterima_oleh`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_notification_user` (`user_id`,`sudah_dibaca`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_reset_user` (`user_id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_laporan` (`kode_laporan`),
  ADD KEY `idx_jenis_status` (`jenis_laporan`,`status`),
  ADD KEY `idx_tanggal` (`tanggal_kejadian`),
  ADD KEY `idx_nama_barang` (`nama_barang`),
  ADD KEY `fk_reports_user` (`user_id`),
  ADD KEY `fk_reports_category` (`category_id`),
  ADD KEY `fk_reports_location` (`location_id`),
  ADD KEY `fk_reports_admin` (`diverifikasi_oleh`);

--
-- Indexes for table `report_images`
--
ALTER TABLE `report_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_images_report` (`report_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `nim` (`nim`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `claims`
--
ALTER TABLE `claims`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `claim_evidences`
--
ALTER TABLE `claim_evidences`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `email_verifications`
--
ALTER TABLE `email_verifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `finding_claims`
--
ALTER TABLE `finding_claims`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `finding_claim_evidences`
--
ALTER TABLE `finding_claim_evidences`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `handovers`
--
ALTER TABLE `handovers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `report_images`
--
ALTER TABLE `report_images`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `claims`
--
ALTER TABLE `claims`
  ADD CONSTRAINT `fk_claim_admin` FOREIGN KEY (`diperiksa_oleh`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_claim_report` FOREIGN KEY (`report_id`) REFERENCES `reports` (`id`),
  ADD CONSTRAINT `fk_claim_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `claim_evidences`
--
ALTER TABLE `claim_evidences`
  ADD CONSTRAINT `fk_evidence_claim` FOREIGN KEY (`claim_id`) REFERENCES `claims` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `email_verifications`
--
ALTER TABLE `email_verifications`
  ADD CONSTRAINT `fk_verification_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `handovers`
--
ALTER TABLE `handovers`
  ADD CONSTRAINT `fk_handover_claim` FOREIGN KEY (`claim_id`) REFERENCES `claims` (`id`),
  ADD CONSTRAINT `fk_handover_receiver` FOREIGN KEY (`diterima_oleh`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_handover_sender` FOREIGN KEY (`diserahkan_oleh`) REFERENCES `users` (`id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notification_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD CONSTRAINT `fk_reset_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `fk_reports_admin` FOREIGN KEY (`diverifikasi_oleh`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_reports_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `fk_reports_location` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`),
  ADD CONSTRAINT `fk_reports_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `report_images`
--
ALTER TABLE `report_images`
  ADD CONSTRAINT `fk_images_report` FOREIGN KEY (`report_id`) REFERENCES `reports` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
