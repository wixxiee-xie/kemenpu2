-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 05 Des 2025 pada 07.24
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
-- Database: `kemenpu2`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `dinas`
--

CREATE TABLE `dinas` (
  `id` int(11) NOT NULL,
  `wilayah_id` int(11) NOT NULL,
  `nama_dinas` varchar(255) NOT NULL,
  `alamat` text DEFAULT NULL,
  `kontak` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `dinas`
--

INSERT INTO `dinas` (`id`, `wilayah_id`, `nama_dinas`, `alamat`, `kontak`) VALUES
(2, 1, 'SDA', 'BBWS Pompengan Jeneberang', NULL),
(3, 1, 'Cipta Karya', 'BPPW Sulawesi Selatan', NULL),
(4, 1, 'Perumahan', 'BPPP Sulawesi III', NULL),
(5, 1, 'Binkon', 'BP2JK Sulsel', NULL),
(6, 1, 'Balai Jakons', 'BJKW VI Makassar', NULL),
(7, 2, 'Bina Marga', 'BPJN Sulawesi Barat', NULL),
(8, 2, 'SDA', 'BWS Sulawesi V Palu', NULL),
(9, 2, 'Cipta Karya', 'BPPW Sulawesi Barat', NULL),
(10, 2, 'Perumahan', 'Satker Sulawesi Barat / BPPP Sulawesi II', NULL),
(11, 2, 'Binkon', 'BP2JK Sulawesi Barat', NULL),
(12, 2, 'Balai Jakons', '-', NULL),
(13, 3, 'Bina Marga', 'BPJN Sulawesi Tengah', NULL),
(14, 3, 'SDA', 'BWS Sulawesi III Palu', NULL),
(15, 3, 'Cipta Karya', 'BPPW Sulawesi Tengah', NULL),
(16, 3, 'Perumahan', 'BPPP Sulawesi II', NULL),
(17, 3, 'Binkon', 'BP2JK Sulteng', NULL),
(18, 3, 'Balai Jakons', '-', NULL),
(19, 4, 'Bina Marga', 'BPJN Sulawesi Utara', NULL),
(20, 4, 'SDA', 'BWS Sulawesi I Manado', NULL),
(21, 4, 'Cipta Karya', 'BPPW Sulawesi Utara', NULL),
(22, 4, 'Perumahan', 'BPPP Sulawesi I', NULL),
(23, 4, 'Binkon', 'BP2JK Sulawesi Utara', NULL),
(24, 4, 'Balai Jakons', '-', NULL),
(25, 5, 'Bina Marga', 'BPJN Sulawesi Tenggara', NULL),
(26, 5, 'SDA', 'BWS Sulawesi IV Kendari', NULL),
(27, 5, 'Cipta Karya', 'BPPW Sulawesi Tenggara', NULL),
(28, 5, 'Perumahan', 'Satker Sulawesi Selatan / BPPP Sulawesi III', NULL),
(29, 5, 'Binkon', 'BP2JK Sultra', NULL),
(30, 5, 'Balai Jakons', '-', NULL),
(31, 6, 'Bina Marga', 'BPJN Gorontalo', NULL),
(32, 6, 'SDA', 'BWS Sulawesi II Gorontalo', NULL),
(33, 6, 'Cipta Karya', 'BPPW Gorontalo', NULL),
(34, 6, 'Perumahan', 'Satker Gorontalo / BPPP Sulawesi I', NULL),
(35, 6, 'Binkon', 'BP2JK Gorontalo', NULL),
(36, 6, 'Balai Jakons', '-', NULL),
(37, 7, 'Bina Marga', 'BPJN Maluku Utara', NULL),
(38, 7, 'SDA', 'BWS Maluku Utara', NULL),
(39, 7, 'Cipta Karya', 'BPPW Maluku Utara', NULL),
(40, 7, 'Perumahan', 'Satker Malut / BPPP Maluku', NULL),
(41, 7, 'Binkon', 'BP2JK Maluku Utara', NULL),
(42, 7, 'Balai Jakons', '-', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `identifikasi_pelatihan`
--

CREATE TABLE `identifikasi_pelatihan` (
  `id` int(11) NOT NULL,
  `dinas_id` int(11) NOT NULL,
  `jenis_pelatihan` varchar(255) NOT NULL,
  `kebutuhan` text DEFAULT NULL,
  `tahun` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `identifikasi_pelatihan`
--

INSERT INTO `identifikasi_pelatihan` (`id`, `dinas_id`, `jenis_pelatihan`, `kebutuhan`, `tahun`) VALUES
(1, 2, 'Building Information Modeling (BIM) Infrastruktur Bidang Sumber Daya Air', NULL, NULL),
(2, 8, 'Building Information Modeling (BIM) Infrastruktur Bidang Sumber Daya Air', NULL, NULL),
(3, 14, 'Building Information Modeling (BIM) Infrastruktur Bidang Sumber Daya Air', NULL, NULL),
(4, 20, 'Building Information Modeling (BIM) Infrastruktur Bidang Sumber Daya Air', NULL, NULL),
(5, 26, 'Building Information Modeling (BIM) Infrastruktur Bidang Sumber Daya Air', NULL, NULL),
(6, 32, 'Building Information Modeling (BIM) Infrastruktur Bidang Sumber Daya Air', NULL, NULL),
(7, 38, 'Building Information Modeling (BIM) Infrastruktur Bidang Sumber Daya Air', NULL, NULL),
(8, 2, 'Pelatihan Sistem Manajemen Operasi dan Pemeliharaan Irigasi (SMOPI)', NULL, NULL),
(9, 8, 'Pelatihan Sistem Manajemen Operasi dan Pemeliharaan Irigasi (SMOPI)', NULL, NULL),
(10, 14, 'Pelatihan Sistem Manajemen Operasi dan Pemeliharaan Irigasi (SMOPI)', NULL, NULL),
(11, 20, 'Pelatihan Sistem Manajemen Operasi dan Pemeliharaan Irigasi (SMOPI)', NULL, NULL),
(12, 26, 'Pelatihan Sistem Manajemen Operasi dan Pemeliharaan Irigasi (SMOPI)', NULL, NULL),
(13, 32, 'Pelatihan Sistem Manajemen Operasi dan Pemeliharaan Irigasi (SMOPI)', NULL, NULL),
(14, 38, 'Pelatihan Sistem Manajemen Operasi dan Pemeliharaan Irigasi (SMOPI)', NULL, NULL),
(15, 2, 'Perencanaan Teknis Air Tanah', NULL, NULL),
(16, 8, 'Perencanaan Teknis Air Tanah', NULL, NULL),
(17, 14, 'Perencanaan Teknis Air Tanah', NULL, NULL),
(18, 20, 'Perencanaan Teknis Air Tanah', NULL, NULL),
(19, 26, 'Perencanaan Teknis Air Tanah', NULL, NULL),
(20, 32, 'Perencanaan Teknis Air Tanah', NULL, NULL),
(21, 38, 'Perencanaan Teknis Air Tanah', NULL, NULL),
(22, 2, 'Perencanaan Teknis Air Baku', NULL, NULL),
(23, 8, 'Perencanaan Teknis Air Baku', NULL, NULL),
(24, 14, 'Perencanaan Teknis Air Baku', NULL, NULL),
(25, 20, 'Perencanaan Teknis Air Baku', NULL, NULL),
(26, 26, 'Perencanaan Teknis Air Baku', NULL, NULL),
(27, 32, 'Perencanaan Teknis Air Baku', NULL, NULL),
(28, 38, 'Perencanaan Teknis Air Baku', NULL, NULL),
(29, 2, 'Pejabat Inti Satuan Kerja (PISK) Bidang Sumber Daya Air', NULL, NULL),
(30, 8, 'Pejabat Inti Satuan Kerja (PISK) Bidang Sumber Daya Air', NULL, NULL),
(31, 14, 'Pejabat Inti Satuan Kerja (PISK) Bidang Sumber Daya Air', NULL, NULL),
(32, 20, 'Pejabat Inti Satuan Kerja (PISK) Bidang Sumber Daya Air', NULL, NULL),
(33, 26, 'Pejabat Inti Satuan Kerja (PISK) Bidang Sumber Daya Air', NULL, NULL),
(34, 32, 'Pejabat Inti Satuan Kerja (PISK) Bidang Sumber Daya Air', NULL, NULL),
(35, 38, 'Pejabat Inti Satuan Kerja (PISK) Bidang Sumber Daya Air', NULL, NULL),
(36, 2, 'Perencanaan Teknis Bendungan', NULL, NULL),
(37, 8, 'Perencanaan Teknis Bendungan', NULL, NULL),
(38, 14, 'Perencanaan Teknis Bendungan', NULL, NULL),
(39, 20, 'Perencanaan Teknis Bendungan', NULL, NULL),
(40, 26, 'Perencanaan Teknis Bendungan', NULL, NULL),
(41, 32, 'Perencanaan Teknis Bendungan', NULL, NULL),
(42, 38, 'Perencanaan Teknis Bendungan', NULL, NULL),
(43, 2, 'Pengawasan Mutu Pelaksanaan Pekerjaan Bendungan', NULL, NULL),
(44, 8, 'Pengawasan Mutu Pelaksanaan Pekerjaan Bendungan', NULL, NULL),
(45, 14, 'Pengawasan Mutu Pelaksanaan Pekerjaan Bendungan', NULL, NULL),
(46, 20, 'Pengawasan Mutu Pelaksanaan Pekerjaan Bendungan', NULL, NULL),
(47, 26, 'Pengawasan Mutu Pelaksanaan Pekerjaan Bendungan', NULL, NULL),
(48, 32, 'Pengawasan Mutu Pelaksanaan Pekerjaan Bendungan', NULL, NULL),
(49, 38, 'Pengawasan Mutu Pelaksanaan Pekerjaan Bendungan', NULL, NULL),
(50, 2, 'Hidrologi untuk Alokasi Air', NULL, NULL),
(51, 8, 'Hidrologi untuk Alokasi Air', NULL, NULL),
(52, 14, 'Hidrologi untuk Alokasi Air', NULL, NULL),
(53, 20, 'Hidrologi untuk Alokasi Air', NULL, NULL),
(54, 26, 'Hidrologi untuk Alokasi Air', NULL, NULL),
(55, 32, 'Hidrologi untuk Alokasi Air', NULL, NULL),
(56, 38, 'Hidrologi untuk Alokasi Air', NULL, NULL),
(57, 2, 'Operasi dan Pemeliharaan Irigasi Tingkat Juru', NULL, NULL),
(58, 8, 'Operasi dan Pemeliharaan Irigasi Tingkat Juru', NULL, NULL),
(59, 14, 'Operasi dan Pemeliharaan Irigasi Tingkat Juru', NULL, NULL),
(60, 20, 'Operasi dan Pemeliharaan Irigasi Tingkat Juru', NULL, NULL),
(61, 26, 'Operasi dan Pemeliharaan Irigasi Tingkat Juru', NULL, NULL),
(62, 32, 'Operasi dan Pemeliharaan Irigasi Tingkat Juru', NULL, NULL),
(63, 38, 'Operasi dan Pemeliharaan Irigasi Tingkat Juru', NULL, NULL),
(64, 2, 'Perencanaan Teknis Bangunan Pengaman Pantai', NULL, NULL),
(65, 8, 'Perencanaan Teknis Bangunan Pengaman Pantai', NULL, NULL),
(66, 14, 'Perencanaan Teknis Bangunan Pengaman Pantai', NULL, NULL),
(67, 20, 'Perencanaan Teknis Bangunan Pengaman Pantai', NULL, NULL),
(68, 26, 'Perencanaan Teknis Bangunan Pengaman Pantai', NULL, NULL),
(69, 32, 'Perencanaan Teknis Bangunan Pengaman Pantai', NULL, NULL),
(70, 38, 'Perencanaan Teknis Bangunan Pengaman Pantai', NULL, NULL),
(71, 2, 'Pelatihan Pengukuran Bidang SDA Tingkat Dasar', NULL, NULL),
(72, 8, 'Pelatihan Pengukuran Bidang SDA Tingkat Dasar', NULL, NULL),
(73, 14, 'Pelatihan Pengukuran Bidang SDA Tingkat Dasar', NULL, NULL),
(74, 20, 'Pelatihan Pengukuran Bidang SDA Tingkat Dasar', NULL, NULL),
(75, 26, 'Pelatihan Pengukuran Bidang SDA Tingkat Dasar', NULL, NULL),
(76, 32, 'Pelatihan Pengukuran Bidang SDA Tingkat Dasar', NULL, NULL),
(77, 38, 'Pelatihan Pengukuran Bidang SDA Tingkat Dasar', NULL, NULL),
(78, 2, 'Jabatan Fungsional Pengangkatan Pertama Teknik Pengairan', NULL, NULL),
(79, 8, 'Jabatan Fungsional Pengangkatan Pertama Teknik Pengairan', NULL, NULL),
(80, 14, 'Jabatan Fungsional Pengangkatan Pertama Teknik Pengairan', NULL, NULL),
(81, 20, 'Jabatan Fungsional Pengangkatan Pertama Teknik Pengairan', NULL, NULL),
(82, 26, 'Jabatan Fungsional Pengangkatan Pertama Teknik Pengairan', NULL, NULL),
(83, 32, 'Jabatan Fungsional Pengangkatan Pertama Teknik Pengairan', NULL, NULL),
(84, 38, 'Jabatan Fungsional Pengangkatan Pertama Teknik Pengairan', NULL, NULL),
(85, 2, 'Pelatihan Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(86, 8, 'Pelatihan Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(87, 14, 'Pelatihan Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(88, 20, 'Pelatihan Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(89, 26, 'Pelatihan Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(90, 32, 'Pelatihan Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(91, 38, 'Pelatihan Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(92, 2, 'Operasi dan Pemeliharaan Rawa', NULL, NULL),
(93, 8, 'Operasi dan Pemeliharaan Rawa', NULL, NULL),
(94, 14, 'Operasi dan Pemeliharaan Rawa', NULL, NULL),
(95, 20, 'Operasi dan Pemeliharaan Rawa', NULL, NULL),
(96, 26, 'Operasi dan Pemeliharaan Rawa', NULL, NULL),
(97, 32, 'Operasi dan Pemeliharaan Rawa', NULL, NULL),
(98, 38, 'Operasi dan Pemeliharaan Rawa', NULL, NULL),
(99, 2, 'Pengelolaan Sumber Daya Air Terpadu', NULL, NULL),
(100, 8, 'Pengelolaan Sumber Daya Air Terpadu', NULL, NULL),
(101, 14, 'Pengelolaan Sumber Daya Air Terpadu', NULL, NULL),
(102, 20, 'Pengelolaan Sumber Daya Air Terpadu', NULL, NULL),
(103, 26, 'Pengelolaan Sumber Daya Air Terpadu', NULL, NULL),
(104, 32, 'Pengelolaan Sumber Daya Air Terpadu', NULL, NULL),
(105, 38, 'Pengelolaan Sumber Daya Air Terpadu', NULL, NULL),
(106, 2, 'Perencanaan Teknik Sungai dan Pantai', NULL, NULL),
(107, 8, 'Perencanaan Teknik Sungai dan Pantai', NULL, NULL),
(108, 14, 'Perencanaan Teknik Sungai dan Pantai', NULL, NULL),
(109, 20, 'Perencanaan Teknik Sungai dan Pantai', NULL, NULL),
(110, 26, 'Perencanaan Teknik Sungai dan Pantai', NULL, NULL),
(111, 32, 'Perencanaan Teknik Sungai dan Pantai', NULL, NULL),
(112, 38, 'Perencanaan Teknik Sungai dan Pantai', NULL, NULL),
(113, 2, 'Pengukuran Bidang SDA Tingkat Dasar (GIS)', NULL, NULL),
(114, 8, 'Pengukuran Bidang SDA Tingkat Dasar (GIS)', NULL, NULL),
(115, 14, 'Pengukuran Bidang SDA Tingkat Dasar (GIS)', NULL, NULL),
(116, 20, 'Pengukuran Bidang SDA Tingkat Dasar (GIS)', NULL, NULL),
(117, 26, 'Pengukuran Bidang SDA Tingkat Dasar (GIS)', NULL, NULL),
(118, 32, 'Pengukuran Bidang SDA Tingkat Dasar (GIS)', NULL, NULL),
(119, 38, 'Pengukuran Bidang SDA Tingkat Dasar (GIS)', NULL, NULL),
(120, 2, 'Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(121, 8, 'Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(122, 14, 'Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(123, 20, 'Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(124, 26, 'Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(125, 32, 'Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(126, 38, 'Teknik Geolistrik untuk Perencanaan Air', NULL, NULL),
(127, 2, 'Teknologi Pemboran Sumur Air Tanah', NULL, NULL),
(128, 8, 'Teknologi Pemboran Sumur Air Tanah', NULL, NULL),
(129, 14, 'Teknologi Pemboran Sumur Air Tanah', NULL, NULL),
(130, 20, 'Teknologi Pemboran Sumur Air Tanah', NULL, NULL),
(131, 26, 'Teknologi Pemboran Sumur Air Tanah', NULL, NULL),
(132, 32, 'Teknologi Pemboran Sumur Air Tanah', NULL, NULL),
(133, 38, 'Teknologi Pemboran Sumur Air Tanah', NULL, NULL),
(134, 2, 'Perencanaan Teknis Irigasi', NULL, NULL),
(135, 8, 'Perencanaan Teknis Irigasi', NULL, NULL),
(136, 14, 'Perencanaan Teknis Irigasi', NULL, NULL),
(137, 20, 'Perencanaan Teknis Irigasi', NULL, NULL),
(138, 26, 'Perencanaan Teknis Irigasi', NULL, NULL),
(139, 32, 'Perencanaan Teknis Irigasi', NULL, NULL),
(140, 38, 'Perencanaan Teknis Irigasi', NULL, NULL),
(142, 7, 'Pejabat Inti Satuan Kerja (PISK) Bidang Jalan dan Jembatan', NULL, NULL),
(143, 13, 'Pejabat Inti Satuan Kerja (PISK) Bidang Jalan dan Jembatan', NULL, NULL),
(144, 19, 'Pejabat Inti Satuan Kerja (PISK) Bidang Jalan dan Jembatan', NULL, NULL),
(145, 25, 'Pejabat Inti Satuan Kerja (PISK) Bidang Jalan dan Jembatan', NULL, NULL),
(146, 31, 'Pejabat Inti Satuan Kerja (PISK) Bidang Jalan dan Jembatan', NULL, NULL),
(147, 37, 'Pejabat Inti Satuan Kerja (PISK) Bidang Jalan dan Jembatan', NULL, NULL),
(149, 7, 'Spesifikasi Umum untuk Pekerjaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(150, 13, 'Spesifikasi Umum untuk Pekerjaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(151, 19, 'Spesifikasi Umum untuk Pekerjaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(152, 25, 'Spesifikasi Umum untuk Pekerjaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(153, 31, 'Spesifikasi Umum untuk Pekerjaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(154, 37, 'Spesifikasi Umum untuk Pekerjaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(156, 7, 'Perencanaan Geometrik Jalan', NULL, NULL),
(157, 13, 'Perencanaan Geometrik Jalan', NULL, NULL),
(158, 19, 'Perencanaan Geometrik Jalan', NULL, NULL),
(159, 25, 'Perencanaan Geometrik Jalan', NULL, NULL),
(160, 31, 'Perencanaan Geometrik Jalan', NULL, NULL),
(161, 37, 'Perencanaan Geometrik Jalan', NULL, NULL),
(163, 7, 'Perencanaan Teknik Perkerasan Jalan', NULL, NULL),
(164, 13, 'Perencanaan Teknik Perkerasan Jalan', NULL, NULL),
(165, 19, 'Perencanaan Teknik Perkerasan Jalan', NULL, NULL),
(166, 25, 'Perencanaan Teknik Perkerasan Jalan', NULL, NULL),
(167, 31, 'Perencanaan Teknik Perkerasan Jalan', NULL, NULL),
(168, 37, 'Perencanaan Teknik Perkerasan Jalan', NULL, NULL),
(170, 7, 'Pelaksanaan Rigid Pavement', NULL, NULL),
(171, 13, 'Pelaksanaan Rigid Pavement', NULL, NULL),
(172, 19, 'Pelaksanaan Rigid Pavement', NULL, NULL),
(173, 25, 'Pelaksanaan Rigid Pavement', NULL, NULL),
(174, 31, 'Pelaksanaan Rigid Pavement', NULL, NULL),
(175, 37, 'Pelaksanaan Rigid Pavement', NULL, NULL),
(177, 7, 'Penjamin Mutu Campuran Beraspal pada Pelaksanaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(178, 13, 'Penjamin Mutu Campuran Beraspal pada Pelaksanaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(179, 19, 'Penjamin Mutu Campuran Beraspal pada Pelaksanaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(180, 25, 'Penjamin Mutu Campuran Beraspal pada Pelaksanaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(181, 31, 'Penjamin Mutu Campuran Beraspal pada Pelaksanaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(182, 37, 'Penjamin Mutu Campuran Beraspal pada Pelaksanaan Konstruksi Jalan dan Jembatan', NULL, NULL),
(184, 7, 'Pengendalian Pelaksanaan Pekerjaan Jembatan (Sertifikasi)', NULL, NULL),
(185, 13, 'Pengendalian Pelaksanaan Pekerjaan Jembatan (Sertifikasi)', NULL, NULL),
(186, 19, 'Pengendalian Pelaksanaan Pekerjaan Jembatan (Sertifikasi)', NULL, NULL),
(187, 25, 'Pengendalian Pelaksanaan Pekerjaan Jembatan (Sertifikasi)', NULL, NULL),
(188, 31, 'Pengendalian Pelaksanaan Pekerjaan Jembatan (Sertifikasi)', NULL, NULL),
(189, 37, 'Pengendalian Pelaksanaan Pekerjaan Jembatan (Sertifikasi)', NULL, NULL),
(191, 7, 'Pemeriksaan Unit Produksi Campuran Beraspal (Asphalt Mixing Plant)', NULL, NULL),
(192, 13, 'Pemeriksaan Unit Produksi Campuran Beraspal (Asphalt Mixing Plant)', NULL, NULL),
(193, 19, 'Pemeriksaan Unit Produksi Campuran Beraspal (Asphalt Mixing Plant)', NULL, NULL),
(194, 25, 'Pemeriksaan Unit Produksi Campuran Beraspal (Asphalt Mixing Plant)', NULL, NULL),
(195, 31, 'Pemeriksaan Unit Produksi Campuran Beraspal (Asphalt Mixing Plant)', NULL, NULL),
(196, 37, 'Pemeriksaan Unit Produksi Campuran Beraspal (Asphalt Mixing Plant)', NULL, NULL),
(198, 7, 'Penyusunan RAB Pekerjaan Jalan dan Jembatan', NULL, NULL),
(199, 13, 'Penyusunan RAB Pekerjaan Jalan dan Jembatan', NULL, NULL),
(200, 19, 'Penyusunan RAB Pekerjaan Jalan dan Jembatan', NULL, NULL),
(201, 25, 'Penyusunan RAB Pekerjaan Jalan dan Jembatan', NULL, NULL),
(202, 31, 'Penyusunan RAB Pekerjaan Jalan dan Jembatan', NULL, NULL),
(203, 37, 'Penyusunan RAB Pekerjaan Jalan dan Jembatan', NULL, NULL),
(205, 7, 'Pemeriksaan Unit Produksi Campuran Beton (Batching Plant)', NULL, NULL),
(206, 13, 'Pemeriksaan Unit Produksi Campuran Beton (Batching Plant)', NULL, NULL),
(207, 19, 'Pemeriksaan Unit Produksi Campuran Beton (Batching Plant)', NULL, NULL),
(208, 25, 'Pemeriksaan Unit Produksi Campuran Beton (Batching Plant)', NULL, NULL),
(209, 31, 'Pemeriksaan Unit Produksi Campuran Beton (Batching Plant)', NULL, NULL),
(210, 37, 'Pemeriksaan Unit Produksi Campuran Beton (Batching Plant)', NULL, NULL),
(212, 7, 'Metode Pengumpulan Data Jembatan', NULL, NULL),
(213, 13, 'Metode Pengumpulan Data Jembatan', NULL, NULL),
(214, 19, 'Metode Pengumpulan Data Jembatan', NULL, NULL),
(215, 25, 'Metode Pengumpulan Data Jembatan', NULL, NULL),
(216, 31, 'Metode Pengumpulan Data Jembatan', NULL, NULL),
(217, 37, 'Metode Pengumpulan Data Jembatan', NULL, NULL),
(219, 7, 'Metode Pengumpulan Data Lereng', NULL, NULL),
(220, 13, 'Metode Pengumpulan Data Lereng', NULL, NULL),
(221, 19, 'Metode Pengumpulan Data Lereng', NULL, NULL),
(222, 25, 'Metode Pengumpulan Data Lereng', NULL, NULL),
(223, 31, 'Metode Pengumpulan Data Lereng', NULL, NULL),
(224, 37, 'Metode Pengumpulan Data Lereng', NULL, NULL),
(226, 7, 'Metode Pengumpulan Data Perkerasan Jalan', NULL, NULL),
(227, 13, 'Metode Pengumpulan Data Perkerasan Jalan', NULL, NULL),
(228, 19, 'Metode Pengumpulan Data Perkerasan Jalan', NULL, NULL),
(229, 25, 'Metode Pengumpulan Data Perkerasan Jalan', NULL, NULL),
(230, 31, 'Metode Pengumpulan Data Perkerasan Jalan', NULL, NULL),
(231, 37, 'Metode Pengumpulan Data Perkerasan Jalan', NULL, NULL),
(233, 7, 'Penanganan Tanah Problematik pada Struktur Jalan', NULL, NULL),
(234, 13, 'Penanganan Tanah Problematik pada Struktur Jalan', NULL, NULL),
(235, 19, 'Penanganan Tanah Problematik pada Struktur Jalan', NULL, NULL),
(236, 25, 'Penanganan Tanah Problematik pada Struktur Jalan', NULL, NULL),
(237, 31, 'Penanganan Tanah Problematik pada Struktur Jalan', NULL, NULL),
(238, 37, 'Penanganan Tanah Problematik pada Struktur Jalan', NULL, NULL),
(240, 7, 'Teknologi Jembatan Gantung Pejalan Kaki', NULL, NULL),
(241, 13, 'Teknologi Jembatan Gantung Pejalan Kaki', NULL, NULL),
(242, 19, 'Teknologi Jembatan Gantung Pejalan Kaki', NULL, NULL),
(243, 25, 'Teknologi Jembatan Gantung Pejalan Kaki', NULL, NULL),
(244, 31, 'Teknologi Jembatan Gantung Pejalan Kaki', NULL, NULL),
(245, 37, 'Teknologi Jembatan Gantung Pejalan Kaki', NULL, NULL),
(247, 7, 'Preservasi Jalan', NULL, NULL),
(248, 13, 'Preservasi Jalan', NULL, NULL),
(249, 19, 'Preservasi Jalan', NULL, NULL),
(250, 25, 'Preservasi Jalan', NULL, NULL),
(251, 31, 'Preservasi Jalan', NULL, NULL),
(254, 7, 'Preservasi Jembatan', NULL, NULL),
(255, 13, 'Preservasi Jembatan', NULL, NULL),
(256, 19, 'Preservasi Jembatan', NULL, NULL),
(257, 25, 'Preservasi Jembatan', NULL, NULL),
(258, 31, 'Preservasi Jembatan', NULL, NULL),
(259, 37, 'Preservasi Jembatan', NULL, NULL),
(261, 7, 'KPBU Sektor Jalan dan Jembatan', NULL, NULL),
(262, 13, 'KPBU Sektor Jalan dan Jembatan', NULL, NULL),
(263, 19, 'KPBU Sektor Jalan dan Jembatan', NULL, NULL),
(264, 25, 'KPBU Sektor Jalan dan Jembatan', NULL, NULL),
(265, 31, 'KPBU Sektor Jalan dan Jembatan', NULL, NULL),
(266, 37, 'KPBU Sektor Jalan dan Jembatan', NULL, NULL),
(268, 7, 'Penanganan Drainase Jalan', NULL, NULL),
(269, 13, 'Penanganan Drainase Jalan', NULL, NULL),
(270, 19, 'Penanganan Drainase Jalan', NULL, NULL),
(271, 25, 'Penanganan Drainase Jalan', NULL, NULL),
(272, 31, 'Penanganan Drainase Jalan', NULL, NULL),
(273, 37, 'Penanganan Drainase Jalan', NULL, NULL),
(275, 7, 'Structural Health Monitoring System Operation & Maintenance', NULL, NULL),
(276, 13, 'Structural Health Monitoring System Operation & Maintenance', NULL, NULL),
(277, 19, 'Structural Health Monitoring System Operation & Maintenance', NULL, NULL),
(278, 25, 'Structural Health Monitoring System Operation & Maintenance', NULL, NULL),
(279, 31, 'Structural Health Monitoring System Operation & Maintenance', NULL, NULL),
(280, 37, 'Structural Health Monitoring System Operation & Maintenance', NULL, NULL),
(281, 3, 'Pengelola Teknis Bangunan Gedung Negara', NULL, NULL),
(282, 9, 'Pengelola Teknis Bangunan Gedung Negara', NULL, NULL),
(283, 15, 'Pengelola Teknis Bangunan Gedung Negara', NULL, NULL),
(284, 21, 'Pengelola Teknis Bangunan Gedung Negara', NULL, NULL),
(285, 27, 'Pengelola Teknis Bangunan Gedung Negara', NULL, NULL),
(286, 33, 'Pengelola Teknis Bangunan Gedung Negara', NULL, NULL),
(287, 39, 'Pengelola Teknis Bangunan Gedung Negara', NULL, NULL),
(288, 3, 'Penyelenggaraan Kawasan Permukiman', NULL, NULL),
(289, 9, 'Penyelenggaraan Kawasan Permukiman', NULL, NULL),
(290, 15, 'Penyelenggaraan Kawasan Permukiman', NULL, NULL),
(291, 21, 'Penyelenggaraan Kawasan Permukiman', NULL, NULL),
(292, 27, 'Penyelenggaraan Kawasan Permukiman', NULL, NULL),
(293, 33, 'Penyelenggaraan Kawasan Permukiman', NULL, NULL),
(294, 39, 'Penyelenggaraan Kawasan Permukiman', NULL, NULL),
(295, 3, 'Pelatihan Penilik Bangunan Gedung', NULL, NULL),
(296, 9, 'Pelatihan Penilik Bangunan Gedung', NULL, NULL),
(297, 15, 'Pelatihan Penilik Bangunan Gedung', NULL, NULL),
(298, 21, 'Pelatihan Penilik Bangunan Gedung', NULL, NULL),
(299, 27, 'Pelatihan Penilik Bangunan Gedung', NULL, NULL),
(300, 33, 'Pelatihan Penilik Bangunan Gedung', NULL, NULL),
(301, 39, 'Pelatihan Penilik Bangunan Gedung', NULL, NULL),
(302, 3, 'Perencanaan Teknis Sektor SPAM, IPLT, TPA, IPAL', NULL, NULL),
(303, 9, 'Perencanaan Teknis Sektor SPAM, IPLT, TPA, IPAL', NULL, NULL),
(304, 15, 'Perencanaan Teknis Sektor SPAM, IPLT, TPA, IPAL', NULL, NULL),
(305, 21, 'Perencanaan Teknis Sektor SPAM, IPLT, TPA, IPAL', NULL, NULL),
(306, 27, 'Perencanaan Teknis Sektor SPAM, IPLT, TPA, IPAL', NULL, NULL),
(307, 33, 'Perencanaan Teknis Sektor SPAM, IPLT, TPA, IPAL', NULL, NULL),
(308, 39, 'Perencanaan Teknis Sektor SPAM, IPLT, TPA, IPAL', NULL, NULL),
(309, 3, 'Komisioning Test untuk Sektor SPAM', NULL, NULL),
(310, 9, 'Komisioning Test untuk Sektor SPAM', NULL, NULL),
(311, 15, 'Komisioning Test untuk Sektor SPAM', NULL, NULL),
(312, 21, 'Komisioning Test untuk Sektor SPAM', NULL, NULL),
(313, 27, 'Komisioning Test untuk Sektor SPAM', NULL, NULL),
(314, 33, 'Komisioning Test untuk Sektor SPAM', NULL, NULL),
(315, 39, 'Komisioning Test untuk Sektor SPAM', NULL, NULL),
(316, 3, 'Pejabat Fungsional Penata Kelola Penyehatan Lingkungan', NULL, NULL),
(317, 9, 'Pejabat Fungsional Penata Kelola Penyehatan Lingkungan', NULL, NULL),
(318, 15, 'Pejabat Fungsional Penata Kelola Penyehatan Lingkungan', NULL, NULL),
(319, 21, 'Pejabat Fungsional Penata Kelola Penyehatan Lingkungan', NULL, NULL),
(320, 27, 'Pejabat Fungsional Penata Kelola Penyehatan Lingkungan', NULL, NULL),
(321, 33, 'Pejabat Fungsional Penata Kelola Penyehatan Lingkungan', NULL, NULL),
(322, 39, 'Pejabat Fungsional Penata Kelola Penyehatan Lingkungan', NULL, NULL),
(323, 3, 'Pendampingan Penyusunan DED SPALD-T', NULL, NULL),
(324, 9, 'Pendampingan Penyusunan DED SPALD-T', NULL, NULL),
(325, 15, 'Pendampingan Penyusunan DED SPALD-T', NULL, NULL),
(326, 21, 'Pendampingan Penyusunan DED SPALD-T', NULL, NULL),
(327, 27, 'Pendampingan Penyusunan DED SPALD-T', NULL, NULL),
(328, 33, 'Pendampingan Penyusunan DED SPALD-T', NULL, NULL),
(329, 39, 'Pendampingan Penyusunan DED SPALD-T', NULL, NULL),
(330, 3, 'Pelaksanaan & Pengawasan Konstruksi TPA-IPLT-A', NULL, NULL),
(331, 9, 'Pelaksanaan & Pengawasan Konstruksi TPA-IPLT-A', NULL, NULL),
(332, 15, 'Pelaksanaan & Pengawasan Konstruksi TPA-IPLT-A', NULL, NULL),
(333, 21, 'Pelaksanaan & Pengawasan Konstruksi TPA-IPLT-A', NULL, NULL),
(334, 27, 'Pelaksanaan & Pengawasan Konstruksi TPA-IPLT-A', NULL, NULL),
(335, 33, 'Pelaksanaan & Pengawasan Konstruksi TPA-IPLT-A', NULL, NULL),
(336, 39, 'Pelaksanaan & Pengawasan Konstruksi TPA-IPLT-A', NULL, NULL),
(337, 3, 'Building Information Modeling (BIM) Infrastruktur Bidang Permukiman', NULL, NULL),
(338, 9, 'Building Information Modeling (BIM) Infrastruktur Bidang Permukiman', NULL, NULL),
(339, 15, 'Building Information Modeling (BIM) Infrastruktur Bidang Permukiman', NULL, NULL),
(340, 21, 'Building Information Modeling (BIM) Infrastruktur Bidang Permukiman', NULL, NULL),
(341, 27, 'Building Information Modeling (BIM) Infrastruktur Bidang Permukiman', NULL, NULL),
(342, 33, 'Building Information Modeling (BIM) Infrastruktur Bidang Permukiman', NULL, NULL),
(343, 39, 'Building Information Modeling (BIM) Infrastruktur Bidang Permukiman', NULL, NULL),
(344, 3, 'Pelatihan Teknis Bidang Sanitasi', NULL, NULL),
(345, 9, 'Pelatihan Teknis Bidang Sanitasi', NULL, NULL),
(346, 15, 'Pelatihan Teknis Bidang Sanitasi', NULL, NULL),
(347, 21, 'Pelatihan Teknis Bidang Sanitasi', NULL, NULL),
(348, 27, 'Pelatihan Teknis Bidang Sanitasi', NULL, NULL),
(349, 33, 'Pelatihan Teknis Bidang Sanitasi', NULL, NULL),
(350, 39, 'Pelatihan Teknis Bidang Sanitasi', NULL, NULL),
(351, 3, 'Pelatihan Teknis Bidang Air Minum', NULL, NULL),
(352, 9, 'Pelatihan Teknis Bidang Air Minum', NULL, NULL),
(353, 15, 'Pelatihan Teknis Bidang Air Minum', NULL, NULL),
(354, 21, 'Pelatihan Teknis Bidang Air Minum', NULL, NULL),
(355, 27, 'Pelatihan Teknis Bidang Air Minum', NULL, NULL),
(356, 33, 'Pelatihan Teknis Bidang Air Minum', NULL, NULL),
(357, 39, 'Pelatihan Teknis Bidang Air Minum', NULL, NULL),
(358, 4, 'Geographic Information System (GIS) Tingkat Dasar', NULL, NULL),
(359, 10, 'Geographic Information System (GIS) Tingkat Dasar', NULL, NULL),
(360, 16, 'Geographic Information System (GIS) Tingkat Dasar', NULL, NULL),
(361, 22, 'Geographic Information System (GIS) Tingkat Dasar', NULL, NULL),
(362, 28, 'Geographic Information System (GIS) Tingkat Dasar', NULL, NULL),
(363, 34, 'Geographic Information System (GIS) Tingkat Dasar', NULL, NULL),
(364, 40, 'Geographic Information System (GIS) Tingkat Dasar', NULL, NULL),
(365, 4, 'Geographic Information System (GIS) Tingkat Lanjut', NULL, NULL),
(366, 10, 'Geographic Information System (GIS) Tingkat Lanjut', NULL, NULL),
(367, 16, 'Geographic Information System (GIS) Tingkat Lanjut', NULL, NULL),
(368, 22, 'Geographic Information System (GIS) Tingkat Lanjut', NULL, NULL),
(369, 28, 'Geographic Information System (GIS) Tingkat Lanjut', NULL, NULL),
(370, 34, 'Geographic Information System (GIS) Tingkat Lanjut', NULL, NULL),
(371, 40, 'Geographic Information System (GIS) Tingkat Lanjut', NULL, NULL),
(372, 5, 'Sistem Manajemen Keselamatan Konstruksi (SMKK) & Uji Sertifikasi K3 Konstruksi Ahli Muda', NULL, NULL),
(373, 11, 'Sistem Manajemen Keselamatan Konstruksi (SMKK) & Uji Sertifikasi K3 Konstruksi Ahli Muda', NULL, NULL),
(374, 17, 'Sistem Manajemen Keselamatan Konstruksi (SMKK) & Uji Sertifikasi K3 Konstruksi Ahli Muda', NULL, NULL),
(375, 23, 'Sistem Manajemen Keselamatan Konstruksi (SMKK) & Uji Sertifikasi K3 Konstruksi Ahli Muda', NULL, NULL),
(376, 29, 'Sistem Manajemen Keselamatan Konstruksi (SMKK) & Uji Sertifikasi K3 Konstruksi Ahli Muda', NULL, NULL),
(377, 35, 'Sistem Manajemen Keselamatan Konstruksi (SMKK) & Uji Sertifikasi K3 Konstruksi Ahli Muda', NULL, NULL),
(378, 41, 'Sistem Manajemen Keselamatan Konstruksi (SMKK) & Uji Sertifikasi K3 Konstruksi Ahli Muda', NULL, NULL),
(379, 5, 'Estimasi Biaya Konstruksi', NULL, NULL),
(380, 11, 'Estimasi Biaya Konstruksi', NULL, NULL),
(381, 17, 'Estimasi Biaya Konstruksi', NULL, NULL),
(382, 23, 'Estimasi Biaya Konstruksi', NULL, NULL),
(383, 29, 'Estimasi Biaya Konstruksi', NULL, NULL),
(384, 35, 'Estimasi Biaya Konstruksi', NULL, NULL),
(385, 41, 'Estimasi Biaya Konstruksi', NULL, NULL),
(386, 5, 'Manajemen Konstruksi', NULL, NULL),
(387, 11, 'Manajemen Konstruksi', NULL, NULL),
(388, 17, 'Manajemen Konstruksi', NULL, NULL),
(389, 23, 'Manajemen Konstruksi', NULL, NULL),
(390, 29, 'Manajemen Konstruksi', NULL, NULL),
(391, 35, 'Manajemen Konstruksi', NULL, NULL),
(392, 41, 'Manajemen Konstruksi', NULL, NULL),
(393, 5, 'Hukum Kontrak Kerja Konstruksi', NULL, NULL),
(394, 11, 'Hukum Kontrak Kerja Konstruksi', NULL, NULL),
(395, 17, 'Hukum Kontrak Kerja Konstruksi', NULL, NULL),
(396, 23, 'Hukum Kontrak Kerja Konstruksi', NULL, NULL),
(397, 29, 'Hukum Kontrak Kerja Konstruksi', NULL, NULL),
(398, 35, 'Hukum Kontrak Kerja Konstruksi', NULL, NULL),
(399, 41, 'Hukum Kontrak Kerja Konstruksi', NULL, NULL),
(400, 5, 'Penyelesaian Sengketa Kontrak Konstruksi', NULL, NULL),
(401, 11, 'Penyelesaian Sengketa Kontrak Konstruksi', NULL, NULL),
(402, 17, 'Penyelesaian Sengketa Kontrak Konstruksi', NULL, NULL),
(403, 23, 'Penyelesaian Sengketa Kontrak Konstruksi', NULL, NULL),
(404, 29, 'Penyelesaian Sengketa Kontrak Konstruksi', NULL, NULL),
(405, 35, 'Penyelesaian Sengketa Kontrak Konstruksi', NULL, NULL),
(406, 41, 'Penyelesaian Sengketa Kontrak Konstruksi', NULL, NULL),
(407, 5, 'Pejabat Inti Satuan Kerja (PISK) Bidang Manajemen', NULL, NULL),
(408, 11, 'Pejabat Inti Satuan Kerja (PISK) Bidang Manajemen', NULL, NULL),
(409, 17, 'Pejabat Inti Satuan Kerja (PISK) Bidang Manajemen', NULL, NULL),
(410, 23, 'Pejabat Inti Satuan Kerja (PISK) Bidang Manajemen', NULL, NULL),
(411, 29, 'Pejabat Inti Satuan Kerja (PISK) Bidang Manajemen', NULL, NULL),
(412, 35, 'Pejabat Inti Satuan Kerja (PISK) Bidang Manajemen', NULL, NULL),
(413, 41, 'Pejabat Inti Satuan Kerja (PISK) Bidang Manajemen', NULL, NULL),
(414, 5, 'Pelatihan & Sertifikasi PBJ Level Pejabat Pembuat Komitmen (PPK)', NULL, NULL),
(415, 11, 'Pelatihan & Sertifikasi PBJ Level Pejabat Pembuat Komitmen (PPK)', NULL, NULL),
(416, 17, 'Pelatihan & Sertifikasi PBJ Level Pejabat Pembuat Komitmen (PPK)', NULL, NULL),
(417, 23, 'Pelatihan & Sertifikasi PBJ Level Pejabat Pembuat Komitmen (PPK)', NULL, NULL),
(418, 29, 'Pelatihan & Sertifikasi PBJ Level Pejabat Pembuat Komitmen (PPK)', NULL, NULL),
(419, 35, 'Pelatihan & Sertifikasi PBJ Level Pejabat Pembuat Komitmen (PPK)', NULL, NULL),
(420, 41, 'Pelatihan & Sertifikasi PBJ Level Pejabat Pembuat Komitmen (PPK)', NULL, NULL),
(421, 5, 'Studi Kelayakan Proyek Penyediaan Infrastruktur', NULL, NULL),
(422, 11, 'Studi Kelayakan Proyek Penyediaan Infrastruktur', NULL, NULL),
(423, 17, 'Studi Kelayakan Proyek Penyediaan Infrastruktur', NULL, NULL),
(424, 23, 'Studi Kelayakan Proyek Penyediaan Infrastruktur', NULL, NULL),
(425, 29, 'Studi Kelayakan Proyek Penyediaan Infrastruktur', NULL, NULL),
(426, 35, 'Studi Kelayakan Proyek Penyediaan Infrastruktur', NULL, NULL),
(427, 41, 'Studi Kelayakan Proyek Penyediaan Infrastruktur', NULL, NULL),
(428, 5, 'Pengawasan Pekerjaan Konstruksi', NULL, NULL),
(429, 11, 'Pengawasan Pekerjaan Konstruksi', NULL, NULL),
(430, 17, 'Pengawasan Pekerjaan Konstruksi', NULL, NULL),
(431, 23, 'Pengawasan Pekerjaan Konstruksi', NULL, NULL),
(432, 29, 'Pengawasan Pekerjaan Konstruksi', NULL, NULL),
(433, 35, 'Pengawasan Pekerjaan Konstruksi', NULL, NULL),
(434, 41, 'Pengawasan Pekerjaan Konstruksi', NULL, NULL),
(435, 5, 'Pelatihan Manajemen Rantai Pasok', NULL, NULL),
(436, 11, 'Pelatihan Manajemen Rantai Pasok', NULL, NULL),
(437, 17, 'Pelatihan Manajemen Rantai Pasok', NULL, NULL),
(438, 23, 'Pelatihan Manajemen Rantai Pasok', NULL, NULL),
(439, 29, 'Pelatihan Manajemen Rantai Pasok', NULL, NULL),
(440, 35, 'Pelatihan Manajemen Rantai Pasok', NULL, NULL),
(441, 41, 'Pelatihan Manajemen Rantai Pasok', NULL, NULL),
(442, 5, 'KPBU Bidang Konstruksi', NULL, NULL),
(443, 11, 'KPBU Bidang Konstruksi', NULL, NULL),
(444, 17, 'KPBU Bidang Konstruksi', NULL, NULL),
(445, 23, 'KPBU Bidang Konstruksi', NULL, NULL),
(446, 29, 'KPBU Bidang Konstruksi', NULL, NULL),
(447, 35, 'KPBU Bidang Konstruksi', NULL, NULL),
(448, 41, 'KPBU Bidang Konstruksi', NULL, NULL),
(449, 5, 'Jabatan Fungsional Pembina Jasa Konstruksi', NULL, NULL),
(450, 11, 'Jabatan Fungsional Pembina Jasa Konstruksi', NULL, NULL),
(451, 17, 'Jabatan Fungsional Pembina Jasa Konstruksi', NULL, NULL),
(452, 23, 'Jabatan Fungsional Pembina Jasa Konstruksi', NULL, NULL),
(453, 29, 'Jabatan Fungsional Pembina Jasa Konstriksi', NULL, NULL),
(454, 35, 'Jabatan Fungsional Pembina Jasa Konstruksi', NULL, NULL),
(455, 41, 'Jabatan Fungsional Pembina Jasa Konstruksi', NULL, NULL),
(456, 5, 'Training of Trainer (ToT) Bimtek Pra-Konstruksi', NULL, NULL),
(457, 11, 'Training of Trainer (ToT) Bimtek Pra-Konstruksi', NULL, NULL),
(458, 17, 'Training of Trainer (ToT) Bimtek Pra-Konstruksi', NULL, NULL),
(459, 23, 'Training of Trainer (ToT) Bimtek Pra-Konstruksi', NULL, NULL),
(460, 29, 'Training of Trainer (ToT) Bimtek Pra-Konstruksi', NULL, NULL),
(461, 35, 'Training of Trainer (ToT) Bimtek Pra-Konstruksi', NULL, NULL),
(462, 41, 'Training of Trainer (ToT) Bimtek Pra-Konstruksi', NULL, NULL),
(463, 5, 'SMKK & Sertifikasi Ahli Madya Keselamatan Konstruksi', NULL, NULL),
(464, 11, 'SMKK & Sertifikasi Ahli Madya Keselamatan Konstruksi', NULL, NULL),
(465, 17, 'SMKK & Sertifikasi Ahli Madya Keselamatan Konstruksi', NULL, NULL),
(466, 23, 'SMKK & Sertifikasi Ahli Madya Keselamatan Konstruksi', NULL, NULL),
(467, 29, 'SMKK & Sertifikasi Ahli Madya Keselamatan Konstruksi', NULL, NULL),
(468, 35, 'SMKK & Sertifikasi Ahli Madya Keselamatan Konstruksi', NULL, NULL),
(469, 41, 'SMKK & Sertifikasi Ahli Madya Keselamatan Konstruksi', NULL, NULL),
(470, 5, 'Pelatihan & Sertifikasi PBJ Level 1', NULL, NULL),
(471, 11, 'Pelatihan & Sertifikasi PBJ Level 1', NULL, NULL),
(472, 17, 'Pelatihan & Sertifikasi PBJ Level 1', NULL, NULL),
(473, 23, 'Pelatihan & Sertifikasi PBJ Level 1', NULL, NULL),
(474, 29, 'Pelatihan & Sertifikasi PBJ Level 1', NULL, NULL),
(475, 35, 'Pelatihan & Sertifikasi PBJ Level 1', NULL, NULL),
(476, 41, 'Pelatihan & Sertifikasi PBJ Level 1', NULL, NULL),
(477, 37, 'Preservasi Jalan', '', 2025);

-- --------------------------------------------------------

--
-- Struktur dari tabel `mitigapro_contents`
--

CREATE TABLE `mitigapro_contents` (
  `id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `link_label` varchar(255) DEFAULT NULL,
  `priority` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mitigapro_contents`
--

INSERT INTO `mitigapro_contents` (`id`, `menu_id`, `title`, `description`, `image`, `link`, `link_label`, `priority`, `created_at`) VALUES
(7, 2, 'PERCOBAAN', 'HHDUWDDWUDHWDHUD', '/uploads/mitigapro/c_1764816160_472.png', '', '', 0, '2025-12-04 02:42:40');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mitigapro_handlers`
--

CREATE TABLE `mitigapro_handlers` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `nip` varchar(100) DEFAULT NULL,
  `jabatan` varchar(255) DEFAULT NULL,
  `tugas` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mitigapro_handlers`
--

INSERT INTO `mitigapro_handlers` (`id`, `name`, `nip`, `jabatan`, `tugas`, `photo`, `created_at`) VALUES
(4, 'Iskandar', '198607112010121002', 'Analis Pengembangan Kompetensi Ahli Madya', 'Tata Usaha', '/uploads/mitigapro/h_1764745419_789.jpg', '2025-12-03 07:03:39');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mitigapro_handler_menu`
--

CREATE TABLE `mitigapro_handler_menu` (
  `id` int(11) NOT NULL,
  `handler_id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mitigapro_handler_menu`
--

INSERT INTO `mitigapro_handler_menu` (`id`, `handler_id`, `menu_id`) VALUES
(4, 4, 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `mitigapro_menus`
--

CREATE TABLE `mitigapro_menus` (
  `id` int(11) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `title` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mitigapro_menus`
--

INSERT INTO `mitigapro_menus` (`id`, `slug`, `title`) VALUES
(1, 'beranda', 'Beranda'),
(2, 'belanja_modal', 'Pengendali Risiko Belanja Modal'),
(3, 'perjadin', 'Pengendali Risiko Perjadin'),
(4, 'bmn', 'Pengendali Risiko BMN'),
(5, 'pelatihan', 'Pengendali Risiko Pelatihan'),
(6, 'skp', 'Pengendali Risiko SKP'),
(7, 'tukin', 'Pengendali Risiko Tukin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pegawai`
--

CREATE TABLE `pegawai` (
  `id_pegawai` int(11) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `nip` varchar(50) DEFAULT NULL,
  `jabatan` varchar(100) DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `tanggal_dibuat` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pegawai`
--

INSERT INTO `pegawai` (`id_pegawai`, `nama_lengkap`, `nip`, `jabatan`, `foto_profil`, `username`, `password`, `tanggal_dibuat`) VALUES
(3, 'Sarnaeni B,SP,M.T', '198411032010122002', 'Kepala Seksi Penyelenggaraan', '1761804630_Sarnaeni B_Orange.jpg', 'sarnaenib@pu.go.id', '$2y$10$eGmImE76CecHNckMjkeUmezC1poV/ImrBMHFU4T.DqqKFeEnnSgOK', '2025-10-30 02:09:44'),
(4, 'Hasbiah Syam, ST, M.S.P', '197606122006042006', 'Analis Pengembangan Kompetensi Ahli Madya', 'Hasbiah Syam fixx.jpg', 'hasbiahsyam@pu.go.id', '$2y$10$WTkvc.dy0K4PNRHLUrDniOmjuHt8veqWrUY00cu7npCxi2AGbZyhu', '2025-10-30 05:53:37'),
(5, 'Wahyuni A, ST, MT', '198107042009122001', 'Kepala Subbag Umum dan Tata Usaha', 'Wahyuni A, ST, MT.jpg', 'wahyunia@pu.go.id', '$2y$10$jBe84.x4qUL88cO/KMmqVenTc2oZN4AaahFHZ2NgvTCZOHDeN3vSO', '2025-10-30 06:07:53'),
(6, 'Risna, S.A.B', '198603032010122002', 'Pranata Keuangan APBN Tingkat Penyelia', '1761804592_Risna.jpg', 'risna@pu.go.id', '$2y$10$1sSsXQWuBeRfmHj9h38mZeZ0k9MdVe0wNs9DfvJAmXaKPmNB5S8IS', '2025-10-30 06:08:38'),
(7, 'Dicky Mulyadi, SE', '198607112010121002', 'Analis Sumber Daya Manusia Aparatur Ahli Muda', 'Dicky Mulyadi.jpg', 'dickymulyadi@pu.go.id', '$2y$10$16wEt5q1CxiRyewZUzFIyOriuA7zJadKvRnlBY.ZkEJ7x7811Agmm', '2025-10-30 06:09:32'),
(8, 'Yusdiana Milu, SE', '196811111988012001', 'Analis Monitoring Evaluasi dan Pelaporan Pengembangan Kompetensi', 'Yusdiana Milu.jpg', 'yusdianamilu@pu.go.id', '$2y$10$xS.h9lKAgG9jh3xU.T2rourYeyB9O8e6Os9QWz3BxOrMmxqvmnZmK', '2025-10-30 06:20:14'),
(9, 'Desyana S Linthin, ST', '197712082009122001', 'Analis Monitoring Evaluasi dan Pelaporan Pengembangan Kompetensi', '197712082009122001.Jpeg', 'desyanaslinthin@pu.go.id', '$2y$10$17woIBoM4ASxUZjT3Tq2/eaMaKTrz68MWZhWva0TdyxWsfBWA4Cw.', '2025-10-30 06:21:56'),
(10, 'Hanapi, SE', '197007052007011007', 'Pengelola Asrama', 'Hanapi .jpg', 'hanapi@pu.go.id', '$2y$10$pZfmBCQ66Q43iWs8/q56/.V.NauylCSjsOThJ.Xbt/I399eaDPFRO', '2025-10-30 06:22:42'),
(11, 'Joni Rassing', '197806232014121001', 'Pengelola Keuangan', 'Joni Rassing.jpg', 'jonirassing01@pu.go.id', '$2y$10$fvHdvGrISpPff5IfuqvnzOd91ZFnWMWDAcoAVQJJcIthXpEn36lKe', '2025-10-30 06:23:25'),
(12, 'Rizal, ST', '198409102023211021', 'Pengelola Pengadaan Barang/Jasa Ahli Pertama', 'Rizal.jpg', 'rizal@pu.go.id', '$2y$10$60C558jond5G3NFMvrEjCeV.yBCTsjO.OGntXtnzkaoivkozQIQau', '2025-10-30 06:24:12'),
(13, 'Juwarni R, S.A.P', '198702182023212043', 'Analis Sumber Daya Manusia Aparatur Ahli Pertama', 'Juwarni. R.jpg', 'juwarnir@pu.go.id', '$2y$10$pUc8jJx5af0DHF1wLopbROViGaDZEn78ixhxfEINOmSIeflIn7l.y', '2025-10-30 06:24:53'),
(14, 'Yusniarti Arsyad, S.Kep, S.E', '198903152023212040', 'Analis Sumber Daya Manusia Aparatur Ahli Pertama', 'Yusniarti Arsyad.jpg', 'yusniartiarsyad@pu.go.id', '$2y$10$K3c8PHO3SkRD076lvk20auQY/4EfOWBLdYAKd.BMY03jw6lWrgLxC', '2025-10-30 06:25:30'),
(15, 'Aslinda, SE', '198606012024212009', 'Analis Sumber Daya Manusia Aparatur Ahli Pertama', '1763951407_6923c32fae77f.jpeg', 'aslinda@pu.go.id', '$2y$10$c.P.9Ekgm9IuHIQtkuWwnOXfBYBSKgnI4vXp4IZ1JfKvWj8rnY/VS', '2025-10-30 06:27:42'),
(16, 'Nurwahida Nasir, S.Pd', '198901242024212014', 'Analis Pengembangan Kompetensi Ahli Pertama', 'Nurwahida Nasir.jpg', 'nurwahidanasir@pu.go.id', '$2y$10$NQy..kATWMyKp/umQDpAJ.J1qRxxP.MT8i.JYItOQyBx/fwn.hFg.', '2025-10-30 06:40:56'),
(17, 'Sri Dewi Sartika, A.Md', '198503232023212046', 'Pranata Komputer T', 'Sri Dewi Sartika.jpg', 'sridewisartika@pu.go.id', '$2y$10$IjQcNUxZLru2VYo1AtLDE.i/yI3HjiDadsr2QGQCFtXlqmSpz4BZe', '2025-10-30 06:41:51'),
(18, 'Ilham Effendy, SE', '198509082025211040', 'Pengelola Anggaran', 'Ilham Effendy.jpg', 'ilhameffendy@pu.go.id', '$2y$10$YELDic8FJFrQzSsG/ktWpedak1GuXXiZULFyCsp3QvERZtXVJjW3K', '2025-10-30 06:42:28'),
(19, 'Muh. Idris, S.Sos', '198204042025211051', 'Penata Layanan Operasional', 'Muh. Idris.jpg', 'muhidris@pu.go.id', '$2y$10$5hL5KAnDsZVRJX8/AV1/seg4dTyKQBUZzmPl/pLd77WibwMB1Z23O', '2025-10-30 06:43:09'),
(20, 'Amrullah Basri Paembonan, S.AP', '198810082025211037', 'Penata Layanan Operasional', 'Amrullah BP.jpg', 'amrullahbasrip@pu.go.id', '$2y$10$jiX1TuV4O//il15KTDXXIuJw7fil.VCRCt18tD0ovQiBEK1GXumTy', '2025-10-30 06:43:48'),
(21, 'Teddy Akhmad Fadillah, S.Kom', '198101062025211029', 'Analis Sumber Daya Manusia Aparatur Ahli Pertama', 'Teddy Akhmad Fadillah.jpg', 'teddyakhmadfadillah@pu.go.id', '$2y$10$DEA2ZJQWirANnDTobt/lIusAYor168yuiBsgU2iESpf/RUtuSRZTa', '2025-10-30 06:44:23'),
(22, 'Andi Diah Permata Wulan, ST', '198601032025212031', 'Analis Pengembangan Kompetensi Ahli Pertama', 'A. Diah Permata Wulan.jpg', 'andidiahpermatawulan@pu.go.id', '$2y$10$8uFfqbDpopIPORqJKSIuCOg1kfh0/dsszkqSPlLEmB2lggN68Xmxe', '2025-10-30 06:48:33'),
(23, 'Antonius Kala Lino, ST', '198704142025211048', 'Penata Layanan Operasional', 'Antonius Kala_ Lino.jpg', 'antoniuskalalino@pu.go.id', '$2y$10$LxkPcgu9i/0gFlYspI3vvuebaZ49pwr2rWnBfyLyefpWUgpDGW3FO', '2025-10-30 06:49:12'),
(24, 'Rusyandi', '197805172025211032', 'Operator Layanan Operasional', 'Rusyandi.jpg', 'rusyandi01@pu.go.id', '$2y$10$ytWlirqdu4HuWTMt9yd2eOd6TFG8L3pNeVEvvBQYHAGcWEhvXtZ/K', '2025-10-30 06:49:56'),
(25, 'Jumakri, SE', '197803182025211025', 'Penata Layanan Operasional', 'Jumakri.jpg', 'jumakri@pu.go.id', '$2y$10$.ErhytUib4osRomGZDRfWecE/iAnHruGep7maoekBO8.FQ6/jTUPq', '2025-10-30 06:50:31'),
(26, 'Benyamin T, SE', '198103292025211018', 'Penata Layanan Operasional', 'Benyamin.jpg', 'benyamint@pu.go.id', '$2y$10$nfvXd9b5suaYBefkk.4sNO4Hfvz02zblrNf4ZgkFHchM1eY9dCUdu', '2025-10-30 06:51:07'),
(27, 'Erwin Setyawan, SE', '197512022025211016', 'Penata Layanan Operasional', 'Erwin Setyawan.jpg', 'erwinsetyawan@pu.go.id', '$2y$10$CNvU932DDqt7m86vSLgWe.TPihcSEqj5NWdhpP2iyV.0sC5x4OaDm', '2025-10-30 06:51:44'),
(28, 'Amiruddin', '197702182025211012', 'Operator Layanan Operasional', 'Amiruddin.jpg', 'amiruddin01@pu.go.id', '$2y$10$dQ0/dIEnKWb4oj/DUB2E6OgSYYrZi45xYiBUZ2AbdbG6Pj/qQtsNi', '2025-10-30 06:52:18'),
(29, 'Yohanis Belo Pagiu', '197012212025211010', 'Operator Layanan Operasional', 'Yohanis Belo.jpg', 'yohanisbelopagiu01@pu.go.id', '$2y$10$uENEptgPH8jLAv.vWWIeHu9KE.N95mBGO5VlJveFv.9Ugxp9H/r0u', '2025-10-30 06:52:56'),
(30, 'Hamzah Nur', '197110152025211011', 'Pengelola Umum Operasional', 'Hamzah Nur.jpg', 'hamzahnur01@pu.go.id', '$2y$10$KpdKCkNUx9ymzf3vHlGhYOlAW8erYMcERPdgx7tWnUtX0E5q5DCLG', '2025-10-30 06:53:40'),
(31, 'Muhammad Naim', '197501062025211008', 'Operator Layanan Operasional', 'Muh. Na_im.jpg', 'muhammadnaim01@pu.go.id', '$2y$10$maRsBex9cbE.67TlRLE1OOLXfCO7Pnn2eNySw3ob1XOfNNcNLkSK6', '2025-10-30 06:54:16'),
(32, 'Nursiyah', '196907072025212010', 'Operator Layanan Operasional', 'Nursiyah.jpg', 'nursiyah01@pu.go.id', '$2y$10$4VbJBTt3SJU3xgBHLrzpkO4x6Llm0l9oPUZ9ZfwUAodMj9cNR0Es.', '2025-10-30 06:54:49'),
(33, 'Abd. Rahman', '198208122025211044', 'Operator Layanan Operasional', '1763358624_691ab7a0cd397.jpg', 'abdrahman@pu.go.id', '$2y$10$h3HzANzxfr2xDvCK3CMl6OMhBVNLDgUfGixRZM5KJxhgmY.HhL1yC', '2025-10-30 07:14:49'),
(34, 'Widyanto Hendro Saputro, ST, M.Si', '19740612200812100', 'Kepala Balai', 'default.jpg', 'widyantohendros01@pu.go.id', '$2y$10$TcE.Z101qMZ.IHBI38d2quJ39lE28BD9JDaGwJDrLybNZLOtwHG3W', '2025-11-10 01:50:29');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pelatihan`
--

CREATE TABLE `pelatihan` (
  `id_pelatihan` int(11) NOT NULL,
  `jenis_pelatihan` varchar(100) NOT NULL,
  `bidang_pelatihan` varchar(150) NOT NULL,
  `bidang_pekerjaan` varchar(150) NOT NULL,
  `nama_pelatihan` varchar(200) NOT NULL,
  `syarat_peserta` text NOT NULL,
  `deskripsi_pelatihan` text NOT NULL,
  `tujuan_pelatihan` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengaduan`
--

CREATE TABLE `pengaduan` (
  `id` int(11) NOT NULL,
  `nip` varchar(50) NOT NULL,
  `jenis_laporan` varchar(100) NOT NULL,
  `jenis_laporan_custom` varchar(255) DEFAULT NULL,
  `tanggal_kejadian` date NOT NULL,
  `keterangan` text DEFAULT NULL,
  `bukti` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `alasan_penolakan` text DEFAULT NULL,
  `tanggal_pengaduan` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengaduan`
--

INSERT INTO `pengaduan` (`id`, `nip`, `jenis_laporan`, `jenis_laporan_custom`, `tanggal_kejadian`, `keterangan`, `bukti`, `status`, `alasan_penolakan`, `tanggal_pengaduan`) VALUES
(1, '198208122025211044', 'Lupa Absen Masuk', '', '2025-10-11', 'karena ada tugas yang harus saya kerjakan', NULL, 'pending', NULL, '2025-11-14 06:53:04'),
(2, '198208122025211044', 'Lupa Absen Masuk', '', '2025-10-11', 'karena ada tugas yang harus saya kerjakan', NULL, 'approved', NULL, '2025-11-14 06:53:23'),
(3, '196907072025212010', 'Lupa Absen Masuk', '', '2025-12-12', 'lupa karena ada kegiatan lain', NULL, 'rejected', 'alasan tidak dapat diterima', '2025-11-14 08:08:17'),
(4, '196907072025212010', 'Lupa Absen Masuk', '', '2025-12-12', 'coba', NULL, 'pending', NULL, '2025-11-24 01:01:38'),
(5, '196907072025212010', 'Lupa Absen Masuk', '', '2025-12-12', 'coba', NULL, 'pending', NULL, '2025-11-24 01:07:30'),
(6, '196907072025212010', 'Lupa Absen Masuk', '', '2025-12-12', 'coba', NULL, 'pending', NULL, '2025-11-24 01:08:14'),
(7, '196907072025212010', 'Lupa Absen Masuk', '', '2025-12-12', 'coba', '1763946526_196907072025212010_a1e89296.png', 'pending', NULL, '2025-11-24 01:08:46'),
(8, '196907072025212010', 'Lupa Absen Masuk', '', '2025-12-12', 'coba', NULL, 'pending', NULL, '2025-11-24 01:09:12'),
(9, '196907072025212010', 'Lupa Absen Pulang', '', '2025-12-13', 'coba dlu', NULL, 'pending', NULL, '2025-11-24 01:11:04'),
(10, '196907072025212010', 'Lupa Absen Masuk', '', '2010-10-10', 'tes lagi', NULL, 'pending', NULL, '2025-11-24 01:12:00'),
(11, '196907072025212010', 'Lupa Absen Pulang', '', '2001-01-01', 'coba lagi', NULL, 'pending', NULL, '2025-11-24 01:18:06'),
(12, '196907072025212010', 'Lupa Absen Pulang', '', '2010-10-10', 'tes terakhir', NULL, 'pending', NULL, '2025-11-24 01:22:05'),
(13, '196907072025212010', 'Lupa Absen Pulang', '', '2010-10-10', 'tes terakhir', NULL, 'approved', NULL, '2025-11-24 01:23:17'),
(14, '196907072025212010', 'Lupa Absen Masuk', '', '2025-02-05', 'percobaan', NULL, 'rejected', 'tidak ditterima', '2025-11-24 01:33:05'),
(15, '198208122025211044', 'Lupa Absen Masuk', '', '2025-12-12', 'lupa', NULL, 'approved', NULL, '2025-11-24 01:57:30');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengajar`
--

CREATE TABLE `pengajar` (
  `nip` varchar(18) NOT NULL,
  `nama_pengajar` varchar(100) NOT NULL,
  `jenis_kelamin` varchar(20) DEFAULT NULL,
  `agama` varchar(50) DEFAULT NULL,
  `pendidikan_terakhir` varchar(100) DEFAULT NULL,
  `golongan` varchar(50) DEFAULT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `email_pengajar` varchar(100) DEFAULT NULL,
  `jabatan` varchar(100) DEFAULT NULL,
  `unit_kerja` varchar(100) DEFAULT NULL,
  `instansi` varchar(100) DEFAULT NULL,
  `alamat_kantor` varchar(150) DEFAULT NULL,
  `npwp` varchar(50) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `status` enum('aktif','nonaktif') DEFAULT 'aktif',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengajar`
--

INSERT INTO `pengajar` (`nip`, `nama_pengajar`, `jenis_kelamin`, `agama`, `pendidikan_terakhir`, `golongan`, `tempat_lahir`, `tanggal_lahir`, `no_hp`, `email_pengajar`, `jabatan`, `unit_kerja`, `instansi`, `alamat_kantor`, `npwp`, `foto`, `status`, `created_at`, `updated_at`) VALUES
('000000000000000000', 'Hasna Soraya', 'Perempuan', 'ISLAM', 'Sarjana S1', 'III/A', '-', '1994-07-31', '081380532720', 'Sorayahasna1as@pu.go.id', 'Pengelola Data', 'Direktorat Jenderal Sumber Daya Air', 'Balai Teknik Irigasi', 'Jl. Cut Mutia, RT.002/RW.025, Margahayu, Kec. Bekasi Tim., Kota Bks, Jawa Barat 17113', '81.100.796.2-432.000', '', 'aktif', '2025-10-23 06:40:08', '2025-10-23 06:40:08'),
('000000000000000001', 'Ir. Djito, Sp.1', 'Laki-laki', 'ISLAM', 'Magister S2', 'IV', 'Nganjuk, Jawa TImur', '1958-10-01', '08155128921', 'djito1958@gmail.com', 'Fasilitator / Pengajar / Narasumber', '-', '-', '-', '660711433619000', '', 'aktif', '2025-10-31 07:29:27', '2025-10-31 07:29:27'),
('000000000000000003', 'Ir. Tasripin Sartiyono, M.T.', 'Laki-laki', 'ISLAM', 'Magister S2', 'IV/E', 'Demak', '1959-09-08', '0811857211', 'sartiyonotas@gmail.com', 'Praktisi Bidang Jalan', '-', '-', '-', '698557600009000', '', 'aktif', '2025-10-31 08:15:51', '2025-10-31 08:15:51'),
('110024624', 'Bistok Sigalingging, M.Sc', 'Laki-laki', 'KRISTEN KATOLIK', 'Magister S2', 'IV/E', 'Panguruan', '1955-07-03', '0817794545', 'bistoksigalingging@yahoo.co.uk', 'Praktisi', 'Ditjen Sumber Daya Air', 'Kementerian PU', 'Jl.Pattimura 20 Jakarta', '110024624', '1763520541_Screenshot (1526).png', 'aktif', '2025-10-31 08:18:37', '2025-11-19 02:49:01'),
('195408201984101001', 'Rizal Siregar, M.Sc', 'Laki-laki', 'ISLAM', 'Magister S2', 'IV/E', '-', '1954-08-20', '08121063865', 'santyrizal@yahoo.com', 'Praktisi', 'BPSDM', 'Kementerian PU', '-', '497014746411000', '', 'aktif', '2025-10-31 08:46:19', '2025-10-31 08:46:19'),
('1961092419940210', 'Dr. Muhammad Idris, MT', 'Laki-laki', 'ISLAM', 'Doctor S3', 'IV/B', 'Stabu(Sumut)', '1961-09-24', '082262663811', 'idrisloebis@gmail.com', 'Fungsional Perekayasa Ahli Madya', 'Subdit KKJJ - Direktorat Bintek Jalan dan Jembatan, Ditjen Bina Marga', 'Kementerian Pekerjaan Umum', 'Jln. Pattimura 20, Jakarta Selatan\r\nJln. A.H. Nasution 264 Bandung 40294', '09.726.750.4-429.000', '', 'aktif', '2025-10-31 06:38:00', '2025-10-31 06:38:00'),
('196312291993121001', 'Ir. Achmad Subki, M.T.', 'Laki-laki', 'ISLAM', 'Magister S2', 'IV/D', 'Pamekasan', '1963-12-29', '08111556005', 'Subki2.ma@gmail.com', 'Praktisi', 'Badan Pengembangan Sumber Daya Manusia', 'Kementerian Pekerjaan Umum', 'Jl. Pattimura Nomor 20', '257502930416000', '', 'aktif', '2025-10-31 07:41:36', '2025-10-31 07:41:36'),
('196511181998031001', 'Sumarjono, S.T., MT', 'Laki-laki', 'ISLAM', 'Magister S2', 'IV/B', 'Tanjung Karang', '1965-11-18', '081265065034', 'barasumarjono@gmail.com', 'Widyaiswara Ahli Madya', 'Balai Pengembangan Kompetensi PU Wilayah V Yogyakarta', 'BPSDM, Kementerian Pekerjaan Umum', 'Jl. Ngeksigondo No. 1-2 Prenggan kotagede Yogyakarta', '089723126541000', '', 'aktif', '2025-10-31 07:47:10', '2025-10-31 07:47:10'),
('196706191995021002', 'IR. T. Firdaus Larosa, MT', 'Laki-laki', 'KRISTEN KATOLIK', 'Magister S2', 'IV/C', 'Jakarta', '1967-06-19', '081394605838', 't.firdaus.larosa@gmail.com', 'Perekayasa Ahli Madya Balai Hidrologi dan Lingkungan Keairan, Direktorat Jenderal Sumber Daya Air, K', 'Balai Hidrologi dan Lingkungan Keairan, Bintek SDA', 'Kementerian PU', 'Jl. Ir. H. Juanda 193, Bandung, Jawa Barat', '244793972445000', '', 'aktif', '2025-10-31 08:20:14', '2025-10-31 08:20:14'),
('196806081995021001', 'Ir. Arief Rachman, ME', 'Laki-laki', 'ISLAM', 'Magister S2', 'IV/A', 'Bandung', '1968-06-08', '081219015190', 'arman_868@yahoo.com', 'Fungsional PSDA Ahli Madya', 'Direktorat Bina OP, Ditjen SDA', 'Kementerian PU', 'Jl. Pattimura No. 20 Jakarta', '72.406.279.9-421.000', '', 'aktif', '2025-10-23 06:49:50', '2025-10-23 06:49:50'),
('196809161999031003', 'Dr. Suryadarma Hasyim, S.T., M.T.', 'Laki-laki', 'ISLAM', 'Doctor S3', 'IV/C', 'Palembang', '1968-09-16', '081280935836', 'suryadhs@pu.go.id', 'Kepala Satuan Kerja BBWS Pompengan Jeneberang', 'Balai Besar Wilayah Sungai Pompengan Jeneberang', 'Ditjen Sumber Daya Air', 'Bendungan Bili-Bili No. 3 Makassar', '487756322432000', '', 'aktif', '2025-10-31 08:24:19', '2025-10-31 08:24:19'),
('196901021993032006', 'Dr. Dian Kamila, S.T., M.T.', 'Perempuan', 'ISLAM', 'Doctor S3', 'IV/B', '', '0000-00-00', '', '', 'Kepala Subdirektorat Monitoring dan Evaluasi Teknik Bidang Sumber Daya Air, Direktorat Bina Teknik S', '', '', '', '', '', 'aktif', '2025-10-31 08:16:51', '2025-10-31 08:16:51'),
('196909011997031001', 'Setyo Hardono, ST., MT', 'Laki-laki', 'ISLAM', 'Magister S2', 'IV/B', 'Banjarnegara', '1969-09-01', '08164210286', 'setyo.hardono@pusjatan.pu.go.id', 'Widyaiswara Ahli Madya', 'Badan Pengembangan Sumber Daya Manusia', 'Pusat Pengembangan Kompetensi Bina Marga, Pembiayaan Infrastruktur dan Pengembangan Infrastruktur Wi', 'Jln. Abdul Hamid, Cicaheum, Kota Bandung', '097266340429000', '', 'aktif', '2025-10-31 08:14:24', '2025-10-31 08:14:24'),
('197102031997031004', 'Dr. Rudy Febrijanto, ST.MT', 'Laki-laki', 'ISLAM', 'Doctor S3', 'IV/B', 'Bandung', '1971-02-03', '082116000635', 'rudy.febrijanto@pu.go.id', 'Widyaiswara Ahli Madya', 'Pusat Pengembangan Kompetensi Bina Marga, Pembiayaan Infrastruktur dan Pengembangan Infrastruktur Wi', 'BPSDM Kementerian PU', 'Jl. Abdul Hamid, Cicaheum, Kec. Mandalajati, Kota Bandung,\r\nJawa Barat 40195', '097251698429000', '', 'aktif', '2025-10-31 08:07:15', '2025-10-31 08:07:15'),
('197311102007101002', 'Supyan Nur, S.T', 'Laki-laki', 'ISLAM', 'Sarjana S1', 'III/C', 'CAMPAGAYA', '1973-11-10', '082150843745', 'Supyannur1973@gmail.com', 'PENATA TEKNIK', 'BBWS POMPENGAN JENEBERANG', 'Direktorat Jenderal SDA', 'JLN MONUMEN EMYSAELAN NO. 109 A MAKASSAR', '156891376807000', '', 'aktif', '2025-10-31 06:35:40', '2025-10-31 06:35:40'),
('197411022005022001', 'Dian Asri Moelyani, S.T., M.Sc', 'Perempuan', 'ISLAM', 'Magister S2', 'IV/A', 'Bandung', '1974-11-02', '081322656963', 'dian@pu.go.id', 'Kepala Subdirektorat Keselamatan dan Keamanan Jalan dan Jembatan', 'Direktorat Bina Teknik Jalan dan Jembatan', 'Kementerian Pekerjaan Umum', 'Jalan Pattimura No.20, Kebayoran Baru, Jakarta Selatan', '09.730.123.8-429.000', '', 'aktif', '2025-10-31 06:06:48', '2025-10-31 06:06:48'),
('197601222005021001', 'Nugroho Wuritomo, S.T.,M.T.', 'Laki-laki', 'ISLAM', 'Magister S2', 'IV/B', 'Semarang', '1976-01-22', '08122526706', 'wuritomo@gmail.com', 'Kepala Bidang Pengembangan Kompetensi Bina Marga', 'Pusat Pengembangan Kompetensi Bina Marga, Pembiayaan Infrastruktur dan Pengembangan Infrastruktur Wi', 'BPSDM Kementerian PU', 'Jl. Abdul Hamid Cicahem, Bandung 40193', '245166707444000', '', 'aktif', '2025-10-31 07:37:58', '2025-10-31 07:37:58'),
('197608112009111001', 'Ririn Rimawan. ST. MT', 'Laki-laki', 'ISLAM', 'Magister S2', 'IV/B', 'Cimahi', '1976-08-11', '081282881129', 'ririn.rimawan@pu.go.id', 'Perekayasa Ahli Madya', 'Balai Hidrolika dan Geoteknik Keairan', 'Direktorat Sumber Daya Air Kementerian Pekerjaan Umum', 'Jl. Ir. H. Juanda no 193 Bandung', '356253765421000', '', 'aktif', '2025-10-31 08:22:00', '2025-10-31 08:22:00'),
('197709042003121005', 'YOSI DARMAWAN ARIFIANTO, S.T., M.T.', 'Laki-laki', 'ISLAM', 'Magister S2', 'IV/C', 'Banyuwangi', '1977-09-04', '082141111212', 'yosmillenia@yahoo.com', 'WIDYAISWARA AHLI MADYA', 'BALAI PENGEMBANGAN KOMPETENSI PEKERJAAN UMUM DAN PERUMAHAN RAKYAT WILAYAH VI SURABAYA', 'BADAN PENGEMBANGAN SUMBER DAYA MANUSIA, KEMENTERIAN PEKERJAAN UMUM DAN PERUMAHAN RAKYAT', 'Jl. GAYUNG KEBONSARINO.48, GAYUNGAN,\r\nKEC.GAYUNGAN, SURABAYA', '473879419656000', '', 'aktif', '2025-10-31 08:44:28', '2025-10-31 08:44:28'),
('198209252009021001', 'Ihwan Fauzi, S.T., M.T.', 'Laki-laki', 'ISLAM', 'Magister S2', 'III/D', 'Bandung', '1982-09-25', '081573889735', 'ihwan@pu.go.id', 'Widyaiswara Ahli Muda', 'Balai Pengembangan Kompetensi PU Wilayah IV Bandung', 'BPSDM Kementerian PU', 'Jl. Jawa No.8-10 Bandung', '254576960424000', '', 'aktif', '2025-10-31 08:08:52', '2025-10-31 08:08:52'),
('198604032010121004', 'HARYO ISTIANTO, ST, M.Sc', 'Laki-laki', 'ISLAM', 'Magister S2', 'III/C', 'Yogyakarta', '1986-04-03', '082148802453', 'Haryoistianto@pu.go.id', 'Pengelola SDA ahli Muda', '', 'Ditjen SDA , Kementerian PU', 'Jl. Cut Mutia, RT.002/RW.025, Margahayu, Kec. Bekasi Tim.', '35.967.684.8-652.000', '', 'aktif', '2025-10-23 06:44:30', '2025-10-23 06:44:30'),
('198710032010121001', 'Asep Hilman Rosadi S.T, M.T', 'Laki-laki', 'ISLAM', 'Magister S2', 'III/C', 'Garut', '1987-10-03', '082273378374', 'hilmanasep@pu.go.id', 'Widyaiswara Ahli Muda', 'Pusat Pengembangan Kompetensi Bina Marga, Pembiayaan Infrastruktur dan Pengembangan Infrastruktur Wi', 'BPSDM, Kementerian PU', 'Jl. Abdul Hamid Cicahem, Bandung 40193', '595493552443000', '', 'aktif', '2025-10-31 08:10:26', '2025-10-31 08:10:26'),
('198710092014022004', 'NIRWANI NASRULLAH', 'Perempuan', 'ISLAM', 'Sarjana S1', 'III/C', 'TAKALAR', '1987-10-09', '082192874402', 'nirwani.nasrullah@pu.go.id', 'Pengelola Sumber Daya Air Ahli Muda', 'BBWS POMPENGAN JENEBERANG', 'Direktorat Jenderal SDA', 'JL. MONUMEN EMYSAELAN NO. 109 A MAKASSAR', '66.923.634.1-807.000', '', 'aktif', '2025-10-27 06:01:03', '2025-10-27 06:01:03'),
('198712182010121004', 'Alfian Najib Anshori, S.T., M.Sc.', 'Laki-laki', 'ISLAM', 'Magister S2', 'III/B', 'Klaten', '1987-12-18', '085647152626', 'alfian.najib@pu.go.id', 'Widyaiswara Ahli Pertama', 'Balai Pengembangan Kompetensi PU Wilayah V Yogyakarta', 'BPSDM, Kementerian PU', 'Jl. Ngeksigondo No. 1-2 Prenggan kotagede Yogyakarta', '359113453525000', '', 'aktif', '2025-10-31 07:45:07', '2025-10-31 07:45:07'),
('198812212018032001', 'Swary Aristi, S.T', 'Perempuan', 'ISLAM', 'Sarjana S1', 'III/B', 'Salo', '1988-12-21', '082384417959', 'Swaryaristi.sa@gmail.com', 'Pengelola Sumber Daya Air Ahli Pertama', 'Balai Teknik Irigasi', 'Direktorat Jenderal SDA, Kementerian Pekerjaan Umum', 'Jl. Cut Mutia, RT.002/RW.025, Margahayu, Kecamatan Bekasi Timur, Kota Bekasi, Jawa Barat', '554874420216000 / 1471096112880002', '', 'aktif', '2025-10-23 06:46:50', '2025-10-23 06:46:50'),
('199111022022031005', 'Nofritandia, S.T.', 'Perempuan', 'ISLAM', 'Sarjana S1', 'III/A', 'Salido', '1991-11-02', '085274388660', 'nofritandia@pu.go.id', 'Pengelola Sumber Daya Air Ahli Pertama', 'Balai Teknik Irigasi', 'Kementerian Pekerjaan Umum', 'Jl. Cut Mutia, RT.002/RW.025, Margahayu, Kecamatan\r\nBekasi Timur, Kota Bekasi, Jawa Barat', '800784639201000', '', 'aktif', '2025-10-31 07:32:38', '2025-10-31 07:32:38'),
('199306192022031008', 'WIDI LESMANA, S.Pd,M.Pd', 'Laki-laki', 'ISLAM', 'Magister S2', 'III/B', 'Cilacap', '1993-06-19', '089648014547', 'Widilesmana19@pu.go.id', 'Widyaiswara Ahli Pertama', 'BPSDM Kementerian PU', 'Pusbangkom SDA, CK dan Prasana Strategis', 'Jl, Abd. Hamid, Bandung', '953753209542000', '', 'aktif', '2025-10-23 06:42:26', '2025-10-23 06:42:26'),
('199512122022031006', 'Muhammad Rizki Pratomo', 'Laki-laki', 'ISLAM', 'Sarjana S1', 'III/A', 'Subang', '1995-12-12', '082226677702', 'rizkipratomo@pu.go.id', 'Penata Kelola Jalan dan Jembatan Ahli Pertama', 'Direktorat Bina Teknik Jalan dan Jembatan', 'Kementerian Pekerjaan Umum', 'Jalan Pattimura No. 20, Jakarta Selatan', '868046079429000', '', 'aktif', '2025-10-31 06:25:58', '2025-10-31 06:25:58'),
('199609252020121005', 'M Arief Jamalludin, S.Tr.T', 'Laki-laki', 'ISLAM', 'Sarjana Terapan D4', 'III/B', 'Bekasi', '1996-09-25', '089627026676', 'm.jamalludin@pu.go.id', 'Ketua Tim Layanan Teknis / PNS', 'Balai Teknik Irgasi', 'Kementerian Pekerjaan Umum', 'Jl. Cut Meutia, Bekasi', '938935277432000', '1764746248_Hasbiah Syam.jpg', 'aktif', '2025-10-31 08:48:05', '2025-12-03 07:17:28');

-- --------------------------------------------------------

--
-- Struktur dari tabel `penilaian`
--

CREATE TABLE `penilaian` (
  `id_penilaian` int(11) NOT NULL,
  `nip` varchar(30) NOT NULL,
  `bulan` varchar(20) NOT NULL,
  `tahun` year(4) NOT NULL,
  `jumlah_hari_efektif` int(11) DEFAULT 0,
  `jumlah_hari_kerja` int(11) DEFAULT 0,
  `lupa_absen` int(11) DEFAULT 0,
  `nilai_kedisiplinan` decimal(5,2) DEFAULT 0.00,
  `kinerja` decimal(5,2) DEFAULT 0.00,
  `sikap` decimal(5,2) DEFAULT 0.00,
  `kepemimpinan` decimal(5,2) DEFAULT 0.00,
  `loyalitas` decimal(5,2) DEFAULT 0.00,
  `it` decimal(5,2) DEFAULT 0.00,
  `masukan_atasan` text DEFAULT NULL,
  `total_nilai` decimal(5,2) GENERATED ALWAYS AS (`nilai_kedisiplinan` + `kinerja` + `sikap` + `kepemimpinan` + `loyalitas` + `it`) STORED,
  `rata_rata` decimal(5,2) GENERATED ALWAYS AS ((`nilai_kedisiplinan` + `kinerja` + `sikap` + `kepemimpinan` + `loyalitas` + `it`) / 6) STORED,
  `tanggal_input` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `penilaian`
--

INSERT INTO `penilaian` (`id_penilaian`, `nip`, `bulan`, `tahun`, `jumlah_hari_efektif`, `jumlah_hari_kerja`, `lupa_absen`, `nilai_kedisiplinan`, `kinerja`, `sikap`, `kepemimpinan`, `loyalitas`, `it`, `masukan_atasan`, `tanggal_input`) VALUES
(3, '198208122025211044', 'Januari', '2025', 20, 19, 1, 90.00, 85.00, 85.00, 85.00, 85.00, 85.00, 'sudah baik', '2025-11-07 03:13:11'),
(4, '198208122025211044', 'Februari', '2025', 212, 195, 17, 83.96, 85.00, 85.00, 85.00, 85.00, 85.00, NULL, '2025-11-07 03:14:04'),
(5, '198208122025211044', 'Maret', '2025', 212, 203, 9, 91.51, 80.00, 85.00, 88.00, 83.00, 80.00, 'percobaan dulu', '2025-11-07 04:29:23'),
(6, '198208122025211044', 'April', '2025', 20, 19, 1, 90.00, 80.00, 80.00, 80.00, 80.00, 80.00, 'Sudah Baik, Tingkatkan', '2025-11-17 04:02:10'),
(7, '197702182025211012', 'Januari', '2025', 20, 18, 2, 80.00, 80.00, 80.00, 80.00, 80.00, 80.00, '-', '2025-11-21 07:42:04'),
(8, '198208122025211044', 'Mei', '2025', 20, 18, 2, 80.00, 80.00, 80.00, 80.00, 80.00, 80.00, 'Sudah Baik, Harap skillnya dikembangkan', '2025-11-22 13:36:02'),
(9, '198208122025211044', 'Juni', '2025', 20, 17, 3, 70.00, 60.00, 60.00, 60.00, 70.00, 50.00, 'coba', '2025-11-24 01:55:40'),
(10, '197007052007011007', 'Januari', '2025', 19, 19, 0, 100.00, 65.00, 75.00, 70.00, 75.00, 50.00, 'Tolong dipahami lagi tupoksinya', '2025-11-24 02:02:39');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL DEFAULT '',
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','pengajar','karyawan') NOT NULL DEFAULT 'karyawan',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `password`, `role`, `created_at`) VALUES
(3, 'Admin Utama', 'admin@example.com', '$2y$10$BGuBaviFVL84NJ/hS4htsOcwF1SW9ihTNqSSl.bjdQC1dT0Zn16He', 'admin', '2025-10-09 00:03:23'),
(4, 'Karyawan Satu', 'pegawai@example.com', '$2y$10$BGuBaviFVL84NJ/hS4htsOcwF1SW9ihTNqSSl.bjdQC1dT0Zn16He', 'karyawan', '2025-10-09 00:03:23'),
(5, 'admin_pengajar', 'bapekom8mks@gmail.com', '$2y$10$6vSImP.O56ZOUZ9Rsvc3fuN7PH8af6hMmD6BzcF68HmlVE7AgHy5a', 'pengajar', '2025-11-18 07:31:23');

-- --------------------------------------------------------

--
-- Struktur dari tabel `wilayah`
--

CREATE TABLE `wilayah` (
  `id` int(11) NOT NULL,
  `nama_wilayah` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `wilayah`
--

INSERT INTO `wilayah` (`id`, `nama_wilayah`) VALUES
(1, 'WILAYAH KERJA SULAWESI SELATAN'),
(2, 'WILAYAH KERJA SULAWESI BARAT'),
(3, 'WILAYAH KERJA SULAWESI TENGAH'),
(4, 'WILAYAH KERJA SULAWESI UTARA'),
(5, 'WILAYAH KERJA SULAWESI TENGGARA'),
(6, 'WILAYAH KERJA GORONTALO'),
(7, 'WILAYAH KERJA MALUKU UTARA');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `dinas`
--
ALTER TABLE `dinas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wilayah_id` (`wilayah_id`);

--
-- Indeks untuk tabel `identifikasi_pelatihan`
--
ALTER TABLE `identifikasi_pelatihan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dinas_id` (`dinas_id`);

--
-- Indeks untuk tabel `mitigapro_contents`
--
ALTER TABLE `mitigapro_contents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_id` (`menu_id`);

--
-- Indeks untuk tabel `mitigapro_handlers`
--
ALTER TABLE `mitigapro_handlers`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `mitigapro_handler_menu`
--
ALTER TABLE `mitigapro_handler_menu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `handler_id` (`handler_id`),
  ADD KEY `menu_id` (`menu_id`);

--
-- Indeks untuk tabel `mitigapro_menus`
--
ALTER TABLE `mitigapro_menus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indeks untuk tabel `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id_pegawai`),
  ADD UNIQUE KEY `nip` (`nip`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `pelatihan`
--
ALTER TABLE `pelatihan`
  ADD PRIMARY KEY (`id_pelatihan`);

--
-- Indeks untuk tabel `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pengajar`
--
ALTER TABLE `pengajar`
  ADD PRIMARY KEY (`nip`);

--
-- Indeks untuk tabel `penilaian`
--
ALTER TABLE `penilaian`
  ADD PRIMARY KEY (`id_penilaian`),
  ADD KEY `nip` (`nip`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeks untuk tabel `wilayah`
--
ALTER TABLE `wilayah`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `dinas`
--
ALTER TABLE `dinas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT untuk tabel `identifikasi_pelatihan`
--
ALTER TABLE `identifikasi_pelatihan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=478;

--
-- AUTO_INCREMENT untuk tabel `mitigapro_contents`
--
ALTER TABLE `mitigapro_contents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `mitigapro_handlers`
--
ALTER TABLE `mitigapro_handlers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `mitigapro_handler_menu`
--
ALTER TABLE `mitigapro_handler_menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `mitigapro_menus`
--
ALTER TABLE `mitigapro_menus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id_pegawai` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT untuk tabel `pelatihan`
--
ALTER TABLE `pelatihan`
  MODIFY `id_pelatihan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pengaduan`
--
ALTER TABLE `pengaduan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT untuk tabel `penilaian`
--
ALTER TABLE `penilaian`
  MODIFY `id_penilaian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `wilayah`
--
ALTER TABLE `wilayah`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `dinas`
--
ALTER TABLE `dinas`
  ADD CONSTRAINT `dinas_ibfk_1` FOREIGN KEY (`wilayah_id`) REFERENCES `wilayah` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `identifikasi_pelatihan`
--
ALTER TABLE `identifikasi_pelatihan`
  ADD CONSTRAINT `identifikasi_pelatihan_ibfk_1` FOREIGN KEY (`dinas_id`) REFERENCES `dinas` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mitigapro_contents`
--
ALTER TABLE `mitigapro_contents`
  ADD CONSTRAINT `mitigapro_contents_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `mitigapro_menus` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `mitigapro_handler_menu`
--
ALTER TABLE `mitigapro_handler_menu`
  ADD CONSTRAINT `mitigapro_handler_menu_ibfk_1` FOREIGN KEY (`handler_id`) REFERENCES `mitigapro_handlers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `mitigapro_handler_menu_ibfk_2` FOREIGN KEY (`menu_id`) REFERENCES `mitigapro_menus` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `penilaian`
--
ALTER TABLE `penilaian`
  ADD CONSTRAINT `penilaian_ibfk_1` FOREIGN KEY (`nip`) REFERENCES `pegawai` (`nip`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
