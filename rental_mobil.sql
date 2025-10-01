-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 01, 2025 at 07:15 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rental_mobil`
--

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `id_customer` int NOT NULL,
  `nama` varchar(255) NOT NULL,
  `sim` varchar(100) NOT NULL,
  `alamat` text NOT NULL,
  `telepon` varchar(18) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`id_customer`, `nama`, `sim`, `alamat`, `telepon`) VALUES
(1, 'Fadlan', 'SIM A', 'jl.aws', '082210732928'),
(2, 'Farrel', 'SIM B2', 'jl.juanda', '082384778191'),
(3, 'Andik', 'SIM A', 'jl.tanah merah', '085212186124'),
(4, 'Nathan', 'SIM B2', 'jl.tanah hitam', '08712634412'),
(5, 'Fattah', 'SIM B1', 'perumahan bumi sempaja', '0871649281'),
(6, 'Fahwi', 'SIM A', 'jl.anggana', '08173541231'),
(8, 'bambang', 'SIM B2', 'jl.raya', '0801824543');

-- --------------------------------------------------------

--
-- Table structure for table `jenis_mobil`
--

CREATE TABLE `jenis_mobil` (
  `id_jenis` int NOT NULL,
  `nama_jenis` varchar(100) NOT NULL,
  `deskripsi` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jenis_mobil`
--

INSERT INTO `jenis_mobil` (`id_jenis`, `nama_jenis`, `deskripsi`) VALUES
(1, 'kendaraan beroda 4', 'warna hitam,kapasitas 8 penumpang,mobil keluarga'),
(2, 'kendaraan beroda 4', 'warna putih,kapasitas penumpang 6,mobil keluarga'),
(3, 'kendaraan beroda 4', 'warna hitam,kapasitas penumpang 6,mobil keluarga'),
(4, 'kendaraan beroda 4', 'warna putih,kapasitas penumpang 6,mobil keluarga'),
(5, 'kendaraan beroda 4', 'warna putih,kapasitas penumpang 6,mobil keluarga'),
(6, 'kendaraan beroda 4', 'warna hitam,kapasitas penumpang 6,mobil keluarga');

-- --------------------------------------------------------

--
-- Table structure for table `mobil`
--

CREATE TABLE `mobil` (
  `id_mobil` int NOT NULL,
  `merk` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  `tahun` year NOT NULL,
  `harga_sewa` decimal(10,0) NOT NULL,
  `status` enum('rent','ready') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mobil`
--

INSERT INTO `mobil` (`id_mobil`, `merk`, `model`, `tahun`, `harga_sewa`, `status`) VALUES
(1, 'Avanza', 'Tipe G', '2005', 2000000, 'ready'),
(2, 'Avanza', 'Tipe A', '2006', 1500000, 'ready'),
(3, 'Alphard', 'Tipe X', '2007', 5500000, 'rent'),
(4, 'Alphard', 'Tipe G', '2011', 6000000, 'ready'),
(5, 'VellFire', '2.5 HYBRID CVT', '2014', 7000000, 'rent'),
(6, 'VellFire', 'Tipe V', '2017', 6500000, 'ready');

-- --------------------------------------------------------

--
-- Table structure for table `rental`
--

CREATE TABLE `rental` (
  `id_rental` int NOT NULL,
  `id_customer` int DEFAULT NULL,
  `id_mobil` int DEFAULT NULL,
  `tgl_sewa` date NOT NULL,
  `tgl_kembali` date NOT NULL,
  `total_biaya` decimal(10,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `rental`
--

INSERT INTO `rental` (`id_rental`, `id_customer`, `id_mobil`, `tgl_sewa`, `tgl_kembali`, `total_biaya`) VALUES
(1, 1, 5, '2025-09-10', '2025-09-17', 49000000),
(2, 1, 1, '2025-10-10', '2025-10-12', 6000000),
(3, 3, 4, '2025-10-10', '2025-10-12', 18000000),
(4, 3, 4, '2025-11-10', '2025-11-12', 18000000),
(5, 2, 3, '2025-11-10', '2025-11-11', 11000000),
(6, 4, 6, '2025-11-10', '2025-11-11', 13000000);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`id_customer`);

--
-- Indexes for table `jenis_mobil`
--
ALTER TABLE `jenis_mobil`
  ADD PRIMARY KEY (`id_jenis`);

--
-- Indexes for table `mobil`
--
ALTER TABLE `mobil`
  ADD PRIMARY KEY (`id_mobil`);

--
-- Indexes for table `rental`
--
ALTER TABLE `rental`
  ADD PRIMARY KEY (`id_rental`),
  ADD KEY `id_customer` (`id_customer`),
  ADD KEY `id_mobil` (`id_mobil`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `id_customer` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `jenis_mobil`
--
ALTER TABLE `jenis_mobil`
  MODIFY `id_jenis` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `mobil`
--
ALTER TABLE `mobil`
  MODIFY `id_mobil` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `rental`
--
ALTER TABLE `rental`
  MODIFY `id_rental` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `rental`
--
ALTER TABLE `rental`
  ADD CONSTRAINT `rental_ibfk_1` FOREIGN KEY (`id_customer`) REFERENCES `customer` (`id_customer`),
  ADD CONSTRAINT `rental_ibfk_2` FOREIGN KEY (`id_mobil`) REFERENCES `mobil` (`id_mobil`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
