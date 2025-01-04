-- Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS lemma;
USE lemma;

-- Set SQL mode and time zone
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";
-- --------------------------------------------------------
-- Table structure for table `user`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `user` (
  `User_Id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(255) NOT NULL,
  `Surname` VARCHAR(255) NOT NULL,
  `Address` VARCHAR(255) DEFAULT NULL,
  `Photo` VARCHAR(255) DEFAULT NULL,
  `Mobile_Number` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`User_Id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `event`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `event` (
  `Event_Id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(50) NOT NULL,
  `Description` VARCHAR(255) NOT NULL,
  `photo` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`Event_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table `event`
INSERT INTO `event` (`Event_Id`, `Name`, `Description`, `photo`) VALUES
(1, 'Graduation', 'A proud moment deserves an unforgettable celebration.', '../assets/Images/photos/graduations.jpg'),
(2, 'Weddings', 'Your love story deserves the perfect beginning.', '../assets/Images/photos/weddings.jpg'),
(3, 'Birthday', 'Celebrate life with a party as unique as you are.', '../assets/Images/photos/birthday2s.jpg'),
(4, 'Corporate Prestige Events', 'Creating memorable experiences for your business and team.', '../assets/Images/photos/formal partys.jpg'),
(5, 'Signature Events for Every Occasion', 'Because every moment deserves to be celebrated.', '../assets/Images/photos/party1s.jpg'),
(6, 'Baby Arrival Celebration', 'Welcoming a precious new life with love and laughter!', '../assets/Images/photos/babys.jpg');

-- --------------------------------------------------------
-- Table structure for table `feedback`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `feedback` (
  `feedback_id` INT PRIMARY KEY AUTO_INCREMENT,
  `user_name` VARCHAR(255) NOT NULL,
  `feedback_text` TEXT NOT NULL,
  `event_type` VARCHAR(100) NOT NULL,
  `image_path` VARCHAR(255),
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `messaging`
-- --------------------------------------------------------
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- --------------------------------------------------------
-- Table structure for table `user`
-- --------------------------------------------------------
-- --------------------------------------------------------
-- Table structure for table `messages`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `messages` (
    `message_id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT NOT NULL,
    `message_type` ENUM('user', 'bot') NOT NULL,
    `content` TEXT NOT NULL,
    `timestamp` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `session_id` VARCHAR(50) NOT NULL,
    `is_read` BOOLEAN DEFAULT FALSE,
    `intent` VARCHAR(100),
    `sentiment` VARCHAR(50),
    FOREIGN KEY (`user_id`) REFERENCES `user`(`User_Id`) ON DELETE CASCADE,
    INDEX `idx_session` (`session_id`),
    INDEX `idx_user_session` (`user_id`, `session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `chat_history`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `chat_history` (
    `message_id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT NOT NULL,
    `user_message` TEXT NOT NULL,
    `bot_response` TEXT NOT NULL,
    `timestamp` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `session_id` VARCHAR(50),
    `context` TEXT,
    FOREIGN KEY (`user_id`) REFERENCES `user`(`User_Id`) ON DELETE CASCADE,
    INDEX `idx_user_session` (`user_id`, `session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



-- --------------------------------------------------------
-- Table structure for table `product`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `product` (
  `product_id` INT NOT NULL AUTO_INCREMENT,
  `User_Id` INT NOT NULL,
  `Name` VARCHAR(50) NOT NULL,
  `photo` VARCHAR(255) NOT NULL,
  `price` FLOAT NOT NULL,
  `discription` VARCHAR(255) NOT NULL,
  `theme_id` INT NOT NULL,
  PRIMARY KEY (`product_id`),
  KEY `foreign_key_theme_product` (`theme_id`),
  KEY `foreign_key_user_product` (`User_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `rating`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `rating` (
  `Rating_id` INT NOT NULL AUTO_INCREMENT,
  `Product_id` INT NOT NULL,
  `User_Id` INT NOT NULL,
  `comment` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`Rating_id`),
  KEY `foreign_key_rating_product` (`Product_id`),
  KEY `foreign_key_rating_user` (`User_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `services`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `services` (
  `Service_Id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(50) NOT NULL,
  `Description` VARCHAR(255) NOT NULL,
  `photo` VARCHAR(255) NOT NULL,
  `Event_Id` INT DEFAULT NULL,
  PRIMARY KEY (`Service_Id`),
  KEY `Event_Id_fk` (`Event_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table `services`
INSERT INTO `services` (`Service_Id`, `Name`, `Description`, `photo`, `Event_Id`) VALUES
(1, 'Enchanting Décor Creations', 'Transforming spaces into breathtaking settings.', '../assets/Images/EventsPhotos/weddingdeco.jpeg', 1),
(2, 'Cinematic Photography & Videography', 'Capturing the essence of your special moments.', '../assets/Images/EventsPhotos/Wedding_photographer_at_work.jpg', 1),
(3, 'Professional Event Staffing Solutions', 'Your trusted team for seamless service.', '../assets/Images/EventsPhotos/how-to-staff-events-professional-event-staffing-planning.jpeg', 1),
(4, 'Gourmet Culinary Experiences', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/weddingfood.jpg', 1),
(5, 'Stylish Attire & Accessories', 'Look and feel your best on your special day.', '../assets/Images/EventsPhotos/wedding_outfit.jpg', 1),
(6, 'Premier Venue Selection', 'Find the ideal location for your unforgettable event.', '../assets/Images/EventsPhotos/weddingvenue.jpeg', 1),
(7, 'Enchanting Décor Creations', 'Transforming spaces into breathtaking settings.', '../assets/Images/EventsPhotos/graduation_decor.webp', 2),
(8, 'Cinematic Photography & Videography', 'Capturing the essence of your special moments.', '../assets/Images/EventsPhotos/graduation_photography.png', 2),
(9, 'Professional Event Staffing Solutions', 'Your trusted team for seamless service.', '../assets/Images/EventsPhotos/how-to-staff-events-professional-event-staffing-planning.jpeg', 2),
(10, 'Gourmet Culinary Experiences', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/graduation_food2.jpg', 2),
(11, 'Stylish Attire & Accessories', 'Look and feel your best on your special day.', '../assets/Images/EventsPhotos/graduation_outfit.jpg', 2),
(12, 'Premier Venue Selection', 'Find the ideal location for your unforgettable event.', '../assets/Images/EventsPhotos/graduation_venue.jpeg', 2),
(13, 'Enchanting Décor Creations', 'Transforming spaces into breathtaking settings.', '../assets/Images/EventsPhotos/birthday_deco.jpg', 3),
(14, 'Cinematic Photography & Videography', 'Capturing the essence of your special moments.', '../assets/Images/EventsPhotos/birthday_photgraph.webp', 3),
(15, 'Professional Event Staffing Solutions', 'Your trusted team for seamless service.', '../assets/Images/EventsPhotos/how-to-staff-events-professional-event-staffing-planning.jpeg', 3),
(16, 'Gourmet Culinary Experiences', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/birthday_food.jpeg', 3),
(17, 'Stylish Attire & Accessories', 'Look and feel your best on your special day.', '../assets/Images/EventsPhotos/birthday_dress.avif', 3),
(18, 'Premier Venue Selection', 'Find the ideal location for your unforgettable event.', '../assets/Images/EventsPhotos/birthday_venue.jpg', 3),
(19, 'Enchanting Décor Creations', 'Transforming spaces into breathtaking settings.', '../assets/Images/EventsPhotos/Prestige_decor.jpg', 4),
(20, 'Cinematic Photography & Videography', 'Capturing the essence of your special moments.', '../assets/Images/EventsPhotos/prestige_photographer.webp', 4),
(21, 'Professional Event Staffing Solutions', 'Your trusted team for seamless service.', '../assets/Images/EventsPhotos/how-to-staff-events-professional-event-staffing-planning.jpeg', 4),
(22, 'Gourmet Culinary Experiences', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/prestige_food.jpg', 4),
(23, 'Stylish Attire & Accessories', 'Look and feel your best on your special day.', '../assets/Images/EventsPhotos/prestige_outfit.webp', 4),
(24, 'Premier Venue Selection', 'Find the ideal location for your unforgettable event.', '../assets/Images/EventsPhotos/prestige_venue.jpg', 4),
(25, 'Enchanting Décor Creations', 'Transforming spaces into breathtaking settings.', '../assets/Images/EventsPhotos/standard_deco.jpg', 5),
(26, 'Cinematic Photography & Videography', 'Capturing the essence of your special moments.', '../assets/Images/EventsPhotos/standard_photographer.webp', 5),
(27, 'Professional Event Staffing Solutions', 'Your trusted team for seamless service.', '../assets/Images/EventsPhotos/how-to-staff-events-professional-event-staffing-planning.jpeg', 5),
(28, 'Gourmet Culinary Experiences', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/standard_food.avif', 5),
(29, 'Stylish Attire & Accessories', 'Look and feel your best on your special day.', '../assets/Images/EventsPhotos/standard_outfit.jpeg', 5),
(30, 'Premier Venue Selection', 'Find the ideal location for your unforgettable event.', '../assets/Images/EventsPhotos/standard_venue.jpg', 5),
(31, 'Enchanting Décor Creations', 'Transforming spaces into breathtaking settings.', '../assets/Images/EventsPhotos/baby_deco.png', 6),
(32, 'Cinematic Photography & Videography', 'Capturing the essence of your special moments.', '../assets/Images/EventsPhotos/baby_photographer.jpg', 6),
(33, 'Professional Event Staffing Solutions', 'Your trusted team for seamless service.', '../assets/Images/EventsPhotos/how-to-staff-events-professional-event-staffing-planning.jpeg', 6),
(34, 'Gourmet Culinary Experiences', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/baby_food.jpg', 6),
(35, 'Stylish Attire & Accessories', 'Look and feel your best on your special day.', '../assets/Images/EventsPhotos/baby_clothes.webp', 6),
(36, 'Premier Venue Selection', 'Find the ideal location for your unforgettable event.', '../assets/Images/EventsPhotos/baby_venue.jpeg', 6),
(37, 'Catering', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/catering.jpg', NULL),
(38, 'Photography & Videography', 'Capture memories of your special moments.', '../assets/Images/EventsPhotos/photography.jpg', NULL),
(39, 'Venue Selection', 'Find the perfect location for your event.', '../assets/Images/EventsPhotos/venue.jpg', NULL),
(40, 'Event Staffing', 'Professional staff to manage your event.', '../assets/Images/EventsPhotos/staffing.jpg', NULL);

-- --------------------------------------------------------
-- Table structure for table `theme`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `theme` (
  `Theme_Id` INT NOT NULL AUTO_INCREMENT,
  `Title` VARCHAR(50) NOT NULL,
  `picture` VARCHAR(255) NOT NULL,
  `description` VARCHAR(255) NOT NULL,
  `Service_Id` INT NOT NULL,
  PRIMARY KEY (`Theme_Id`),
  KEY `rel_theme_service` (`Service_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table `theme`
INSERT INTO `theme` (`Theme_Id`, `Title`, `picture`, `description`, `Service_Id`) VALUES
(1, 'Provide Romantic Garden Wedding Décor', '../assets/Images/Themes/wedding_garden.jpg', 'Romantic garden-themed wedding décor.', 1),
(2, 'Offer Serene Beach Wedding Décor', '../assets/Images/Themes/wedding_beach.jpg', 'Serene beach-themed wedding décor.', 1),
(3, 'Arrange Elegant Home Wedding Décor', '../assets/Images/Themes/wedding_home.jpg', 'Elegant home-themed wedding décor.', 1),
(4, 'Design Modern Indoor Wedding Décor', '../assets/Images/Themes/wedding_indoor.jpg', 'Modern indoor-themed wedding décor.', 1),
(5, 'Deliver Luxurious Ballroom Wedding Décor', '../assets/Images/Themes/wedding_ballroom.jpg', 'Luxurious ballroom-themed wedding décor.', 1),
(6, 'Craft Bohemian Wedding Décor', '../assets/Images/Themes/wedding_bohemian.jpg', 'Bohemian-themed wedding décor.', 1),
(7, 'Sell or Rent a Caftan', '../assets/Images/Themes/wedding_caftan.jpg', 'Traditional caftan for weddings.', 5),
(8, 'Sell or Rent Robe Kabyle', '../assets/Images/Themes/wedding_robe_kabyle.jpg', 'Traditional Kabyle robe for weddings.', 5),
(9, 'Sell or Rent a Melhfa', '../assets/Images/Themes/wedding_melhfa.jpg', 'Traditional melhfa for weddings.', 5),
(10, 'Sell or Rent a Guendora', '../assets/Images/Themes/wedding_guendora.jpg', 'Traditional guendora for weddings.', 5),
(11, 'Sell or Rent Chedda Tlemcenia', '../assets/Images/Themes/wedding_chedda.jpg', 'Traditional Tlemcenia chedda for weddings.', 5),
(12, 'Sell or Rent a Blousa', '../assets/Images/Themes/wedding_blousa.jpg', 'Traditional blousa for weddings.', 5),
(13, 'Sell or Rent an Evening Gown', '../assets/Images/Themes/wedding_gown.jpg', 'Elegant evening gown for weddings.', 5),
(14, 'Sell or Rent a Wedding Dress', '../assets/Images/Themes/wedding_dress.jpg', 'Beautiful wedding dress for brides.', 5),
(15, 'Offer Enchanting Outdoor Graduation Décor', '../assets/Images/Themes/graduation_outdoor.jpg', 'Enchanting outdoor-themed graduation décor.', 7),
(16, 'Provide Elegant Home Graduation Décor', '../assets/Images/Themes/graduation_home.jpg', 'Elegant home-themed graduation décor.', 7),
(17, 'Deliver Garden Graduation Décor', '../assets/Images/Themes/graduation_garden.jpg', 'Garden-themed graduation décor.', 7),
(18, 'Arrange Modern Indoor Graduation Décor', '../assets/Images/Themes/graduation_indoor.jpg', 'Modern indoor-themed graduation décor.', 7),
(19, 'Set Up Luxurious Ballroom Graduation Décor', '../assets/Images/Themes/graduation_ballroom.jpg', 'Luxurious ballroom-themed graduation décor.', 7),
(20, 'Sell Classic Black Graduation Outfits', '../assets/Images/Themes/graduation_black.jpg', 'Classic black graduation outfits.', 11),
(21, 'Provide Soft Blue Graduation Outfits', '../assets/Images/Themes/graduation_blue.jpg', 'Soft blue graduation outfits.', 11),
(22, 'Offer Baby Pink Graduation Outfits', '../assets/Images/Themes/graduation_pink.jpg', 'Baby pink graduation outfits.', 11),
(23, 'Design Other Graduation Outfit Themes', '../assets/Images/Themes/graduation_other.jpg', 'Custom graduation outfit themes.', 11),
(24, 'Deliver Enchanting Home Birthday Décor', '../assets/Images/Themes/birthday_home.jpg', 'Enchanting home-themed birthday décor.', 13),
(25, 'Set Up Soft Garden Birthday Décor', '../assets/Images/Themes/birthday_garden.jpg', 'Soft garden-themed birthday décor.', 13),
(26, 'Offer Refreshing and Serene Beach Birthday Décor', '../assets/Images/Themes/birthday_beach.jpg', 'Refreshing beach-themed birthday décor.', 13),
(27, 'Provide Elegant Dark Theme Birthday Décor', '../assets/Images/Themes/birthday_dark.jpg', 'Elegant dark-themed birthday décor.', 13),
(28, 'Arrange Luxurious Pink Birthday Décor', '../assets/Images/Themes/birthday_pink.jpg', 'Luxurious pink-themed birthday décor.', 13),
(29, 'Sell Soft White Birthday Outfits', '../assets/Images/Themes/birthday_white.jpg', 'Soft white birthday outfits.', 17),
(30, 'Offer Classy Black Birthday Outfits', '../assets/Images/Themes/birthday_black.jpg', 'Classy black birthday outfits.', 17),
(31, 'Provide Refreshing Floral Style Outfits', '../assets/Images/Themes/birthday_floral.jpg', 'Refreshing floral-style birthday outfits.', 17),
(32, 'Design Other Birthday Outfit Themes', '../assets/Images/Themes/birthday_other.jpg', 'Custom birthday outfit themes.', 17),
(33, 'Offer Enchanting Baby Girl Arrival Décor', '../assets/Images/Themes/baby_girl.jpg', 'Enchanting baby girl-themed décor.', 31),
(34, 'Provide Enchanting Baby Boy Arrival Décor', '../assets/Images/Themes/baby_boy.jpg', 'Enchanting baby boy-themed décor.', 31),
(35, 'Set Up Soft Neutral Theme Décor', '../assets/Images/Themes/baby_neutral.jpg', 'Soft neutral-themed baby décor.', 31),
(36, 'Deliver Modern Outdoor Baby Arrival Décor', '../assets/Images/Themes/baby_outdoor.jpg', 'Modern outdoor-themed baby décor.', 31),
(37, 'Sell Soft Girly Baby Arrival Outfits', '../assets/Images/Themes/baby_girly.jpg', 'Soft girly baby arrival outfits.', 35),
(38, 'Offer Cute Boyish Baby Arrival Outfits', '../assets/Images/Themes/baby_boyish.jpg', 'Cute boyish baby arrival outfits.', 35),
(39, 'Provide Calm Neutral Beige Outfits', '../assets/Images/Themes/baby_beige.jpg', 'Calm neutral beige baby outfits.', 35),
(40, 'Offer Elegant Mom Outfits', '../assets/Images/Themes/baby_mom.jpg', 'Elegant outfits for moms.', 35),
(41, 'Deliver Enchanting Outdoor Corporate Décor', '../assets/Images/Themes/corporate_outdoor.jpg', 'Enchanting outdoor-themed corporate décor.', 19),
(42, 'Provide Elegant Indoor Corporate Décor', '../assets/Images/Themes/corporate_indoor.jpg', 'Elegant indoor-themed corporate décor.', 19),
(43, 'Offer Luxurious Corporate Décor', '../assets/Images/Themes/corporate_luxurious.jpg', 'Luxurious corporate-themed décor.', 19),
(44, 'Design Modern Conference Room Décor', '../assets/Images/Themes/corporate_conference.jpg', 'Modern conference room-themed décor.', 19),
(45, 'Provide Semi-Formal Classic Outfits', '../assets/Images/Themes/corporate_semi_formal.jpg', 'Semi-formal classic corporate outfits.', 23),
(46, 'Sell Formal Classic Outfits (Suits)', '../assets/Images/Themes/corporate_formal.jpg', 'Formal classic suits for corporate events.', 23),
(47, 'Offer Especially For Hijabies Outfits', '../assets/Images/Themes/corporate_hijab.jpg', 'Elegant outfits for hijab-wearing professionals.', 23),
(48, 'Provide Formal Men’s Classic Outfits', '../assets/Images/Themes/corporate_men.jpg', 'Formal classic outfits for men.', 23),
(49, 'Capture Memories of a Dream Day', '../assets/Images/Themes/photo_dream.jpg', 'Capture memories of your dream day.', 38),
(50, 'Photograph Graduation Ceremonies', '../assets/Images/Themes/photo_graduation.jpg', 'Photograph graduation ceremonies.', 38),
(51, 'Celebrate Professional Achievements Through Photog', '../assets/Images/Themes/photo_professional.jpg', 'Celebrate professional achievements.', 38),
(52, 'Create Timeless Birthday Memories', '../assets/Images/Themes/photo_birthday.jpg', 'Create timeless birthday memories.', 38),
(53, 'Capture Precious Baby Arrival Moments', '../assets/Images/Themes/photo_baby.jpg', 'Capture precious baby arrival moments.', 38),
(54, 'Offer Baklwaoua', '../assets/Images/Themes/catering_baklwaoua.jpg', 'Traditional Algerian pastry.', 37),
(55, 'Provide Makrout Ellouz', '../assets/Images/Themes/catering_makrout.jpg', 'Traditional Algerian almond pastry.', 37),
(56, 'Deliver Charek Mseker', '../assets/Images/Themes/catering_charek.jpg', 'Traditional Algerian sweet.', 37),
(57, 'Offer Mkhebez', '../assets/Images/Themes/catering_mkhebez.jpg', 'Traditional Algerian bread.', 37),
(58, 'Provide Laaraiche', '../assets/Images/Themes/catering_laaraiche.jpg', 'Traditional Algerian sweet.', 37),
(59, 'Sell Thouma', '../assets/Images/Themes/catering_thouma.jpg', 'Traditional Algerian pastry.', 37),
(60, 'Provide Mkhebez Dziriet', '../assets/Images/Themes/catering_mkhebez_dziriet.jpg', 'Traditional Algerian bread.', 37),
(61, 'Offer Mekrout', '../assets/Images/Themes/catering_mekrout.jpg', 'Traditional Algerian pastry.', 37),
(62, 'Deliver Charek El Aariane', '../assets/Images/Themes/catering_charek_aariane.jpg', 'Traditional Algerian sweet.', 37),
(63, 'Bake Dream Day Cakes', '../assets/Images/Themes/catering_cake.jpg', 'Delicious cakes for your dream day.', 37),
(64, 'Offer Sweety Cupcakes', '../assets/Images/Themes/catering_cupcakes.jpg', 'Sweet cupcakes for your event.', 37),
(65, 'Reserve a Garden Venue', '../assets/Images/Themes/venue_garden.jpg', 'Reserve a beautiful garden venue.', 39),
(66, 'Book a Luxurious Ballroom', '../assets/Images/Themes/venue_ballroom.jpg', 'Book a luxurious ballroom.', 39),
(67, 'Offer Reservations for Restaurants or Cafés', '../assets/Images/Themes/venue_restaurant.jpg', 'Reserve a restaurant or café.', 39),
(68, 'Provide No Photography Team', '../assets/Images/Themes/staffing_photography.jpg', 'Provide a professional photography team.', 40),
(69, 'Offer Event Service Staff', '../assets/Images/Themes/staffing_service.jpg', 'Offer experienced event service staff.', 40),
(70, 'Arrange Babysitting Services', '../assets/Images/Themes/staffing_babysitting.jpg', 'Arrange professional babysitting services.', 40),
(71, 'Deliver Cooking Teams', '../assets/Images/Themes/staffing_cooking.jpg', 'Deliver professional cooking teams.', 40);


-- --------------------------------------------------------
-- Constraints for dumped tables
-- --------------------------------------------------------



-- Foreign Key for `messaging`
ALTER TABLE `chat_history`
  ADD CONSTRAINT `User_Id_fk_messa_table` FOREIGN KEY (`User_Id`) REFERENCES `user` (`User_Id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- Foreign Keys for `product`
ALTER TABLE `product`
  ADD CONSTRAINT `foreign_key_theme_product` FOREIGN KEY (`theme_id`) REFERENCES `theme` (`Theme_Id`);

ALTER TABLE `product`
  ADD CONSTRAINT `foreign_key_user_product` FOREIGN KEY (`User_Id`) REFERENCES `user` (`User_Id`);

-- Foreign Keys for `rating`
ALTER TABLE `rating`
  ADD CONSTRAINT `user_rating_fk` FOREIGN KEY (`User_Id`) REFERENCES `user` (`User_Id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rating`
  ADD CONSTRAINT `foreign_key_rating_product` FOREIGN KEY (`Product_id`) REFERENCES `product` (`product_id`);

-- Foreign Key for `services`
ALTER TABLE `services`
  ADD CONSTRAINT `Event_Id_fk` FOREIGN KEY (`Event_Id`) REFERENCES `event` (`Event_Id`) ON DELETE CASCADE;

-- Foreign Key for `theme`
ALTER TABLE `theme`
  ADD CONSTRAINT `rel_theme_service` FOREIGN KEY (`Service_Id`) REFERENCES `services` (`Service_Id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;
