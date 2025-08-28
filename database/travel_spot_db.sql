-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 28, 2025 at 01:44 PM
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
(9, 'Jaffna', 'Jaffna District is located in the Northern Province of Sri Lanka.'),
(10, 'Kalutara', 'Kalutara District is in the Western Province of Sri Lanka, south of Colombo.'),
(11, 'Kandy', 'Kandy District is in the Central Province of Sri Lanka, home to the Temple of the Tooth Relic.'),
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
-- Table structure for table `image_district`
--

CREATE TABLE `image_district` (
  `dis_image_id` int(11) NOT NULL,
  `img_loc` varchar(200) NOT NULL DEFAULT '',
  `district_id` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `image_district`
--

INSERT INTO `image_district` (`dis_image_id`, `img_loc`, `district_id`) VALUES
(1, 'img/Distric_img/colombo.png', 5),
(2, 'img/Distric_img/Auradapura.png', 2),
(3, 'img/Distric_img/Baddegama.png', 23),
(4, 'img/Distric_img/Baddegama.png', 1),
(5, 'img/Distric_img/Baddegama.png', 3),
(6, 'img/Distric_img/Jaffna.png', 9),
(7, 'img/Distric_img/Kaluthara.png', 10),
(8, 'img/Distric_img/Hambantota.png', 8),
(9, 'img/Distric_img/Kurunegala.png', 14),
(10, 'img/Distric_img/Kandy.png', 11);

-- --------------------------------------------------------

--
-- Table structure for table `place`
--

CREATE TABLE `place` (
  `place_id` int(11) NOT NULL,
  `district_id` int(11) NOT NULL,
  `place_name` varchar(255) NOT NULL,
  `place_short_description` varchar(500) NOT NULL,
  `place_full_description` text NOT NULL,
  `place_average_rating` decimal(2,1) NOT NULL DEFAULT 0.0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `place`
--

INSERT INTO `place` (`place_id`, `district_id`, `place_name`, `place_short_description`, `place_full_description`, `place_average_rating`) VALUES
(1, 5, 'Galle Face', 'An expansive urban park by the sea, popular for leisure and food.', 'Galle Face Green is a 5 ha (12 acres) urban park, which stretches for 500 m (1,600 ft) along the coast, in the heart of Colombo, Sri Lanka...', 4.5),
(2, 5, 'Gangaramaya Temple', 'A beautifully intricate Buddhist temple with a museum and educational center.', 'Gangaramaya Temple is one of the most important temples in Colombo...', 4.7),
(21, 1, 'Ampara Wildlife Sanctuary', 'A scenic wildlife sanctuary.', 'Ampara Wildlife Sanctuary is home to diverse flora and fauna, attracting visitors for safaris and nature walks.', 4.2),
(22, 1, 'Ampara Lagoon', 'A beautiful lagoon.', 'The Ampara Lagoon is known for its tranquil waters and bird watching opportunities.', 4.1),
(23, 1, 'Uhana Town', 'A local cultural town.', 'Uhana is a town with traditional markets and temples.', 3.9),
(24, 1, 'Kumana National Park', 'Famous for elephants.', 'Kumana National Park is a haven for elephants, leopards, and migratory birds.', 4.5),
(25, 1, 'Deegavapi Stupa', 'Ancient Buddhist site.', 'Deegavapi Stupa is an archaeological site with historic Buddhist relics.', 4.3),
(26, 1, 'Panama Beach', 'Coastal beauty.', 'A quiet beach near Ampara perfect for sunset walks.', 4.0),
(27, 1, 'Navatkuli Reservoir', 'Water reservoir and scenery.', 'The reservoir is surrounded by scenic views and is used for irrigation.', 3.8),
(28, 1, 'Ampara Clock Tower', 'Historic clock tower.', 'The town clock tower is a landmark and a meeting point for locals.', 3.9),
(29, 1, 'Pothuvil Lagoon', 'Bird watching spot.', 'Pothuvil Lagoon attracts many migratory birds and is ideal for photography.', 4.1),
(30, 1, 'Thiriyai Ancient Temple', 'Historic temple.', 'Thiriyai is known for its ancient temple ruins and cultural heritage.', 4.2),
(31, 2, 'Sri Maha Bodhi', 'Sacred fig tree.', 'Sri Maha Bodhi is a sacred fig tree planted in 288 BC, attracting pilgrims worldwide.', 4.9),
(32, 2, 'Ruwanwelisaya Stupa', 'Ancient stupa.', 'Ruwanwelisaya is a magnificent stupa built by King Dutugemunu.', 4.8),
(33, 2, 'Jaya Sri Maha Bodhi Museum', 'Museum near sacred tree.', 'The museum showcases the history of Anuradhapura and Buddhist culture.', 4.4),
(34, 2, 'Isurumuniya Temple', 'Historic temple with carvings.', 'Isurumuniya Temple has rock carvings and ancient inscriptions.', 4.3),
(35, 2, 'Lovamahapaya', 'Ancient architectural site.', 'Also called the Brazen Palace, Lovamahapaya is a significant archaeological site.', 4.2),
(36, 2, 'Abhayagiri Monastery', 'Ancient monastery ruins.', 'Abhayagiri Monastery ruins are an archaeological treasure.', 4.5),
(37, 2, 'Twin Ponds', 'Historic water tanks.', 'The Twin Ponds are unique architectural water tanks from ancient times.', 4.1),
(38, 2, 'Anuradhapura Museum', 'Local history museum.', 'The museum has artifacts from the city’s long history.', 4.0),
(39, 2, 'Rangiri Dambulla Viharaya', 'Buddhist temple.', 'A temple located on a hill offering panoramic views of Anuradhapura.', 4.3),
(40, 2, 'Mihintale', 'Sacred Buddhist site.', 'Mihintale is the site where Buddhism was introduced to Sri Lanka.', 4.7),
(41, 3, 'Dunhinda Falls', 'Famous waterfall.', 'Dunhinda Falls is a 64-meter waterfall surrounded by lush forest.', 4.8),
(42, 3, 'Bogoda Ancient Bridge', 'Historical wooden bridge.', 'The Bogoda Bridge is the oldest surviving wooden bridge in Sri Lanka.', 4.5),
(43, 3, 'Muthiyangana Temple', 'Historic Buddhist temple.', 'Muthiyangana Temple is an important religious site in Badulla.', 4.2),
(44, 3, 'Namunukula Mountain', 'Scenic mountain range.', 'The mountain range offers trekking and stunning views.', 4.4),
(45, 3, 'Sorabora Wewa', 'Ancient reservoir.', 'Sorabora Wewa is used for irrigation and surrounded by scenic beauty.', 4.0),
(46, 3, 'Dowa Rock Temple', 'Temple with rock carvings.', 'Dowa Rock Temple contains beautiful frescoes and carvings.', 4.1),
(47, 3, 'Passara Town', 'Small local town.', 'Passara is a town surrounded by tea plantations.', 3.9),
(48, 3, 'Hali Ela', 'Historic railway town.', 'Hali Ela is known for its railway station and nearby natural scenery.', 3.8),
(49, 3, 'Randenigala Reservoir', 'Water reservoir.', 'Randenigala Reservoir offers boat rides and scenic views.', 4.0),
(50, 3, 'Ella Rock', 'Hiking and scenic views.', 'Ella Rock is a popular hiking destination with panoramic views.', 4.6),
(51, 4, 'Batticaloa Lagoon', 'Famous lagoon.', 'The lagoon is home to diverse bird species and traditional fishing.', 4.2),
(52, 4, 'Kallady Bridge', 'Historic bridge.', 'Kallady Bridge is known for its architectural design and history.', 4.1),
(53, 4, 'Dutch Fort Batticaloa', 'Colonial fort.', 'A historic fort built by the Portuguese and later used by Dutch and British.', 4.3),
(54, 4, 'Bar Road Beach', 'Beach with calm waves.', 'A peaceful beach in Batticaloa suitable for families and tourists.', 4.0),
(55, 4, 'Batticaloa Lighthouse', 'Historic lighthouse.', 'The lighthouse offers panoramic coastal views.', 4.1),
(56, 4, 'Valaichchenai Falls', 'Scenic waterfall.', 'A small waterfall ideal for picnics and photography.', 3.9),
(57, 4, 'Sacred Heart Cathedral', 'Catholic cathedral.', 'A beautiful cathedral reflecting colonial architecture.', 4.0),
(58, 4, 'Thirukkovil Temple', 'Ancient Hindu temple.', 'Thirukkovil Temple is famous for its festivals and cultural significance.', 4.2),
(59, 4, 'Puliyanthivu Island', 'Island with nature.', 'A small island accessible by boat, popular for leisure.', 4.0),
(60, 4, 'Palameenmadu Beach', 'Beach destination.', 'A quiet beach with golden sands and shallow waters.', 4.1),
(61, 1, 'Ampara Wildlife Sanctuary', 'A scenic wildlife sanctuary.', 'Ampara Wildlife Sanctuary is home to diverse flora and fauna, attracting visitors for safaris and nature walks.', 4.2),
(62, 1, 'Ampara Lagoon', 'A beautiful lagoon.', 'The Ampara Lagoon is known for its tranquil waters and bird watching opportunities.', 4.1),
(63, 1, 'Uhana Town', 'A local cultural town.', 'Uhana is a town with traditional markets and temples.', 3.9),
(64, 1, 'Kumana National Park', 'Famous for elephants.', 'Kumana National Park is a haven for elephants, leopards, and migratory birds.', 4.5),
(65, 1, 'Deegavapi Stupa', 'Ancient Buddhist site.', 'Deegavapi Stupa is an archaeological site with historic Buddhist relics.', 4.3),
(66, 1, 'Panama Beach', 'Coastal beauty.', 'A quiet beach near Ampara perfect for sunset walks.', 4.0),
(67, 1, 'Navatkuli Reservoir', 'Water reservoir and scenery.', 'The reservoir is surrounded by scenic views and is used for irrigation.', 3.8),
(68, 1, 'Ampara Clock Tower', 'Historic clock tower.', 'The town clock tower is a landmark and a meeting point for locals.', 3.9),
(69, 1, 'Pothuvil Lagoon', 'Bird watching spot.', 'Pothuvil Lagoon attracts many migratory birds and is ideal for photography.', 4.1),
(70, 1, 'Thiriyai Ancient Temple', 'Historic temple.', 'Thiriyai is known for its ancient temple ruins and cultural heritage.', 4.2),
(71, 2, 'Sri Maha Bodhi', 'Sacred fig tree.', 'Sri Maha Bodhi is a sacred fig tree planted in 288 BC, attracting pilgrims worldwide.', 4.9),
(72, 2, 'Ruwanwelisaya Stupa', 'Ancient stupa.', 'Ruwanwelisaya is a magnificent stupa built by King Dutugemunu.', 4.8),
(73, 2, 'Jaya Sri Maha Bodhi Museum', 'Museum near sacred tree.', 'The museum showcases the history of Anuradhapura and Buddhist culture.', 4.4),
(74, 2, 'Isurumuniya Temple', 'Historic temple with carvings.', 'Isurumuniya Temple has rock carvings and ancient inscriptions.', 4.3),
(75, 2, 'Lovamahapaya', 'Ancient architectural site.', 'Also called the Brazen Palace, Lovamahapaya is a significant archaeological site.', 4.2),
(76, 2, 'Abhayagiri Monastery', 'Ancient monastery ruins.', 'Abhayagiri Monastery ruins are an archaeological treasure.', 4.5),
(77, 2, 'Twin Ponds', 'Historic water tanks.', 'The Twin Ponds are unique architectural water tanks from ancient times.', 4.1),
(78, 2, 'Anuradhapura Museum', 'Local history museum.', 'The museum has artifacts from the city’s long history.', 4.0),
(79, 2, 'Rangiri Dambulla Viharaya', 'Buddhist temple.', 'A temple located on a hill offering panoramic views of Anuradhapura.', 4.3),
(80, 2, 'Mihintale', 'Sacred Buddhist site.', 'Mihintale is the site where Buddhism was introduced to Sri Lanka.', 4.7),
(81, 3, 'Dunhinda Falls', 'Famous waterfall.', 'Dunhinda Falls is a 64-meter waterfall surrounded by lush forest.', 4.8),
(82, 3, 'Bogoda Ancient Bridge', 'Historical wooden bridge.', 'The Bogoda Bridge is the oldest surviving wooden bridge in Sri Lanka.', 4.5),
(83, 3, 'Muthiyangana Temple', 'Historic Buddhist temple.', 'Muthiyangana Temple is an important religious site in Badulla.', 4.2),
(84, 3, 'Namunukula Mountain', 'Scenic mountain range.', 'The mountain range offers trekking and stunning views.', 4.4),
(85, 3, 'Sorabora Wewa', 'Ancient reservoir.', 'Sorabora Wewa is used for irrigation and surrounded by scenic beauty.', 4.0),
(86, 3, 'Dowa Rock Temple', 'Temple with rock carvings.', 'Dowa Rock Temple contains beautiful frescoes and carvings.', 4.1),
(87, 3, 'Passara Town', 'Small local town.', 'Passara is a town surrounded by tea plantations.', 3.9),
(88, 3, 'Hali Ela', 'Historic railway town.', 'Hali Ela is known for its railway station and nearby natural scenery.', 3.8),
(89, 3, 'Randenigala Reservoir', 'Water reservoir.', 'Randenigala Reservoir offers boat rides and scenic views.', 4.0),
(90, 3, 'Ella Rock', 'Hiking and scenic views.', 'Ella Rock is a popular hiking destination with panoramic views.', 4.6),
(91, 4, 'Batticaloa Lagoon', 'Famous lagoon.', 'The lagoon is home to diverse bird species and traditional fishing.', 4.2),
(92, 4, 'Kallady Bridge', 'Historic bridge.', 'Kallady Bridge is known for its architectural design and history.', 4.1),
(93, 4, 'Dutch Fort Batticaloa', 'Colonial fort.', 'A historic fort built by the Portuguese and later used by Dutch and British.', 4.3),
(94, 4, 'Bar Road Beach', 'Beach with calm waves.', 'A peaceful beach in Batticaloa suitable for families and tourists.', 4.0),
(95, 4, 'Batticaloa Lighthouse', 'Historic lighthouse.', 'The lighthouse offers panoramic coastal views.', 4.1),
(96, 4, 'Valaichchenai Falls', 'Scenic waterfall.', 'A small waterfall ideal for picnics and photography.', 3.9),
(97, 4, 'Sacred Heart Cathedral', 'Catholic cathedral.', 'A beautiful cathedral reflecting colonial architecture.', 4.0),
(98, 4, 'Thirukkovil Temple', 'Ancient Hindu temple.', 'Thirukkovil Temple is famous for its festivals and cultural significance.', 4.2),
(99, 4, 'Puliyanthivu Island', 'Island with nature.', 'A small island accessible by boat, popular for leisure.', 4.0),
(100, 4, 'Palameenmadu Beach', 'Beach destination.', 'A quiet beach with golden sands and shallow waters.', 4.1),
(103, 5, 'National Museum of Colombo', 'Largest museum in Sri Lanka.', 'Showcases the country’s rich cultural and natural heritage.', 4.4),
(104, 5, 'Beira Lake', 'Scenic lake.', 'Tranquil boat rides and city views.', 4.3),
(105, 5, 'Old Parliament Building', 'Historic building.', 'Built during the British colonial period.', 4.2),
(106, 5, 'Independence Square', 'Landmark monument.', 'Commemorates Sri Lanka’s independence.', 4.5),
(107, 5, 'Viharamahadevi Park', 'Public park with Buddha statue.', 'Lush gardens and playgrounds.', 4.4),
(108, 5, 'Pettah Market', 'Bustling market.', 'Famous for spices, textiles, and local life.', 4.3),
(109, 5, 'Colombo Lighthouse', 'Historic lighthouse.', 'Offers coastal views and photo opportunities.', 4.2),
(110, 5, 'Dutch Hospital Colombo', 'Colonial-era complex.', 'Converted into restaurants, shops, and bars.', 4.5);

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
(1, 1, 'img\\Galle_Face.jpg', 'Galle Face ');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `district`
--
ALTER TABLE `district`
  ADD PRIMARY KEY (`district_id`);

--
-- Indexes for table `image_district`
--
ALTER TABLE `image_district`
  ADD PRIMARY KEY (`dis_image_id`),
  ADD KEY `district_id` (`district_id`);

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
  MODIFY `place_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `place_images`
--
ALTER TABLE `place_images`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `image_district`
--
ALTER TABLE `image_district`
  ADD CONSTRAINT `district_id` FOREIGN KEY (`district_id`) REFERENCES `district` (`district_id`);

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
