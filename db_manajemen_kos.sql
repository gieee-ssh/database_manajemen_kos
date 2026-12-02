-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 02 Des 2026 pada 11.02
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_manajemen_kos`
--
CREATE DATABASE IF NOT EXISTS `db_manajemen_kos` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_manajemen_kos`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `fasilitas`
--

DROP TABLE IF EXISTS `fasilitas`;
CREATE TABLE `fasilitas` (
  `id_fasilitas` varchar(10) NOT NULL,
  `nama_fasilitas` varchar(20) NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `fasilitas`
--

INSERT INTO `fasilitas` (`id_fasilitas`, `nama_fasilitas`, `keterangan`) VALUES
('FAS-001', 'AC 1/2 PK', 'Pendingin ruangan standar kamar'),
('FAS-002', 'AC 1 PK', 'Pendingin ruangan kapasitas besar'),
('FAS-003', 'Wi-Fi High Speed', 'Internet fiber optik 100 Mbps'),
('FAS-004', 'Kamar Mandi Dalam', 'Dilengkapi kloset duduk dan shower'),
('FAS-005', 'Water Heater', 'Pemanas air listrik kamar mandi'),
('FAS-006', 'Kasur Springbed Sing', 'Ukuran 100x200 cm beserta bantal guling'),
('FAS-007', 'Kasur Springbed Quee', 'Ukuran 160x200 cm beserta bantal guling'),
('FAS-008', 'Lemari Pakaian 2 Pin', 'Bahan kayu jati belanda dengan cermin'),
('FAS-009', 'Lemari Pakaian 3 Pin', 'Kapasitas besar dengan laci kunci'),
('FAS-010', 'Meja Belajar dan Kur', 'Meja kayu ergonomis dan kursi kantor'),
('FAS-011', 'Smart TV 32 Inch', 'Sudah terpasang aplikasi streaming'),
('FAS-012', 'Kulkas Mini', 'Kapasitas 50 liter dalam kamar'),
('FAS-013', 'Token Listrik Mandir', 'Meteran prabayar masing-masing kamar'),
('FAS-014', 'Jendela dan Tirai Bl', 'Sirkulasi udara dan pencahayaan baik'),
('FAS-015', 'Balkon Pribadi', 'Area jemur dan santai pribadi'),
('FAS-016', 'Dapur Bersama', 'Kompor gas, peralatan masak, dan wastafel'),
('FAS-017', 'Kulkas Bersama', 'Kulkas 2 pintu di area dapur umum'),
('FAS-018', 'Dispenser Air Minum', 'Tersedia air panas dan dingin 24 jam'),
('FAS-019', 'Mesin Cuci Bersama', 'Gratis pemakaian untuk penghuni'),
('FAS-020', 'Area Jemuran Atap', 'Area jemur tertutup kanopi transparan'),
('FAS-021', 'Parkir Motor Beratap', 'Dilengkapi kunci gembok gerbang'),
('FAS-022', 'Parkir Mobil', 'Area parkir mobil khusus penghuni'),
('FAS-023', 'CCTV 24 Jam', 'Pemantauan keamanan di setiap koridor'),
('FAS-024', 'Akses Smart Lock', 'Pintu gerbang menggunakan kartu RFID'),
('FAS-025', 'Ruang Tamu Bersama', 'Sofa dan meja untuk menerima tamu'),
('FAS-026', 'Area Coworking', 'Meja komunal dengan colokan listrik'),
('FAS-027', 'Layanan Kebersihan', 'Pembersihan area umum 3x seminggu'),
('FAS-028', 'Rak Sepatu Pribadi', 'Rak kayu di depan pintu kamar'),
('FAS-029', 'Exhaust Fan', 'Sirkulasi udara tambahan kamar mandi'),
('FAS-030', 'Cermin Full Body', 'Cermin dinding tinggi 150 cm');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kamar`
--

DROP TABLE IF EXISTS `kamar`;
CREATE TABLE `kamar` (
  `nomor_kamar` varchar(10) NOT NULL,
  `lantai` int(11) NOT NULL,
  `harga_bulanan` int(11) NOT NULL,
  `status_kamar` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kamar`
--

INSERT INTO `kamar` (`nomor_kamar`, `lantai`, `harga_bulanan`, `status_kamar`) VALUES
('101', 1, 2250000, 'Terisi'),
('102', 1, 2250000, 'Terisi'),
('103', 1, 1500000, 'Tersedia'),
('108', 1, 2000000, 'Tersedia'),
('111', 1, 1750000, 'Terisi'),
('114', 1, 1000000, 'Perbaikan'),
('118', 1, 2000000, 'Tersedia'),
('120', 1, 1000000, 'Terisi'),
('121', 1, 2250000, 'Terisi'),
('124', 1, 1750000, 'Perbaikan'),
('126', 1, 2000000, 'Terisi'),
('129', 1, 1200000, 'Perbaikan'),
('130', 1, 1000000, 'Terisi'),
('204', 2, 1500000, 'Perbaikan'),
('206', 2, 1000000, 'Terisi'),
('207', 2, 1200000, 'Terisi'),
('209', 2, 2000000, 'Perbaikan'),
('215', 2, 1500000, 'Terisi'),
('216', 2, 2000000, 'Terisi'),
('219', 2, 2250000, 'Perbaikan'),
('222', 2, 1500000, 'Terisi'),
('223', 2, 850000, 'Tersedia'),
('227', 2, 1500000, 'Terisi'),
('305', 3, 2250000, 'Terisi'),
('310', 3, 2000000, 'Terisi'),
('312', 3, 1000000, 'Terisi'),
('313', 3, 2000000, 'Tersedia'),
('317', 3, 1750000, 'Terisi'),
('325', 3, 1200000, 'Terisi'),
('328', 3, 1500000, 'Tersedia');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kamar_fasilitas`
--

DROP TABLE IF EXISTS `kamar_fasilitas`;
CREATE TABLE `kamar_fasilitas` (
  `nomor_kamar` varchar(10) NOT NULL,
  `id_fasilitas` varchar(10) NOT NULL,
  `kondisi` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kamar_fasilitas`
--

INSERT INTO `kamar_fasilitas` (`nomor_kamar`, `id_fasilitas`, `kondisi`) VALUES
('103', 'FAS-025', 'Baik'),
('108', 'FAS-002', 'Baik'),
('111', 'FAS-016', 'Baik'),
('114', 'FAS-029', 'Perlu Perawatan'),
('118', 'FAS-025', 'Perlu Perawatan'),
('120', 'FAS-003', 'Baik'),
('120', 'FAS-007', 'Baik'),
('121', 'FAS-006', 'Baik'),
('124', 'FAS-018', 'Perlu Perawatan'),
('124', 'FAS-029', 'Baik'),
('129', 'FAS-019', 'Baik'),
('129', 'FAS-027', 'Baik'),
('130', 'FAS-001', 'Perlu Perawatan'),
('204', 'FAS-010', 'Baik'),
('204', 'FAS-030', 'Baik'),
('206', 'FAS-015', 'Baik'),
('209', 'FAS-024', 'Perlu Perawatan'),
('222', 'FAS-029', 'Perlu Perawatan'),
('227', 'FAS-021', 'Perlu Perawatan'),
('305', 'FAS-017', 'Baik'),
('312', 'FAS-025', 'Baik'),
('313', 'FAS-012', 'Baik'),
('313', 'FAS-020', 'Baik'),
('317', 'FAS-009', 'Perlu Perawatan'),
('317', 'FAS-025', 'Baik'),
('317', 'FAS-030', 'Baik'),
('325', 'FAS-009', 'Baik'),
('328', 'FAS-001', 'Baik'),
('328', 'FAS-004', 'Baik'),
('328', 'FAS-021', 'Baik');

-- --------------------------------------------------------

--
-- Struktur dari tabel `keluhan`
--

DROP TABLE IF EXISTS `keluhan`;
CREATE TABLE `keluhan` (
  `id_keluhan` varchar(10) NOT NULL,
  `id_penghuni` varchar(10) NOT NULL,
  `nomor_kamar` varchar(10) NOT NULL,
  `desk_masalah` text NOT NULL,
  `tgl_lapor` date NOT NULL,
  `status_keluhan` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `keluhan`
--

INSERT INTO `keluhan` (`id_keluhan`, `id_penghuni`, `nomor_kamar`, `desk_masalah`, `tgl_lapor`, `status_keluhan`) VALUES
('KLH-001', 'PGH-002', '102', 'Keran wastafel kamar mandi menetes terus', '2026-08-17', 'Selesai'),
('KLH-002', 'PGH-003', '103', 'Koneksi Wi-Fi sering putus di malam hari', '2026-05-09', 'Diproses'),
('KLH-003', 'PGH-004', '204', 'Lampu utama kamar berkedip dan mati', '2026-06-11', 'Menunggu'),
('KLH-004', 'PGH-005', '305', 'Kunci pintu kamar agak macet saat diputar', '2026-02-23', 'Selesai'),
('KLH-005', 'PGH-006', '206', 'Saluran pembuangan kamar mandi tersumbat', '2026-09-12', 'Selesai'),
('KLH-006', 'PGH-007', '207', 'Water heater tidak mengeluarkan air panas', '2026-02-01', 'Diproses'),
('KLH-007', 'PGH-008', '108', 'Stopkontak dekat meja belajar longgar', '2026-10-25', 'Menunggu'),
('KLH-008', 'PGH-009', '209', 'Engsel pintu lemari pakaian lepas', '2026-05-12', 'Selesai'),
('KLH-009', 'PGH-010', '310', 'Shower kamar mandi bocor di bagian selang', '2026-08-06', 'Selesai'),
('KLH-010', 'PGH-011', '111', 'AC tidak dingin, perlu isi freon', '2026-09-09', 'Diproses'),
('KLH-011', 'PGH-012', '312', 'Keran wastafel kamar mandi menetes terus', '2026-03-08', 'Menunggu'),
('KLH-012', 'PGH-013', '313', 'Koneksi Wi-Fi sering putus di malam hari', '2026-07-20', 'Selesai'),
('KLH-013', 'PGH-014', '114', 'Lampu utama kamar berkedip dan mati', '2026-07-11', 'Selesai'),
('KLH-014', 'PGH-015', '215', 'Kunci pintu kamar agak macet saat diputar', '2026-04-05', 'Diproses'),
('KLH-015', 'PGH-016', '216', 'Saluran pembuangan kamar mandi tersumbat', '2026-07-04', 'Menunggu'),
('KLH-016', 'PGH-017', '317', 'Water heater tidak mengeluarkan air panas', '2026-10-18', 'Selesai'),
('KLH-017', 'PGH-018', '118', 'Stopkontak dekat meja belajar longgar', '2026-07-09', 'Selesai'),
('KLH-018', 'PGH-019', '219', 'Engsel pintu lemari pakaian lepas', '2026-08-29', 'Diproses'),
('KLH-019', 'PGH-020', '120', 'Shower kamar mandi bocor di bagian selang', '2026-07-18', 'Menunggu'),
('KLH-020', 'PGH-021', '121', 'AC tidak dingin, perlu isi freon', '2026-08-26', 'Selesai'),
('KLH-021', 'PGH-022', '222', 'Keran wastafel kamar mandi menetes terus', '2026-07-02', 'Selesai'),
('KLH-022', 'PGH-023', '223', 'Koneksi Wi-Fi sering putus di malam hari', '2026-04-07', 'Diproses'),
('KLH-023', 'PGH-024', '124', 'Lampu utama kamar berkedip dan mati', '2026-05-10', 'Menunggu'),
('KLH-024', 'PGH-025', '325', 'Kunci pintu kamar agak macet saat diputar', '2026-09-04', 'Selesai'),
('KLH-025', 'PGH-001', '101', 'Saluran pembuangan kamar mandi tersumbat', '2026-08-14', 'Selesai'),
('KLH-026', 'PGH-002', '102', 'Water heater tidak mengeluarkan air panas', '2026-05-01', 'Diproses'),
('KLH-027', 'PGH-003', '103', 'Stopkontak dekat meja belajar longgar', '2026-07-05', 'Menunggu'),
('KLH-028', 'PGH-004', '204', 'Engsel pintu lemari pakaian lepas', '2026-08-27', 'Selesai'),
('KLH-029', 'PGH-005', '305', 'Shower kamar mandi bocor di bagian selang', '2026-02-01', 'Selesai'),
('KLH-030', 'PGH-006', '206', 'AC tidak dingin, perlu isi freon', '2026-07-06', 'Diproses');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kontrak_sewa`
--

DROP TABLE IF EXISTS `kontrak_sewa`;
CREATE TABLE `kontrak_sewa` (
  `id_kontrak` varchar(10) NOT NULL,
  `id_penghuni` varchar(10) NOT NULL,
  `nomor_kamar` varchar(10) NOT NULL,
  `tgl_mulai` date NOT NULL,
  `tgl_selesai` date NOT NULL,
  `status_kontrak` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kontrak_sewa`
--

INSERT INTO `kontrak_sewa` (`id_kontrak`, `id_penghuni`, `nomor_kamar`, `tgl_mulai`, `tgl_selesai`, `status_kontrak`) VALUES
('KTR-001', 'PGH-001', '101', '2026-03-18', '2026-09-14', 'Aktif'),
('KTR-002', 'PGH-002', '102', '2026-03-22', '2026-06-20', 'Aktif'),
('KTR-003', 'PGH-003', '103', '2026-01-03', '2026-07-02', 'Selesai'),
('KTR-004', 'PGH-004', '204', '2026-06-09', '2027-06-04', 'Batal'),
('KTR-005', 'PGH-005', '305', '2026-01-26', '2026-04-26', 'Aktif'),
('KTR-006', 'PGH-006', '206', '2026-05-18', '2026-08-16', 'Aktif'),
('KTR-007', 'PGH-007', '207', '2026-05-10', '2026-11-06', 'Aktif'),
('KTR-008', 'PGH-008', '108', '2026-02-03', '2026-08-02', 'Selesai'),
('KTR-009', 'PGH-009', '209', '2026-01-18', '2026-04-18', 'Batal'),
('KTR-010', 'PGH-010', '310', '2026-04-05', '2026-10-02', 'Aktif'),
('KTR-011', 'PGH-011', '111', '2026-02-10', '2026-08-09', 'Aktif'),
('KTR-012', 'PGH-012', '312', '2026-05-20', '2027-05-15', 'Aktif'),
('KTR-013', 'PGH-013', '313', '2026-03-19', '2027-03-14', 'Selesai'),
('KTR-014', 'PGH-014', '114', '2026-06-17', '2027-06-12', 'Batal'),
('KTR-015', 'PGH-015', '215', '2026-01-03', '2026-12-29', 'Aktif'),
('KTR-016', 'PGH-016', '216', '2026-05-22', '2026-11-18', 'Aktif'),
('KTR-017', 'PGH-017', '317', '2026-06-19', '2026-09-17', 'Aktif'),
('KTR-018', 'PGH-018', '118', '2026-02-04', '2026-08-03', 'Selesai'),
('KTR-019', 'PGH-019', '219', '2026-01-30', '2026-04-30', 'Batal'),
('KTR-020', 'PGH-020', '120', '2026-05-22', '2026-08-20', 'Aktif'),
('KTR-021', 'PGH-021', '121', '2026-03-11', '2026-09-07', 'Aktif'),
('KTR-022', 'PGH-022', '222', '2026-06-04', '2026-09-02', 'Aktif'),
('KTR-023', 'PGH-023', '223', '2026-03-29', '2026-06-27', 'Selesai'),
('KTR-024', 'PGH-024', '124', '2026-06-25', '2027-06-20', 'Batal'),
('KTR-025', 'PGH-025', '325', '2026-03-09', '2027-03-04', 'Aktif'),
('KTR-026', 'PGH-026', '126', '2026-05-06', '2026-11-02', 'Aktif'),
('KTR-027', 'PGH-027', '227', '2026-01-14', '2026-04-14', 'Aktif'),
('KTR-028', 'PGH-028', '328', '2026-06-12', '2026-12-09', 'Selesai'),
('KTR-029', 'PGH-029', '129', '2026-03-12', '2026-06-10', 'Batal'),
('KTR-030', 'PGH-030', '130', '2026-01-01', '2026-06-30', 'Aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran`
--

DROP TABLE IF EXISTS `pembayaran`;
CREATE TABLE `pembayaran` (
  `id_pembayaran` varchar(10) NOT NULL,
  `id_tagihan` varchar(10) NOT NULL,
  `tgl_bayar` date NOT NULL,
  `jumlah_bayar` int(11) NOT NULL,
  `metode_bayar` varchar(15) NOT NULL,
  `bukti_bayar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `id_tagihan`, `tgl_bayar`, `jumlah_bayar`, `metode_bayar`, `bukti_bayar`) VALUES
('BYR-001', 'TGH-001', '2026-01-03', 2250000, 'QRIS/GoPay', 'bukti_trf_001.jpg'),
('BYR-002', 'TGH-002', '2026-02-03', 1500000, 'QRIS/OVO', 'bukti_trf_002.jpg'),
('BYR-003', 'TGH-003', '2026-03-09', 750000, 'QRIS/OVO', 'bukti_trf_003.jpg'),
('BYR-004', 'TGH-004', '2026-04-09', 2250000, 'TF BCA', 'bukti_trf_004.jpg'),
('BYR-005', 'TGH-005', '2026-05-02', 1000000, 'TF BCA', 'bukti_trf_005.jpg'),
('BYR-006', 'TGH-006', '2026-06-12', 1200000, 'TF Mandiri', 'bukti_trf_006.jpg'),
('BYR-007', 'TGH-007', '2026-07-09', 1000000, 'TF BCA', 'bukti_trf_007.jpg'),
('BYR-008', 'TGH-008', '2026-08-06', 2000000, 'Tunai', 'bukti_trf_008.jpg'),
('BYR-009', 'TGH-009', '2026-09-09', 2000000, 'TF Mandiri', 'bukti_trf_009.jpg'),
('BYR-010', 'TGH-010', '2026-10-07', 1750000, 'TF Mandiri', 'bukti_trf_010.jpg'),
('BYR-011', 'TGH-011', '2026-11-01', 500000, 'QRIS/GoPay', 'bukti_trf_011.jpg'),
('BYR-012', 'TGH-012', '2026-01-06', 2000000, 'TF BCA', 'bukti_trf_012.jpg'),
('BYR-013', 'TGH-013', '2026-02-06', 1000000, 'TF Mandiri', 'bukti_trf_013.jpg'),
('BYR-014', 'TGH-014', '2026-03-11', 1500000, 'TF Mandiri', 'bukti_trf_014.jpg'),
('BYR-015', 'TGH-015', '2026-04-11', 1000000, 'TF BCA', 'bukti_trf_015.jpg'),
('BYR-016', 'TGH-016', '2026-05-06', 1750000, 'Tunai', 'bukti_trf_016.jpg'),
('BYR-017', 'TGH-017', '2026-06-07', 2000000, 'Tunai', 'bukti_trf_017.jpg'),
('BYR-018', 'TGH-018', '2026-07-12', 2250000, 'TF Mandiri', 'bukti_trf_018.jpg'),
('BYR-019', 'TGH-019', '2026-08-04', 500000, 'TF Mandiri', 'bukti_trf_019.jpg'),
('BYR-020', 'TGH-020', '2026-09-03', 2250000, 'QRIS/OVO', 'bukti_trf_020.jpg'),
('BYR-021', 'TGH-021', '2026-10-01', 2250000, 'TF Mandiri', 'bukti_trf_021.jpg'),
('BYR-022', 'TGH-022', '2026-11-12', 1500000, 'QRIS/GoPay', 'bukti_trf_022.jpg'),
('BYR-023', 'TGH-023', '2026-01-07', 750000, 'TF Mandiri', 'bukti_trf_023.jpg'),
('BYR-024', 'TGH-024', '2026-02-05', 2250000, 'TF Mandiri', 'bukti_trf_024.jpg'),
('BYR-025', 'TGH-025', '2026-03-12', 1000000, 'TF BCA', 'bukti_trf_025.jpg'),
('BYR-026', 'TGH-026', '2026-04-07', 1200000, 'TF BCA', 'bukti_trf_026.jpg'),
('BYR-027', 'TGH-027', '2026-05-08', 1000000, 'TF Mandiri', 'bukti_trf_027.jpg'),
('BYR-028', 'TGH-028', '2026-06-04', 2000000, 'QRIS/OVO', 'bukti_trf_028.jpg'),
('BYR-029', 'TGH-029', '2026-07-06', 2000000, 'QRIS/GoPay', 'bukti_trf_029.jpg'),
('BYR-030', 'TGH-030', '2026-08-04', 1750000, 'TF Mandiri', 'bukti_trf_030.jpg');

-- --------------------------------------------------------

--
-- Struktur dari tabel `penghuni`
--

DROP TABLE IF EXISTS `penghuni`;
CREATE TABLE `penghuni` (
  `id_penghuni` varchar(10) NOT NULL,
  `nik` varchar(20) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `no_hp` varchar(20) NOT NULL,
  `kontak_darurat` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `penghuni`
--

INSERT INTO `penghuni` (`id_penghuni`, `nik`, `nama_lengkap`, `no_hp`, `kontak_darurat`) VALUES
('PGH-001', '3275206438486479', 'Aditya Saputra', '0812345678930', '0822345678930 (Orang Tua)'),
('PGH-002', '3275215768443265', 'Bima Wulandari', '0812345678929', '0822345678929 (Orang Tua)'),
('PGH-003', '3275228478967389', 'Chandra Setiawan', '0812345678928', '0822345678928 (Orang Tua)'),
('PGH-004', '3275236389623063', 'Desi Lestari', '0812345678927', '0822345678927 (Orang Tua)'),
('PGH-005', '3275248364734885', 'Eki Putra', '0812345678926', '0822345678926 (Orang Tua)'),
('PGH-006', '3275250187464729', 'Fajar Ramadhan', '0812345678925', '0822345678925 (Orang Tua)'),
('PGH-007', '3275269831287645', 'Gita Kurniawan', '0812345678924', '0822345678924 (Orang Tua)'),
('PGH-008', '3275275657574430', 'Hendra Permata', '0812345678923', '0822345678923 (Orang Tua)'),
('PGH-009', '3275289057838747', 'Indra Santoso', '0812345678922', '0822345678922 (Orang Tua)'),
('PGH-010', '3275297254791637', 'Joko Utami', '0812345678921', '0822345678921 (Orang Tua)'),
('PGH-011', '3275303634893647', 'Kartika Hidayat', '0812345678920', '0822345678920 (Orang Tua)'),
('PGH-012', '3275318736374679', 'Lukman Hakim', '0812345678919', '0822345678919 (Orang Tua)'),
('PGH-013', '3275323476750287', 'Maya Wijaya', '0812345678918', '0822345678918 (Orang Tua)'),
('PGH-014', '3275335468707643', 'Nanda Ananda', '0812345678917', '0822345678917 (Orang Tua)'),
('PGH-015', '3275340347675864', 'Oka Satomi', '0812345678916', '0822345678916 (Orang Tua)'),
('PGH-016', '3275350297474547', 'Puspita Sari', '0812345678915', '0822345678915 (Orang Tua)'),
('PGH-017', '3275360932354839', 'Qory Firmansyah', '0812345678914', '0822345678914 (Orang Tua)'),
('PGH-018', '3275373556430344', 'Rudy Halimawan', '0812345678913', '0822345678913 (Orang Tua)'),
('PGH-019', '3275389083423325', 'Tiara Anggaini', '0812345678912', '0822345678912 (Orang Tua)'),
('PGH-020', '3275393826734490', 'Uraka Hozu', '0812345678911', '0822345678911 (Orang Tua)'),
('PGH-021', '3275409477582678', 'Vina Panduwinata', '0812345678910', '0822345678910 (Orang Tua)'),
('PGH-022', '3275418456742907', 'Wildan Kusuma', '0812345678909', '0822345678909 (Orang Tua)'),
('PGH-023', '3275428326854676', 'Xiena Louis', '0812345678908', '0822345678908 (Orang Tua)'),
('PGH-024', '3275439247745983', 'Yusuf Nugroho', '0812345678907', '0822345678907 (Orang Tua)'),
('PGH-025', '3275447349046738', 'Zahra Hana', '0812345678906', '0822345678906 (Orang Tua)'),
('PGH-026', '3275457348309749', 'Akusa Hiura', '0812345678905', '0822345678905 (Orang Tua)'),
('PGH-027', '3275463874875750', 'Bagas Pratama', '0812345678904', '0822345678904 (Orang Tua)'),
('PGH-028', '3275472836478377', 'Cakrawala Airawan', '0812345678903', '0822345678903 (Orang Tua)'),
('PGH-029', '3275484738657353', 'Dorei Rebert', '0812345678902', '0822345678902 (Orang Tua)'),
('PGH-030', '3275490947265349', 'Sari Gunawan', '0812345678901', '0822345678901 (Orang Tua)');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tagihan`
--

DROP TABLE IF EXISTS `tagihan`;
CREATE TABLE `tagihan` (
  `id_tagihan` varchar(10) NOT NULL,
  `id_kontrak` varchar(10) NOT NULL,
  `periode_bulan` char(7) NOT NULL,
  `total_tagihan` int(11) NOT NULL,
  `jatuh_tempo` date NOT NULL,
  `status_bayar` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tagihan`
--

INSERT INTO `tagihan` (`id_tagihan`, `id_kontrak`, `periode_bulan`, `total_tagihan`, `jatuh_tempo`, `status_bayar`) VALUES
('TGH-001', 'KTR-001', '2026-01', 2250000, '2026-01-10', 'Lunas'),
('TGH-002', 'KTR-002', '2026-02', 1500000, '2026-02-10', 'Belum Bayar'),
('TGH-003', 'KTR-003', '2026-03', 1500000, '2026-03-10', 'Cicil'),
('TGH-004', 'KTR-004', '2026-04', 2250000, '2026-04-10', 'Lunas'),
('TGH-005', 'KTR-005', '2026-05', 1000000, '2026-05-10', 'Lunas'),
('TGH-006', 'KTR-006', '2026-06', 1200000, '2026-06-10', 'Belum Bayar'),
('TGH-007', 'KTR-007', '2026-07', 2000000, '2026-07-10', 'Cicil'),
('TGH-008', 'KTR-008', '2026-08', 2000000, '2026-08-10', 'Lunas'),
('TGH-009', 'KTR-009', '2026-09', 2000000, '2026-09-10', 'Lunas'),
('TGH-010', 'KTR-010', '2026-10', 1750000, '2026-10-10', 'Belum Bayar'),
('TGH-011', 'KTR-011', '2026-11', 1000000, '2026-11-10', 'Cicil'),
('TGH-012', 'KTR-012', '2026-01', 2000000, '2026-01-10', 'Lunas'),
('TGH-013', 'KTR-013', '2026-02', 1000000, '2026-02-10', 'Lunas'),
('TGH-014', 'KTR-014', '2026-03', 1500000, '2026-03-10', 'Belum Bayar'),
('TGH-015', 'KTR-015', '2026-04', 2000000, '2026-04-10', 'Cicil'),
('TGH-016', 'KTR-016', '2026-05', 1750000, '2026-05-10', 'Lunas'),
('TGH-017', 'KTR-017', '2026-06', 2000000, '2026-06-10', 'Lunas'),
('TGH-018', 'KTR-018', '2026-07', 2250000, '2026-07-10', 'Belum Bayar'),
('TGH-019', 'KTR-019', '2026-08', 1000000, '2026-08-10', 'Cicil'),
('TGH-020', 'KTR-020', '2026-09', 2250000, '2026-09-10', 'Lunas'),
('TGH-021', 'KTR-021', '2026-10', 2250000, '2026-10-10', 'Lunas'),
('TGH-022', 'KTR-022', '2026-11', 1500000, '2026-11-10', 'Belum Bayar'),
('TGH-023', 'KTR-023', '2026-01', 1500000, '2026-01-10', 'Cicil'),
('TGH-024', 'KTR-024', '2026-02', 2250000, '2026-02-10', 'Lunas'),
('TGH-025', 'KTR-025', '2026-03', 1000000, '2026-03-10', 'Lunas'),
('TGH-026', 'KTR-026', '2026-04', 1200000, '2026-04-10', 'Belum Bayar'),
('TGH-027', 'KTR-027', '2026-05', 2000000, '2026-05-10', 'Cicil'),
('TGH-028', 'KTR-028', '2026-06', 2000000, '2026-06-10', 'Lunas'),
('TGH-029', 'KTR-029', '2026-07', 2000000, '2026-07-10', 'Lunas'),
('TGH-030', 'KTR-030', '2026-08', 1750000, '2026-08-10', 'Belum Bayar');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `fasilitas`
--
ALTER TABLE `fasilitas`
  ADD PRIMARY KEY (`id_fasilitas`);

--
-- Indeks untuk tabel `kamar`
--
ALTER TABLE `kamar`
  ADD PRIMARY KEY (`nomor_kamar`);

--
-- Indeks untuk tabel `kamar_fasilitas`
--
ALTER TABLE `kamar_fasilitas`
  ADD PRIMARY KEY (`nomor_kamar`,`id_fasilitas`),
  ADD KEY `id_fasilitas` (`id_fasilitas`);

--
-- Indeks untuk tabel `keluhan`
--
ALTER TABLE `keluhan`
  ADD PRIMARY KEY (`id_keluhan`);

--
-- Indeks untuk tabel `kontrak_sewa`
--
ALTER TABLE `kontrak_sewa`
  ADD PRIMARY KEY (`id_kontrak`),
  ADD KEY `id_penghuni` (`id_penghuni`),
  ADD KEY `nomor_kamar` (`nomor_kamar`);

--
-- Indeks untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD KEY `id_tagihan` (`id_tagihan`);

--
-- Indeks untuk tabel `penghuni`
--
ALTER TABLE `penghuni`
  ADD PRIMARY KEY (`id_penghuni`);

--
-- Indeks untuk tabel `tagihan`
--
ALTER TABLE `tagihan`
  ADD PRIMARY KEY (`id_tagihan`),
  ADD KEY `id_kontrak` (`id_kontrak`);

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `kamar_fasilitas`
--
ALTER TABLE `kamar_fasilitas`
  ADD CONSTRAINT `kamar_fasilitas_ibfk_1` FOREIGN KEY (`nomor_kamar`) REFERENCES `kamar` (`nomor_kamar`),
  ADD CONSTRAINT `kamar_fasilitas_ibfk_2` FOREIGN KEY (`id_fasilitas`) REFERENCES `fasilitas` (`id_fasilitas`);

--
-- Ketidakleluasaan untuk tabel `kontrak_sewa`
--
ALTER TABLE `kontrak_sewa`
  ADD CONSTRAINT `kontrak_sewa_ibfk_1` FOREIGN KEY (`id_penghuni`) REFERENCES `penghuni` (`id_penghuni`),
  ADD CONSTRAINT `kontrak_sewa_ibfk_2` FOREIGN KEY (`nomor_kamar`) REFERENCES `kamar` (`nomor_kamar`);

--
-- Ketidakleluasaan untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`id_tagihan`) REFERENCES `tagihan` (`id_tagihan`);

--
-- Ketidakleluasaan untuk tabel `tagihan`
--
ALTER TABLE `tagihan`
  ADD CONSTRAINT `tagihan_ibfk_1` FOREIGN KEY (`id_kontrak`) REFERENCES `kontrak_sewa` (`id_kontrak`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
