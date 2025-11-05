-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 05, 2025 at 05:41 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `stokobatkimia`
--

-- --------------------------------------------------------

--
-- Table structure for table `bahan_kimia`
--

CREATE TABLE `bahan_kimia` (
  `id` int(11) NOT NULL,
  `nama_bahan` varchar(100) DEFAULT NULL,
  `stok` int(11) DEFAULT NULL,
  `satuan` varchar(50) DEFAULT NULL,
  `tanggal_update` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bahan_kimia`
--

INSERT INTO `bahan_kimia` (`id`, `nama_bahan`, `stok`, `satuan`, `tanggal_update`) VALUES
(1, 'formix', 20, '10kg', '2025-11-04'),
(2, 'Hydrogen Peroxide (H&#8322;O&#8322;)', 10, '2kg', '2025-11-04'),
(4, 'Acetic Acid (Asam Asetat)', 100, 'liter', '2025-11-04'),
(5, 'Caustic Soda (NaOH)', 120, 'kg', '2025-11-04'),
(9, 'Sequestering Agent', 30, 'liter', '2025-11-04');

-- --------------------------------------------------------

--
-- Table structure for table `barang_masuk`
--

CREATE TABLE `barang_masuk` (
  `id_masuk` int(11) NOT NULL,
  `keterangan_bahan` varchar(100) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barang_masuk`
--

INSERT INTO `barang_masuk` (`id_masuk`, `keterangan_bahan`, `jumlah`, `tanggal`) VALUES
(11, 'Formic Acid (Formix)', 50, '2025-10-20'),
(12, 'Acetic Acid (Asam Asetat)', 60, '2025-10-21'),
(13, 'Caustic Soda (NaOH)', 75, '2025-10-22'),
(14, 'Soda Ash (Na₂CO₃)', 100, '2025-10-23'),
(15, 'Hydrogen Peroxide (H₂O₂)', 40, '2025-10-24'),
(16, 'Urea', 100, '2025-10-25'),
(17, 'Sodium Sulphate (Glauber Salt)', 200, '2025-10-26'),
(18, 'Fixing Agent', 25, '2025-10-27'),
(19, 'Softener', 20, '2025-10-28'),
(20, 'Soaping Agent', 30, '2025-10-29');

-- --------------------------------------------------------

--
-- Table structure for table `manufaktur`
--

CREATE TABLE `manufaktur` (
  `id` int(11) NOT NULL,
  `nama_proses` varchar(100) DEFAULT NULL,
  `id_bahan` int(11) DEFAULT NULL,
  `jumlah_produksi` int(11) DEFAULT NULL,
  `tanggal` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permintaan_bahan`
--

CREATE TABLE `permintaan_bahan` (
  `bahan` int(11) NOT NULL,
  `user` int(11) NOT NULL,
  `tanggal` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `jumlah` int(11) NOT NULL,
  `status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `permintaan_bahan`
--

INSERT INTO `permintaan_bahan` (`bahan`, `user`, `tanggal`, `jumlah`, `status`) VALUES
(1, 2, '2025-10-29 17:00:00', 10, 0),
(2, 2, '2025-10-29 17:00:00', 8, 0),
(4, 2, '2025-10-30 17:00:00', 12, 0),
(9, 2, '2025-10-31 17:00:00', 20, 0),
(17, 2, '2025-10-31 17:00:00', 5, 0),
(20, 2, '2025-11-01 17:00:00', 7, 0),
(10, 2, '2025-11-01 17:00:00', 15, 0);

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_stok`
--

CREATE TABLE `riwayat_stok` (
  `id` int(11) NOT NULL,
  `id_bahan` int(11) DEFAULT NULL,
  `aksi` varchar(50) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `tanggal` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `riwayat_stok`
--

INSERT INTO `riwayat_stok` (`id`, `id_bahan`, `aksi`, `jumlah`, `tanggal`) VALUES
(1, 1, 'Tambah', 20, '2025-10-18 12:20:36'),
(2, 2, 'Update', 10, '2025-11-04 17:16:49'),
(3, 1, 'Update', 20, '2025-11-04 17:16:59');

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `id` int(11) NOT NULL,
  `nama_supplier` varchar(100) DEFAULT NULL,
  `alamat` varchar(150) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`id`, `nama_supplier`, `alamat`, `telepon`) VALUES
(1, 'indaxtex', 'Jl. Industri II No.36 40553 Jawa Barat', '+62 22 6868455');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` enum('admin','supervisor') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `role`) VALUES
(1, 'admin', 'admin123', 'admin'),
(4, 'admin', 'admin123', 'supervisor');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bahan_kimia`
--
ALTER TABLE `bahan_kimia`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `barang_masuk`
--
ALTER TABLE `barang_masuk`
  ADD PRIMARY KEY (`id_masuk`);

--
-- Indexes for table `manufaktur`
--
ALTER TABLE `manufaktur`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_bahan` (`id_bahan`);

--
-- Indexes for table `riwayat_stok`
--
ALTER TABLE `riwayat_stok`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_bahan` (`id_bahan`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bahan_kimia`
--
ALTER TABLE `bahan_kimia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `barang_masuk`
--
ALTER TABLE `barang_masuk`
  MODIFY `id_masuk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `manufaktur`
--
ALTER TABLE `manufaktur`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `riwayat_stok`
--
ALTER TABLE `riwayat_stok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `manufaktur`
--
ALTER TABLE `manufaktur`
  ADD CONSTRAINT `manufaktur_ibfk_1` FOREIGN KEY (`id_bahan`) REFERENCES `bahan_kimia` (`id`);

--
-- Constraints for table `riwayat_stok`
--
ALTER TABLE `riwayat_stok`
  ADD CONSTRAINT `riwayat_stok_ibfk_1` FOREIGN KEY (`id_bahan`) REFERENCES `bahan_kimia` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
