-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 16 Des 2025 pada 15.13
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `damkar_scheduler`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `izin`
--

CREATE TABLE `izin` (
  `id` int(11) NOT NULL,
  `pegawai_id` int(11) DEFAULT NULL,
  `jenis` enum('izin','sakit') DEFAULT NULL,
  `tanggal_mulai` date DEFAULT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `alasan` text DEFAULT NULL,
  `lampiran` varchar(255) DEFAULT NULL,
  `status` enum('pending','diterima','ditolak') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `izin`
--

INSERT INTO `izin` (`id`, `pegawai_id`, `jenis`, `tanggal_mulai`, `tanggal_selesai`, `alasan`, `lampiran`, `status`, `created_at`) VALUES
(1, 5, '', '2025-10-23', '2025-10-24', 'istri hamil', NULL, 'diterima', '2025-10-21 03:16:00'),
(2, 5, '', '2025-10-21', '2025-10-28', 'healling', NULL, 'ditolak', '2025-10-21 06:52:23'),
(3, 6, '', '2025-10-25', '2025-10-26', 'belum makan', 'uploads/izin/izin_68fb30b5c2aab_gunnn.jpeg', 'diterima', '2025-10-24 07:54:29'),
(4, 6, '', '2025-10-25', '2025-10-26', 'demam', 'uploads/izin/izin_68fb3c4a1c397_17807331_396376427400869_8321405002576538803_o.jpg', 'diterima', '2025-10-24 08:43:54'),
(5, 6, 'sakit', '2025-10-25', '2025-10-20', 'muntah', 'uploads/izin/izin_68fb3d55e5502_17807331_396376427400869_8321405002576538803_o.jpg', 'ditolak', '2025-10-24 08:48:21'),
(6, 6, '', '2025-10-23', '2025-10-26', 'makan minum ', NULL, 'ditolak', '2025-10-24 09:20:25'),
(7, 6, 'sakit', '2025-10-25', '2025-10-27', 'uvuvbub', NULL, 'pending', '2025-10-24 09:22:03'),
(8, 6, '', '2025-10-25', '2025-10-28', 'izin', 'uploads/izin/izin_68fb4568de4f3_delgio1.png', 'pending', '2025-10-24 09:22:48'),
(9, 6, '', '2025-10-25', '2025-10-28', 'kkkkk', NULL, 'pending', '2025-10-24 09:24:41'),
(10, 6, '', '2025-10-28', '2025-10-31', 'HRTGERTG', NULL, 'pending', '2025-10-24 09:26:15'),
(11, 6, '', '2025-10-25', '2025-10-29', 'fefefegf', NULL, 'pending', '2025-10-24 09:29:06'),
(12, 6, '', '2025-10-25', '2025-10-29', 'fefefef', NULL, 'diterima', '2025-10-24 09:29:24'),
(13, 6, 'sakit', '2025-10-30', '2025-10-27', 'hgh65h ', NULL, 'diterima', '2025-10-24 09:29:49'),
(14, 6, 'izin', '2025-10-27', '2025-10-29', 'last', NULL, 'ditolak', '2025-10-24 09:30:24'),
(15, 9, 'izin', '2025-10-25', '2025-10-26', 'Patah Hati', 'uploads/izin/izin_68fb640c88477_logo.PNG', 'diterima', '2025-10-24 11:33:32'),
(16, 9, 'izin', '2025-10-28', '2025-10-31', 'Duka', NULL, 'pending', '2025-10-28 12:26:32'),
(17, 9, 'izin', '2025-10-28', '2025-10-31', 'Duka', NULL, 'pending', '2025-10-28 14:22:09'),
(18, 32, 'izin', '2025-11-07', '2025-11-08', 'HUT Pernikahan Orang  Tua', NULL, 'diterima', '2025-11-06 00:27:09'),
(19, 32, 'izin', '2025-11-07', '2025-11-08', 'HUT Pernikahan Orang  Tua', NULL, 'pending', '2025-11-06 00:28:12'),
(20, 32, 'izin', '2025-11-07', '2025-11-08', 'HUT Pernikahan Orang  Tua', NULL, 'diterima', '2025-11-06 00:28:18'),
(21, 62, 'sakit', '2025-11-11', '2025-11-13', 'supi', NULL, 'diterima', '2025-11-11 10:02:36'),
(22, 36, 'izin', '2025-11-12', '2025-11-14', 'Libur Keluarga', NULL, 'diterima', '2025-11-11 10:03:50'),
(23, 101, 'sakit', '2025-11-10', '2025-11-13', 'operasi gigi', NULL, 'pending', '2025-11-11 10:06:15'),
(24, 23, 'izin', '2025-11-14', '2025-11-16', 'Urusan keluarga', NULL, 'pending', '2025-11-13 14:13:24'),
(25, 26, 'izin', '2025-11-18', '2025-11-20', 'Keluar Kota', NULL, 'diterima', '2025-11-13 14:14:26'),
(26, 77, 'sakit', '2025-12-11', '2025-12-13', 'Demam', NULL, 'diterima', '2025-12-11 12:48:30'),
(27, 77, 'izin', '2025-12-17', '2025-12-18', 'Liburan', NULL, 'diterima', '2025-12-16 13:09:09');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwal`
--

CREATE TABLE `jadwal` (
  `id` int(11) NOT NULL,
  `tanggal` date DEFAULT NULL,
  `slot` varchar(50) DEFAULT NULL,
  `pegawai_id` int(11) DEFAULT NULL,
  `regu_id` int(11) DEFAULT NULL,
  `peleton_id` int(11) DEFAULT NULL,
  `pos_id` int(11) DEFAULT NULL,
  `status` enum('aktif','diganti','izin','cuti') DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `apel_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `jadwal`
--

INSERT INTO `jadwal` (`id`, `tanggal`, `slot`, `pegawai_id`, `regu_id`, `peleton_id`, `pos_id`, `status`, `created_at`, `apel_time`) VALUES
(1, '2025-12-17', 'pagi', 79, 28, 2, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(2, '2025-12-18', 'pagi', 59, 33, 3, 1, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(3, '2025-12-18', 'pagi', 42, 34, 3, 2, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(4, '2025-12-18', 'pagi', 19, 43, 3, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(5, '2025-12-19', 'pagi', 55, 9, 5, 4, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(6, '2025-12-19', 'pagi', 33, 10, 5, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(7, '2025-12-19', 'pagi', 65, 10, 5, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(8, '2025-12-19', 'pagi', 47, 22, 5, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(9, '2025-12-19', 'pagi', 18, 24, 5, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(10, '2025-12-21', 'pagi', 80, 25, 2, 1, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(11, '2025-12-21', 'pagi', 72, 26, 2, 2, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(12, '2025-12-21', 'pagi', 104, 32, 2, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(13, '2025-12-22', 'pagi', 59, 33, 3, 1, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(14, '2025-12-22', 'pagi', 68, 34, 3, 2, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(15, '2025-12-22', 'pagi', 100, 34, 3, 2, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(16, '2025-12-22', 'pagi', 51, 36, 3, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(17, '2025-12-22', 'pagi', 85, 39, 3, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(18, '2025-12-23', 'pagi', 38, 7, 5, 1, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(19, '2025-12-23', 'pagi', 48, 8, 5, 2, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(20, '2025-12-23', 'pagi', 73, 9, 5, 4, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(21, '2025-12-23', 'pagi', 61, 10, 5, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(22, '2025-12-23', 'pagi', 77, 21, 5, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(23, '2025-12-25', 'pagi', 49, 27, 2, 4, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(24, '2025-12-25', 'pagi', 101, 27, 2, 4, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(25, '2025-12-25', 'pagi', 53, 27, 2, 4, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(26, '2025-12-25', 'pagi', 58, 28, 2, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(27, '2025-12-25', 'pagi', 84, 28, 2, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(28, '2025-12-26', 'pagi', 100, 34, 3, 2, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(29, '2025-12-26', 'pagi', 39, 35, 3, 4, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(30, '2025-12-26', 'pagi', 51, 36, 3, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(31, '2025-12-27', 'pagi', 48, 8, 5, 2, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(32, '2025-12-27', 'pagi', 27, 9, 5, 4, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(33, '2025-12-27', 'pagi', 37, 9, 5, 4, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(34, '2025-12-27', 'pagi', 55, 9, 5, 4, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(35, '2025-12-27', 'pagi', 61, 10, 5, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(36, '2025-12-27', 'pagi', 21, 24, 5, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(37, '2025-12-29', 'pagi', 36, 25, 2, 1, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(38, '2025-12-29', 'pagi', 72, 26, 2, 2, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(39, '2025-12-29', 'pagi', 113, 31, 2, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(40, '2025-12-30', 'pagi', 30, 36, 3, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(41, '2025-12-30', 'pagi', 107, 43, 3, 3, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(42, '2025-12-31', 'pagi', 54, 7, 5, 1, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(43, '2025-12-31', 'pagi', 27, 9, 5, 4, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(44, '2026-01-02', 'pagi', 74, 25, 2, 1, 'aktif', '2025-12-16 13:10:43', '00:00:00'),
(45, '2026-01-02', 'pagi', 41, 27, 2, 4, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(46, '2026-01-02', 'pagi', 15, 28, 2, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(47, '2026-01-02', 'pagi', 40, 31, 2, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(48, '2026-01-02', 'pagi', 113, 31, 2, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(49, '2026-01-02', 'pagi', 104, 32, 2, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(50, '2026-01-03', 'pagi', 39, 35, 3, 4, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(51, '2026-01-03', 'pagi', 44, 35, 3, 4, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(52, '2026-01-03', 'pagi', 62, 37, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(53, '2026-01-03', 'pagi', 85, 39, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(54, '2026-01-04', 'pagi', 55, 9, 5, 4, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(55, '2026-01-04', 'pagi', 33, 10, 5, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(56, '2026-01-04', 'pagi', 61, 10, 5, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(57, '2026-01-04', 'pagi', 26, 20, 5, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(58, '2026-01-06', 'pagi', 36, 25, 2, 1, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(59, '2026-01-06', 'pagi', 74, 25, 2, 1, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(60, '2026-01-06', 'pagi', 84, 28, 2, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(61, '2026-01-06', 'pagi', 40, 31, 2, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(62, '2026-01-06', 'pagi', 104, 32, 2, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(63, '2026-01-06', 'pagi', 25, 32, 2, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(64, '2026-01-07', 'pagi', 59, 33, 3, 1, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(65, '2026-01-07', 'pagi', 92, 33, 3, 1, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(66, '2026-01-07', 'pagi', 42, 34, 3, 2, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(67, '2026-01-07', 'pagi', 28, 36, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(68, '2026-01-07', 'pagi', 32, 37, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(69, '2026-01-07', 'pagi', 62, 37, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(70, '2026-01-07', 'pagi', 109, 39, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(71, '2026-01-08', 'pagi', 65, 10, 5, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(72, '2026-01-08', 'pagi', 56, 10, 5, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(73, '2026-01-08', 'pagi', 61, 10, 5, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(74, '2026-01-08', 'pagi', 105, 24, 5, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(75, '2026-01-10', 'pagi', 95, 25, 2, 1, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(76, '2026-01-10', 'pagi', 31, 26, 2, 2, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(77, '2026-01-10', 'pagi', 84, 28, 2, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(78, '2026-01-11', 'pagi', 93, 33, 3, 1, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(79, '2026-01-11', 'pagi', 42, 34, 3, 2, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(80, '2026-01-11', 'pagi', 87, 34, 3, 2, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(81, '2026-01-11', 'pagi', 28, 36, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(82, '2026-01-11', 'pagi', 30, 36, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(83, '2026-01-11', 'pagi', 43, 39, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(84, '2026-01-11', 'pagi', 52, 39, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(85, '2026-01-11', 'pagi', 107, 43, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(86, '2026-01-12', 'pagi', 38, 7, 5, 1, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(87, '2026-01-12', 'pagi', 54, 7, 5, 1, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(88, '2026-01-14', 'pagi', 49, 27, 2, 4, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(89, '2026-01-15', 'pagi', 45, 33, 3, 1, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(90, '2026-01-15', 'pagi', 68, 34, 3, 2, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(91, '2026-01-15', 'pagi', 87, 34, 3, 2, 'aktif', '2025-12-16 13:10:44', '00:00:00'),
(92, '2026-01-15', 'pagi', 118, 43, 3, 3, 'aktif', '2025-12-16 13:10:44', '00:00:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `notification_log`
--

CREATE TABLE `notification_log` (
  `id` int(11) NOT NULL,
  `jadwal_id` int(11) DEFAULT NULL,
  `pegawai_id` int(11) NOT NULL,
  `notification_type` varchar(50) NOT NULL,
  `message_sent` text DEFAULT NULL,
  `sent_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `notification_settings`
--

CREATE TABLE `notification_settings` (
  `id` int(11) NOT NULL,
  `key_name` varchar(50) NOT NULL,
  `time_offset` int(11) NOT NULL,
  `message_template` text NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `notification_settings`
--

INSERT INTO `notification_settings` (`id`, `key_name`, `time_offset`, `message_template`, `is_active`, `last_updated`) VALUES
(1, 'before_duty', 1440, 'Selamat Pagi, [NAMA]\r\n\r\nAnda memiliki tugas besok:\r\n- Peleton: [PELETON]\r\n- Regu: [REGU]\r\n- Pos: [POS]\r\n- Tugas: [TUGAS]\r\n- Tanggal Tugas: [TANGGAL]\r\n\r\nHarap siapkan diri!', 1, '2025-10-28 12:32:26'),
(2, 'before_call', 30, 'Peringatan: Apel akan segera dimulai dalam [MENIT] menit!\r\n\r\n[NAMA] dari Peleton [PELETON], segera merapat ke [POS]!', 1, '2025-10-21 04:25:22');

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id` int(11) NOT NULL,
  `pegawai_id` int(11) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifikasi_log`
--

CREATE TABLE `notifikasi_log` (
  `id` int(11) NOT NULL,
  `pegawai_id` int(11) DEFAULT NULL,
  `tanggal_kirim` date DEFAULT NULL,
  `jenis` varchar(50) DEFAULT NULL,
  `status_kirim` varchar(50) DEFAULT NULL,
  `respons_api` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pegawai`
--

CREATE TABLE `pegawai` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `nama` varchar(150) DEFAULT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') DEFAULT NULL,
  `nip` varchar(50) DEFAULT NULL,
  `status_kepegawaian` varchar(50) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `telegram_id` varchar(50) DEFAULT NULL,
  `golongan` varchar(50) DEFAULT NULL,
  `ruang` varchar(50) DEFAULT NULL,
  `jabatan` varchar(100) DEFAULT NULL,
  `tugas` text DEFAULT NULL,
  `role` enum('admin','petugas') DEFAULT 'petugas',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pegawai`
--

INSERT INTO `pegawai` (`id`, `username`, `password_hash`, `nama`, `jenis_kelamin`, `nip`, `status_kepegawaian`, `no_hp`, `telegram_id`, `golongan`, `ruang`, `jabatan`, `tugas`, `role`, `created_at`) VALUES
(2, 'admin', '$2y$10$M.6lRqN6tlYHOaQDgJ7BHOoXKhry7Q3nGQSUyPZdS1.xY3l5Vjh0S', 'JACKSON YOHANES GLEN MAILENSUN', 'Laki-laki', '198507052024211012', 'PPPK', '6282248139051', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Operator', 'petugas', '2025-10-20 16:52:28'),
(5, 'Petugas1', '$2y$10$4HyjpjtLE.YoeEF3x.qHION15Z79xEbm5G9.35/j29AYX0SO9pQLe', 'NIXON EMOR, SPI', 'Laki-laki', '197011242006041002', 'PNS', '6289531012296', NULL, '-', '-', 'Kabid Pencegahan, Peningkatan Kapasitas SDM dan Sarpras', 'Perwira jaga', 'petugas', '2025-10-21 03:05:48'),
(7, 'Petugas3', '$2y$10$iCWBqvO/e.uQcnMd6kt9PuAAigbjrnaWqqncDGtvLbyWQFj7Uhd1y', 'MARIANI SUPIT, SE', 'Perempuan', '196906141995032001', 'PNS', '6282197928207', NULL, '-', '-', 'Kasubeg Umum dan Kepegawaian', 'Pendamping', 'petugas', '2025-10-21 03:52:10'),
(15, 'Amon', '$2y$10$UOKMMZyYyRgrSuUETtRcm.nDhrZL5vNOmd8BKQ.9IQ4oPL1o7XxHO', 'AMON RANTUNG', 'Laki-laki', '199608142024211020', 'PPPK', '6285696705945', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-03 13:43:19'),
(17, 'Sumampouw', '$2y$10$7MyLj7KiBZl.jUfpnx6ZjO9zZitKMJU6sQcEh1wuDEiD6Y36WabFC', 'MARSHALL E. S. SUMAMPOUW, SH, M.SI', 'Laki-laki', '197203162002121001', 'PNS', '6289531012296', NULL, '-', '-', 'Kabid Pencegahan, Peningkatan Kapasitas SDM dan Sarpras', 'Perwira jaga', 'petugas', '2025-11-04 14:08:29'),
(18, 'Ngantung', '$2y$10$GPigMQLC2K3WOOF52STJr.VuWD2R6xKCT/f7KS3af10Plha0tBKxG', 'VENNY R. E. NGANTUNG, SE', 'Laki-laki', '196809172006041001', 'PNS', '', NULL, '-', '-', 'Kasie Pemberdayaan Masyarakat dan Pelatihan', 'Pendamping', 'petugas', '2025-11-04 14:17:43'),
(19, 'Tumampas', '$2y$10$HiVprPcotVXb67sWAb/Twut26pOw6iZYHTPNRnVMR7jWu02i09kO2', 'MEIDY R. TUMAMPAS, S.SOS', 'Laki-laki', '197305092007011011', 'PNS', '', NULL, '-', '-', 'Kasie Kesiapsiagaan dan Komunikasi', 'Pendamping', 'petugas', '2025-11-04 14:18:44'),
(20, 'Runturambi', '$2y$10$AKy4w1UpZjBxfCEDlxfNo.4frsFAtWDnkjkBiUQOv99zkTJap2RfW', 'IWAN H. Y. RUNTURAMBI, SIP', 'Laki-laki', '197901132008011007', 'PNS', '6289531012296', NULL, '-', '-', 'Kasie Sarana dan Prasarana', 'Pendamping', 'petugas', '2025-11-04 14:20:11'),
(21, 'Wolayan', '$2y$10$nDOHcAZ6zm.56YcfNhWrbuC6XNBi6owqevY0hDlnCe/tk1WDqjiA2', 'STEVEN WOLAYAN, S.PD', 'Laki-laki', '198301192010011008', 'PNS', '6289531012296', NULL, '-', '-', 'Kasie Evakuasi, Penyelamatan dan Perlindungan Hak Sipil', 'Pendamping', 'petugas', '2025-11-04 14:21:49'),
(22, 'Rawung', '$2y$10$V1eFS7TyZoVT/YHCtxJrPuW4IL6l58qEz7kbYLEHed2qIXutm3CRq', 'AULLEN D. RAWUNG, SE', 'Perempuan', '197801062010012006', 'PNS', '', NULL, '-', '-', 'Kasubag Perencanaan Program dan Keuangan', 'Pendamping', 'petugas', '2025-11-04 14:22:49'),
(23, 'Gerung', '$2y$10$OQr8VWYGdQ/tQ4BFAxEGL.gbDDf0evCD7IX0Fz.n18QN7NJ1FTNLS', 'JOHAN F. GERUNG, SE', 'Laki-laki', '197802052014091002', 'PNS', '', NULL, '-', '-', 'Pelaksana', 'Pendamping', 'petugas', '2025-11-04 14:24:10'),
(24, 'Mailensun', '$2y$10$R3j2NZdH/2qmcXRpip2Yie4xpQfTzKUa/p/p8IKr8t5PoPFghu1Km', 'CHARLES MOUDY MAILENSUN, SIP', 'Laki-laki', '197305302012121001', 'PNS', '', NULL, '-', '-', 'Pelaksana', 'Danton', 'petugas', '2025-11-04 14:26:15'),
(25, 'Kaparang', '$2y$10$t11yedEZsmWycCwrLY.1yulf.Qy1D7zCZQxz97FGzPbHAjs9W966.', 'RECKY STENLY KAPARANG,SIP', 'Laki-laki', '197404102012121001', 'PNS', '', NULL, '-', '-', 'Pelaksana', 'Danton', 'petugas', '2025-11-04 14:27:20'),
(26, 'Mokalu', '$2y$10$P9dYHn8qzALodkRCXVief.aeGL2TvxWaNCueNv6hkWAXMG28qvHf2', 'YOHANES LEONARDO MOKALU', 'Laki-laki', '199007312024211016', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 14:28:29'),
(27, 'Lumingas', '$2y$10$GnxqeeH5cvKKVRO1t6w7xe9VElD4slz2dkFn8iAWFfg8/8kGUwiNC', 'RENJIL JICKSY LUMINGAS', 'Laki-laki', '198807092024211016', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 14:30:22'),
(28, 'Nelwan', '$2y$10$wTatggOkWdlAsGUghszoGOTZJFu/sLKwWhdZ98kMbSbe2rdxP8L8q', 'MARLON MARTHEN NELWAN', 'Laki-laki', '198003172024211005', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Selang', 'petugas', '2025-11-04 14:37:41'),
(30, 'JNelwan', '$2y$10$YWKxIM9fcmSRRlNt8OdY6O6V9GBSCFOTyuCy2yXtZ7YyEh8sPhkG6', 'JOHANES JUNIOR NELWAN', 'Laki-laki', '199611222024211006', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Selang', 'petugas', '2025-11-04 14:43:22'),
(31, 'Kuhon', '$2y$10$Ry/n0b0AJFs917nJ36Y1Y.aGKHswz58HQv0D9ZE/USkbjQaQO1Qem', 'GLIEVANO DANIEL KUHON', 'Laki-laki', '200007302024211002', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 14:44:16'),
(32, 'Rantung', '$2y$10$PR/.xoIu8Ckzqdke7CJOaeCJ/5Zz0QCPSyRupmkvGeevqClUqrEe2', 'RICHI REAGEN RANTUNG', 'Laki-laki', '198604282024211011', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Operator', 'petugas', '2025-11-04 14:46:57'),
(33, 'Wagey', '$2y$10$5LgwKJGeEtc5E12tkuDEpeiGz6nLaT.T4.VyiuK02tEnWlVrTTKOW', 'ALBERT TIONI WAGEY', 'Laki-laki', '199104152024211020', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 14:50:53'),
(34, 'Dapas', '$2y$10$rGNCrVnF5PxuA4rt8/ZKkuyDSSOzvdLTNTnXrf.ZV6shuT1pvaX0y', 'REYNALD BARTON SEMUEL DAPAS', 'Laki-laki', '198012232024211006', 'PPPK', '6289531012296', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Operator', 'petugas', '2025-11-04 14:51:42'),
(35, 'Porajouw', '$2y$10$9egy4NYuDj/M.9t9UD/sZeq3jhutxLyL2L3DFKfFr1aCssIYkulSa', 'RENALDI PORAJOUW', 'Laki-laki', '199007102024211024', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Operator', 'petugas', '2025-11-04 14:52:47'),
(36, 'Plangiten', '$2y$10$W51NXrBAR.eZ3jd15lKVGe6INibQlViPQmAM3PNh3/kZf/ns/2H7u', 'RISKY PLANGITEN', 'Laki-laki', '199201282024211010', 'PPPK', '6289531012296', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 14:53:57'),
(37, 'Kalalo', '$2y$10$AI5aki27vHaQKr5Mw8CAUeZIBF7EXoCtWbP0k1OTbZsJZL2po1EoW', 'GLEN GUSTAF KALALO', 'Laki-laki', '198607202024211010', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Operator', 'petugas', '2025-11-04 14:54:48'),
(38, 'Pelealu', '$2y$10$oGbubD23r5SU84OFYwBQXekBVdXjRiT8/PjBeilV3VVo8yOMPeVi.', 'NICKY REYNOLD PELEALU', 'Laki-laki', '198911112024211025', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 14:55:44'),
(39, 'Kapojos', '$2y$10$0rgysKx2/bAH0sGL/ih7W.v0aJYOMurP9e/GoRFl8n23F.x3LPZmG', 'SCHWARZ KAPOJOS', 'Laki-laki', '199302052024211015', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 14:56:47'),
(40, 'Pande', '$2y$10$ZsVp8lYq/bpk5DMNa0eqpe.Dd4dKx3/AhE44E3/UgXRICrSeX2Hc2', 'HENRY DUNAND PANDE', 'Laki-laki', '197111122024211002', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Operator', 'petugas', '2025-11-04 15:03:22'),
(41, 'OPelealu', '$2y$10$qXCGG2/wPSV2C5RZf/4KqeT4bSxe5l7ro8CWe7Fwsfj7GlPvXFtaC', 'OCTHA VALDANO YOHANES PELEALU', 'Laki-laki', '199310022024211019', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 15:10:51'),
(42, 'Rondonuwu', '$2y$10$pCkBzsKccYH25z3DiFJtuOhjF5Xf/ypne3F5h568vHBbF.uzSqPVG', 'STARKY RONDONUWU', 'Laki-laki', '198801112024211011', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Operator', 'petugas', '2025-11-04 15:11:45'),
(43, 'Tampi', '$2y$10$nFXQgFbnyM1LPTolBgVS9.H2egnqepBekKegtobYg8IdA6z6xlJ.W', 'ALVARY GREVIOFRANKLIN FEBERIKY TAMPI', 'Laki-laki', '200007062024211003', 'PPPK', '6289531012296', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 15:12:41'),
(44, 'Manampiring', '$2y$10$zV9aEKHkykWLiTvvO1lm.eNBOlqqqcbVYfeIaSPp97NCIEVo2N7ty', 'YONATAN MANAMPIRING', 'Laki-laki', '199506012024211017', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Selang', 'petugas', '2025-11-04 15:13:46'),
(45, 'Angkouw', '$2y$10$pBfq3JQIYz98mRuaYU0Fw.ymdyp25qiy3uyjgxLwiwjfwa6G7mbYW', 'FRISKO R. ANGKOUW', 'Laki-laki', '199406012024211015', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 15:14:44'),
(46, 'Lompoliuw', '$2y$10$bVBYk6wV3XBZIUfoNCkyvuREvbnZSnwsK3v1SREAU4Fr8BEe5JCR2', 'AUDY LOMPOLIUW', 'Laki-laki', '198308102024211011', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 15:16:17'),
(47, 'Wales', '$2y$10$WwylGaAJ/ADzv9sLQgq7dOSLuS0FxBwuuTwZPXN7OWxMgB9yJ7ZZK', 'REYNALDI WALES', 'Laki-laki', '199108042024211022', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 15:17:11'),
(48, 'Pontoh', '$2y$10$o1xysaULdj25XALFKu5pne1kS4DDUd9Okpp12v0vbxGYzwic8HUdi', 'HANDRY ANDRE PONTOH', 'Laki-laki', '199604022024211012', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 15:17:56'),
(49, 'Sauriy', '$2y$10$PVIS79z9vrq3CMk31rCrSOh0Qlh3NlQwapIp/hzIPQ0N3jJmv65xC', 'JUAN JOSUA SAURIY', 'Laki-laki', '200005202024211004', 'PPPK', '', NULL, '-', '-', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-04 15:18:43'),
(50, 'Uwuh', '$2y$10$N8zNbTvVkPM9ZkGzKEKo8.gmDpMID2CqvAyOazLA.Al4dZMzK8B6i', 'RAY REINER UWUH', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '-', '-', 'PENATA LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:28:26'),
(51, 'Faruk', '$2y$10$vrt8qT1SyEFozAuIUMr2BevnmX.mO.mjj83ZEkIoL7l.Jx1K8vKX.', 'ARIFIN FARUK', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '-', '-', 'PENATA LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:30:24'),
(52, 'Sampouw', '$2y$10$gh63fSBCcob7WJ2KoMuuo.G7e/qTUJ6Wa8q6YwM48TmPYsU7krNa6', 'JOLLY SAMPOUW', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '-', '-', 'PENATA LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:33:18'),
(53, 'Sompotan', '$2y$10$5cQ5mZbJfrn1xWDTMuRgMuwgbGpZigxVy9nl/Uy2a0AeA1.eOrFj2', 'KIVEN STEPHANUS SOMPOTAN', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'PENATA LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:35:37'),
(54, 'Assa', '$2y$10$4evpRRg2mStoAHP5XkYud.26D4.vBChtv2Oq1N3T6uLxmtZeaC1.O', 'TIO GASSA ASSA', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:37:10'),
(55, 'Korompis', '$2y$10$tfTLVNGKBZg0q29NDNfC5e5bJdBKd88u.aOMLa6wTwv79HknOzx96', 'STEVEN KOROMPIS', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:38:06'),
(56, 'Tatodi', '$2y$10$M/Ji9HHTbLjBoW0W6J8e4eOCn3R5VCzu5LKXN0hceMmh1N79PASmu', 'FEREN TATODI', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:39:05'),
(57, 'Rumapar', '$2y$10$TALKLiq72UCLLdTECfh/Ku/PHnMq6QHlw6ceMwZAXf07sxhJxhZeC', 'GRIVANO CHRISTOVEL RUMAPAR', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:40:02'),
(58, 'Mambu', '$2y$10$vR8./Uh/KDza.dVmMBcSyey84Qg5TZqt.uM055tM9xehgerDTcfl.', 'MOLDY ALEX MAMBU', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-05 04:40:50'),
(59, 'Aguw', '$2y$10$cskL4ETyyhf9axvf/bsydObPo7y2iU7ztfNzTMdUdo0PppibSgrvO', 'FALDO AGUW', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-05 04:41:33'),
(61, 'FTampi', '$2y$10$DjGqm6oRK5Q0oYX2Zx8hze4pwYhmSgummagYe6j13vIgIVPYWSjNi', 'FRANNY TAMPI', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:45:07'),
(62, 'Gosal', '$2y$10$JX.HGmyceX5v.AkCk6vyHeDiHs5G1Ppr738MSn.AxaW8VtmKTluf2', 'RAY MARVI GOSAL', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Danru/Nozzle', 'petugas', '2025-11-05 04:46:27'),
(63, 'Wuisan', '$2y$10$KtrNVDXPy93wUzpx5F.BFuoOC/ParW1g3FjNXxhxlpcy4FQFz8WNq', 'SHEVANCO IMMANUEL WUISAN', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-05 04:47:22'),
(64, 'Timontiling', '$2y$10$e028W1PeXwkwXcpBHY.unuU2pmzCvby5qwWyANOVFARhSHvr2knpu', 'DENNIS TIMONTILING', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:48:42'),
(65, 'Sakul', '$2y$10$9/lVMmDovu7Qsmvz9NhNY.KR7dIyaM48yLeIyK4HgKJvUBx8vLXKm', 'RIVAL FRENKLIN SAKUL', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:50:28'),
(66, 'Sanape', '$2y$10$Xru.ozOd2JgpvuiaJ0rt.OsfGINXqf4OJhqQhTzAi3m8DCI2EgOWi', 'ESRA SANAPE', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:51:19'),
(67, 'Langie', '$2y$10$5NI3cYqK4QV2ntBHZDjDHu8usZVIC6gXCYa2PUeOEaKGq6PuLMM5K', 'WEIDY JACKY LANGIE', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-05 04:52:11'),
(68, 'Paendong', '$2y$10$g/0qCdVtnBqOWFCsy3CsAOtkUtZ0khJz.GIMwULbq2f9b/9ezTAKa', 'ALFIAN CHRISTIAN PAENDONG', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Nozzle', 'petugas', '2025-11-05 04:53:07'),
(69, 'Manurip', '$2y$10$yLEzfB32b9jyvTDjY1WK8.r.J2cJzFBiS6MJEr3tWunqASvs5zH8a', 'JULIANO RASYID NATHANIEL MANURIP', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:53:57'),
(70, 'Rey', '$2y$10$/UGfLIeJc/x6owrd/e50Mut.FbCAMbNUQkmWFiZTNSUFP7PFdy8JO', 'RESLY REYNALD REY', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-05 04:55:09'),
(71, 'Kamagi', '$2y$10$fCVQKsHHS72N6BlqLbQgz.jqsy6458C.f.8SewB/P./nluFb72zD6', 'ALVA ANDRIAN MARKO KAMAGI', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-05 04:55:51'),
(72, 'Nurdin', '$2y$10$RrioUmVhj6XGjyjrEvtGhOmwJk0c1UAsUyLDrMLE4GLunIovTzRFK', 'HARDIANTO NURDIN', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-05 04:56:47'),
(73, 'Paoki', '$2y$10$TTazE/f5/195bkd.QpWE.OdgsY0oiErM8RJg1zD6ZmVaPJu0TM90y', 'DEDDY CHRISTOFEL PAOKI', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 04:57:37'),
(74, 'Najoan', '$2y$10$5j0zlTqCqLAc8C3qNyR3tO8fT40rubJzBvs93LYbW1V6p77DqrFY6', 'RONALDY NAJOAN', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 14:03:24'),
(75, 'Maringka', '$2y$10$t7nhXrcck13kkauhgKykU..FzgEKeJHDPusl5EAFTbJHjEGA/c1eK', 'CRISTOVEL FREDI MARINGKA', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 14:04:10'),
(76, 'Kawengian', '$2y$10$Ap8epaNZQSUUchY0f6HszeFWvhfUVwpBQi3gGGeHAPQULm3siAFbC', 'PROKLAIN STEVANUS KAWENGIAN', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 14:05:00'),
(77, 'Kolly', '$2y$10$76aruzFxduuodWcqzQGh1OdDB5c5yEuxIP0qc/p6jqrN87Ezjmz7K', 'JAKSONI KOLLY', 'Laki-laki', '', 'PPPK PARUH WAKTU', '6289531012296', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Danru/Nozzle', 'petugas', '2025-11-05 14:05:44'),
(79, 'MKamagi', '$2y$10$g9eewJ5.6fZWwkNKddX65OW7KFQGBEZyyO905QJeEqoFVWZOSeAIe', 'MAXI MARTHIN ARIE KAMAGI', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Listrik/Selang', 'petugas', '2025-11-05 14:07:52'),
(80, 'Kuron', '$2y$10$mLjLR1SAK1f1uh4vL95E4uRbEeKADa3EIDgnV0.nXqlU/8teLfEFW', 'RILLY NOSKY KURON', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 14:12:24'),
(81, 'Winowatan', '$2y$10$wYOMCOKJ3CRiezpGmwr5k.kJyL4CwcikSZHSCvwdnQ3aF3gAeNCWa', 'ALKI GRERI WINOWATAN', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Nozzle/Selang', 'petugas', '2025-11-05 14:13:44'),
(82, 'Kaeng', '$2y$10$8gAQ0zMCjke6oC2tecdn2OiMjj5tJwUV7cAHQ632uOO9ysjiCc4vS', 'YOSUA VINCENT KAENG', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 14:14:33'),
(84, 'SSampouw', '$2y$10$A0Mu4FzqGROr5Ot9EkEx.OSySkLP0EGDwQC0d/4vksksdwrZ9mpTa', 'STEVEN SAMPOUW', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 14:16:07'),
(85, 'Najamudin', '$2y$10$GlmwTJytboal4Ws.CsJAse58Fsz5X3PNpTa1PGTNvC6.aG2PNpyIm', 'FRIEZKY NAJAMUDIN', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-05 14:17:23'),
(87, 'ORawung', '$2y$10$4HfqEdxGAyTvDaNyHXHCdeY0mrRMX38KZn./G78UIEHhOvZ7Vlehe', 'OCHTOVEL RAWUNG', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 14:19:01'),
(88, 'Lesar', '$2y$10$PSSsMTDfkv40hVPKgzFuwe/qhUxAWBG8AA4MX40GVcbHJOYh5Ugcm', 'STEVANUS LESAR', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-05 14:32:10'),
(89, 'Pondaag', '$2y$10$Yll40s3nB4bSVuPyEw.aCOlWX02X8Z9HeurcvnltLf4s8YeHgBe72', 'DERIL REFINO MANOPO PONDAAG', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-05 14:34:14'),
(90, 'Lowing', '$2y$10$kKia4hTDP8xIkqztCELiwO1iq30Bvq7mQuAjooQP5CkcZx6zv485q', 'RAVIANDO RAFFEL LOWING', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'PENGELOLA UMUM OPERASIONAL', 'Operator', 'petugas', '2025-11-05 14:35:22'),
(91, 'Ratuwongo', '$2y$10$uFkhqfsdzLmF1A1xBcSFzO0rficTNzfXXbBugWpiJYPl2lWa68tVG', 'MICHAEL RATUWONGO', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Danru/Nozzle', 'petugas', '2025-11-05 14:36:31'),
(92, 'Kapoh', '$2y$10$HCd.JoOTTwT0fGj8epP.POfb3jGBe1b8w9uOuyemRiDRUwrd/WNNG', 'GAMALIEL GIOVANO KAPOH', 'Laki-laki', '', 'TENAGA OUTSOURCING', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Selang', 'petugas', '2025-11-05 14:45:05'),
(93, 'Waha', '$2y$10$J47idGGFvNISXCrEJEqVAuuCw7E2EstioSWRmSR.8sVlVb.kw6vUa', 'YURICHO RIDEL WAHA', 'Laki-laki', '', 'TENAGA OUTSOURCING', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Operator', 'petugas', '2025-11-05 14:49:29'),
(95, 'CPlangiten', '$2y$10$o51q91BOqqa5gDGlqhwFFeECOhbSk23UQP7FpjRJCHuaVLVHqtKoa', 'CHRISTIAN JOSUA PLANGITEN', 'Laki-laki', '', 'TENAGA OUTSOURCING', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Operator', 'petugas', '2025-11-05 14:51:08'),
(96, 'Oley', '$2y$10$wo1eqkbVl5SfWuODne/xAeCRjU2J4wSukVO4ELZQZjH7CymP5W0Se', 'REYNALDO OLEY', 'Laki-laki', '', 'TENAGA OUTSOURCING', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Selang', 'petugas', '2025-11-05 14:51:49'),
(97, 'Kusoy', '$2y$10$fxHxTvwCbKFN7spk32VqH.6H4zoHvD5O6ApXm1mU0EA0iKoIHOOQK', 'STEIVI KUSOY', 'Laki-laki', '', 'TENAGA OUTSOURCING', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Nozzle', 'petugas', '2025-11-05 14:52:32'),
(98, 'Sumarauw', '$2y$10$tykYu7bF00b6zaJLx7K/f.9NtPpiR75AenE5T9YszODdv9daLTu1W', 'FLARANDO EFRAIM SUMARAUW', 'Laki-laki', '', 'TENAGA OUTSOURCING', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Operator', 'petugas', '2025-11-05 14:53:18'),
(99, 'Rori', '$2y$10$gBBnZkv/iI2AtB.OFxKH0eYFNuj0lscg5jONhm1GVySMPFW0AU69y', 'FERI RORI', 'Laki-laki', '', 'TENAGA OUTSOURCING', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Operator', 'petugas', '2025-11-05 14:54:02'),
(100, 'Taniowas', '$2y$10$9kS29224m8CFFwt6qkXlgeJqqiTCLQLnuGfD4b/w6NE.44l6MleNW', 'NICKY JOSUA TANIOWAS', 'Laki-laki', '', 'TENAGA OUTSOURCING', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Selang', 'petugas', '2025-11-05 14:54:53'),
(101, 'Pesik', '$2y$10$YjTSiC6dGGChYKEbZR4NjujCMMBqeNiu5RV9JYt4y9l2FDOir.Bmm', 'ROLANDO RIVEL PESIK', 'Laki-laki', '', 'TENAGA OUTSOURCING', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Operator', 'petugas', '2025-11-05 14:56:00'),
(102, 'Mamesah', '$2y$10$j/9s9RpwrQlNaJy8nN9O/ugpde0Ka5B9UBk8WhMZxhD9rSDVbyoVy', 'HAPPY K. MAMESAH', 'Laki-laki', '', 'TENAGA OUTSOURCING', '', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Selang', 'petugas', '2025-11-05 14:57:10'),
(103, 'Damkar', '$2y$10$xFnK/HOQCE9vY6ihWwKYX.ABG1ypkEzEzTCGhpvw9RkIjM2j08aNC', 'Damkar Kab.Minahasa', 'Laki-laki', '', 'PNS', '', NULL, '', '', 'Pelaksana', 'Operator', 'admin', '2025-11-06 10:49:57'),
(104, 'Soeparman', '$2y$10$Ww0p77HHl8nPCbVz2rLEy.AzCItCf2YL.Z6Oee6zir/Nh.gQIxiYS', 'RONALD ANTONIUS SOEPARMAN, SE', 'Laki-laki', '', 'PNS', '', NULL, '', '', 'Kasie Operasi Pemadaman dan Investigasi', 'Pendamping', 'petugas', '2025-11-07 10:41:13'),
(105, 'Pantouw', '$2y$10$4CYZbKNqwKNW9/1ZZb.HoOy5.mLWRiuACghDGRP5bfzIVi2tzxcWu', 'WELLY J.S. PANTOUW, SIP', 'Laki-laki', '', 'PNS', '', NULL, '', '', 'Sekretaris', 'Perwira jaga', 'petugas', '2025-11-07 10:42:09'),
(106, 'Rumante', '$2y$10$ageeIIfq1dKs8uPvXILmFuwl.tCp3S07VUUxlGM6dwUH3jIesljx6', 'DRS. MELKY LUVY RUMANTE, M.SI', 'Laki-laki', '', 'PNS', '', NULL, '', '', 'Kepala Dinas', 'KEPALA DINAS', 'petugas', '2025-11-07 10:43:08'),
(107, 'Sumarlin', '$2y$10$G7sukJPn1cqWFrEvJiMJy.xo.0aYYeDBglgALE/D.VOwLBPRESTEu', 'SUMARLIN, SIP', 'Laki-laki', '', 'PNS', '6281243132707', NULL, '', '', 'Pelaksana', 'Danton', 'petugas', '2025-11-07 10:47:05'),
(108, 'Sumeke', '$2y$10$nj0EjhjHTcRwGTfaC1m6meS/Pab.5.3Q4RzW44UXZlxWfOVlBJK2i', 'FERIL JOSUA SUMEKE', 'Laki-laki', '', 'PPPK PARUH WAKTU', '', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Selang', 'petugas', '2025-11-11 05:40:06'),
(109, 'Saputra', '$2y$10$I8gg0kUMbUNDy6fLAV1gau9gzWU9Osp3yrfuy2nz.jGV06htbDMHy', 'SHANDY SAPUTRA', 'Laki-laki', '', 'PPPK', '6289765432', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Operator Mobil Komando', 'petugas', '2025-11-11 05:41:44'),
(110, 'Eman', '$2y$10$Vle7B.b2gFTSr62z7IajAONQ2MWNRq8xCnkvp7CpM4ay1XsgFDPUC', 'PRISKILLA FEBBY JIEVE EMAN', 'Perempuan', '', 'PPPK PARUH WAKTU', '6281523774760', NULL, '', '', 'PENATA LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-11 05:43:53'),
(112, 'SSompotan', '$2y$10$wr7m3lF2nNPRRkYuj88Hze9XAsOgSECt8315VEXjrlRmYsESu3xRm', 'SELVI MARGARETHA SOMPOTAN', 'Perempuan', '', 'PPPK PARUH WAKTU', '6281523774760', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-11 05:47:20'),
(113, 'Tawaa', '$2y$10$oCEclMfxrv52WCUrTeS1ROjh1sLYOX6eVlVHk6g0LDjCo8CgWNNXK', 'REYNALDO YOSHUA TAWAA', 'Laki-laki', '', 'PPPK PARUH WAKTU', '6285696406742', NULL, '', '', 'PENATA LAYANAN OPERASIONAL', 'Operator Mobil Komando', 'petugas', '2025-11-11 05:48:59'),
(114, 'Pongilatan', '$2y$10$zDLOIvfEcKD7PBpGPJ3SA.WI8OiOSkTMw8Z6YJoKH6GwA9t.sQRVS', 'RISILIA NATALIA PONGILATAN', 'Perempuan', '', 'PPPK PARUH WAKTU', '6287781669085', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator', 'petugas', '2025-11-11 05:50:09'),
(115, 'Langkai', '$2y$10$TlUEUtYfwNO5mA3BEt86He.ldB3gemz1axHJPA6dvCg8Tr73Ffjn2', 'RONALD RIEDEL LANGKAI', 'Laki-laki', '', 'PPPK PARUH WAKTU', '6281347926631', NULL, '', '', 'OPERATOR LAYANAN OPERASIONAL', 'Operator Mobil Komando', 'petugas', '2025-11-11 05:51:39'),
(116, 'Rumate', '$2y$10$04u17E29nUM2DJP2Xs93yOCawWECW/CvyFJ3LA5jz.ay3lulz2xey', 'BRYLAN FARREL SEANDILON RUMATE', 'Laki-laki', '', 'TENAGA OUTSOURCING', '6285696705945', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Selang', 'petugas', '2025-11-11 05:52:52'),
(118, 'Mangundap', '$2y$10$i7j78vmebxsGNIlUjkdWYOjtDdcwrXu1NF8l4GHizgBku8h7KfooC', 'MAXI MANGUNDAP, S.SOS', 'Laki-laki', '', 'PNS', '6289531012296', NULL, '', '', 'Pelaksana', 'Pendamping', 'petugas', '2025-11-13 14:05:38'),
(120, 'JPantouw', '$2y$10$qpdAPlPA7oWXbunq7ZvGu.tcTDDG.fDPO/hubInb4FIsP2MuHCRVa', 'JOHANES M. PANTOUW', 'Laki-laki', '', 'TENAGA OUTSOURCING', '6281243132707', NULL, '', '', 'PETUGAS PEMADAM KEBAKARAN', 'Selang', 'petugas', '2025-12-03 13:18:06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pegawai_regu`
--

CREATE TABLE `pegawai_regu` (
  `id` int(11) NOT NULL,
  `pegawai_id` int(11) DEFAULT NULL,
  `regu_id` int(11) DEFAULT NULL,
  `pos_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pegawai_regu`
--

INSERT INTO `pegawai_regu` (`id`, `pegawai_id`, `regu_id`, `pos_id`) VALUES
(19, 7, NULL, NULL),
(134, 38, 7, NULL),
(135, 89, 7, NULL),
(136, 66, 7, NULL),
(137, 54, 7, NULL),
(138, 48, 8, NULL),
(139, 63, 8, NULL),
(140, 102, 8, NULL),
(141, 76, 8, NULL),
(142, 27, 9, NULL),
(143, 37, 9, NULL),
(144, 55, 9, NULL),
(145, 73, 9, NULL),
(146, 33, 10, NULL),
(147, 90, 10, NULL),
(148, 65, 10, NULL),
(149, 56, 10, NULL),
(150, 61, 10, NULL),
(151, 71, 20, NULL),
(152, 26, 20, NULL),
(153, 77, 21, NULL),
(154, 47, 22, NULL),
(155, 67, 22, NULL),
(156, 75, 22, NULL),
(157, 115, 22, NULL),
(158, 105, 24, NULL),
(160, 18, 24, NULL),
(161, 21, 24, NULL),
(162, 24, 24, NULL),
(163, 36, 25, NULL),
(164, 95, 25, NULL),
(165, 74, 25, NULL),
(166, 80, 25, NULL),
(167, 31, 26, NULL),
(168, 72, 26, NULL),
(169, 82, 26, NULL),
(170, 64, 26, NULL),
(171, 49, 27, NULL),
(172, 101, 27, NULL),
(173, 53, 27, NULL),
(174, 41, 27, NULL),
(175, 15, 28, NULL),
(176, 58, 28, NULL),
(177, 79, 28, NULL),
(178, 57, 28, NULL),
(179, 84, 28, NULL),
(180, 46, 29, NULL),
(181, 70, 29, NULL),
(182, 91, 30, NULL),
(183, 40, 31, NULL),
(184, 81, 31, NULL),
(185, 88, 31, NULL),
(186, 113, 31, NULL),
(187, 17, 32, NULL),
(188, 104, 32, NULL),
(189, 20, 32, NULL),
(190, 25, 32, NULL),
(191, 45, 33, NULL),
(192, 59, 33, NULL),
(193, 93, 33, NULL),
(194, 92, 33, NULL),
(195, 42, 34, NULL),
(196, 68, 34, NULL),
(197, 100, 34, NULL),
(198, 87, 34, NULL),
(199, 39, 35, NULL),
(200, 98, 35, NULL),
(201, 44, 35, NULL),
(202, 69, 35, NULL),
(203, 34, 36, NULL),
(204, 97, 36, NULL),
(205, 28, 36, NULL),
(206, 51, 36, NULL),
(207, 30, 36, NULL),
(208, 32, 37, NULL),
(209, 62, 37, NULL),
(210, 2, 38, NULL),
(211, 43, 39, NULL),
(212, 85, 39, NULL),
(213, 52, 39, NULL),
(214, 109, 39, NULL),
(215, 5, 43, NULL),
(216, 19, 43, NULL),
(217, 107, 43, NULL),
(218, 118, 43, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `peleton`
--

CREATE TABLE `peleton` (
  `id` int(11) NOT NULL,
  `nama` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `peleton`
--

INSERT INTO `peleton` (`id`, `nama`) VALUES
(2, 'BRAMA'),
(3, 'JAYA'),
(8, 'KANTOR'),
(5, 'YUDAH');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pos`
--

CREATE TABLE `pos` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `alamat` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pos`
--

INSERT INTO `pos` (`id`, `nama`, `alamat`) VALUES
(1, 'KAWANGKOWAN', 'Kinali, Kec. Kawangkoan, Kabupaten Minahasa, Sulawesi Utara'),
(2, 'MANDOLANG', 'Jl. Trans Sulawesi, Tateli, Kec. Mandolang, Kabupaten Minahasa, Sulawesi Utara'),
(3, 'KANTOR', 'Kembuan, Kec. Tondano Utara, Kabupaten Minahasa, Sulawesi Utara'),
(4, 'LANGOWAN', 'Paslaten, Kec. Kakas, Kabupaten Minahasa, Sulawesi Utara');

-- --------------------------------------------------------

--
-- Struktur dari tabel `regu`
--

CREATE TABLE `regu` (
  `id` int(11) NOT NULL,
  `peleton_id` int(11) DEFAULT NULL,
  `pos_id` int(11) DEFAULT NULL,
  `nama` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `regu`
--

INSERT INTO `regu` (`id`, `peleton_id`, `pos_id`, `nama`) VALUES
(7, 5, 1, '70'),
(8, 5, 2, '10'),
(9, 5, 4, '60'),
(10, 5, 3, '20'),
(20, 5, 3, '30'),
(21, 5, 3, '50'),
(22, 5, 3, '80'),
(24, 5, 3, 'kantor'),
(25, 2, 1, '70'),
(26, 2, 2, '10'),
(27, 2, 4, '60'),
(28, 2, 3, '20'),
(29, 2, 3, '30'),
(30, 2, 3, '50'),
(31, 2, 3, '80'),
(32, 2, 3, 'kantor'),
(33, 3, 1, '70'),
(34, 3, 2, '10'),
(35, 3, 4, '60'),
(36, 3, 3, '20'),
(37, 3, 3, '30'),
(38, 3, 3, '50'),
(39, 3, 3, '80'),
(43, 3, 3, 'kantor');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `izin`
--
ALTER TABLE `izin`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `jadwal`
--
ALTER TABLE `jadwal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pegawai_id` (`pegawai_id`);

--
-- Indeks untuk tabel `notification_log`
--
ALTER TABLE `notification_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pegawai_id` (`pegawai_id`),
  ADD KEY `jadwal_id` (`jadwal_id`);

--
-- Indeks untuk tabel `notification_settings`
--
ALTER TABLE `notification_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `key_name` (`key_name`);

--
-- Indeks untuk tabel `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `notifikasi_log`
--
ALTER TABLE `notifikasi_log`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `pegawai_regu`
--
ALTER TABLE `pegawai_regu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pegawai_id` (`pegawai_id`),
  ADD KEY `regu_id` (`regu_id`),
  ADD KEY `pos_id` (`pos_id`);

--
-- Indeks untuk tabel `peleton`
--
ALTER TABLE `peleton`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nama` (`nama`);

--
-- Indeks untuk tabel `pos`
--
ALTER TABLE `pos`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `regu`
--
ALTER TABLE `regu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `peleton_id` (`peleton_id`),
  ADD KEY `fk_regu_pos` (`pos_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `izin`
--
ALTER TABLE `izin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT untuk tabel `jadwal`
--
ALTER TABLE `jadwal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT untuk tabel `notification_log`
--
ALTER TABLE `notification_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `notification_settings`
--
ALTER TABLE `notification_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT untuk tabel `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `notifikasi_log`
--
ALTER TABLE `notifikasi_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT untuk tabel `pegawai_regu`
--
ALTER TABLE `pegawai_regu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=219;

--
-- AUTO_INCREMENT untuk tabel `peleton`
--
ALTER TABLE `peleton`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `pos`
--
ALTER TABLE `pos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `regu`
--
ALTER TABLE `regu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `jadwal`
--
ALTER TABLE `jadwal`
  ADD CONSTRAINT `jadwal_ibfk_1` FOREIGN KEY (`pegawai_id`) REFERENCES `pegawai` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `notification_log`
--
ALTER TABLE `notification_log`
  ADD CONSTRAINT `notification_log_ibfk_1` FOREIGN KEY (`pegawai_id`) REFERENCES `pegawai` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notification_log_ibfk_2` FOREIGN KEY (`jadwal_id`) REFERENCES `jadwal` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `pegawai_regu`
--
ALTER TABLE `pegawai_regu`
  ADD CONSTRAINT `pegawai_regu_ibfk_1` FOREIGN KEY (`pegawai_id`) REFERENCES `pegawai` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pegawai_regu_ibfk_2` FOREIGN KEY (`regu_id`) REFERENCES `regu` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pegawai_regu_ibfk_3` FOREIGN KEY (`pos_id`) REFERENCES `pos` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `regu`
--
ALTER TABLE `regu`
  ADD CONSTRAINT `fk_regu_pos` FOREIGN KEY (`pos_id`) REFERENCES `pos` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `regu_ibfk_1` FOREIGN KEY (`peleton_id`) REFERENCES `peleton` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
