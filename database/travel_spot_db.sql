<<<<<<< Updated upstream
-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 28, 2025 at 02:13 PM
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
(36, 2, 'Abhayagiri Monastery', 'Ancient monastery ruins.', 'Abhayagiri Monastery ruins are an archaeological treasure.', 4.5),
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
(110, 5, 'Dutch Hospital Colombo', 'Colonial-era complex.', 'Converted into restaurants, shops, and bars.', 4.5),
(111, 6, 'Galle Fort', 'Historic fort with colonial architecture.', 'Galle Fort is a UNESCO World Heritage site with cobblestone streets, churches, and museums.', 4.5),
(112, 6, 'Unawatuna Beach', 'Popular crescent-shaped beach.', 'Unawatuna Beach offers golden sand, calm waters, and beachside restaurants.', 4.4),
(113, 6, 'Japanese Peace Pagoda', 'Serene Buddhist stupa.', 'Built by Japanese monks, offers panoramic views of the coast.', 4.3),
(114, 6, 'Jungle Beach', 'Small secluded beach.', 'Perfect for snorkeling and peaceful walks.', 4.2),
(115, 6, 'National Maritime Museum', 'Showcases maritime history.', 'Displays shipwreck artifacts and traditional boats.', 4.3),
(116, 6, 'Galle Lighthouse', 'Historic lighthouse with views.', 'Located at the edge of Galle Fort overlooking the ocean.', 4.4),
(117, 6, 'Dutch Reformed Church', '18th-century church.', 'Historic colonial church inside Galle Fort.', 4.2),
(118, 6, 'Rumassala Hill', 'Legendary hill with hiking trails.', 'Linked to the Ramayana epic, rich in flora.', 4.3),
(119, 6, 'Stilt Fishermen', 'Traditional fishing method.', 'Watch fishermen balancing on stilts in shallow waters.', 4.1),
(120, 6, 'Martin Wickramasinghe Folk Museum', 'Museum about Sri Lankan culture.', 'Displays traditional village life and artifacts.', 4.2),
(121, 7, 'Negombo Beach', 'Sandy beach with fishing village.', 'Famous for sunset views and local seafood.', 4.3),
(122, 7, 'Dutch Canal', 'Historic waterway.', 'Built during colonial times, popular for boat tours.', 4.1),
(123, 7, 'Angurukaramulla Temple', 'Famous Buddhist temple.', 'Known for its giant Buddha statue and murals.', 4.2),
(124, 7, 'Muthurajawela Marsh', 'Wetland sanctuary.', 'Great for bird watching and boat safaris.', 4.4),
(125, 7, 'St. Mary\'s Church', 'Historic church.', 'Built during colonial era with beautiful architecture.', 4.0),
(126, 7, 'Pettah Fish Market', 'Traditional fish market.', 'Active market for fresh seafood.', 4.1),
(127, 7, 'Dutch Fort Remnants', 'Historic fort ruins.', 'Old fortifications from colonial times.', 4.0),
(128, 7, 'Bellanwila Rajamaha Vihara', 'Buddhist temple.', 'Famous for its sacred Bodhi tree and temple rituals.', 4.3),
(129, 7, 'Kelaniya Raja Maha Vihara', 'Ancient temple.', 'Important Buddhist temple with rich history.', 4.5),
(130, 7, 'Gampaha Botanical Garden', 'Botanical garden.', 'Features tropical plants and walking paths.', 4.2),
(131, 8, 'Yala National Park', 'Famous wildlife park.', 'Home to leopards, elephants, and many bird species.', 4.7),
(132, 8, 'Bundala National Park', 'Bird sanctuary.', 'Important site for migratory birds and wetlands.', 4.5),
(133, 8, 'Hambantota Beach', 'Quiet coastal beach.', 'Known for serene sunsets and less crowded.', 4.3),
(134, 8, 'Magul Maha Vihara', 'Historic temple ruins.', 'Ancient Buddhist temple with stone carvings.', 4.1),
(135, 8, 'Lunugamvehera Reservoir', 'Large reservoir.', 'Popular for bird watching and scenic views.', 4.2),
(136, 8, 'Mulkirigala Rock Temple', 'Rock cave temple.', 'Ancient monastery with murals and Buddha statues.', 4.4),
(137, 8, 'Hambantota Port', 'Modern port.', 'Key commercial and development hub in the south.', 4.0),
(138, 8, 'Tissamaharama Raja Maha Vihara', 'Historic temple.', 'Ancient temple with cultural significance.', 4.3),
(139, 8, 'Yala Safari', 'Safari experience.', 'Wildlife safari with guided tours inside the park.', 4.6),
(140, 8, 'Kahandamodara Beach', 'Coastal beach.', 'Relaxed atmosphere with fishing boats and local cafes.', 4.1),
(141, 9, 'Jaffna Fort', 'Portuguese/Dutch fort.', 'Historic fort with museums and old architecture.', 4.5),
(142, 9, 'Nallur Kandaswamy Kovil', 'Famous Hindu temple.', 'Known for its festivals and Dravidian architecture.', 4.6),
(143, 9, 'Casuarina Beach', 'White sandy beach.', 'Popular for swimming and snorkeling.', 4.3),
(144, 9, 'Jaffna Library', 'Historic library.', 'Once destroyed, now rebuilt as cultural landmark.', 4.2),
(145, 9, 'Nagadeepa Purana Vihara', 'Sacred Buddhist temple.', 'Located on an island, accessible by ferry.', 4.4),
(146, 9, 'Keerimalai Hot Springs', 'Natural hot springs.', 'Popular bathing site with healing properties.', 4.1),
(147, 9, 'Delft Island', 'Island with wild ponies.', 'Accessible by ferry, known for coral and history.', 4.3),
(148, 9, 'Nainativu Island', 'Historic religious site.', 'Sacred place for Hindu and Buddhist pilgrims.', 4.2),
(149, 9, 'Jaffna Market', 'Local market.', 'Busy market for food, spices, and daily goods.', 4.0),
(150, 9, 'Point Pedro Beach', 'Northernmost beach.', 'Quiet beach with scenic coastline.', 4.1),
(151, 10, 'Kalutara Bodhiya', 'Famous Buddhist temple.', 'Historic sacred Bo tree with temple complex.', 4.5),
(152, 10, 'Kalutara Beach', 'Popular sandy beach.', 'Ideal for sunbathing and surfing.', 4.3),
(153, 10, 'Richmond Castle', 'Colonial-era mansion.', 'Famous for architecture and history.', 4.4),
(154, 10, 'Kalutara Bridge', 'Iconic bridge over river.', 'Connects north and south Kalutara.', 4.2),
(155, 10, 'Thudugala Ella', 'Scenic waterfall.', 'Waterfall surrounded by lush forest.', 4.3),
(156, 10, 'Dikkumbura Wetlands', 'Bird sanctuary.', 'Home to migratory and native birds.', 4.1),
(157, 10, 'Bentota River Safari', 'Boat ride experience.', 'Explore mangroves and local wildlife.', 4.4),
(158, 10, 'Ape Gama', 'Traditional village.', 'Cultural museum showcasing Sri Lankan heritage.', 4.2),
(159, 10, 'Kalutara Fort', 'Old Dutch fort.', 'Historic fort with views of the river.', 4.0),
(160, 10, 'Kalutara Kande Vihara', 'Large Buddhist temple.', 'Known for huge seated Buddha statue.', 4.5),
(161, 11, 'Temple of the Tooth', 'Famous Buddhist temple.', 'Houses sacred relic of Buddha.', 4.8),
(162, 11, 'Peradeniya Botanical Garden', 'Expansive botanical garden.', 'Features orchids, palms, and walking paths.', 4.7),
(163, 11, 'Kandy Lake', 'Scenic urban lake.', 'Popular for evening walks and boat rides.', 4.5),
(164, 11, 'Udawattekele Sanctuary', 'Forest reserve.', 'Great for birdwatching and short hikes.', 4.4),
(165, 11, 'Ceylon Tea Museum', 'Museum about tea.', 'Displays historic tea machinery and exhibits.', 4.3),
(166, 11, 'Bahirawakanda Vihara', 'Hilltop temple.', 'Offers panoramic views of Kandy city.', 4.2),
(167, 11, 'Royal Palace of Kandy', 'Historic palace.', 'Former residence of Kandyan kings.', 4.1),
(168, 11, 'Kandy Viewpoint', 'City viewpoint.', 'Overlooks Kandy and surrounding hills.', 4.3),
(169, 11, 'Knuckles Mountain Range', 'Hiking and nature.', 'Breathtaking mountains, rivers, and forests.', 4.6),
(170, 11, 'Gadaladeniya Temple', 'Ancient stone temple.', 'Built in 14th century with Dravidian architecture.', 4.4),
(171, 12, 'Mawanella Market', 'Local market.', 'Traditional market famous for spices and textiles.', 4.2),
(172, 12, 'Aranayake Waterfall', 'Scenic waterfall.', 'Natural waterfall surrounded by greenery.', 4.3),
(173, 12, 'Kegalle Rajamaha Vihara', 'Ancient temple.', 'Historic Buddhist temple with murals.', 4.1),
(174, 12, 'Samanalawewa Reservoir', 'Large reservoir.', 'Perfect for boating and photography.', 4.0),
(175, 12, 'Rambukkana Bridge', 'Iconic bridge.', 'Famous for trains passing near cliffs.', 4.2),
(176, 12, 'Laxapana Falls', 'Beautiful waterfall.', 'Popular destination for tourists.', 4.3),
(177, 12, 'Knuckles Range Views', 'Mountain viewpoint.', 'Spectacular natural scenery.', 4.5),
(178, 12, 'Kegalle Rubber Factory', 'Industrial site.', 'Educational visit about rubber production.', 4.0),
(179, 12, 'Ethagala Rock', 'Rock formation.', 'Interesting local hiking spot.', 4.1),
(180, 12, 'Galigamuwa Lake', 'Scenic lake.', 'Ideal for relaxation and photography.', 4.2),
(181, 13, 'Kilinochchi War Memorial', 'Memorial site.', 'Commemorates those affected by the war.', 4.0),
(182, 13, 'Kilinochchi Lagoon', 'Coastal lagoon.', 'Peaceful area with birdwatching opportunities.', 4.1),
(183, 13, 'Pooneryn Church', 'Historic church.', 'Religious site with history and architecture.', 4.2),
(184, 13, 'Kilinochchi Market', 'Local market.', 'Traditional Sri Lankan market experience.', 4.0),
(185, 13, 'Iranamadu Tank', 'Large reservoir.', 'Important irrigation site and scenic views.', 4.1),
(186, 13, 'Kilinochchi Library', 'Community library.', 'Center for education and culture.', 4.0),
(187, 13, 'Kaddukulam Temple', 'Hindu temple.', 'Sacred site for local devotees.', 4.0),
(188, 13, 'Nanthi Kadal Bridge', 'Famous bridge.', 'Known for history and river views.', 4.0),
(189, 13, 'Kilinochchi Rest Park', 'Recreational park.', 'Open space for picnics and relaxation.', 4.0),
(190, 13, 'Kilinochchi Stadium', 'Local sports stadium.', 'Venue for local games and events.', 4.1),
(191, 14, 'Athugala Rock', 'Historic rock formation.', 'Popular for climbing and views of Kurunegala.', 4.2),
(192, 14, 'Kurunegala Lake', 'Urban lake.', 'Recreation area with walking paths.', 4.3),
(193, 14, 'Ridigama Temple', 'Ancient Buddhist temple.', 'Temple with murals and historical significance.', 4.2),
(194, 14, 'Kurunegala Clock Tower', 'City landmark.', 'Iconic tower in city center.', 4.1),
(195, 14, 'Ethagala Rock', 'Seven rocks.', 'Famous for hiking and city views.', 4.3),
(196, 14, 'Buddhagaya Temple', 'Modern temple.', 'Religious site with serene atmosphere.', 4.2),
(197, 14, 'Ibbagamuwa Reservoir', 'Reservoir area.', 'Popular for picnics and fishing.', 4.0),
(198, 14, 'Panduwasnuwara', 'Archaeological site.', 'Historic ruins from ancient Sri Lanka.', 4.1),
(199, 14, 'Kurunegala Market', 'Local market.', 'Traditional market for daily goods.', 4.0),
(200, 14, 'Ringeltota Waterfall', 'Scenic waterfall.', 'Natural waterfall near Kurunegala.', 4.2),
(201, 15, 'Mannar Fort', 'Portuguese/Dutch fort.', 'Historic fort with coastal views.', 4.3),
(202, 15, 'Mannar Island Beach', 'Coastal beach.', 'Relaxing beach with fishing boats.', 4.2),
(203, 15, 'Thiruketheeswaram Temple', 'Ancient Hindu temple.', 'One of the oldest temples in Sri Lanka.', 4.4),
(204, 15, 'Vankalai Sanctuary', 'Bird sanctuary.', 'Important wetland for migratory birds.', 4.3),
(205, 15, 'Mannar Market', 'Local market.', 'Traditional market for locals.', 4.1),
(206, 15, 'Adampan Church', 'Historic church.', 'Colonial-era church with architecture.', 4.0),
(207, 15, 'Mannar Baobab Tree', 'Unique tree.', 'Rare Baobab trees on Mannar Island.', 4.2),
(208, 15, 'Pesalai Beach', 'Secluded beach.', 'Peaceful area for swimming and sunbathing.', 4.1),
(209, 15, 'Mannar Lighthouse', 'Historic lighthouse.', 'Guides ships along northern coast.', 4.3),
(210, 15, 'Thoddaveli Beach', 'Coastal area.', 'Quiet beach with scenic sunsets.', 4.0),
(211, 16, 'Aluvihare Rock Temple', 'Historic Buddhist temple.', 'Famous for ancient manuscripts and murals.', 4.5),
(212, 16, 'Sigiriya Rock', 'Ancient rock fortress.', 'UNESCO World Heritage site with frescoes.', 4.8),
(213, 16, 'Dambulla Cave Temple', 'Rock temple complex.', 'Famous for Buddha statues and murals.', 4.7),
(214, 16, 'Hiriwadunna Village', 'Cultural village.', 'Traditional Sri Lankan village experience.', 4.3),
(215, 16, 'Matale Spice Garden', 'Spice plantation.', 'Shows local spices and traditional cultivation.', 4.4),
(216, 16, 'Sembuwatta Lake', 'Artificial lake.', 'Scenic area for walks and photography.', 4.3),
(217, 16, 'Nalanda Gedige', 'Ancient temple.', 'Prehistoric stone temple with architectural value.', 4.2),
(218, 16, 'Kaudulla National Park', 'Wildlife park.', 'Elephants and other animals in natural habitat.', 4.6),
(219, 16, 'Matale Market', 'Local market.', 'Traditional marketplace for goods.', 4.2),
(220, 16, 'Kandegedara Waterfall', 'Waterfall area.', 'Beautiful natural waterfall surrounded by forest.', 4.1),
(221, 17, 'Matara Fort', 'Dutch fort.', 'Historic fort near the coast.', 4.4),
(222, 17, 'Polhena Beach', 'Safe swimming beach.', 'Popular for snorkeling and calm waters.', 4.5),
(223, 17, 'Paravi Duwa Temple', 'Temple on small island.', 'Serene Buddhist temple near Matara town.', 4.3),
(224, 17, 'Star Fort', 'Small fort.', 'Part of colonial fortifications.', 4.1),
(225, 17, 'Weherahena Temple', 'Buddhist temple.', 'Temple with large seated Buddha statue.', 4.5),
(226, 17, 'Dutch Reformed Church', 'Historic church.', 'Colonial-era church still in use.', 4.2),
(227, 17, 'Matara Market', 'Local market.', 'Traditional market for locals.', 4.0),
(228, 17, 'Nilwala River', 'Scenic river.', 'Boat rides and fishing opportunities.', 4.1),
(229, 17, 'Dondra Lighthouse', 'Southern lighthouse.', 'Iconic lighthouse with panoramic views.', 4.6),
(230, 17, 'Talalla Beach', 'Secluded beach.', 'Peaceful area away from crowds.', 4.3),
(231, 18, 'Yala East', 'National park area.', 'Wildlife sanctuary with elephants and leopards.', 4.6),
(232, 18, 'Bibile Forest', 'Dense forest area.', 'Great for hiking and nature walks.', 4.4),
(233, 18, 'Maduru Oya Reservoir', 'Large reservoir.', 'Popular for boating and fishing.', 4.3),
(234, 18, 'Weheragala Temple', 'Buddhist temple.', 'Historic temple with scenic surroundings.', 4.2),
(235, 18, 'Monaragala Market', 'Local market.', 'Traditional market with fresh produce.', 4.1),
(236, 18, 'Diyagala Falls', 'Waterfall.', 'Natural waterfall in forested area.', 4.3),
(237, 18, 'Segiri Vihara', 'Ancient temple.', 'Buddhist temple with historical significance.', 4.2),
(238, 18, 'Kataragama Temple', 'Famous pilgrimage site.', 'Sacred place for multiple religions.', 4.5),
(239, 18, 'Maduru Oya National Park', 'Protected area.', 'Safari and wildlife viewing destination.', 4.6),
(240, 18, 'Ridiyagama Safari Park', 'Zoo and safari.', 'Conservation park with various animals.', 4.4),
(241, 19, 'Mullaitivu Beach', 'Coastal beach.', 'Peaceful beach with golden sand.', 4.2),
(242, 19, 'Kilinochchi Reservoir', 'Large reservoir.', 'Fishing and scenic views.', 4.1),
(243, 19, 'Mullaitivu War Memorial', 'Historic memorial.', 'Commemorates war history and victims.', 4.0),
(244, 19, 'Puthukudiyiruppu Temple', 'Buddhist temple.', 'Religious site with traditional architecture.', 4.2),
(245, 19, 'Oddusuddan Lagoon', 'Coastal lagoon.', 'Birdwatching and photography spot.', 4.1),
(246, 19, 'Nanthi Kadal Bridge', 'Historic bridge.', 'Famous in local history.', 4.0),
(247, 19, 'Mullaitivu Market', 'Local market.', 'Traditional market for local goods.', 4.0),
(248, 19, 'Thunukkai Beach', 'Quiet beach.', 'Secluded and calm area for visitors.', 4.1),
(249, 19, 'Mullaitivu Church', 'Historic church.', 'Old colonial-era church.', 4.0),
(250, 19, 'Palai Lagoon', 'Scenic lagoon.', 'Relaxing area with nature views.', 4.1),
(251, 20, 'Gregory Lake', 'Scenic lake.', 'Boating, walking, and recreational area.', 4.7),
(252, 20, 'Hakgala Botanical Garden', 'Botanical garden.', 'Diverse plants and scenic views.', 4.5),
(253, 20, 'Pedro Tea Estate', 'Tea plantation.', 'Tea factory tour and scenic plantations.', 4.6),
(254, 20, 'Nuwara Eliya Golf Club', 'Golf course.', 'Historic golf course with greenery.', 4.4),
(255, 20, 'Victoria Park', 'Urban park.', 'Peaceful gardens with flowers and walking paths.', 4.3),
(256, 20, 'Seetha Amman Temple', 'Hindu temple.', 'Colorful temple with legend of Ramayana.', 4.2),
(257, 20, 'Lover\'s Leap Waterfall', 'Waterfall.', 'Scenic waterfall in lush surroundings.', 4.4),
(258, 20, 'Nuwara Eliya Market', 'Local market.', 'Traditional market for food and souvenirs.', 4.1),
(259, 20, 'Hakgala Peak', 'Mountain viewpoint.', 'Panoramic views of Nuwara Eliya.', 4.5),
(260, 20, 'Ambewela Farm', 'Dairy farm.', 'Cows and cheese production, visitor-friendly.', 4.3),
(261, 21, 'Ancient City of Polonnaruwa', 'UNESCO site.', 'Ruins of ancient capital, temples and statues.', 4.8),
(262, 21, 'Parakrama Samudra', 'Large reservoir.', 'Scenic area for boat rides.', 4.6),
(263, 21, 'Gal Vihara', 'Rock temple.', 'Famous Buddha statues carved in granite.', 4.7),
(264, 21, 'Rankoth Vehera', 'Buddhist stupa.', 'Historic stupa with cultural significance.', 4.5),
(265, 21, 'Polonnaruwa Museum', 'Museum.', 'Exhibits of artifacts and history.', 4.3),
(266, 21, 'Kiri Vehera', 'Ancient stupa.', 'Buddhist temple complex.', 4.4),
(267, 21, 'Nissanka Latha Mandapaya', 'Historic structure.', 'Architectural marvel from Polonnaruwa era.', 4.3),
(268, 21, 'Watadageya', 'Ancient relic house.', 'Well-preserved circular relic house.', 4.4),
(269, 21, 'Polonnaruwa Market', 'Local market.', 'Traditional market for locals.', 4.2),
(270, 21, 'Aralaganwila Temple', 'Buddhist temple.', 'Popular place of worship.', 4.1),
(271, 22, 'Kalpitiya Beach', 'Popular beach.', 'Water sports and kite surfing spot.', 4.6),
(272, 22, 'Wilpattu National Park', 'Wildlife park.', 'Elephants, leopards, and forest safari.', 4.7),
(273, 22, 'Puttalam Lagoon', 'Coastal lagoon.', 'Birdwatching and fishing opportunities.', 4.3),
(274, 22, 'Munneswaram Temple', 'Hindu temple.', 'Sacred temple with colorful rituals.', 4.5),
(275, 22, 'Puttalam Market', 'Local market.', 'Traditional market for daily goods.', 4.1),
(276, 22, 'Kalpitiya Dolphin Safari', 'Boat tour.', 'Chance to see dolphins in wild.', 4.6),
(277, 22, 'Karuwalagaswewa Lagoon', 'Scenic lagoon.', 'Relaxing nature and fishing spot.', 4.2),
(278, 22, 'Kite Surfing Center', 'Adventure sports.', 'Water sport experience for visitors.', 4.5),
(279, 22, 'Puttalam Church', 'Historic church.', 'Colonial-era building with significance.', 4.1),
(280, 22, 'Dutch Fort Puttalam', 'Historic fort.', 'Old fortification near lagoon.', 4.0),
(281, 23, 'Ratnapura Market', 'Gemstone market.', 'Known as “City of Gems” with vibrant market.', 4.5),
(282, 23, 'Samanalawewa Reservoir', 'Large reservoir.', 'Boating and nature views.', 4.4),
(283, 23, 'Bopath Ella', 'Waterfall.', 'Popular scenic waterfall.', 4.6),
(284, 23, 'Muthugal Ela Forest', 'Forest area.', 'Hiking and nature experience.', 4.3),
(285, 23, 'Gem Museum Ratnapura', 'Museum.', 'Showcases gem mining and history.', 4.4),
(286, 23, 'Samanalawewa Dam', 'Hydropower dam.', 'Engineering marvel with views.', 4.2),
(287, 23, 'Belihuloya River', 'Scenic river.', 'Adventure activities and fishing.', 4.3),
(288, 23, 'Alupola Reservoir', 'Reservoir.', 'Birdwatching and peaceful scenery.', 4.2),
(289, 23, 'Udawana Temple', 'Buddhist temple.', 'Historic temple with local significance.', 4.3),
(290, 23, 'Ratnapura Rock', 'Natural rock formation.', 'Good for climbing and photography.', 4.1),
(291, 24, 'Nilaveli Beach', 'Popular beach.', 'White sand and calm waters.', 4.7),
(292, 24, 'Pigeon Island', 'Marine national park.', 'Snorkeling and coral reefs.', 4.8),
(293, 24, 'Koneswaram Temple', 'Historic temple.', 'Ancient Hindu temple on cliff.', 4.7),
(294, 24, 'Fort Frederick', 'Historic fort.', 'Built during colonial period, scenic views.', 4.4),
(295, 24, 'Trincomalee Harbor', 'Natural harbor.', 'Scenic port area and sightseeing.', 4.3),
(296, 24, 'Uppuveli Beach', 'Coastal beach.', 'Relaxing beach with resorts nearby.', 4.5),
(297, 24, 'Hot Water Beach', 'Thermal spring beach.', 'Unique natural hot water bubbling on sand.', 4.6),
(298, 24, 'Trincomalee Market', 'Local market.', 'Traditional marketplace for locals.', 4.2),
(299, 24, 'Lovers\' Bay', 'Secluded beach.', 'Perfect for photography and relaxation.', 4.4),
(300, 24, 'Buddha Statue Trincomalee', 'Large Buddha statue.', 'Scenic hilltop statue overlooking sea.', 4.3),
(301, 25, 'Vavuniya Town Center', 'City hub.', 'Commercial and administrative center.', 4.1),
(302, 25, 'Vavuniya Lagoon', 'Scenic lagoon.', 'Birdwatching and boat rides.', 4.2),
(303, 25, 'Vavuniya Temple', 'Buddhist temple.', 'Popular local temple with cultural significance.', 4.3),
(304, 25, 'Kovil Vavuniya', 'Hindu temple.', 'Colorful temple with traditional ceremonies.', 4.2),
(305, 25, 'Vavuniya Market', 'Local market.', 'Traditional market for fresh produce.', 4.1),
(306, 25, 'Iranamadu Tank', 'Reservoir.', 'Irrigation and fishing area.', 4.2),
(307, 25, 'Vavuniya Railway Station', 'Historic railway station.', 'Transport hub with colonial architecture.', 4.0),
(308, 25, 'Mulliyan Kulam', 'Reservoir.', 'Peaceful area for relaxation and walking.', 4.1),
(309, 25, 'Vavuniya Library', 'Public library.', 'Cultural and educational hub.', 4.0),
(310, 25, 'A9 Highway Viewpoint', 'Scenic viewpoint.', 'Overlooks highway and surrounding area.', 4.1);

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
  MODIFY `place_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=311;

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
=======
-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.3 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for travel_spot_db
CREATE DATABASE IF NOT EXISTS `travel_spot_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `travel_spot_db`;

