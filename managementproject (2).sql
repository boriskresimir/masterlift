-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 15, 2026 at 01:12 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `managementproject`
--

-- --------------------------------------------------------

--
-- Table structure for table `machinery`
--

CREATE TABLE `machinery` (
  `machineryId` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `yearOfMan` year(4) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `projectId` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `machinery`
--

INSERT INTO `machinery` (`machineryId`, `name`, `yearOfMan`, `type`, `quantity`, `projectId`) VALUES
(1, 'EPJ', '2026', 'electric', 5, NULL),
(2, 'TurretTruck', '2026', 'electric', 2, NULL),
(3, 'Forklift', '2026', 'electric', 9, NULL),
(4, 'Wave', '2026', 'electric', 11, NULL),
(5, 'VNA', '2025', 'electric', 3, NULL),
(6, 'iPhone', '2025', '5G', 20, 4),
(7, 'SAMSUNG', '2022', '4G', 12, 4),
(8, 'HUAWEY', '2022', '3G', 19, 4),
(9, 'NOKIA', '2016', '2G', 100, 4),
(10, 'ERICSSON', '2013', '3G', 26, 4),
(11, 'UMIDIGI', '2023', '5G', 200, 4),
(12, 'SONY', '2026', '5G', 19, 4),
(13, 'EPJ LONG', '2016', 'electric', 110, 1),
(14, 'EPJ SHORT', '2023', 'ELECTRIC', 12, 1),
(15, 'VNA 2000', '2026', 'ELECTRIC', 38, 5),
(16, 'TurretTruck 2000', '2016', 'electric', 100, 2),
(17, 'TurretTruck 4000', '2017', 'electric', 45, 2),
(18, 'TurretTruck AI', '2026', 'electric', 5, 2),
(19, 'Forklift 100', '2023', 'electric', 25, 3),
(20, 'Audi A3', '2020', 'petrol', 11, 3),
(21, 'BMW', '2021', 'petrol', 21, 3),
(22, 'Honda', '2025', 'diesel', 4, 3),
(23, 'Suzuki', '2026', 'diesel', 44, 3),
(24, 'TV', '2025', 'electric', 4, 5),
(25, 'Hoover', '2026', 'electric', 1, 5),
(26, 'CoffeeMachine', '2026', 'electric', 1, 5),
(27, 'Chair', '2026', 'manual', 4, 5);

-- --------------------------------------------------------

--
-- Table structure for table `project`
--

CREATE TABLE `project` (
  `projectId` int(11) NOT NULL,
  `projectName` varchar(100) NOT NULL,
  `startDate` date DEFAULT NULL,
  `finishDate` date DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  `completedHours` decimal(8,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project`
--

INSERT INTO `project` (`projectId`, `projectName`, `startDate`, `finishDate`, `location`, `cost`, `completedHours`) VALUES
(1, 'Book Shop', '2026-01-10', '2026-08-30', 'Croatia', 25000.00, 1290.00),
(2, 'Student Home', '2026-02-10', '2026-10-30', 'Ireland', 34000.00, 11290.00),
(3, 'Car Shop', '2026-01-20', '2026-11-30', 'England', 77000.00, 12290.00),
(4, 'Computer Shop', '2026-01-10', '2026-12-30', 'Italy', 67000.00, 122390.00),
(5, 'Beauty Saloon', '2026-07-10', '2026-08-22', 'Greece', 250800.00, 12990.00);

-- --------------------------------------------------------

--
-- Table structure for table `projectsupervisor`
--

CREATE TABLE `projectsupervisor` (
  `projectId` int(11) NOT NULL,
  `supervisorId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `projectvendor`
--

CREATE TABLE `projectvendor` (
  `projectId` int(11) NOT NULL,
  `vendorId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supervisor`
--

CREATE TABLE `supervisor` (
  `supervisorId` int(11) NOT NULL,
  `supervisorName` varchar(100) NOT NULL,
  `supervisorEmail` varchar(100) DEFAULT NULL,
  `phoneNumber` varchar(20) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supervisor`
--

INSERT INTO `supervisor` (`supervisorId`, `supervisorName`, `supervisorEmail`, `phoneNumber`, `salary`) VALUES
(1, 'Boris', 'boris@gmail.com', '0987654321', 23000.00),
(2, 'Mubashir', 'mubashir@gmail.com', '0983456321', 29000.00),
(3, 'Michael', 'michael@gmail.com', '0987632423421', 29000.00),
(4, 'Jelena', 'jelena@gmail.com', '0987994321', 267000.00),
(5, 'Mike', 'mike@gmail.com', '0900654321', 66000.00);

-- --------------------------------------------------------

--
-- Table structure for table `vendor`
--

CREATE TABLE `vendor` (
  `vendorId` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phoneNumber` varchar(20) DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `product` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendor`
--

INSERT INTO `vendor` (`vendorId`, `name`, `email`, `phoneNumber`, `address`, `product`, `price`) VALUES
(1, 'Expedite', 'expedite@gmail.com', '8765432', 'Croatia', 'books', 240.00),
(2, 'DSV', 'dsv@gmail.com', '87888432', 'Ireland', 'cars', 24000.00),
(3, 'Schenker', 'schenker@gmail.com', '80065432', 'Pakistan', 'makeup', 24005.00),
(4, 'MSR', 'msr@gmail.com', '8006110032', 'USA', 'mobilePhones', 2400500.00),
(5, 'Intel', 'intel@gmail.com', '80099432', 'Canada', 'computers', 233005.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `machinery`
--
ALTER TABLE `machinery`
  ADD PRIMARY KEY (`machineryId`),
  ADD KEY `projectId` (`projectId`);

--
-- Indexes for table `project`
--
ALTER TABLE `project`
  ADD PRIMARY KEY (`projectId`);

--
-- Indexes for table `projectsupervisor`
--
ALTER TABLE `projectsupervisor`
  ADD PRIMARY KEY (`projectId`,`supervisorId`),
  ADD KEY `supervisorId` (`supervisorId`);

--
-- Indexes for table `projectvendor`
--
ALTER TABLE `projectvendor`
  ADD PRIMARY KEY (`projectId`,`vendorId`),
  ADD KEY `vendorId` (`vendorId`);

--
-- Indexes for table `supervisor`
--
ALTER TABLE `supervisor`
  ADD PRIMARY KEY (`supervisorId`),
  ADD UNIQUE KEY `supervisorEmail` (`supervisorEmail`);

--
-- Indexes for table `vendor`
--
ALTER TABLE `vendor`
  ADD PRIMARY KEY (`vendorId`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `machinery`
--
ALTER TABLE `machinery`
  MODIFY `machineryId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `project`
--
ALTER TABLE `project`
  MODIFY `projectId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `supervisor`
--
ALTER TABLE `supervisor`
  MODIFY `supervisorId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `vendor`
--
ALTER TABLE `vendor`
  MODIFY `vendorId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `machinery`
--
ALTER TABLE `machinery`
  ADD CONSTRAINT `machinery_ibfk_1` FOREIGN KEY (`projectId`) REFERENCES `project` (`projectId`);

--
-- Constraints for table `projectsupervisor`
--
ALTER TABLE `projectsupervisor`
  ADD CONSTRAINT `projectsupervisor_ibfk_1` FOREIGN KEY (`projectId`) REFERENCES `project` (`projectId`),
  ADD CONSTRAINT `projectsupervisor_ibfk_2` FOREIGN KEY (`supervisorId`) REFERENCES `supervisor` (`supervisorId`);

--
-- Constraints for table `projectvendor`
--
ALTER TABLE `projectvendor`
  ADD CONSTRAINT `projectvendor_ibfk_1` FOREIGN KEY (`projectId`) REFERENCES `project` (`projectId`),
  ADD CONSTRAINT `projectvendor_ibfk_2` FOREIGN KEY (`vendorId`) REFERENCES `vendor` (`vendorId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
