-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 26, 2025 at 12:25 PM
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
-- Database: `travel_spot_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `district`
--

CREATE TABLE `district` (
  `district_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `district`
--

INSERT INTO `district` (`district_id`, `name`, `description`) VALUES
(1, 'Ampara', 'Ampara District is located in the Eastern Province of Sri Lanka.'),
(2, 'Anuradhapura', 'Anuradhapura District is in the North Central Province of Sri Lanka, known for its ancient ruins.'),
(3, 'Badulla', 'Badulla District is in the Uva Province of Sri Lanka, known for its hilly terrain and waterfalls.'),
(4, 'Batticaloa', 'Batticaloa District is in the Eastern Province of Sri Lanka, famous for its lagoon and beaches.'),
(5, 'Colombo', 'Colombo District is the most populous district in Sri Lanka and contains the commercial capital.'),
(6, 'Galle', 'Galle District is located in the Southern Province, famous for the Galle Fort.'),
(7, 'Gampaha', 'Gampaha District is located in the Western Province of Sri Lanka, north of Colombo.'),
(8, 'Hambantota', 'Hambantota District is in the Southern Province, known for its dry zone climate and port.'),
(9, 'Jaffna', 'Jaffna District is located in the Northern Province, a cultural hub for Tamil people.'),
(10, 'Kalutara', 'Kalutara District is in the Western Province of Sri Lanka, south of Colombo.'),
(11, 'Kandy', 'Kandy District is in the Central Province, home to the Temple of the Tooth Relic.'),
(12, 'Kegalle', 'Kegalle District is in the Sabaragamuwa Province, known for its lush landscapes.'),
(13, 'Kilinochchi', 'Kilinochchi District is located in the Northern Province of Sri Lanka.'),
(14, 'Kurunegala', 'Kurunegala District is in the North Western Province, known for its rock formations.'),
(15, 'Mannar', 'Mannar District is located in the Northern Province, known for its baobab trees and fishing.'),
(16, 'Matale', 'Matale District is in the Central Province of Sri Lanka, known for spice gardens and Sigiriya.'),
(17, 'Matara', 'Matara District is in the Southern Province, known for its coastal beauty.'),
(18, 'Monaragala', 'Monaragala District is in the Uva Province, a largely agricultural area.'),
(19, 'Mullaitivu', 'Mullaitivu District is located in the Northern Province of Sri Lanka.'),
(20, 'Nuwara Eliya', 'Nuwara Eliya District is in the Central Province, a hill country known for tea plantations.'),
(21, 'Polonnaruwa', 'Polonnaruwa District is in the North Central Province, home to ancient ruins.'),
(22, 'Puttalam', 'Puttalam District is in the North Western Province, known for its lagoon and windmills.'),
(23, 'Ratnapura', 'Ratnapura District is in the Sabaragamuwa Province, famous for gems.'),
(24, 'Trincomalee', 'Trincomalee District is in the Eastern Province, known for its natural harbor and beaches.'),
(25, 'Vavuniya', 'Vavuniya District is located in the Northern Province of Sri Lanka.');

-- --------------------------------------------------------

--
-- Table structure for table `place`
--

CREATE TABLE `place` (
  `place_id` int(11) NOT NULL,
  `district_id` int(11) NOT NULL,
  `place_name` varchar(255) NOT NULL,
  `short_description` varchar(500) NOT NULL,
  `full_description` text NOT NULL,
  `average_rating` decimal(2,1) NOT NULL DEFAULT 0.0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `place`
--

INSERT INTO `place` (`place_id`, `district_id`, `place_name`, `short_description`, `full_description`, `average_rating`) VALUES
(1, 5, 'Galle Face Green', 'An expansive urban park by the sea, popular for leisure and food.', 'Galle Face Green is a 5 ha (12 acres) urban park, which stretches for 500 m (1,600 ft) along the coast, in the heart of Colombo, Sri Lanka. The promenade is a popular destination for tourists and residents alike, offering panoramic views of the Indian Ocean, a vibrant street food scene, and kite flying.', 4.5),
(2, 5, 'Gangaramaya Temple', 'A beautifully intricate Buddhist temple with a museum and educational center.', 'Gangaramaya Temple is one of the most important temples in Colombo, Sri Lanka, being a mix of modern architecture and cultural essence. The temple complex includes the Vihara (temple), the Cetiya (Pagoda), the Bodhi tree, the Vahalkada, the museum, the library, the residential hall, the Pirivena (educational institute) and the Aloka Pooja (hall for offerings).', 4.7),
(3, 5, 'National Museum of Colombo', 'The largest museum in Sri Lanka, showcasing the country\'s rich cultural and natural heritage.', 'The National Museum of Colombo, also known as the Sri Lanka National Museum, is one of the two largest museums in Sri Lanka. It houses a vast collection of artifacts including royal regalia, ancient weapons, and a collection of palm-leaf manuscripts. It offers a comprehensive overview of Sri Lanka\'s history from ancient times to the colonial era.', 4.4);

-- --------------------------------------------------------

--
-- Table structure for table `place_images`
--

CREATE TABLE `place_images` (
  `image_id` int(11) NOT NULL,
  `place_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `caption` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `place_images`
--

INSERT INTO `place_images` (`image_id`, `place_id`, `image_path`, `caption`) VALUES
(1, 1, 'img\\Galle_Face.jpg', 'hfvugugulku');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `district`
--
ALTER TABLE `district`
  ADD PRIMARY KEY (`district_id`);

--
-- Indexes for table `place`
--
ALTER TABLE `place`
  ADD PRIMARY KEY (`place_id`),
  ADD KEY `district_id` (`district_id`);

--
-- Indexes for table `place_images`
--
ALTER TABLE `place_images`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `place_id` (`place_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `district`
--
ALTER TABLE `district`
  MODIFY `district_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `place`
--
ALTER TABLE `place`
  MODIFY `place_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `place_images`
--
ALTER TABLE `place_images`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `place`
--
ALTER TABLE `place`
  ADD CONSTRAINT `place_ibfk_1` FOREIGN KEY (`district_id`) REFERENCES `district` (`district_id`);

--
-- Constraints for table `place_images`
--
ALTER TABLE `place_images`
  ADD CONSTRAINT `place_images_ibfk_1` FOREIGN KEY (`place_id`) REFERENCES `place` (`place_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