-- Dumping structure for table travel_spot_db.district
CREATE TABLE IF NOT EXISTS `district` (
  `district_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`district_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table travel_spot_db.district: ~25 rows (approximately)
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

-- Dumping structure for table travel_spot_db.image_district
CREATE TABLE IF NOT EXISTS `image_district` (
  `dis_image_id` int NOT NULL,
  `img_loc` varchar(200) NOT NULL DEFAULT '',
  `district_id` int NOT NULL DEFAULT (0),
  PRIMARY KEY (`dis_image_id`),
  KEY `district_id` (`district_id`),
  CONSTRAINT `district_id` FOREIGN KEY (`district_id`) REFERENCES `district` (`district_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table travel_spot_db.image_district: ~9 rows (approximately)
INSERT INTO `image_district` (`dis_image_id`, `img_loc`, `district_id`) VALUES
	(1, 'img/Distric_img/colombo.png', 5),
	(2, 'img/Distric_img/Auradapura.png', 2),
	(3, 'img\\Distric_img\\Baddegama.png', 23),
	(4, 'img\\Distric_img\\Baddegama.png', 1),
	(5, 'img\\Distric_img\\Baddegama.png', 3),
	(6, 'img\\Distric_img\\Jaffna.png', 9),
	(7, 'img/Distric_img/Kaluthara.png', 10),
	(8, 'img/Distric_img/Hambantota.png', 8),
	(9, 'img\\Distric_img\\Kurunegala.png', 14),
	(10, 'img\\Distric_img\\Kandy.png', 11);

-- Dumping structure for table travel_spot_db.place
CREATE TABLE IF NOT EXISTS `place` (
  `place_id` int NOT NULL AUTO_INCREMENT,
  `district_id` int NOT NULL,
  `place_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `place_short_description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `place_full_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `place_average_rating` decimal(2,1) NOT NULL DEFAULT '0.0',
  PRIMARY KEY (`place_id`),
  KEY `district_id` (`district_id`),
  CONSTRAINT `place_ibfk_1` FOREIGN KEY (`district_id`) REFERENCES `district` (`district_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table travel_spot_db.place: ~20 rows (approximately)
INSERT INTO `place` (`place_id`, `district_id`, `place_name`, `place_short_description`, `place_full_description`, `place_average_rating`) VALUES
	(1, 5, 'Galle Face', 'An expansive urban park by the sea, popular for leisure and food.', 'Galle Face Green is a 5 ha (12 acres) urban park, which stretches for 500 m (1,600 ft) along the coast, in the heart of Colombo, Sri Lanka. The promenade is a popular destination for tourists and residents alike, offering panoramic views of the Indian Ocean, a vibrant street food scene, and kite flying.', 4.5),
	(2, 5, 'Gangaramaya Temple', 'A beautifully intricate Buddhist temple with a museum and educational center.', 'Gangaramaya Temple is one of the most important temples in Colombo, Sri Lanka, being a mix of modern architecture and cultural essence. The temple complex includes the Vihara (temple), the Cetiya (Pagoda), the Bodhi tree, the Vahalkada, the museum, the library, the residential hall, the Pirivena (educational institute) and the Aloka Pooja (hall for offerings).', 4.7),
	(3, 5, 'National Museum of Colombo', 'The largest museum in Sri Lanka, showcasing the country\'s rich cultural and natural heritage.', 'The National Museum of Colombo, also known as the Sri Lanka National Museum, is one of the two largest museums in Sri Lanka. It houses a vast collection of artifacts including royal regalia, ancient weapons, and a collection of palm-leaf manuscripts. It offers a comprehensive overview of Sri Lanka\'s history from ancient times to the colonial era.', 4.4),
	(4, 5, 'Beira Lake', 'A scenic lake in Colombo with tranquil boat rides and city views.', 'Beira Lake is a peaceful lake in central Colombo, perfect for boat rides and relaxation. The lake is home to small islands, including a temple, and is surrounded by walking paths for locals and tourists alike.', 4.3),
	(5, 5, 'Old Parliament Building', 'Iconic colonial-era building with historical and political significance.', 'Built during the British colonial period, the Old Parliament Building in Colombo is a landmark of political and architectural heritage. Visitors admire its neoclassical design and historical importance in the country’s legislative history.', 4.2),
	(6, 5, 'Independence Square', 'A landmark monument celebrating Sri Lanka’s independence with gardens.', 'Independence Square in Colombo commemorates Sri Lanka’s independence from British rule. It features statues, expansive gardens, walking paths, and serves as a cultural and historical focal point for visitors.', 4.5),
	(7, 5, 'Viharamahadevi Park', 'A spacious park with gardens, playgrounds, and a large Buddha statue.', 'Viharamahadevi Park is Colombo’s largest public park, featuring lush gardens, children’s playgrounds, and a prominent Buddha statue. It is a popular spot for families and tourists to relax and enjoy nature.', 4.4),
	(8, 5, 'Pettah Market', 'Bustling market famous for spices, textiles, and vibrant local life.', 'Pettah Market is a busy commercial hub in Colombo, offering a wide variety of goods such as spices, textiles, electronics, and street food. It provides an authentic local shopping experience.', 4.3),
	(9, 5, 'Colombo Lighthouse', 'A historic lighthouse offering coastal views and photo opportunities.', 'The Colombo Lighthouse stands as a significant coastal landmark, guiding ships and providing scenic views of the harbor. It is a popular spot for photography and sightseeing.', 4.2),
	(10, 5, 'Dutch Hospital Colombo', 'Colonial-era complex converted into restaurants, shops, and bars.', 'The Dutch Hospital in Colombo is one of the oldest buildings in the city, transformed into a commercial and entertainment hub. Visitors can enjoy dining, shopping, and historical architecture in a vibrant setting.', 4.5),
	(11, 6, 'Galle Fort', 'A UNESCO World Heritage Site with colonial-era architecture and ocean views.', 'Galle Fort, built first by the Portuguese and later fortified by the Dutch, is one of Sri Lanka’s most iconic landmarks. The fort is a living city with cobblestone streets, churches, museums, cafes, and boutique shops. Its ramparts overlook the Indian Ocean, making it a favorite sunset spot.', 4.8),
	(12, 6, 'Jungle Beach, Unawatuna', 'A hidden beach surrounded by jungle, perfect for snorkeling.', 'Jungle Beach near Unawatuna is a small, secluded bay with golden sand and turquoise waters. The calm sea makes it a great snorkeling destination where visitors can see coral and tropical fish. Its remote atmosphere attracts those seeking peace away from crowded beaches.', 4.6),
	(13, 6, 'Unawatuna Beach', 'A popular crescent-shaped beach ideal for swimming and nightlife.', 'Unawatuna is one of Sri Lanka’s most famous beaches, known for its lively atmosphere and safe swimming conditions. It features beachside restaurants, bars, and guesthouses, making it a favorite for both relaxation and nightlife. Sunsets here are particularly stunning.', 4.7),
	(14, 6, 'Japanese Peace Pagoda', 'A serene Buddhist stupa offering panoramic coastal views.', 'Built by Japanese monks, the Peace Pagoda near Unawatuna symbolizes harmony and non-violence. Located on a hilltop, it offers 360° views of Galle’s coast and jungle. It’s also a peaceful place for meditation and reflection.', 4.5),
	(15, 6, 'National Maritime Museum', 'A museum showcasing Sri Lanka’s rich maritime history.', 'Situated inside Galle Fort, the National Maritime Museum displays shipwreck artifacts, ancient maps, and models of traditional boats. It highlights Sri Lanka’s long relationship with trade, navigation, and ocean life.', 4.3),
	(16, 6, 'Galle Lighthouse', 'A picturesque lighthouse on the edge of Galle Fort.', 'A picturesque lighthouse on the edge of Galle Fort.', 4.6),
	(17, 6, 'Dutch Reformed Church (Groote Kerk)', 'A historic 18th-century church inside Galle Fort.', 'A historic 18th-century church inside Galle Fort.', 4.4),
	(18, 6, 'Sea Turtle Hatchery (Habaraduwa)', 'A conservation project protecting endangered sea turtles.', 'The Habaraduwa Turtle Hatchery rescues turtle eggs from local beaches, incubates them safely, and releases hatchlings into the sea. Visitors can learn about different turtle species and even witness baby turtles being released at sunset.', 4.5),
	(19, 6, 'Stilt Fishermen in Koggala', 'A traditional fishing method unique to Sri Lanka’s southern coast.', 'Near Galle, fishermen still practice the centuries-old method of stilt fishing, where they balance on wooden poles anchored in shallow waters. Tourists can watch or even try the technique while learning about its cultural heritage.', 4.2),
	(20, 6, 'Rumassala Hill', 'A legendary hill linked to the Ramayana epic with rare plants.', 'Rumassala Hill is a forested headland said to be part of a Himalayan mountain dropped by Hanuman during the Ramayana legend. The hill is rich in medicinal plants and offers hiking trails with views of Galle’s coastline.', 4.4);

-- Dumping structure for table travel_spot_db.place_images
CREATE TABLE IF NOT EXISTS `place_images` (
  `image_id` int NOT NULL AUTO_INCREMENT,
  `place_id` int NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `caption` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`image_id`),
  KEY `place_id` (`place_id`),
  CONSTRAINT `place_images_ibfk_1` FOREIGN KEY (`place_id`) REFERENCES `place` (`place_id`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table travel_spot_db.place_images: ~3 rows (approximately)
INSERT INTO `place_images` (`image_id`, `place_id`, `image_path`, `caption`) VALUES
	(1, 1, '/img/Galle_Face.jpg', 'Galle Face'),
	(2, 4, '/img/Beriya_Lake.jpg', 'Beriya Lake'),
	(3, 11, '/img/Galle_Fort.jpg', 'Galle Fort');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
>>>>>>> Stashed changes
