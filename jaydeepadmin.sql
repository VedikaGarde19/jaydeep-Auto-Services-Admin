-- phpMyAdmin SQL Dump
-- version 4.7.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 12, 2026 at 01:39 PM
-- Server version: 10.1.25-MariaDB
-- PHP Version: 5.6.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `jaydeepadmin`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `username`, `password`) VALUES
(1, 'ganesh', 'ganesh17');

-- --------------------------------------------------------

--
-- Table structure for table `bill`
--

CREATE TABLE `bill` (
  `bill_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `vehicle_id` int(11) NOT NULL,
  `bill_date` date NOT NULL,
  `current_km` int(11) NOT NULL,
  `next_service_km` int(11) NOT NULL,
  `next_service_date` date NOT NULL,
  `labour_charge` decimal(10,2) DEFAULT '0.00',
  `total_amount` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bill`
--

INSERT INTO `bill` (`bill_id`, `customer_id`, `vehicle_id`, `bill_date`, `current_km`, `next_service_km`, `next_service_date`, `labour_charge`, `total_amount`) VALUES
(1, 7, 7, '2026-08-02', 26, 56, '2026-08-28', '150.00', '550.00'),
(2, 9, 8, '2026-08-02', 40, 80, '2026-10-04', '250.00', '750.00'),
(9, 8, 7, '2026-08-02', 20, 30, '2026-08-27', '20.00', '70.00'),
(10, 10, 9, '2026-08-03', 134, 200, '2026-10-03', '250.00', '1600.00'),
(11, 11, 6, '2026-08-04', 125, 150, '2026-09-08', '250.00', '950.00'),
(12, 12, 11, '2026-08-12', 56, 100, '2026-10-15', '200.00', '1155.00'),
(13, 9, 8, '2026-08-12', 50, 100, '2026-10-14', '200.00', '1050.00');

-- --------------------------------------------------------

--
-- Table structure for table `bill_service`
--

CREATE TABLE `bill_service` (
  `bill_service_id` int(11) NOT NULL,
  `bill_id` int(11) NOT NULL,
  `service_name` varchar(100) NOT NULL,
  `service_charge` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bill_service`
--

INSERT INTO `bill_service` (`bill_service_id`, `bill_id`, `service_name`, `service_charge`) VALUES
(1, 1, 'Brake Service', '400.00'),
(2, 2, 'Oil Change', '500.00'),
(9, 2, 'Oil Change', '500.00'),
(10, 9, 'Chain Service', '50.00'),
(11, 10, 'Oil Change', '450.00'),
(12, 10, 'Water Wash', '50.00'),
(13, 10, 'General Service', '550.00'),
(14, 10, 'Puncture Repair', '300.00'),
(15, 11, 'full servicing', '650.00'),
(16, 11, 'Water Wash', '50.00'),
(17, 12, 'full servicing with oil change', '955.00'),
(18, 13, 'full servicing', '550.00'),
(19, 13, 'Engine Oil Change', '300.00');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customer_id` int(11) NOT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_id`, `customer_name`, `mobile`, `email`, `address`) VALUES
(4, 'Sanika Garde', '9021721060', 'sachinshinde07@gmail.com', 'malegaon Nashik '),
(6, 'Abhijeet Dipke', '7588762501', 'abhijeet19@gmail.com', 'Sambhaji Nagar'),
(7, 'Sachin Shinde', '9021721060', 'sachinshinde01@gmail.com', 'Khatav, Satara '),
(8, 'ganesh garde', '9021721060', 'ganeshgarde326@gmail.com', 'kolki'),
(9, 'Sonali Koshti', '8530569772', 'sonalikoshti06@gmail.com', 'Sangli'),
(10, 'Vedika Bhosale', '9856723901', 'vedikabhosale@gmail.com', 'Phaltan\r\n'),
(11, 'Shivratna Nale', '9699758584', 'shivanale14@gmail.com', 'Kolki Phaltan'),
(12, 'Sakshi Mane', '9699758584', '', 'kolki');

-- --------------------------------------------------------

--
-- Table structure for table `service_master`
--

CREATE TABLE `service_master` (
  `service_id` int(11) NOT NULL,
  `service_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `service_master`
--

INSERT INTO `service_master` (`service_id`, `service_name`) VALUES
(18, 'Engine Oil Change'),
(20, 'full servicing'),
(19, 'General Service');

-- --------------------------------------------------------

--
-- Table structure for table `vehicle`
--

CREATE TABLE `vehicle` (
  `vehicle_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `vehicle_no` varchar(50) DEFAULT NULL,
  `vehicle_name` varchar(100) DEFAULT NULL,
  `company` varchar(100) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `vehicle`
--

INSERT INTO `vehicle` (`vehicle_id`, `customer_id`, `vehicle_no`, `vehicle_name`, `company`, `model`) VALUES
(6, 7, 'MH53AN2850', 'Splendor', 'Hero', 'Hero 6G'),
(7, 8, 'MH11AC0298', 'scooty', 'tvs', 'pep 70cc'),
(8, 9, 'MH11VS1419', 'scooty', 'tvs', 'scooty pep'),
(9, 10, 'MH08AC5615', 'Activa', 'Honda', 'Activa 5G'),
(10, 11, 'MH11VS8778', 'Activa', 'Honda', 'Activa 15G'),
(11, 12, 'MH11VS141', 'Splendor', 'Hero', 'Splendor 3g');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `bill`
--
ALTER TABLE `bill`
  ADD PRIMARY KEY (`bill_id`),
  ADD KEY `fk_bill_customer` (`customer_id`),
  ADD KEY `fk_bill_vehicle` (`vehicle_id`);

--
-- Indexes for table `bill_service`
--
ALTER TABLE `bill_service`
  ADD PRIMARY KEY (`bill_service_id`),
  ADD KEY `fk_billservice_bill` (`bill_id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `service_master`
--
ALTER TABLE `service_master`
  ADD PRIMARY KEY (`service_id`),
  ADD UNIQUE KEY `service_name` (`service_name`);

--
-- Indexes for table `vehicle`
--
ALTER TABLE `vehicle`
  ADD PRIMARY KEY (`vehicle_id`),
  ADD UNIQUE KEY `vehicle_no` (`vehicle_no`),
  ADD KEY `customer_id` (`customer_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `bill`
--
ALTER TABLE `bill`
  MODIFY `bill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
--
-- AUTO_INCREMENT for table `bill_service`
--
ALTER TABLE `bill_service`
  MODIFY `bill_service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;
--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
--
-- AUTO_INCREMENT for table `service_master`
--
ALTER TABLE `service_master`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
--
-- AUTO_INCREMENT for table `vehicle`
--
ALTER TABLE `vehicle`
  MODIFY `vehicle_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
--
-- Constraints for dumped tables
--

--
-- Constraints for table `bill`
--
ALTER TABLE `bill`
  ADD CONSTRAINT `fk_bill_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_bill_vehicle` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicle` (`vehicle_id`) ON UPDATE CASCADE;

--
-- Constraints for table `bill_service`
--
ALTER TABLE `bill_service`
  ADD CONSTRAINT `fk_billservice_bill` FOREIGN KEY (`bill_id`) REFERENCES `bill` (`bill_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `vehicle`
--
ALTER TABLE `vehicle`
  ADD CONSTRAINT `vehicle_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
