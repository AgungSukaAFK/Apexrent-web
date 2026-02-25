-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2025 at 08:28 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_jejaka`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_admin`
--

CREATE TABLE `tb_admin` (
  `id_admin` int(11) NOT NULL,
  `usrnm_admin` varchar(100) NOT NULL,
  `pw_admin` varchar(100) NOT NULL,
  `nm_admin` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_admin`
--

INSERT INTO `tb_admin` (`id_admin`, `usrnm_admin`, `pw_admin`, `nm_admin`) VALUES
(1, 'admin', 'admin', 'Admin'),
(2, 'ferdi adm', 'ferdi', 'ferdi adm');

-- --------------------------------------------------------

--
-- Table structure for table `tb_detail_sewa`
--

CREATE TABLE `tb_detail_sewa` (
  `id_detail_sewa` int(11) NOT NULL,
  `id_sewa` int(11) NOT NULL,
  `nm_item` varchar(150) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `tot_harga` int(11) NOT NULL,
  `status_item` enum('Bagus','Rusak') NOT NULL DEFAULT 'Bagus',
  `kembali` int(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_detail_sewa`
--

INSERT INTO `tb_detail_sewa` (`id_detail_sewa`, `id_sewa`, `nm_item`, `jumlah`, `tot_harga`, `status_item`, `kembali`) VALUES
(36, 6317429, '45-REI', 1, 15000, 'Bagus', 1),
(37, 15062438, '45-Tenda Dome Compass 2-3', 1, 35000, 'Bagus', 1),
(38, 10425987, '45-Tenda Dome Compass 2-3', 1, 35000, 'Bagus', 1),
(39, 45892670, '45-Tenda Dome Compass 2-3', 1, 35000, 'Bagus', 1),
(40, 30197254, '45-REI', 1, 15000, 'Bagus', 1),
(41, 89230674, '42-Tenda Dome Quechua 2-3', 1, 35000, 'Bagus', 1),
(42, 96175428, '15-Kompo Mawar', 1, 15000, 'Bagus', 0),
(43, 84961035, '45-AREI 60L', 1, 15000, 'Bagus', 0),
(44, 84961035, '42-Tenda Dome Quechua 2-3', 1, 35000, 'Bagus', 0),
(45, 5163482, '73-Eiger Rhinos 60L', 1, 20000, 'Bagus', 1),
(46, 97413806, '73-Eiger Rhinos 60L', 1, 20000, 'Bagus', 0),
(47, 2831645, '47-Lampu Sorot', 1, 25000, 'Bagus', 0),
(48, 20987135, '42-Tenda Dome Quechua 2-3', 1, 35000, 'Bagus', 0),
(49, 31857692, '61-Sleeping Bag Polar', 1, 8000, 'Bagus', 0),
(50, 91083524, '76-Lampu Tenda', 3, 30000, 'Bagus', 0),
(51, 41567092, '36-Tenda Dome Great Outdoor 3-4', 1, 40000, 'Bagus', 1),
(52, 69147023, '40-Carrier Eiger', 1, 25000, 'Bagus', 1),
(53, 96015387, '96-Kompor Koper', 2, 50000, 'Bagus', 0),
(54, 36497105, '40-Carrier Eiger', 3, 75000, 'Bagus', 0),
(55, 25784039, '61-Sleeping Bag Polar', 5, 40000, 'Bagus', 0),
(56, 23756490, '42-Tenda Dome Quechua 2-3', 5, 175000, 'Bagus', 0),
(57, 29183570, '36-Tenda Dome Great Outdoor 3-4', 1, 40000, 'Bagus', 0),
(58, 29183570, '42-Tenda Dome Quechua 2-3', 1, 35000, 'Bagus', 0),
(59, 29183570, '45-Tenda Dome Compass 2-3', 3, 105000, 'Bagus', 0),
(60, 28305794, '61-Sleeping Bag Polar', 1, 8000, 'Bagus', 0),
(61, 87231064, '45-AREI 60L', 2, 30000, 'Bagus', 0),
(62, 62794158, '45-AREI 60L', 3, 45000, 'Bagus', 0),
(63, 62794158, '45-Tenda Dome Compass 2-3', 1, 35000, 'Bagus', 0),
(64, 62794158, '15-Kompo Mawar', 1, 15000, 'Bagus', 0),
(65, 90483561, '76-Lampu Tenda', 1, 10000, 'Bagus', 0),
(66, 23487056, '73-Eiger Rhinos 60L', 1, 20000, 'Bagus', 0),
(67, 10583246, '73-Eiger Rhinos 60L', 1, 20000, 'Bagus', 0),
(68, 10583246, '42-Tenda Dome Quechua 2-3', 1, 35000, 'Bagus', 0),
(69, 10583246, '15-Kompo Mawar', 1, 15000, 'Bagus', 0),
(70, 10583246, '15-Kompor Kotak', 1, 10000, 'Bagus', 0),
(71, 43267189, '45-AREI 60L', 1, 15000, 'Bagus', 0),
(72, 50428369, '42-Tenda Dome Quechua 2-3', 1, 35000, 'Bagus', 0),
(73, 5279638, '45-AREI 60L', 1, 15000, 'Bagus', 0),
(74, 38045129, '15-Kompor Kotak', 1, 10000, 'Bagus', 0),
(75, 69840127, '06-Tenda Dome Artventure 4', 1, 100000, 'Bagus', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tb_items`
--

CREATE TABLE `tb_items` (
  `id_item` int(11) NOT NULL,
  `nm_item` varchar(100) NOT NULL,
  `brand_item` varchar(50) NOT NULL,
  `cat_item` varchar(50) NOT NULL,
  `prc_item` int(11) NOT NULL,
  `stk_item` int(11) NOT NULL,
  `desc_item` text NOT NULL,
  `img_item` varchar(250) DEFAULT 'default.png'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_items`
--

INSERT INTO `tb_items` (`id_item`, `nm_item`, `brand_item`, `cat_item`, `prc_item`, `stk_item`, `desc_item`, `img_item`) VALUES
(1, '42-Tenda Dome Quechua 2-3', 'Quechua MH 100 Fiber', 'Tenda', 35000, 4, 'Tenda Dome dengan kapasitas 2-3 orang', 'tenda.png'),
(2, '45-Tenda Dome Compass 2-3', 'Compass LWY Alloy', 'Tenda', 35000, 96, 'Tenda dengan Brand Compass LWY Alloy dan juga berkapasitas 2-3 Orang', 'Screenshot_20230116_115638.png'),
(3, '36-Tenda Dome Great Outdoor 3-4', 'Great Outdoor NSM 4.0', 'Tenda', 40000, 19, 'Tenda dengan Merk Great Outdoor NSM 4.0 dan berkapasitas 3-4 orang', 'tendagreatoutdoor3-4.png'),
(4, '45-AREI 60L', 'Rei', 'Carrier', 15000, 0, 'Carrier dengan kapasitas 60 L', 'carrier.png'),
(5, '15-Kompor Kotak', 'Custom by Jejaka Outdoor', 'Peralatan Masak', 10000, 8, 'Kompor dengan bentuk kotak kecil portable', 'kompor.png'),
(6, '61-Sleeping Bag Polar', 'Custom by Jejaka', 'Peralatan Tidur', 8000, 8, 'Sleeping Bag dengan bahan yang halus dan nyaman dari dingin', 'Screenshot_2023-01-30_092030.png'),
(7, '60-Head Lamp', 'Great Outdoor', 'Alat Penerangan', 8000, 13, 'Headlamp', 'headlamp.jpg\r\n'),
(8, '13-Flysheet 3x3 M', 'Custom by Jejaka', 'Survival Tools', 10000, 15, 'Flysheet sebagai bahan tambahan untuk tenda', 'default.png'),
(9, '05-Tracking Pool', 'Eiger', 'Peralatan Tracking', 15000, 5, 'Tracking Pool untuk tambahan alat pendakian merk Eiger', 'default.png'),
(10, '65-Hammock', 'Custom by Jejaka', 'Alat Tambahan', 10000, 10, 'Hammock untuk alat tambahan untuk bersantai di pohon', 'default.png'),
(11, '15-Kompo Mawar', 'Custom by Jejaka', 'Peralatan Masak', 15000, 17, 'Kompor Portable dengan bentuk seperti bunga mawar', 'Screenshot_2023-01-30_091638.png'),
(12, '96-Kompor Koper', 'Custom by Jejaka', 'Peralatan Masak', 25000, 13, 'Kompor Portable dengan ukuran cukup besar bisa digunakan untuk masak porsi banyak', 'Screenshot_2023-01-30_091822.png'),
(13, '76-Matras Spoon', 'Custom by Jejaka', 'Peralatan Tidur', 4000, 100, 'Matras yang memiliki bahan spoon', 'matras.jpg'),
(14, '02-Matras Aluminium Foil uk 180-150cm', 'Custom by Jejaka', 'Peralatan Tidur', 10000, 10, 'Matras dengan bahan aluminium foil dengan ukuran 180 x 150 cm', 'foil.jpg'),
(15, '68-Sunature 60L', 'Sunature', 'Carrier', 15000, 5, 'Tas Carrier untuk mendaki gunung dengan kapasitas 60L', 'Screenshot_2023-01-30_090724.png'),
(16, '73-Eiger Rhinos 60L', 'Eiger', 'Carrier', 20000, 0, 'Tas Carrier brand Eiger dengan kapasitas 60L', 'Screenshot_2023-01-30_090920.png'),
(17, '47-Lampu Sorot', 'Taffware', 'Alat Penerangan', 25000, 3, 'Lampu sorot portable menggunakan baterai untuk camping dengan intensitas cahaya yang cukup memadai', 'senter.jpg'),
(18, '76-Lampu Tenda', 'Custom by Jejaka', 'Alat Penerangan', 10000, 21, 'Lampu portable dengan baterai sebagai catu daya serta penerangan yang cukup untuk 1 malam camp', 'lamputenda.png'),
(19, '18-Flysheet 3x4m', 'Custom by Jejaka', 'Survival Tools', 12000, 5, 'Seperti terpal untuk melindungi teras camping dari hujan', 'default.png'),
(20, '01-Tiang Flysheet', 'Custom by Jejaka', 'Survival Tools', 15000, 5, 'Tiang penyangga Flysheet', 'default.png'),
(21, '65-Handglove', 'Custom by Jejaka', 'Peralatan Tracking', 7000, 10, '', 'default.png'),
(22, '16-Cover Bag', 'Custom by Jejaka', 'Alat Tambahan', 5000, 15, 'Cover Tas agar tas tidak terkena air hujan', 'default.png'),
(23, '94-Meja Lipat', 'Custom by Jejaka', 'Alat Tambahan', 25000, 10, 'Meja Portable yang bisa dibongkar pasang', 'default.png'),
(24, '40-Carrier Eiger', 'Eiger', 'Carrier', 25000, 7, 'Carrier 60L Brand Eiger', 'Screenshot_2023-01-30_090413.png'),
(25, '54-Sendal Jepit Medium Rare', 'Selow', 'Alat Tambahan', 9000005, 10, 'Sendal Jepit Military Grade Carbon, tahan radiasi nuklir dan panas tinggi hingga 6000 derajat celcius.', 'default.png'),
(26, '06-Tenda Dome Artventure 4', 'Apex', 'Tenda', 100000, 14, 'Tenda dome kaps 4 person 2 layer', 'artventure 4.png'),
(27, '93-Tracking Pole', 'Nature Hike', 'Alat Tracking', 10000, 20, 'Hike & Run Track', 'tracking pole.png'),
(28, '20-Sendal Tracking', 'Apex', 'Alat Tracking', 10000, 10, 'Sendal Tracking', 'sendal.jpg'),
(29, '19-Tenda Apex Artventure 2', 'Apex', 'Tenda', 60000, 20, 'Tenda Kapasitas 2 Brand Apex Nusantara double layer', 'artventure 2.png'),
(30, '98-Sepatu Tracking Hight', 'Apex Nusantara', 'Alat Tracking', 30000, 20, 'Sepatu Tracking dari Apex Nusantara', 'sepatu hight.png'),
(31, '39-Sepatu Tracking Low', 'Apex Nusantara', 'Alat Tracking', 30000, 20, 'Sepatu Tracking Pendek', 'sepatu low.png');

-- --------------------------------------------------------

--
-- Table structure for table `tb_kategori`
--

CREATE TABLE `tb_kategori` (
  `id_kat` int(11) NOT NULL,
  `nm_kat` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_kategori`
--

INSERT INTO `tb_kategori` (`id_kat`, `nm_kat`) VALUES
(1, 'Carrier'),
(2, 'Tenda'),
(3, 'Peralatan Masak'),
(4, 'Peralatan Tidur'),
(5, 'Alat Tracking'),
(6, 'Alat Penerangan'),
(7, 'Survival Tools'),
(8, 'Alat Tambahan');

-- --------------------------------------------------------

--
-- Table structure for table `tb_sewa`
--

CREATE TABLE `tb_sewa` (
  `id_sewa` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `tanggal_sewa` date NOT NULL DEFAULT current_timestamp(),
  `tanggal_pengambilan` date DEFAULT NULL,
  `jumlah_hari` int(11) NOT NULL,
  `pengembalian` date DEFAULT NULL,
  `dikembalikan` date DEFAULT NULL,
  `status_sewa` enum('active','cancel') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_sewa`
--

INSERT INTO `tb_sewa` (`id_sewa`, `id_user`, `tanggal_sewa`, `tanggal_pengambilan`, `jumlah_hari`, `pengembalian`, `dikembalikan`, `status_sewa`) VALUES
(2831645, 1, '2023-02-03', NULL, 1, NULL, NULL, 'cancel'),
(5163482, 1, '2023-01-30', '2023-01-31', 2, '2023-02-02', NULL, 'cancel'),
(5279638, 1, '2025-11-23', NULL, 1, NULL, NULL, 'active'),
(6317429, 1, '2023-01-12', '2023-01-13', 1, '2023-01-14', NULL, 'cancel'),
(10425987, 3, '2023-01-19', NULL, 1, NULL, NULL, 'cancel'),
(10583246, 19, '2025-11-11', NULL, 2, NULL, NULL, 'cancel'),
(15062438, 1, '2023-01-13', '2023-01-14', 1, '2023-01-15', NULL, 'cancel'),
(20987135, 12, '2025-05-26', '2025-05-29', 3, '2025-06-01', NULL, 'active'),
(23487056, 19, '2025-11-11', NULL, 1, NULL, NULL, 'active'),
(23756490, 20, '2025-06-21', '2025-06-21', 1, '2025-06-22', NULL, 'cancel'),
(25784039, 14, '2025-06-03', '2025-06-03', 3, '2025-06-06', NULL, 'active'),
(28305794, 20, '2025-06-21', NULL, 1, NULL, NULL, 'active'),
(29183570, 20, '2025-06-21', NULL, 5, NULL, NULL, 'active'),
(30197254, 1, '2023-01-29', '2023-01-30', 1, '2023-01-31', NULL, 'cancel'),
(31857692, 12, '2025-05-27', '2025-05-30', 3, '2025-06-02', NULL, 'active'),
(36497105, 17, '2025-06-02', '2025-06-02', 5, '2025-06-07', NULL, 'active'),
(38045129, 1, '2025-11-23', NULL, 1, NULL, NULL, 'active'),
(41567092, 15, '2025-06-02', '2025-06-04', 2, '2025-06-06', NULL, 'cancel'),
(43267189, 19, '2025-11-12', NULL, 1, NULL, NULL, 'cancel'),
(45892670, 1, '2023-01-29', NULL, 2, NULL, NULL, 'cancel'),
(50428369, 19, '2025-11-18', '2025-11-20', 3, '2025-11-23', NULL, 'active'),
(62794158, 21, '2025-06-21', NULL, 1, NULL, NULL, 'active'),
(69147023, 15, '2025-06-02', '2025-06-02', 1, '2025-06-03', NULL, 'cancel'),
(69840127, 19, '2025-11-29', '2025-11-30', 2, '2025-12-02', NULL, 'active'),
(84961035, 1, '2023-01-30', '2023-01-31', 2, '2023-02-02', NULL, 'cancel'),
(87231064, 21, '2025-06-21', NULL, 3, NULL, NULL, 'active'),
(89230674, 1, '2022-12-22', '2022-12-23', 1, '2022-12-24', NULL, 'cancel'),
(90483561, 21, '2025-06-21', NULL, 7, NULL, NULL, 'active'),
(91083524, 12, '2025-05-27', '2025-05-30', 3, '2025-06-02', NULL, 'active'),
(96015387, 15, '2025-06-02', '2025-06-02', 2, '2025-06-04', NULL, 'cancel'),
(96175428, 1, '2023-01-30', '2023-01-31', 1, '2023-02-01', NULL, 'cancel'),
(97413806, 8, '2023-01-30', NULL, 2, NULL, NULL, 'cancel');

-- --------------------------------------------------------

--
-- Table structure for table `tb_transaksi`
--

CREATE TABLE `tb_transaksi` (
  `id_transaksi` varchar(50) NOT NULL,
  `id_sewa` int(11) NOT NULL,
  `tgl_transaksi` varchar(20) NOT NULL,
  `total_pembayaran` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `status_bayar` tinyint(1) NOT NULL DEFAULT 0,
  `bukti_pembayaran` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_transaksi`
--

INSERT INTO `tb_transaksi` (`id_transaksi`, `id_sewa`, `tgl_transaksi`, `total_pembayaran`, `id_user`, `status_bayar`, `bukti_pembayaran`) VALUES
('07541', 36497105, '2025-06-02', 375000, 17, 1, 'wenlcv.jpg'),
('10876', 69840127, '2025-11-29', 200000, 19, 3, 'Screenshot_2025-07-10_192633.png'),
('28915', 10583246, '', 160000, 19, 0, NULL),
('31526', 38045129, '', 10000, 1, 0, NULL),
('39401', 25784039, '2025-06-03', 120000, 14, 1, 'wenlcv1.jpg'),
('58067', 23756490, '2025-06-20', 175000, 20, 4, 'bg.jpg'),
('65890', 28305794, '2025-06-21', 8000, 20, 1, 'cat-1.png'),
('72391', 29183570, '2025-06-21', 900000, 20, 4, 'camping-banner.jpg'),
('76501', 90483561, '2025-06-21', 70000, 21, 1, 'cart-img-1.png'),
('89630', 50428369, '2025-11-18', 105000, 19, 1, 'png-transparent-medical-store-logo-house-medical-cross-cardiogram-pharmacy-logo-thumbnail.png'),
('91245', 62794158, '', 95000, 21, 0, NULL),
('94761', 43267189, '', 15000, 19, 0, NULL),
('97860', 5279638, '', 15000, 1, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_users`
--

CREATE TABLE `tb_users` (
  `id_user` int(11) NOT NULL,
  `fname_user` varchar(100) DEFAULT NULL,
  `usrnm_user` varchar(30) NOT NULL,
  `pw_user` varchar(250) NOT NULL,
  `email_user` varchar(50) NOT NULL,
  `nik_user` varchar(25) DEFAULT NULL,
  `addr_user` text DEFAULT NULL,
  `gnd_user` varchar(20) DEFAULT NULL,
  `tmplh_user` varchar(25) DEFAULT NULL,
  `tgl_user` varchar(15) DEFAULT '00-00-0000',
  `nohp1_user` varchar(20) DEFAULT NULL,
  `nohp2_user` varchar(20) DEFAULT NULL,
  `img_ktp` varchar(250) DEFAULT 'defaultktp.png',
  `img_kk` varchar(250) DEFAULT 'defaultkk.png',
  `img_user` varchar(250) DEFAULT 'defaultav.png',
  `type_user` varchar(15) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `valid_user` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_users`
--

INSERT INTO `tb_users` (`id_user`, `fname_user`, `usrnm_user`, `pw_user`, `email_user`, `nik_user`, `addr_user`, `gnd_user`, `tmplh_user`, `tgl_user`, `nohp1_user`, `nohp2_user`, `img_ktp`, `img_kk`, `img_user`, `type_user`, `status`, `valid_user`) VALUES
(13, 'Gajah Mada Januar', 'Maestralle25', '$2y$10$P0hi8LhhOvQHa3leqKp3meVVGqbn3bMEDVXPXq4rEL5/z1nVA4LPO', 'gmadajanuar@gmail.com', '123456789123456', 'CIkande Permai, Serang, Banten', 'Laki-laki', 'Serang', '2004-02-05', '00892742380', '009384899111', 'defaultktp.png', 'defaultkk.png', 'defaultav.png', 'enduser', 1, 1),
(14, 'Gajah Mada Januar', 'travisscott777', '$2y$10$OhU42VzB8mQ.0XiycQhQ7Ob0pJY9CrQBKlxnQMJGO7yySJmZ2zumi', 'travis777@gmail.com', '3602115201040004', 'Jakarta', 'Laki-laki', 'new york', '1986-09-14', '089670235110', '', 'ktp_14_1749123412.jpg', 'kk_14_1749128695.jpg', 'pas_foto.png', 'enduser', 1, 1),
(16, NULL, 'heavenlystar25', '$2y$10$eQjKvNfcPcLONaHBfrszf.x.N.V1uIhHG8Tle9RJJ6F5Mm0yau.i2', 'nishimiyasho25@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ktp_16_1748888964.jpg', 'defaultkk.png', 'defaultav.png', 'enduser', 1, 1),
(17, '', 'heavenlystar225', '$2y$10$..KT.M1N7VNwEM21Pt6/HuPmBUZGDfzAz5OjuE7nMi4bj8AA9lYbO', 'hckrmaddog@gmail.com', '', '', 'Choose...', '', '', '', '', 'defaultktp.png', 'defaultkk.png', 'defaultav.png', 'enduser', 1, 1),
(18, NULL, 'Gun', '$2y$10$nOniMD3XJrhOErygob7WquUcRjtrKhOG9uSNUB24jWyFI33UfjO8u', 'gungungunawan18600@gmail.com', NULL, NULL, NULL, NULL, '00-00-0000', NULL, NULL, 'defaultktp.png', 'defaultkk.png', 'defaultav.png', 'enduser', 1, 1),
(19, 'ferdian', 'ferdi', '$2y$10$ohGkuCTPuA1ubFkOVdkrVehyxXGcbxWnlt3gsCk54W6ZFyTwdep3m', 'ferdiansyahr23@gmail.com', '14022200041', 'serang', 'Laki-laki', 'serang', '1999-06-27', '085894944445', '082114248445', 'ktp_19_1762836321.png', 'kk_19_1764732078.png', 'Pas_Foto_Ferdiansyah.jpeg', 'enduser', 1, 1),
(21, NULL, 'Madaa', '$2y$10$eLAsZiFmz.2vnKOd78dN0eGZzZeUy1mdnR5JJOIdAjX1ykV2LlW9i', 'mada225@gmail.com', NULL, NULL, NULL, NULL, '00-00-0000', NULL, NULL, 'defaultktp.png', 'defaultkk.png', 'defaultav.png', 'enduser', 1, 1),
(22, NULL, 'admin', '$2y$10$EvFQqpFNtVB6LPbYDas7S.vT4S83G.3BZ.VSwFX.juLlt9NGAdoQ2', 'ferdian@gmail.com', NULL, NULL, NULL, NULL, '00-00-0000', NULL, NULL, 'defaultktp.png', 'defaultkk.png', 'defaultav.png', 'enduser', 1, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indexes for table `tb_detail_sewa`
--
ALTER TABLE `tb_detail_sewa`
  ADD PRIMARY KEY (`id_detail_sewa`);

--
-- Indexes for table `tb_items`
--
ALTER TABLE `tb_items`
  ADD PRIMARY KEY (`id_item`);

--
-- Indexes for table `tb_kategori`
--
ALTER TABLE `tb_kategori`
  ADD PRIMARY KEY (`id_kat`);

--
-- Indexes for table `tb_sewa`
--
ALTER TABLE `tb_sewa`
  ADD PRIMARY KEY (`id_sewa`);

--
-- Indexes for table `tb_transaksi`
--
ALTER TABLE `tb_transaksi`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `tb_users`
--
ALTER TABLE `tb_users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tb_detail_sewa`
--
ALTER TABLE `tb_detail_sewa`
  MODIFY `id_detail_sewa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `tb_items`
--
ALTER TABLE `tb_items`
  MODIFY `id_item` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `tb_kategori`
--
ALTER TABLE `tb_kategori`
  MODIFY `id_kat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tb_users`
--
ALTER TABLE `tb_users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
