-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 26, 2023 at 08:35 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.0.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hotel`
--

-- --------------------------------------------------------

--
-- Table structure for table `hotel`
--

CREATE TABLE `hotel` (
  `hotelID` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `location` varchar(30) NOT NULL,
  `address` varchar(30) NOT NULL,
  `hotelTypeID` int(11) NOT NULL,
  `stars` int(11) NOT NULL,
  `userID` int(11) NOT NULL,
  `image` varchar(55) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hotel`
--

INSERT INTO `hotel` (`hotelID`, `name`, `location`, `address`, `hotelTypeID`, `stars`, `userID`, `image`) VALUES
(1, 'Hotel Moskva', 'Beograd', 'Balkanska 1', 1, 4, 10, 'moskva.jpg'),
(2, 'Hotel Srbija', 'Beograd', 'Ustanicka 127', 2, 3, 11, 'srbija.jpg'),
(4, 'Hotel Narcis', 'Zlatibor', 'Ulica Narcisa 41', 2, 3, 11, 'narcis.jpg'),
(5, 'Hilton', 'Beograd', 'Kralja Milana 35', 3, 5, 10, 'hilton.jpg'),
(6, 'Hotel Omorika', 'Tara', 'Kremanska Kosa ', 2, 3, 10, 'hotel-omorika.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `hoteltype`
--

CREATE TABLE `hoteltype` (
  `hotelTypeID` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `description` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hoteltype`
--

INSERT INTO `hoteltype` (`hotelTypeID`, `name`, `description`) VALUES
(1, 'Dorucak', 'U aranzman hotela je ukljucen samo dorucak.'),
(2, 'Polupansion', 'U aranzman hotela je ukljucen dorucak kao i vecera.'),
(3, 'Pun pansion', 'U aranzman hotela su ukljuceni dorucak, rucak i vecera.');

-- --------------------------------------------------------

--
-- Table structure for table `reservation`
--

CREATE TABLE `reservation` (
  `reservationID` int(11) NOT NULL,
  `roomID` int(11) NOT NULL,
  `userID` int(11) NOT NULL,
  `date` varchar(30) NOT NULL,
  `days` int(11) NOT NULL,
  `amount` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservation`
--

INSERT INTO `reservation` (`reservationID`, `roomID`, `userID`, `date`, `days`, `amount`) VALUES
(3, 5, 2, '2023-06-27', 10, 614),
(4, 6, 2, '2023-06-29', 10, 640),
(5, 6, 2, '2023-06-26', 10, 800),
(6, 3, 13, '2023-06-26', 5, 300),
(7, 4, 14, '2023-06-21', 10, 640),
(8, 7, 14, '2023-06-26', 10, 400),
(16, 3, 14, '2023-06-26', 5, 300),
(34, 2, 13, '2023-06-26', 5, 200);

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `roleID` int(11) NOT NULL,
  `name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`roleID`, `name`) VALUES
(1, 'Admin'),
(2, 'Menadzer'),
(3, 'Korisnik');

-- --------------------------------------------------------

--
-- Table structure for table `room`
--

CREATE TABLE `room` (
  `roomID` int(11) NOT NULL,
  `hotelID` int(11) NOT NULL,
  `roomTypeID` int(11) NOT NULL,
  `number` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `points` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room`
--

INSERT INTO `room` (`roomID`, `hotelID`, `roomTypeID`, `number`, `price`, `points`) VALUES
(2, 1, 1, 101, 40, 4),
(3, 5, 2, 102, 60, 6),
(4, 1, 3, 103, 80, 8),
(5, 5, 2, 201, 120, 12),
(6, 6, 4, 305, 80, 8),
(7, 2, 2, 101, 40, 4);

-- --------------------------------------------------------

--
-- Table structure for table `roomtype`
--

CREATE TABLE `roomtype` (
  `roomTypeID` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `description` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roomtype`
--

INSERT INTO `roomtype` (`roomTypeID`, `name`, `description`) VALUES
(1, 'Dvokrevetna', 'Standardna dvokrevetna soba sa bracnim krevetom i kupatilom.'),
(2, 'Trokrevetna', 'Standardna trokrevetna soba sa bracnim krevetom i zasebnim krevetom, kao i kupatilom.'),
(3, 'Cetvorokrevetna', 'Standardna cetvorokrevetna soba sa dva bracna kreveta i kupatilom.'),
(4, 'Premium dvokrevetna', 'Deluxe dvokrevetna soba sa bracnim krevetom i kupatilom.');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `userID` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `password` varchar(55) NOT NULL,
  `points` int(11) NOT NULL DEFAULT 0,
  `roleID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`userID`, `name`, `email`, `password`, `points`, `roleID`) VALUES
(1, 'Admin', 'admin@gmail.com', '21232f297a57a5a743894a0e4a801fc3', 0, 1),
(2, 'Korisnik1', 'korisnik1@gmail.com', 'df1f72e2e13d37a114b33cf6fcfc2886', 130, 3),
(10, 'Menadzer1', 'menadzer1@gmail.com', 'f66d6d689b61c208c84b6093ee1d2a50', 0, 2),
(11, 'Menadzer2', 'menadzer2@gmail.com', '46784939723134dbd0fb60aac08df4d2', 0, 2),
(13, 'Korisnik2', 'korisnik2@gmail.com', '1018c6339573355427c0ecd5b3a9574b', 440, 3),
(14, 'Korisnik3', 'korisnik3@gmail.com', 'cb05914704ce33330ea272784e058f7d', 110, 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `hotel`
--
ALTER TABLE `hotel`
  ADD PRIMARY KEY (`hotelID`),
  ADD KEY `fk_hotel_hotelTypeID` (`hotelTypeID`),
  ADD KEY `fk_hotel_userID` (`userID`);

--
-- Indexes for table `hoteltype`
--
ALTER TABLE `hoteltype`
  ADD PRIMARY KEY (`hotelTypeID`);

--
-- Indexes for table `reservation`
--
ALTER TABLE `reservation`
  ADD PRIMARY KEY (`reservationID`),
  ADD KEY `fk_reservation_userID` (`userID`),
  ADD KEY `fk_reservation_roomID` (`roomID`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`roleID`);

--
-- Indexes for table `room`
--
ALTER TABLE `room`
  ADD PRIMARY KEY (`roomID`),
  ADD KEY `fk_room_hotelID` (`hotelID`),
  ADD KEY `fk_room_roomTypeID` (`roomTypeID`);

--
-- Indexes for table `roomtype`
--
ALTER TABLE `roomtype`
  ADD PRIMARY KEY (`roomTypeID`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`userID`),
  ADD KEY `fk_user_roleID` (`roleID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `hotel`
--
ALTER TABLE `hotel`
  MODIFY `hotelID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `hoteltype`
--
ALTER TABLE `hoteltype`
  MODIFY `hotelTypeID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `reservation`
--
ALTER TABLE `reservation`
  MODIFY `reservationID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `roleID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `room`
--
ALTER TABLE `room`
  MODIFY `roomID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `roomtype`
--
ALTER TABLE `roomtype`
  MODIFY `roomTypeID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `hotel`
--
ALTER TABLE `hotel`
  ADD CONSTRAINT `fk_hotel_hotelTypeID` FOREIGN KEY (`hotelTypeID`) REFERENCES `hoteltype` (`hotelTypeID`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_hotel_userID` FOREIGN KEY (`userID`) REFERENCES `user` (`userID`);

--
-- Constraints for table `reservation`
--
ALTER TABLE `reservation`
  ADD CONSTRAINT `fk_reservation_roomID` FOREIGN KEY (`roomID`) REFERENCES `room` (`roomID`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reservation_userID` FOREIGN KEY (`userID`) REFERENCES `user` (`userID`) ON DELETE CASCADE;

--
-- Constraints for table `room`
--
ALTER TABLE `room`
  ADD CONSTRAINT `fk_room_hotelID` FOREIGN KEY (`hotelID`) REFERENCES `hotel` (`hotelID`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_room_roomTypeID` FOREIGN KEY (`roomTypeID`) REFERENCES `roomtype` (`roomTypeID`) ON DELETE CASCADE;

--
-- Constraints for table `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `fk_user_roleID` FOREIGN KEY (`roleID`) REFERENCES `role` (`roleID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
