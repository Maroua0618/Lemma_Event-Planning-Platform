SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- Create the 'signin' table with 'email' as the primary key
CREATE TABLE `signin` (
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`email`) -- Set email as primary key
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Insert some data into the 'signin' table
INSERT INTO `signin` (`email`, `password`) VALUES
('imene@gmail.col', 'imene2004');

-- Create the 'signup' table with 'email' as the primary key
CREATE TABLE `signup` (
  `fname` varchar(255) NOT NULL,
  `lname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `UserType` varchar(255) NOT NULL,
  PRIMARY KEY (`email`) -- Set email as primary key
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `event`
-- --------------------------------------------------------
CREATE TABLE `event` (
  `Event_Id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(50) NOT NULL,
  `Description` VARCHAR(255) NOT NULL,
  `photo` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`Event_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `feedback`
-- --------------------------------------------------------
CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(255) NOT NULL,
    feedback_text TEXT NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    image_path VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `messaging`
-- --------------------------------------------------------
CREATE TABLE `messaging` (
  `Message_Id` INT NOT NULL AUTO_INCREMENT,
  `User_message` VARCHAR(500) NOT NULL,
  `admin_message` VARCHAR(500) NOT NULL,
  `User_Id` INT NOT NULL,
  PRIMARY KEY (`Message_Id`),
  KEY `User_Id_fk_messa_table` (`User_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `product`
-- --------------------------------------------------------
CREATE TABLE `product` (
  `product_id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(50) NOT NULL,
  `price` FLOAT NOT NULL,
  `discription` VARCHAR(255) NOT NULL,
  `theme_id` INT NOT NULL,
  PRIMARY KEY (`product_id`),
  KEY `foreign_key_theme_product` (`theme_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `rating`
-- --------------------------------------------------------
CREATE TABLE `rating` (
  `Rating_id` INT NOT NULL AUTO_INCREMENT,
  `Product_id` INT NOT NULL,
  `User_Id` INT NOT NULL,
  `comment` VARCHAR(255) NOT NULL,
  `Service_Provider_Id` INT NOT NULL,
  PRIMARY KEY (`Rating_id`),
  KEY `foreign_key_rating_product` (`Product_id`),
  KEY `foreign_key_rating_user` (`User_Id`),
  KEY `Service_Provider_Id_fk` (`Service_Provider_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `services`
-- --------------------------------------------------------
CREATE TABLE `services` (
  `Service_Id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(50) NOT NULL,
  `Description` VARCHAR(255) NOT NULL,
  `photo` VARCHAR(255) NOT NULL,
  `Event_Id` INT NOT NULL,
  PRIMARY KEY (`Service_Id`),
  KEY `Event_Id_fk` (`Event_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `service_provider`
-- --------------------------------------------------------
CREATE TABLE `service_provider` (
  `Service_Provider_Id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(50) NOT NULL,
  `Surname` VARCHAR(50) NOT NULL,
  `Mobile_Number` INT NOT NULL,
  `Address` VARCHAR(50) NOT NULL,
  `Bank_Account_Number` INT NOT NULL,
  `Photo` BLOB DEFAULT NULL,
  PRIMARY KEY (`Service_Provider_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `theme`
-- --------------------------------------------------------
CREATE TABLE `theme` (
  `Theme_Id` INT NOT NULL AUTO_INCREMENT,
  `Title` VARCHAR(50) NOT NULL,
  `picture` VARCHAR(255) NOT NULL,
  `description` VARCHAR(255) NOT NULL,
  `Service_Id` INT NOT NULL,
  PRIMARY KEY (`Theme_Id`),
  KEY `rel_theme_service` (`Service_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `user`
-- --------------------------------------------------------
CREATE TABLE `user` (
  `User_Id` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(50) NOT NULL,
  `Surname` VARCHAR(50) NOT NULL,
  `Address` VARCHAR(50) NOT NULL,
  `Photo` VARCHAR(255) DEFAULT NULL,
  `Mobile_Number` INT DEFAULT NULL,
  PRIMARY KEY (`User_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Constraints for dumped tables
-- --------------------------------------------------------

-- Foreign Key for `feedback`
ALTER TABLE `feedback`
  ADD CONSTRAINT `forign_key_feedback_user` FOREIGN KEY (`User_Id`) REFERENCES `user` (`User_Id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- Foreign Key for `messaging`
ALTER TABLE `messaging`
  ADD CONSTRAINT `User_Id_fk_messa_table` FOREIGN KEY (`User_Id`) REFERENCES `user` (`User_Id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- Foreign Key for `product`
ALTER TABLE `product`
  ADD CONSTRAINT `foreign_key_theme_product` FOREIGN KEY (`theme_id`) REFERENCES `theme` (`Theme_Id`);

-- Foreign Keys for `rating`
ALTER TABLE `rating`
  ADD CONSTRAINT `Service_Provider_Id_fk` FOREIGN KEY (`Service_Provider_Id`) REFERENCES `service_provider` (`Service_Provider_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `foreign_key_rating_product` FOREIGN KEY (`Product_id`) REFERENCES `product` (`product_id`),
  ADD CONSTRAINT `foreign_key_rating_user` FOREIGN KEY (`User_Id`) REFERENCES `user` (`User_Id`);

-- Foreign Key for `services`
ALTER TABLE `services`
  ADD CONSTRAINT `Event_Id_fk` FOREIGN KEY (`Event_Id`) REFERENCES `event` (`Event_Id`) ON DELETE CASCADE;

-- Foreign Key for `theme`
ALTER TABLE `theme`
  ADD CONSTRAINT `rel_theme_service` FOREIGN KEY (`Service_Id`) REFERENCES `services` (`Service_Id`) ON DELETE CASCADE ON UPDATE CASCADE;

COMMIT;
