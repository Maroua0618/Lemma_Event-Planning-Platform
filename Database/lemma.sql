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
-- Table structure for table `messages`
-- --------------------------------------------------------


-- --------------------------------------------------------
-- Table structure for table `chat_history`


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
CREATE TABLE IF NOT EXISTS `bookings` (
    `booking_id` INT PRIMARY KEY AUTO_INCREMENT,
    `product_id` INT NOT NULL,
    `user_id` INT NOT NULL,
    `start_date` DATE NOT NULL,
    `end_date` DATE NOT NULL,
    `location` TEXT NOT NULL,
    `total_price` DECIMAL(10,2) NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES product(id),
    FOREIGN KEY (user_id) REFERENCES user(id)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
-- --------------------------------------------------------
-- Table structure for table `rating`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `rating` (
  `Rating_id` INT NOT NULL AUTO_INCREMENT,
  `Product_id` INT NOT NULL,
  `User_Id` INT NOT NULL,
  `comment` TEXT NULL,
  `rating_value` INT NULL,
  PRIMARY KEY (`Rating_id`),
  KEY `foreign_key_rating_product` (`Product_id`),
  KEY `foreign_key_rating_user` (`User_Id`),
  CONSTRAINT `chk_rating_value` CHECK (`rating_value` >= 1 AND `rating_value` <= 5)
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
  KEY `rel_theme_service` (`Service_Id`)``
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



-- --------------------------------------------------------
-- Constraints for dumped tables
-- --------------------------------------------------------

-- Foreign Key for `chat_history`
ALTER TABLE `chat_history`
  ADD CONSTRAINT `User_Id_fk_messa_table` FOREIGN KEY (`user_id`) REFERENCES `user`(`User_Id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- Foreign Keys for `product`
ALTER TABLE `product`
  ADD CONSTRAINT `foreign_key_theme_product` FOREIGN KEY (`theme_id`) REFERENCES `theme`(`Theme_Id`);

ALTER TABLE `product`
  ADD CONSTRAINT `foreign_key_user_product` FOREIGN KEY (`User_Id`) REFERENCES `user`(`User_Id`);

-- Foreign Keys for `rating`
ALTER TABLE `rating`
  ADD CONSTRAINT `user_rating_fk` FOREIGN KEY (`User_Id`) REFERENCES `user`(`User_Id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `rating`
  ADD CONSTRAINT `foreign_key_rating_product` FOREIGN KEY (`Product_id`) REFERENCES `product`(`product_id`);

-- Foreign Key for `services`
ALTER TABLE `services`
  ADD CONSTRAINT `Event_Id_fk` FOREIGN KEY (`Event_Id`) REFERENCES `event`(`Event_Id`) ON DELETE CASCADE;

-- Foreign Key for `theme`
ALTER TABLE `theme`
  ADD CONSTRAINT `rel_theme_service` FOREIGN KEY (`Service_Id`) REFERENCES `services`(`Service_Id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- --------------------------------------------------------
-- Insertions for all tables
-- --------------------------------------------------------

-- Insert 100 random user with Arabic names in English into the user table
INSERT INTO user (Name, Surname, email, password) VALUES
    ('Ahmed', 'Alnajar', 'ahmed.alnajar@example.com', '$2y$10$JuV1aT6EmG/FfNKjH4uuke2ttGtUgW125Td/qrvKxte6bRjI56/a.'),
    ('Mohamed', 'Alattar', 'mohamed.alattar@example.com', '$2y$10$4xjI3R5D/4e6rX1vR3uH1uO1rM7Q3sN7Y4Skbs5JQH5uH6QjL5Y7W.'),
    ('Ali', 'Alhaddad', 'ali.alhaddad@example.com', '$2y$10$3xkJ2R6E/5e7sW2yR4vI2vP2sN8R4tO8Z5Tkcs6KRJ6vJ7QkM6X8X.'),
    ('Youssef', 'Alkhateeb', 'youssef.alkhateeb@example.com', '$2y$10$2xlK3S7F/6f8tX3zR5wJ3wQ3tO9S5uP9A6Ulct7LRK7wK8RlN7Y9Y.'),
    ('Ibrahim', 'Alhusseini', 'ibrahim.alhusseini@example.com', '$2y$10$1xmL4T8G/7g9uY4aR6xK4xR4uP0T6vQ0B7Vmdu8MSL8xL9SmO8Z0Z.'),
    ('Saeed', 'Alzahrani', 'saeed.alzahrani@example.com', '$2y$10$0woM5U9H/8h0vZ5bS7yL5yS5vQ1U7wR1C8Wnetv9NTM9yM0NoP1P1.'),
    ('Khaled', 'Alsharif', 'khaled.alsharif@example.com', '$2y$10$9vpN6V0I/9i1wA6cU8zM6zT6R2V8xY2D9X1Yodw8PUO2zQ2PqR2R2.'),
    ('Majed', 'Alhumaidi', 'majed.alhumaidi@example.com', '$2y$10$8wqO7X1J/0j2xB7dV9aN7aU7S3W9yZ3F0C2Zpen0QVP3aR3QrS3S3.'),
    ('Abdullah', 'Alali', 'abdullah.alali@example.com', '$2y$10$7xrP8Y2K/1k3yC8eW0bO8bV8T4X0zA4G1D3Aqfo1RVQ4bS4RsT4T4.'),
    ('Faisal', 'Alghanem', 'faisal.alghanem@example.com', '$2y$10$6ysQ9Z3L/2l4zD9fX1cP9cW9U5Y1aB5H2E4Brgp2SWP5cT5StU5U5.'),
    ('Noura', 'Albrahim', 'noura.albrahim@example.com', '$2y$10$5ztR0A4M/3m5A0gY2dQ1dX6V2Z2bC6I3G3F5Csh3TXQ6dU6TuV6V6.'),
    ('Layla', 'Alsaleh', 'layla.alsaleh@example.com', '$2y$10$4auS1B5N/4n6B1hZ3eR2eY7W3A3cD7J4H4G6Dti4UYR7eV7UvW7W7.'),
    ('Fatima', 'Alnasser', 'fatima.alnasser@example.com', '$2y$10$3bvT2C6O/5o7C2iA4fS3fZ8X4B4dE8K5I5H7Euj5VZS8fW8VwX8X8.'),
    ('Mariam', 'Alhassan', 'mariam.alhassan@example.com', '$2y$10$2cwU3D7P/6p8D3jB5gT4gA9Y5C5eF9L6J6I8Fvk6WAT9gX9WxY9Y9.'),
    ('Zainab', 'Altamimi', 'zainab.altamimi@example.com', '$2y$10$1dxV4E8Q/7q9E4kC6hU5hB0Z6D6fG0M7K7J9Gwl7XBU0hY0XyZ0Z0.'),
    ('Aisha', 'Alobaidi', 'aisha.alobaidi@example.com', '$2y$10$0eyW5F9R/8r0F5lD7iV6iC1A7E7gH1N8L8K0Iym8YCW1iZ1YzA1A1.'),
    ('Hind', 'Almousa', 'hind.almousa@example.com', '$2y$10$9fzX6G0S/9s1G6mE8jW7jD2B8F8hI2O9M9L1Jzn9ZDZ2jA2ZzB2B2.'),
    ('Sara', 'Almalki', 'sara.almalki@example.com', '$2y$10$8g0Y7H1T/0t2H7nF9kX8kE3C9G9iJ3P0N0M2Kao0AEZ3kB3AzC3C3.'),
    ('Reem', 'Aldosari', 'reem.aldosari@example.com', '$2y$10$7h1Z8I2U/1u3I8oG0lY9lF4D0H0jK4Q1O1N3Lbp1BFZ4lC4BaD4D4.'),
    ('Mona', 'Alfaris', 'mona.alfaris@example.com', '$2y$10$6i2A9J3V/2v4J9pH1mZ0mG5E1I1kL5R2P2O4Mcq2CGZ5mD5CbE5E5.'),
    ('Rashed', 'Alansari', 'rashed.alansari@example.com', '$2y$10$5j3B0K4W/3w5K0qI2nA1nH6F2J2lM6S3Q3P5Ndr3DIZ6nE6DcF6F6.'),
    ('Talal', 'Albadr', 'talal.albadr@example.com', '$2y$10$4k4C1L5X/4x6L1rJ3oB2oI7G3K3mN7T4R4Q6Oes4EJZ7oF7EdG7G7.'),
    ('Omar', 'Alhashimi', 'omar.alhashimi@example.com', '$2y$10$3l5D2M6Y/5y7M2sK4pC3pJ8H4L4nO8U5S5R7Pdf5FKZ8pG8FeH8H8.'),
    ('Abdulrahman', 'Alsayed', 'abdulrahman.alsayed@example.com', '$2y$10$2m6E3N7Z/6z8N3tL5qD4qK9I5M5oP9V6T6S8Qeg6GLZ9qH9GfI9I9.'),
    ('Abdulaziz', 'Alhamoud', 'abdulaziz.alhamoud@example.com', '$2y$10$1n7F4O8A/7A0O4uM6rE5rL0J6N6pQ0W7U7T9Rfh7HMZ0rI0HgJ0J0.'),
    ('Khalil', 'Aljuhani', 'khalil.aljuhani@example.com', '$2y$10$0o8G5P9B/8B1P5vN7sF6sM1K7O7qR1X8V8U0Sgi8INZ1sJ1IhK1K1.'),
    ('Fouad', 'Alqarni', 'fouad.alqarni@example.com', '$2y$10$9p9H6Q0C/9C2Q6wO8tG7tN2L8P8rS2Y9W9V1Tij9JOZ2tK2JhL2L2.'),
    ('Wissam', 'Albukhait', 'wissam.albukhait@example.com', '$2y$10$8q0I7R1D/0D3R7xP9uH8uO3M9Q9sT3Z0X0W2Ujk0KPZ3uL3KiM3M3.'),
    ('Bassam', 'Alhajri', 'bassam.alhajri@example.com', '$2y$10$7r1J8S2E/1E4S8yQ0vI9vP4N0R0tU4A1Y1X3Vkl1LQZ4vM4LjN4N4.'),
    ('Munir', 'Alsibai', 'munir.alsibai@example.com', '$2y$10$6s2K9T3F/2F5T9zR1wJ0wQ5O1S1uV5B2Z2Y4Wlm2MRZ5wN5MkO5O5.'),
    ('Sultan', 'Altowail', 'sultan.altowail@example.com', '$2y$10$5t3L0U4G/3G6U0A2xK1xR6P2T2vW6C3A3Z5Xmn3NSZ6xO6NlP6P6.'),
    ('Salman', 'Alsibti', 'salman.alsibti@example.com', '$2y$10$4u4M1V5H/4H7V1B3yL2yS7Q3U3wX7D4B4A6Yno4OTZ7yP7OmQ7Q7.'),
    ('Anas', 'Alhameed', 'anas.alhameed@example.com', '$2y$10$3v5N2W6I/5I8W2C4zM3zT8R4V4yY8E5C5B7Zop5PUZ8zQ8PnR8R8.'),
    ('Jasim', 'Almohammed', 'jasim.almohammed@example.com', '$2y$10$2w6O3X7J/6J9X3D5aN4aU9S5W5zZ9F6D6C8Aqp6QWZ9aR9QoS9S9.'),
    ('Nawaf', 'Alajmi', 'nawaf.alajmi@example.com', '$2y$10$1x7P4Y8K/7K0Y4E6bO5bV0T6X6aA0G7E7D9Brq7RXY0bS0RpT0T0.'),
    ('Turki', 'Alshammari', 'turki.alshammari@example.com', '$2y$10$0y8Q5Z9L/8L1Z5F7cP6cW1U7Y7bB1H8F8E0Csr8SZ0cT1SqU1U1.'),
    ('Adel', 'Alharithi', 'adel.alharithi@example.com', '$2y$10$9z9R6A0M/9M2A6G8dQ7dX2V8Z8cC2I9G9F1Dts9T0dD2TaV2V2.'),
    ('Samer', 'Alkhoury', 'samer.alkhoury@example.com', '$2y$10$8A0S7B1N/0N3B7H9eR8eY3W9A9dD3J0H0G2Etu0U0eE3UaW3W3.'),
    ('Tamer', 'Alkhatib', 'tamer.alkhatib@example.com', '$2y$10$7B1T8C2O/1O4C8I0fS9fZ4X0B0eE4K1I1H3Fuv1V1fF4VaX4X4.'),
    ('Bilal', 'Alhassan', 'bilal.alhassan@example.com', '$2y$10$6C2U9D3P/2P5D9J1gT0gA5Y1C1fF5L2J2I4Gvw2W2gF5VbY5Y5.'),
    ('Rania', 'Alnasser', 'rania.alnasser@example.com', '$2y$10$5D3V0E4Q/3Q6E0K2hU1hB6Z2D2gG6M3K3J5Hwx3X3hG6VcZ6Z6.'),
    ('Leila', 'Alhassan', 'leila.alhassan@example.com', '$2y$10$4E4W1F5R/4R7F1L3iV2iC7A3E3hH7N4L4K6Ixy4Y4iH7VdA7A7.'),
    ('Hana', 'Almohammed', 'hana.almohammed@example.com', '$2y$10$3F5X2G6S/5S8G2M4jW3jD8B4F4iI8O5M5L7Jyz5Z5jI8VeB8B8.'),
    ('Dina', 'Alobaidi', 'dina.alobaidi@example.com', '$2y$10$2G6Y3H7T/6T9H3N5kX4kE9C5G5jJ9P6N6M8Kz6A6kJ9VfC9C9.'),
    ('Omar', 'Almousa', 'omar.almousa@example.com', '$2y$10$1H7Z4I8U/7U0I4O6lY5lF0D6H6kK0Q7O7N9Lz7B7lK0VgD0D0.'),
    ('Nadia', 'Almalki', 'nadia.almalki@example.com', '$2y$10$0I8A5J9V/8V1J5P7mZ6mG1E7I7lL1R8P8O0M0C8lL1VhE1E1.'),
    ('Alaa', 'Aldosari', 'alaa.aldosari@example.com', '$2y$10$9J9B6K0W/9W2K6Q8nA7nH2F8J8mM2S9Q9P1N1D9mM2ViF2F2.'),
    ('Nada', 'Alfaris', 'nada.alfaris@example.com', '$2y$10$8K0C7L1X/0X3L7R9oB8oI3G9K9nN3T0R0Q2O2E0nN3WjG3G3.'),
    ('Lina', 'Alansari', 'lina.alansari@example.com', '$2y$10$7L1D8M2Y/1Y4M8S0pC9pJ4H0L0oO4U1S1R3P3F1oO4XkH4H4.'),
    ('Huda', 'Albadr', 'huda.albadr@example.com', '$2y$10$6M2E9N3Z/2Z5N9T1qD0qK5I1M1pP5V2T2S4Q4G2pP5YlI5I5.'),
    ('Rami', 'Alhashimi', 'rami.alhashimi@example.com', '$2y$10$5N3F0O4A/3A6O0U2rE1rL6J2N2qQ6W3U3T5R5H3qQ6ZmJ6J6.'),
    ('Nabil', 'Alsayed', 'nabil.alsayed@example.com', '$2y$10$4O4G1P5B/4B7P1V3sF2sM7K3O3rR7X4V4U6S6I4rR7ZnK7K7.'),
    ('Hassan', 'Alhamoud', 'hassan.alhamoud@example.com', '$2y$10$JuV1aT6EmG/FfNKjH4uuke2ttGtUgW125Td/qrvKxte6bRjI56/a.'),
    ('Sami', 'Aljuhani', 'sami.aljuhani@example.com', '$2y$10$4xjI3R5D/4e6rX1vR3uH1uO1rM7Q3sN7Y4Skbs5JQH5uH6QjL5Y7W.'),
    ('Tariq', 'Alqarni', 'tariq.alqarni@example.com', '$2y$10$3xkJ2R6E/5e7sW2yR4vI2vP2sN8R4tO8Z5Tkcs6KRJ6vJ7QkM6X8X.'),
    ('Riyad', 'Albukhait', 'riyad.albukhait@example.com', '$2y$10$2xlK3S7F/6f8tX3zR5wJ3wQ3tO9S5uP9A6Ulct7LRK7wK8RlN7Y9Y.'),
    ('Bashar', 'Alhajri', 'bashar.alhajri@example.com', '$2y$10$1xmL4T8G/7g9uY4aR6xK4xR4uP0T6vQ0B7Vmdu8MSL8xL9SmO8Z0Z.'),
    ('Mustafa', 'Alsibai', 'mustafa.alsibai@example.com', '$2y$10$0xlL5U9H/8h0vZ5bS7yL5yS5vQ1U7wR1C8Wneev9NTM9yM0UnP9P1P.'),
    ('Hazem', 'Altowail', 'hazem.altowail@example.com', '$2y$10$9wlM6V0I/9i1wA6cT8zM6zT6wR2V8xS2D9Xofwf0OUO0zN1VoQ0Q2Q.'),
    ('Yasir', 'Alsibti', 'yasir.alsibti@example.com', '$2y$10$8xlN7W1J/0j2xB7dU9zN7xU7xS3W9yT3E0Ypggf1PVQ1aO2WpR1R3R.'),
    ('Karam', 'Alhameed', 'karam.alhameed@example.com', '$2y$10$7xlO8X2K/1k3yC8eV0zO8yV8yT4X0zU4F1Zqhgf2QWR2bP3XqS2S4S.'),
    ('Ziad', 'Almohammed', 'ziad.almohammed@example.com', '$2y$10$6xlP9Y3L/2l4zD9fW1zP9zW9zU5Y1aV5G2Arijg3RXR3cQ4YrT3T5T.'),
    ('Mazen', 'Alajmi', 'mazen.alajmi@example.com', '$2y$10$5xlQ0Z4M/3m5aE0gX2zQ0aX0aV6Z2bW6H3Bsjkh4SYR4dR5ZsU4U6U.'),
    ('Rashid', 'Alshammari', 'rashid.alshammari@example.com', '$2y$10$4xlR1A5N/4n6bF1hY3zR1bY1bW7A3cX7I4Ctkli5TZR5eS6atV5V7V.'),
    ('Fadi', 'Alharithi', 'fadi.alharithi@example.com', '$2y$10$3xlS2B6O/5o7cG2iZ4zS2cZ2cX8B4dY8J5Dulmj6U0U6fT7buW6W8W.'),
    ('Othman', 'Alkhoury', 'othman.alkhoury@example.com', '$2y$10$2xlT3C7P/6p8dH3jA5zT3dA3dY9C5eZ9K6Evmnk7V1V7gU8cvX7X9X.'),
    ('Ayman', 'Alkhatib', 'ayman.alkhatib@example.com', '$2y$10$1xlU4D8Q/7q9eI4kB6zU4eB4eZ0D6fA0L7Fwnol8W2W8hV9dwY8Y0Y.'),
    ('Jamal', 'Alhassan', 'jamal.alhassan@example.com', '$2y$10$0xlV5E9R/8r0fJ5lC7zV5fC5fA1E7gB1M8Gxopl9X3X9iW0exZ9Z1Z.'),
    ('Salwa', 'Alnasser', 'salwa.alnasser@example.com', '$2y$10$9xlW6F0S/9s1gK6mD8zW6gD6gB2F8hC2N9Hyqpm0Y4Y0jX1fyA0A2A.'),
    ('Najat', 'Alhassan', 'najat.alhassan@example.com', '$2y$10$8xlX7G1T/0t2hL7nE9zX7hE7hC3G9iD3O0Izrqn1Z5Z1kY2gzB1B3B.'),
    ('Hiba', 'Almohammed', 'hiba.almohammed@example.com', '$2y$10$7xlY8H2U/1u3iM8oF0zY8iF8iD4H0jE4P1Jasro2a6a2lZ3hA2C4C.'),
    ('Amira', 'Alobaidi', 'amira.alobaidi@example.com', '$2y$10$6xlZ9I3V/2v4jN9pG1zZ9jG9jE5I1kF5Q2Kbtsq3b7b3mA4iB3D5D.'),
    ('Nour', 'Almousa', 'nour.almousa@example.com', '$2y$10$5xlA0J4W/3w5kO0qH2zA0kH0kF6J2lG6R3Lcutr4c8c4nB5jC4E6E.'),
    ('Maha', 'Almalki', 'maha.almalki@example.com', '$2y$10$4xlB1K5X/4x6lP1rI3zB1lI1lG7K3mH7S4Mduvs5d9d5oC6kD5F7F.'),
    ('Dalia', 'Aldosari', 'dalia.aldosari@example.com', '$2y$10$3xlC2L6Y/5y7mQ2sJ4zC2mJ2mH8L4nI8T5Nevwt6eAe6pD7lE6G8G.'),
    ('Rasha', 'Alfaris', 'rasha.alfaris@example.com', '$2y$10$2xlD3M7Z/6z8nR3tK5zD3nK3nI9M5oJ9U6Ofw0v7fBf7qE8mF7H9H.'),
    ('Samir', 'Alansari', 'samir.alansari@example.com', '$2y$10$1xlE4N8a/7a9oS4uL6zE4oL4oJ0N6pK0V7Pgw1w8Cg8rF9nG8I0I.'),
    ('Farah', 'Albadr', 'farah.albadr@example.com', '$2y$10$0xlF5O9b/8b0pT5vM7zF5pM5pK1O7qL1W8Qhx2x9Dh9sG0oH9J1J.'),
    ('Waleed', 'Alhashimi', 'waleed.alhashimi@example.com', '$2y$10$9xlG6P0c/9c1qU6wN8zG6qN6qL2P8rM2X9Riy3yA0I0tH1pI0K2K.'),
    ('Mona', 'Alsayed', 'mona.alsayed@example.com', '$2y$10$8xlH7Q1d/0d2rV7xO9zH7rO7rM3Q9sN3Y0Siz4zB1J1uI2qJ1L3L.'),
    ('Mahmoud', 'Alhamoud', 'mahmoud.alhamoud@example.com', '$2y$10$7xlI8R2e/1e3sW8yP0zI8sP8sN4R0tO4Z1Tja5aC2K2vJ3rK2M4M.'),
    ('Zaki', 'Aljuhani', 'zaki.aljuhani@example.com', '$2y$10$6xlJ9S3f/2f4tX9zQ1zJ9tQ9tO5S1uP5a2Ukb6bD3L3wK4sL3N5N.'),
    ('Yahya', 'Alqarni', 'yahya.alqarni@example.com', '$2y$10$5xlK0T4g/3g5uY0aR2zK0uR0uP6T2vQ6b3Vlc7cE4M4xL5tM4O6O.'),
    ('Samir', 'Albukhait', 'samir.albukhait@example.com', '$2y$10$4xlL1U5h/4h6vZ1bS3zL1vS1vQ7U3wR7c4Wmd8dF5N5yM6uN5P7P.'),
    ('Hussein', 'Alhajri', 'hussein.alhajri@example.com', '$2y$10$3xlM2V6i/5i7wA2cT4zM2wT2wR8V4xS8d5Xne9eG6O6zN7vO6Q8Q.'),
    ('Nader', 'Alsibai', 'nader.alsibai@example.com', '$2y$10$2xlN3W7j/6j8xB3dU5zN3xU3xS9W5yT9e6Yof0fH7P7aO8wP7R9R.'),
    ('Samer', 'Altowail', 'samer.altowail@example.com', '$2y$10$1xlO4X8k/7k9yC4eV6zO4yV4yT0X6zU0f7Zpg1gI8Q8bP9xQ8S0S.'),
    ('Tamer', 'Alsibti', 'tamer.alsibti@example.com', '$2y$10$0xlP5Y9l/8l0zD5fW7zP5zW5zU1Y7aV1g8aqh2hJ9R9cQ0yR9T1T.'),
    ('Bilal', 'Alhameed', 'bilal.alhameed@example.com', '$2y$10$9xlQ6Z0m/9m1aE6gX8zQ6aX6aV2Z8bW2h9brj3iKa0aD1zS0U2U.'),
    ('Rania', 'Almohammed', 'rania.almohammed@example.com', '$2y$10$8xlR7a1n/0n2bF7hY9zR7bY7bW3A9cX3i0csj4jLb1bE2aT1V3V.'),
    ('Leila', 'Alajmi', 'leila.alajmi@example.com', '$2y$10$7xlS8b2o/1o3cG8iZ0zS8cZ8cX4B0dY4j1dtk5kMc2cF3bU2W4W.'),
    ('Hana', 'Alshammari', 'hana.alshammari@example.com', '$2y$10$6xlT9c3p/2p4dH9jA1zT9dA9dY5C1eZ5k2eul6lNd3dG4cV3X5X.'),
    ('Dina', 'Alharithi', 'dina.alharithi@example.com', '$2y$10$5xlU0d4q/3q5eI0kB2zU0eB0eZ6D2fA6l3fvm7mOe4eH5dW4Y6Y.'),
    ('Omar', 'Alkhoury', 'omar.alkhoury@example.com', '$2y$10$4xlV1e5r/4r6fJ1lC3zV1fC1fA7E3gB7m4gwn8nPf5fI6eX5Z7Z.'),
    ('Nadia', 'Alkhatib', 'nadia.alkhatib@example.com', '$2y$10$3xlW2f6s/5s7gK2mD4zW2gD2gB8F4hC8n5hx0oQf6gJ7fY6A8A.'),
    ('Alaa', 'Alhassan', 'alaa.alhassan@example.com', '$2y$10$2xlX3g7t/6t8hL3nE5zX3hE3hC9G5iD9o6iy1pRf7hK8gZ7B9B.'),
    ('Nada', 'Alnasser', 'nada.alnasser@example.com', '$2y$10$1xlY4h8u/7u9iM4oF6zY4iF4iD0H6jE0p7jz2qSg8iL9hA8C0C.'),
    ('Lina', 'Alhassan', 'lina.alhassan@example.com', '$2y$10$0xlZ5i9v/8v0jN5pG7zZ5jG5jE1I7kF1q8ka3rTh9jM0iB9D1D.'),
    ('Huda', 'Almohammed', 'huda.almohammed@example.com', '$2y$10$9xlA6j0w/9w1kO6qH8zA6kH6kF2J8lG2r9lb4sUi0kN1jC0E2E.'),
    ('Rami', 'Alobaidi', 'rami.alobaidi@example.com', '$2y$10$8xlB7k1x/0x2lP7rI9zB7lI7lG3K9mH3s0mc5tVj1lO2kD1F3F.');

-- Insert into `event`
INSERT INTO `event` (`Event_Id`, `Name`, `Description`, `photo`) VALUES
(1, 'Graduation', 'A proud moment deserves an unforgettable celebration.', '../assets/Images/photos/graduations.jpg'),
(2, 'Weddings', 'Your love story deserves the perfect beginning.', '../assets/Images/photos/weddings.jpg'),
(3, 'Birthday', 'Celebrate life with a party as unique as you are.', '../assets/Images/photos/birthday2s.jpg'),
(4, 'Corporate Prestige Events', 'Creating memorable experiences for your business and team.', '../assets/Images/photos/formal partys.jpg'),
(5, 'Signature Events for Every Occasion', 'Because every moment deserves to be celebrated.', '../assets/Images/photos/party1s.jpg'),
(6, 'Baby Arrival Celebration', 'Welcoming a precious new life with love and laughter!', '../assets/Images/photos/babys.jpg');

-- Insert into `services`
-- Wedding Services (Event_Id = 2)
INSERT INTO `services` (`Service_Id`, `Name`, `Description`, `photo`, `Event_Id`) VALUES
(1, 'Enchanting Décor Creations', 'Transforming spaces into breathtaking settings.', '../assets/Images/EventsPhotos/weddingdeco.jpeg', 2),
(2, 'Cinematic Photography & Videography', 'Capturing the essence of your special moments.', '../assets/Images/EventsPhotos/Wedding_photographer_at_work.jpg', 2),
(3, 'Professional Event Staffing Solutions', 'Your trusted team for seamless service.', '../assets/Images/EventsPhotos/how-to-staff-events-professional-event-staffing-planning.jpeg', 2),
(4, 'Gourmet Culinary Experiences', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/weddingfood.jpg', 2),
(5, 'Stylish Attire & Accessories', 'Look and feel your best on your special day.', '../assets/Images/EventsPhotos/wedding_outfit.jpg', 2),
(6, 'Premier Venue Selection', 'Find the ideal location for your unforgettable event.', '../assets/Images/EventsPhotos/weddingvenue.jpeg', 2);

-- Graduation Services (Event_Id = 1)
INSERT INTO `services` (`Service_Id`, `Name`, `Description`, `photo`, `Event_Id`) VALUES
(7, 'Enchanting Décor Creations', 'Transforming spaces into breathtaking settings.', '../assets/Images/EventsPhotos/graduation_decor.webp', 1),
(8, 'Cinematic Photography & Videography', 'Capturing the essence of your special moments.', '../assets/Images/EventsPhotos/graduation_photography.png', 1),
(9, 'Professional Event Staffing Solutions', 'Your trusted team for seamless service.', '../assets/Images/EventsPhotos/how-to-staff-events-professional-event-staffing-planning.jpeg', 1),
(10, 'Gourmet Culinary Experiences', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/graduation_food2.jpg', 1),
(11, 'Stylish Attire & Accessories', 'Look and feel your best on your special day.', '../assets/Images/EventsPhotos/graduation_outfit.jpg', 1),
(12, 'Premier Venue Selection', 'Find the ideal location for your unforgettable event.', '../assets/Images/EventsPhotos/graduation_venue.jpeg', 1);

-- --------------------------------------------------------
-- Table structure for table `user`
-- --------------------------------------------------------
-- --------------------------------------------------------
-- Table structure for table `messages`
-- --------------------------------------------------------

-- --------------------------------------------------------
-- Table structure for table `chat_history`
-- --------------------------------------------------------
CREATE TABLE IF NOT EXISTS `chat_history` (
    `message_id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT NOT NULL,
    `user_message` TEXT NOT NULL,
    `bot_response` TEXT NOT NULL,
    `timestamp` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (`user_id`) REFERENCES `user`(`User_Id`) ON DELETE CASCADE,
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Signature Events (Event_Id = 5)
INSERT INTO `services` (`Service_Id`, `Name`, `Description`, `photo`, `Event_Id`) VALUES
(25, 'Enchanting Décor Creations', 'Transforming spaces into breathtaking settings.', '../assets/Images/EventsPhotos/standard_deco.jpg', 5),
(26, 'Cinematic Photography & Videography', 'Capturing the essence of your special moments.', '../assets/Images/EventsPhotos/standard_photographer.webp', 5),
(27, 'Professional Event Staffing Solutions', 'Your trusted team for seamless service.', '../assets/Images/EventsPhotos/how-to-staff-events-professional-event-staffing-planning.jpeg', 5),
(28, 'Gourmet Culinary Experiences', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/standard_food.avif', 5),
(29, 'Stylish Attire & Accessories', 'Look and feel your best on your special day.', '../assets/Images/EventsPhotos/standard_outfit.jpeg', 5),
(30, 'Premier Venue Selection', 'Find the ideal location for your unforgettable event.', '../assets/Images/EventsPhotos/standard_venue.jpg', 5);

-- Baby Arrival Services (Event_Id = 6)
INSERT INTO `services` (`Service_Id`, `Name`, `Description`, `photo`, `Event_Id`) VALUES
(31, 'Enchanting Décor Creations', 'Transforming spaces into breathtaking settings.', '../assets/Images/EventsPhotos/baby_deco.png', 6),
(32, 'Cinematic Photography & Videography', 'Capturing the essence of your special moments.', '../assets/Images/EventsPhotos/baby_photographer.jpg', 6),
(33, 'Professional Event Staffing Solutions', 'Your trusted team for seamless service.', '../assets/Images/EventsPhotos/how-to-staff-events-professional-event-staffing-planning.jpeg', 6),
(34, 'Gourmet Culinary Experiences', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/baby_food.jpg', 6),
(35, 'Stylish Attire & Accessories', 'Look and feel your best on your special day.', '../assets/Images/EventsPhotos/baby_clothes.webp', 6),
(36, 'Premier Venue Selection', 'Find the ideal location for your unforgettable event.', '../assets/Images/EventsPhotos/baby_venue.jpeg', 6);

-- Common Services (Event_Id = NULL)
INSERT INTO `services` (`Service_Id`, `Name`, `Description`, `photo`, `Event_Id`) VALUES
(37, 'Catering', 'Delicious flavors crafted to delight your palate.', '../assets/Images/EventsPhotos/catering.jpg', NULL),
(38, 'Photography & Videography', 'Capture memories of your special moments.', '../assets/Images/EventsPhotos/photography.jpg', NULL),
(39, 'Venue Selection', 'Find the perfect location for your event.', '../assets/Images/EventsPhotos/venue.jpg', NULL),
(40, 'Event Staffing', 'Professional staff to manage your event.', '../assets/Images/EventsPhotos/staffing.jpg', NULL);

-- Insert themes into theme table
INSERT INTO `theme` (`Theme_Id`, `Title`, `picture`, `description`, `Service_Id`) VALUES
-- Wedding Themes (Service_Id = 1 for Wedding Decor)
(1, 'Enchanting Outdoor Wedding Décor', '../assets/Images/DecorImages/Images1/img1.jpg', 'Beautiful outdoor wedding decorations', 1),
(2, 'Romantic Garden Wedding Décor', '../assets/Images/DecorImages/Images1/img2.jpg', 'Garden-themed wedding settings', 1),
(3, 'Serene Beach Wedding Décor', '../assets/Images/DecorImages/Images1/img3.jpg', 'Beachside wedding decorations', 1),
(4, 'Elegant Home Wedding Décor', '../assets/Images/DecorImages/Images1/img4.jpg', 'Home wedding arrangements', 1),
(5, 'Modern Indoor Wedding Décor', '../assets/Images/DecorImages/Images1/img5.jpg', 'Contemporary indoor settings', 1),
(6, 'Luxurious Ballroom Wedding Décor', '../assets/Images/DecorImages/Images1/img6.jpg', 'Elegant ballroom decorations', 1),
(7, 'Bohemian Wedding Décor', '../assets/Images/DecorImages/Images1/img7.jpg', 'Bohemian style decorations', 1),

-- Wedding Attire Themes 
(8, 'Traditional Caftan', '../assets/Images/AttireImages/Images1/img1.jpg', 'Traditional wedding caftans', 5),
(9, 'Robe Kabyle', '../assets/Images/AttireImages/Images1/img2.jpg', 'Traditional Kabyle wedding dresses', 5),
(10, 'Melhfa Collection', '../assets/Images/AttireImages/Images1/img3.jpg', 'Traditional Melhfa attire', 5),
(11, 'Guendora Collection', '../assets/Images/AttireImages/Images1/img4.jpg', 'Traditional Guendora wear', 5),
(12, 'Chedda Tlemcenia', '../assets/Images/AttireImages/Images1/img5.jpg', 'Traditional Tlemcenia dresses', 5),
(13, 'Blousa Collection', '../assets/Images/AttireImages/Images1/img6.jpg', 'Traditional Blousa attire', 5),
(14, 'Evening Gowns', '../assets/Images/AttireImages/Images1/img7.jpg', 'Modern evening wear', 5),
(15, 'Wedding Dresses', '../assets/Images/AttireImages/Images1/img8.jpg', 'Contemporary wedding dresses', 5),

-- Birthday Themes 
(16, 'Home Birthday Décor', '../assets/Images/DecorImages/Images3/img1.jpg', 'Home birthday decorations', 13),
(17, 'Garden Birthday Décor', '../assets/Images/DecorImages/Images3/img2.jpg', 'Garden party settings', 13),
(18, 'Dark Theme Birthday Décor', '../assets/Images/DecorImages/Images3/img4.jpg', 'Elegant dark themed décor', 13),
(19, 'Pink Birthday Décor', '../assets/Images/DecorImages/Images3/img5.jpg', 'Pink themed celebrations', 13),

-- Birthday Attire Themes 
(20, 'Soft White Outfit', '../assets/Images/AttireImages/Images3/img1.jpg', 'Elegant white birthday attire', 17),
(21, 'Classy Black Outfit', '../assets/Images/AttireImages/Images3/img2.jpg', 'Sophisticated black attire', 17),
(22, 'Refreshing Floral Style', '../assets/Images/AttireImages/Images3/img3.jpg', 'Floral birthday outfits', 17),
(23, 'Other Colors Outfits', '../assets/Images/AttireImages/Images3/img4.jpg', 'Various colored attire', 17),

-- Baby Arrival Decor Themes 
(24, 'Baby Girl Arrival Décor', '../assets/Images/DecorImages/Images4/img1.jpg', 'Pink themed baby decorations', 31),
(25, 'Baby Boy Arrival Décor', '../assets/Images/DecorImages/Images4/img2.jpg', 'Blue themed baby decorations', 31),
(26, 'Neutral Theme Decor', '../assets/Images/DecorImages/Images4/img3.jpg', 'Gender neutral decorations', 31),
(27, 'Modern Outdoor Baby Décor', '../assets/Images/DecorImages/Images4/img4.jpg', 'Contemporary baby celebration', 31),

-- Baby Arrival Attire Themes 
(28, 'Soft girly Outfit', '../assets/Images/AttireImages/Images4/img1.jpg', 'Elegant baby girl arrival attire', 35),
(29, 'Cute Boyish Outfit', '../assets/Images/AttireImages/Images4/img2.jpg', 'Stylish baby boy arrival attire', 35),
(30, 'Calm Neutral Beige Outfit', '../assets/Images/AttireImages/Images4/img3.jpg', 'Gender-neutral baby arrival attire', 35),
(31, 'Elegant Mom Outfits', '../assets/Images/AttireImages/Images4/img4.jpg', 'Sophisticated maternity wear', 35),

-- Corporate Prestige Themes 
(32, 'Outdoor Corporate Décor', '../assets/Images/DecorImages/Images5/img1.jpg', 'Professional outdoor settings', 19),
(33, 'Indoor Corporate Décor', '../assets/Images/DecorImages/Images5/img2.jpg', 'Elegant indoor arrangements', 19),
(34, 'Luxurious Corporate Décor', '../assets/Images/DecorImages/Images5/img3.jpg', 'High-end corporate settings', 19),
(35, 'Modern Conference Room', '../assets/Images/DecorImages/Images5/img4.jpg', 'Contemporary meeting spaces', 19),

-- Corporate Attire Themes 
(36, 'Semi Formal Classic', '../assets/Images/AttireImages/Images5/img1.jpg', 'Professional semi-formal wear', 23),
(37, 'Formal Classic Suit', '../assets/Images/AttireImages/Images5/img2.jpg', 'Traditional business attire', 23),
(38, 'Hijabi Professional', '../assets/Images/AttireImages/Images5/img3.jpg', 'Modest business wear', 23),
(39, 'Formal Men Classic', '../assets/Images/AttireImages/Images5/img4.jpg', 'Men business attire', 23),

-- Event Staffing Themes 
(40, 'No Photography Team', '../assets/Images/AttireImages/Images6/img1.jpg', 'Professional photography team services', 40),
(41, 'Event Service Staff', '../assets/Images/AttireImages/Images6/img2.jpg', 'Professional event service staff', 40),
(42, 'Security Team', '../assets/Images/AttireImages/Images6/img3.jpg', 'Professional security services', 40),
(43, 'Decorators Team', '../assets/Images/AttireImages/Images6/img4.jpg', 'Expert decoration team', 40),
(44, 'Full Services Team', '../assets/Images/AttireImages/Images6/img5.jpg', 'Complete event staffing solution', 40),

-- Venue Selection Themes 
(45, 'Book A Greenhouse', '../assets/Images/VenueImages/img1.jpg', 'Beautiful greenhouse venues', 39),
(46, 'Rent A Beach Area', '../assets/Images/VenueImages/img2.jpg', 'Scenic beach locations', 39),
(47, 'Reserve A Garden Venue', '../assets/Images/VenueImages/img3.jpg', 'Elegant garden venues', 39),
(48, 'Book a Ballroom', '../assets/Images/VenueImages/img4.jpg', 'Luxurious ballroom spaces', 39),
(49, 'Book A Restaurant Or A Cafe', '../assets/Images/VenueImages/img5.jpg', 'Charming restaurant or cafe venues', 39),

-- Photography Themes 
(50, 'Celebrate the memories of your dream day', '../assets/Images/PhotographyImages/img1.jpg', 'Capture the essence of your wedding day', 38),
(51, 'Capture Your Pride At Your Graduation Ceremony', '../assets/Images/PhotographyImages/img2.jpg', 'Memorable graduation photography', 38),
(52, 'Honor your moments of professional achievement', '../assets/Images/PhotographyImages/img3.jpg', 'Professional corporate photography', 38),
(53, 'Let Your Birthday Memories Live Forever', '../assets/Images/PhotographyImages/img4.jpg', 'Cherish your birthday moments', 38),
(54, 'Take The Loveliest Picture Of Your Baby', '../assets/Images/PhotographyImages/img5.jpg', 'Adorable baby photography', 38),

-- Graduation Attire Themes 
(55, 'Classic Black Graduation Outfit', '../assets/Images/AttireImages/Images2/img1.jpg', 'Classic black graduation outfits', 11),
(56, 'Soft Blue Graduation Outfits', '../assets/Images/AttireImages/Images2/img2.jpg', 'Soft blue graduation attire', 11),
(57, 'Baby Pink Graduation Outfits', '../assets/Images/AttireImages/Images2/img3.jpg', 'Baby pink graduation outfits', 11),
(58, 'Other Graduation Outfits Themes', '../assets/Images/AttireImages/Images2/img4.jpg', 'Various graduation outfit options', 11),

-- Graduation Decor Themes 
(59, 'Enchanting Outdoor Graduation Décor', '../assets/Images/DecorImages/Images2/img1.jpg', 'Enchanting outdoor graduation settings', 7),
(60, 'Elegant Home Graduation Décor', '../assets/Images/DecorImages/Images2/img2.jpg', 'Elegant home graduation decorations', 7),
(61, 'Garden Graduation Décor', '../assets/Images/DecorImages/Images2/img3.jpg', 'Beautiful garden graduation settings', 7),
(62, 'Modern Indoor Graduation Décor', '../assets/Images/DecorImages/Images2/img4.jpg', 'Modern indoor graduation decorations', 7),
(63, 'Luxurious Ballroom Graduation Décor', '../assets/Images/DecorImages/Images2/img5.jpg', 'Luxurious ballroom graduation decorations', 7),

-- Gourmet Culinary Themes 
(64, 'Order Baklwaoua', '../assets/Images/GourmetImages/Images1/img1.jpg', 'Traditional Baklwaoua desserts', 37),
(65, 'Order Makrout Ellouz', '../assets/Images/GourmetImages/Images1/img2.jpg', 'Delicious Makrout Ellouz treats', 37),
(66, 'Order Charek Mseker', '../assets/Images/GourmetImages/Images1/img3.jpg', 'Traditional Charek Mseker sweets', 37),
(67, 'Order Mkhebez', '../assets/Images/GourmetImages/Images1/img4.jpg', 'Classic Mkhebez pastries', 37),
(68, 'Order Laaraiche', '../assets/Images/GourmetImages/Images1/img5.jpg', 'Traditional Laaraiche desserts', 37),
(69, 'Order Thouma', '../assets/Images/GourmetImages/Images1/img6.jpg', 'Classic Thouma treats', 37),
(70, 'Order Mkhebez Dziriet', '../assets/Images/GourmetImages/Images1/img7.jpg', 'Traditional Mkhebez Dziriet sweets', 37),
(71, 'Order Mekrout', '../assets/Images/GourmetImages/Images1/img8.jpg', 'Delicious Mekrout pastries', 37),
(72, 'Order Charek El Aariane', '../assets/Images/GourmetImages/Images1/img9.jpg', 'Classic Charek El Aariane sweets', 37),
(73, 'Order your dreamday cake', '../assets/Images/GourmetImages/Images1/img10.jpg', 'Custom dreamday cakes', 37),
(74, 'Order sweety cupcakes', '../assets/Images/GourmetImages/Images1/img11.jpg', 'Delicious sweety cupcakes', 37);
-- Insert products for "Venue Selection" into the product table with specific user
INSERT INTO `product` (`product_id`, `User_Id`, `Name`, `photo`, `price`, `discription`, `theme_id`)
VALUES
    (301, 31, 'Book A Greenhouse - A', '../assets/Images/VenueImages/image1a.jpg', 200.00, 'Book A Greenhouse A', 65),
    (302, 32, 'Book A Greenhouse - B', '../assets/Images/VenueImages/image1b.jpg', 220.00, 'Book A Greenhouse B', 65),
    (303, 33, 'Book A Greenhouse - C', '../assets/Images/VenueImages/image1c.jpg', 240.00, 'Book A Greenhouse C', 65),
    (304, 34, 'Book A Greenhouse - D', '../assets/Images/VenueImages/image1d.jpg', 260.00, 'Book A Greenhouse D', 65),
    (305, 35, 'Book A Greenhouse - E', '../assets/Images/VenueImages/image1e.jpg', 280.00, 'Book A Greenhouse E', 65),

    (306, 36, 'Rent A Beach Area - A', '../assets/Images/VenueImages/image2a.jpg', 200.00, 'Rent A Beach Area A', 66),
    (307, 37, 'Rent A Beach Area - B', '../assets/Images/VenueImages/image2b.jpg', 220.00, 'Rent A Beach Area B', 66),
    (308, 38, 'Rent A Beach Area - C', '../assets/Images/VenueImages/image2c.jpg', 240.00, 'Rent A Beach Area C', 66),
    (309, 39, 'Rent A Beach Area - D', '../assets/Images/VenueImages/image2d.jpg', 260.00, 'Rent A Beach Area D', 66),
    (310, 40, 'Rent A Beach Area - E', '../assets/Images/VenueImages/image2e.jpg', 280.00, 'Rent A Beach Area E', 66),

    (311, 41, 'Reserve A Garden Venue - A', '../assets/Images/VenueImages/image3a.jpg', 200.00, 'Reserve A Garden Venue A', 67),
    (312, 42, 'Reserve A Garden Venue - B', '../assets/Images/VenueImages/image3b.jpg', 220.00, 'Reserve A Garden Venue B', 67),
    (313, 43, 'Reserve A Garden Venue - C', '../assets/Images/VenueImages/image3c.jpg', 240.00, 'Reserve A Garden Venue C', 67),
    (314, 44, 'Reserve A Garden Venue - D', '../assets/Images/VenueImages/image3d.jpg', 260.00, 'Reserve A Garden Venue D', 67),
    (315, 45, 'Reserve A Garden Venue - E', '../assets/Images/VenueImages/image3e.jpg', 280.00, 'Reserve A Garden Venue E', 67),

    (316, 46, 'Book a Ballroom - A', '../assets/Images/VenueImages/image4a.jpg', 200.00, 'Book a Ballroom A', 66),
    (317, 47, 'Book a Ballroom - B', '../assets/Images/VenueImages/image4b.jpg', 220.00, 'Book a Ballroom B', 66),
    (318, 48, 'Book a Ballroom - C', '../assets/Images/VenueImages/image4c.jpg', 240.00, 'Book a Ballroom C', 66),
    (319, 49, 'Book a Ballroom - D', '../assets/Images/VenueImages/image4d.jpg', 260.00, 'Book a Ballroom D', 66),
    (320, 50, 'Book a Ballroom - E', '../assets/Images/VenueImages/image4e.jpg', 280.00, 'Book a Ballroom E', 66),

    (321, 51, 'Book A Restaurant Or A Cafe - A', '../assets/Images/VenueImages/image5a.jpg', 200.00, 'Book A Restaurant Or A Cafe A', 67),
    (322, 52, 'Book A Restaurant Or A Cafe - B', '../assets/Images/VenueImages/image5b.jpg', 220.00, 'Book A Restaurant Or A Cafe B', 67),
    (323, 53, 'Book A Restaurant Or A Cafe - C', '../assets/Images/VenueImages/image5c.jpg', 240.00, 'Book A Restaurant Or A Cafe C', 67),
    (324, 54, 'Book A Restaurant Or A Cafe - D', '../assets/Images/VenueImages/image5d.jpg', 260.00, 'Book A Restaurant Or A Cafe D', 67),
    (325, 55, 'Book A Restaurant Or A Cafe - E', '../assets/Images/VenueImages/image5e.jpg', 280.00, 'Book A Restaurant Or A Cafe E', 67);
-- Insert products for "Gourmet Culinary Experiences" into the product table with specific user
INSERT INTO `product` (`product_id`, `User_Id`, `Name`, `photo`, `price`, `discription`, `theme_id`)
VALUES
    (151, 31, 'Order Baklwaoua - A', '../assets/Images/GourmetImages/image1a.jpg', 50.00, 'Order Baklwaoua A', 64),
    (152, 32, 'Order Baklwaoua - B', '../assets/Images/GourmetImages/image1b.jpg', 55.00, 'Order Baklwaoua B', 64),
    (153, 33, 'Order Baklwaoua - C', '../assets/Images/GourmetImages/image1c.jpg', 60.00, 'Order Baklwaoua C', 64),
    (154, 34, 'Order Baklwaoua - D', '../assets/Images/GourmetImages/image1d.jpg', 65.00, 'Order Baklwaoua D', 64),
    (155, 35, 'Order Baklwaoua - E', '../assets/Images/GourmetImages/image1e.jpg', 70.00, 'Order Baklwaoua E', 64),

    (156, 36, 'Order Makrout Ellouz - A', '../assets/Images/GourmetImages/image2a.jpg', 50.00, 'Order Makrout Ellouz A', 65),
    (157, 37, 'Order Makrout Ellouz - B', '../assets/Images/GourmetImages/image2b.jpg', 55.00, 'Order Makrout Ellouz B', 65),
    (158, 38, 'Order Makrout Ellouz - C', '../assets/Images/GourmetImages/image2c.jpg', 60.00, 'Order Makrout Ellouz C', 65),
    (159, 39, 'Order Makrout Ellouz - D', '../assets/Images/GourmetImages/image2d.jpg', 65.00, 'Order Makrout Ellouz D', 65),
    (160, 40, 'Order Makrout Ellouz - E', '../assets/Images/GourmetImages/image2e.jpg', 70.00, 'Order Makrout Ellouz E', 65),

    (161, 41, 'Order Charek Mseker - A', '../assets/Images/GourmetImages/image3a.jpg', 50.00, 'Order Charek Mseker A', 66),
    (162, 42, 'Order Charek Mseker - B', '../assets/Images/GourmetImages/image3b.jpg', 55.00, 'Order Charek Mseker B', 66),
    (163, 43, 'Order Charek Mseker - C', '../assets/Images/GourmetImages/image3c.jpg', 60.00, 'Order Charek Mseker C', 66),
    (164, 44, 'Order Charek Mseker - D', '../assets/Images/GourmetImages/image3d.jpg', 65.00, 'Order Charek Mseker D', 66),
    (165, 45, 'Order Charek Mseker - E', '../assets/Images/GourmetImages/image3e.jpg', 70.00, 'Order Charek Mseker E', 66),

    (166, 46, 'Order Mkhebez - A', '../assets/Images/GourmetImages/image4a.jpg', 50.00, 'Order Mkhebez A', 67),
    (167, 47, 'Order Mkhebez - B', '../assets/Images/GourmetImages/image4b.jpg', 55.00, 'Order Mkhebez B', 67),
    (168, 48, 'Order Mkhebez - C', '../assets/Images/GourmetImages/image4c.jpg', 60.00, 'Order Mkhebez C', 67),
    (169, 49, 'Order Mkhebez - D', '../assets/Images/GourmetImages/image4d.jpg', 65.00, 'Order Mkhebez D', 67),
    (170, 50, 'Order Mkhebez - E', '../assets/Images/GourmetImages/image4e.jpg', 70.00, 'Order Mkhebez E', 67),

    (171, 51, 'Order Laaraiche - A', '../assets/Images/GourmetImages/image5a.jpg', 50.00, 'Order Laaraiche A', 68),
    (172, 52, 'Order Laaraiche - B', '../assets/Images/GourmetImages/image5b.jpg', 55.00, 'Order Laaraiche B', 68),
    (173, 53, 'Order Laaraiche - C', '../assets/Images/GourmetImages/image5c.jpg', 60.00, 'Order Laaraiche C', 68),
    (174, 54, 'Order Laaraiche - D', '../assets/Images/GourmetImages/image5d.jpg', 65.00, 'Order Laaraiche D', 68),
    (175, 55, 'Order Laaraiche - E', '../assets/Images/GourmetImages/image5e.jpg', 70.00, 'Order Laaraiche E', 68),

    (176, 56, 'Order Thouma - A', '../assets/Images/GourmetImages/image6a.jpg', 50.00, 'Order Thouma A', 69),
    (177, 57, 'Order Thouma - B', '../assets/Images/GourmetImages/image6b.jpg', 55.00, 'Order Thouma B', 69),
    (178, 58, 'Order Thouma - C', '../assets/Images/GourmetImages/image6c.jpg', 60.00, 'Order Thouma C', 69),
    (179, 59, 'Order Thouma - D', '../assets/Images/GourmetImages/image6d.jpg', 65.00, 'Order Thouma D', 69),
    (180, 60, 'Order Thouma - E', '../assets/Images/GourmetImages/image6e.jpg', 70.00, 'Order Thouma E', 69),

    (181, 61, 'Order Mkhebez Dziriet - A', '../assets/Images/GourmetImages/image7a.jpg', 50.00, 'Order Mkhebez Dziriet A', 70),
    (182, 62, 'Order Mkhebez Dziriet - B', '../assets/Images/GourmetImages/image7b.jpg', 55.00, 'Order Mkhebez Dziriet B', 70),
    (183, 63, 'Order Mkhebez Dziriet - C', '../assets/Images/GourmetImages/image7c.jpg', 60.00, 'Order Mkhebez Dziriet C', 70),
    (184, 64, 'Order Mkhebez Dziriet - D', '../assets/Images/GourmetImages/image7d.jpg', 65.00, 'Order Mkhebez Dziriet D', 70),
    (185, 65, 'Order Mkhebez Dziriet - E', '../assets/Images/GourmetImages/image7e.jpg', 70.00, 'Order Mkhebez Dziriet E', 70),

    (186, 66, 'Order Mekrout - A', '../assets/Images/GourmetImages/image8a.jpg', 50.00, 'Order Mekrout A', 71),
    (187, 67, 'Order Mekrout - B', '../assets/Images/GourmetImages/image8b.jpg', 55.00, 'Order Mekrout B', 71),
    (188, 68, 'Order Mekrout - C', '../assets/Images/GourmetImages/image8c.jpg', 60.00, 'Order Mekrout C', 71),
    (189, 69, 'Order Mekrout - D', '../assets/Images/GourmetImages/image8d.jpg', 65.00, 'Order Mekrout D', 71),
    (190, 70, 'Order Mekrout - E', '../assets/Images/GourmetImages/image8e.jpg', 70.00, 'Order Mekrout E', 71),

    (191, 71, 'Order Charek El Aariane - A', '../assets/Images/GourmetImages/image9a.jpg', 50.00, 'Order Charek El Aariane A', 72),
    (192, 72, 'Order Charek El Aariane - B', '../assets/Images/GourmetImages/image9b.jpg', 55.00, 'Order Charek El Aariane B', 72),
    (193, 73, 'Order Charek El Aariane - C', '../assets/Images/GourmetImages/image9c.jpg', 60.00, 'Order Charek El Aariane C', 72),
    (194, 74, 'Order Charek El Aariane - D', '../assets/Images/GourmetImages/image9d.jpg', 65.00, 'Order Charek El Aariane D', 72),
    (195, 75, 'Order Charek El Aariane - E', '../assets/Images/GourmetImages/image9e.jpg', 70.00, 'Order Charek El Aariane E', 72),

    (196, 76, 'Order your dream day cake - A', '../assets/Images/GourmetImages/image10a.jpg', 200.00, 'Order your dream day cake A', 73),
    (197, 77, 'Order your dream day cake - B', '../assets/Images/GourmetImages/image10b.jpg', 220.00, 'Order your dream day cake B', 73),
    (198, 78, 'Order your dream day cake - C', '../assets/Images/GourmetImages/image10c.jpg', 240.00, 'Order your dream day cake C', 73),
    (199, 79, 'Order your dream day cake - D', '../assets/Images/GourmetImages/image10d.jpg', 260.00, 'Order your dream day cake D', 73),
    (200, 80, 'Order your dream day cake - E', '../assets/Images/GourmetImages/image10e.jpg', 280.00, 'Order your dream day cake E', 73),

    (201, 81, 'Order sweety cupcakes - A', '../assets/Images/GourmetImages/image11a.jpg', 50.00, 'Order sweety cupcakes A', 74),
    (202, 82, 'Order sweety cupcakes - B', '../assets/Images/GourmetImages/image11b.jpg', 55.00, 'Order sweety cupcakes B', 74),
    (203, 83, 'Order sweety cupcakes - C', '../assets/Images/GourmetImages/image11c.jpg', 60.00, 'Order sweety cupcakes C', 74),
    (204, 84, 'Order sweety cupcakes - D', '../assets/Images/GourmetImages/image11d.jpg', 65.00, 'Order sweety cupcakes D', 74),
    (205, 85, 'Order sweety cupcakes - E', '../assets/Images/GourmetImages/image11e.jpg', 70.00, 'Order sweety cupcakes E', 74);
-- Insert products for "Event Staffing Services" into the product table with specific user
INSERT INTO `product` (`product_id`, `User_Id`, `Name`, `photo`, `price`, `discription`, `theme_id`)
VALUES
    (206, 31, 'No Photography Team - A', '../assets/Images/AttireImages/Images6/image1a.jpg', 200.00, 'No Photography Team A', 68),
    (207, 32, 'No Photography Team - B', '../assets/Images/AttireImages/Images6/image1b.jpg', 220.00, 'No Photography Team B', 68),
    (208, 33, 'No Photography Team - C', '../assets/Images/AttireImages/Images6/image1c.jpg', 240.00, 'No Photography Team C', 68),
    (209, 34, 'No Photography Team - D', '../assets/Images/AttireImages/Images6/image1d.jpg', 260.00, 'No Photography Team D', 68),
    (210, 35, 'No Photography Team - E', '../assets/Images/AttireImages/Images6/image1e.jpg', 280.00, 'No Photography Team E', 68),

    (211, 36, 'Event Service Staff - A', '../assets/Images/AttireImages/Images6/image2a.jpg', 200.00, 'Event Service Staff A', 69),
    (212, 37, 'Event Service Staff - B', '../assets/Images/AttireImages/Images6/image2b.jpg', 220.00, 'Event Service Staff B', 69),
    (213, 38, 'Event Service Staff - C', '../assets/Images/AttireImages/Images6/image2c.jpg', 240.00, 'Event Service Staff C', 69),
    (214, 39, 'Event Service Staff - D', '../assets/Images/AttireImages/Images6/image2d.jpg', 260.00, 'Event Service Staff D', 69),
    (215, 40, 'Event Service Staff - E', '../assets/Images/AttireImages/Images6/image2e.jpg', 280.00, 'Event Service Staff E', 69),

    (216, 41, 'Baby Sitting Service - A', '../assets/Images/AttireImages/Images6/image3a.jpg', 200.00, 'Baby Sitting Service A', 70),
    (217, 42, 'Baby Sitting Service - B', '../assets/Images/AttireImages/Images6/image3b.jpg', 220.00, 'Baby Sitting Service B', 70),
    (218, 43, 'Baby Sitting Service - C', '../assets/Images/AttireImages/Images6/image3c.jpg', 240.00, 'Baby Sitting Service C', 70),
    (219, 44, 'Baby Sitting Service - D', '../assets/Images/AttireImages/Images6/image3d.jpg', 260.00, 'Baby Sitting Service D', 70),
    (220, 45, 'Baby Sitting Service - E', '../assets/Images/AttireImages/Images6/image3e.jpg', 280.00, 'Baby Sitting Service E', 70),

    (221, 46, 'Cooking Team - A', '../assets/Images/AttireImages/Images6/image4a.jpg', 200.00, 'Cooking Team A', 71),
    (222, 47, 'Cooking Team - B', '../assets/Images/AttireImages/Images6/image4b.jpg', 220.00, 'Cooking Team B', 71),
    (223, 48, 'Cooking Team - C', '../assets/Images/AttireImages/Images6/image4c.jpg', 240.00, 'Cooking Team C', 71),
    (224, 49, 'Cooking Team - D', '../assets/Images/AttireImages/Images6/image4d.jpg', 260.00, 'Cooking Team D', 71),
    (225, 50, 'Cooking Team - E', '../assets/Images/AttireImages/Images6/image4e.jpg', 280.00, 'Cooking Team E', 71);

-- Insert products for "Photography & Videography" into the product table with specific user
INSERT INTO `product` (`product_id`, `User_Id`, `Name`, `photo`, `price`, `discription`, `theme_id`) VALUES

    -- Soft Girly Outfit Products
    (14, 14, 'Soft Girly Outfit - A', '../assets/Images/AttireImages/Images4/image1a.jpg', 110.00, 'Soft girly outfit A', 33),
    (15, 15, 'Soft Girly Outfit - B', '../assets/Images/AttireImages/Images4/image1b.jpg', 115.00, 'Soft girly outfit B', 33),
    (16, 16, 'Soft Girly Outfit - C', '../assets/Images/AttireImages/Images4/image1c.jpg', 120.00, 'Soft girly outfit C', 33),
    (17, 17, 'Soft Girly Outfit - D', '../assets/Images/AttireImages/Images4/image1d.jpg', 125.00, 'Soft girly outfit D', 33),
    (18, 18, 'Soft Girly Outfit - E', '../assets/Images/AttireImages/Images4/image1e.jpg', 130.00, 'Soft girly outfit E', 33),

    -- Cute Boyish Outfit Products
    (19, 19, 'Cute Boyish Outfit - A', '../assets/Images/AttireImages/Images4/image2a.jpg', 110.00, 'Cute boyish outfit A', 34),
    (20, 20, 'Cute Boyish Outfit - B', '../assets/Images/AttireImages/Images4/image2b.jpg', 115.00, 'Cute boyish outfit B', 34),
    (21, 21, 'Cute Boyish Outfit - C', '../assets/Images/AttireImages/Images4/image2c.jpg', 120.00, 'Cute boyish outfit C', 34),
    (22, 22, 'Cute Boyish Outfit - D', '../assets/Images/AttireImages/Images4/image2d.jpg', 125.00, 'Cute boyish outfit D', 34),
    (23, 23, 'Cute Boyish Outfit - E', '../assets/Images/AttireImages/Images4/image2e.jpg', 130.00, 'Cute boyish outfit E', 34),

    -- Neutral Beige Outfit Products
    (24, 24, 'Neutral Beige Outfit - A', '../assets/Images/AttireImages/Images4/image3a.jpg', 115.00, 'Neutral beige outfit A', 35),
    (25, 25, 'Neutral Beige Outfit - B', '../assets/Images/AttireImages/Images4/image3b.jpg', 120.00, 'Neutral beige outfit B', 35),
    (26, 26, 'Neutral Beige Outfit - C', '../assets/Images/AttireImages/Images4/image3c.jpg', 125.00, 'Neutral beige outfit C', 35),
    (27, 27, 'Neutral Beige Outfit - D', '../assets/Images/AttireImages/Images4/image3d.jpg', 130.00, 'Neutral beige outfit D', 35),
    (28, 28, 'Neutral Beige Outfit - E', '../assets/Images/AttireImages/Images4/image3e.jpg', 135.00, 'Neutral beige outfit E', 35),

    -- Elegant Mom Outfits Products
    (29, 29, 'Elegant Mom Outfit - A', '../assets/Images/AttireImages/Images4/image4a.jpg', 130.00, 'Elegant mom outfit A', 36),
    (30, 30, 'Elegant Mom Outfit - B', '../assets/Images/AttireImages/Images4/image4b.jpg', 135.00, 'Elegant mom outfit B', 36),
    (31, 31, 'Elegant Mom Outfit - C', '../assets/Images/AttireImages/Images4/image4c.jpg', 140.00, 'Elegant mom outfit C', 36),
    (32, 32, 'Elegant Mom Outfit - D', '../assets/Images/AttireImages/Images4/image4d.jpg', 145.00, 'Elegant mom outfit D', 36),
    (33, 33, 'Elegant Mom Outfit - E', '../assets/Images/AttireImages/Images4/image4e.jpg', 150.00, 'Elegant mom outfit E', 36),
    -- Semi Formal Classic Outfit Products
    (34, 34, 'Semi Formal Classic Outfit - A', '../assets/Images/AttireImages/Images5/image1a.jpg', 160.00, 'Semi formal classic outfit A', 45),
    (35, 35, 'Semi Formal Classic Outfit - B', '../assets/Images/AttireImages/Images5/image1b.jpg', 165.00, 'Semi formal classic outfit B', 45),
    (36, 36, 'Semi Formal Classic Outfit - C', '../assets/Images/AttireImages/Images5/image1c.jpg', 170.00, 'Semi formal classic outfit C', 45),
    (37, 37, 'Semi Formal Classic Outfit - D', '../assets/Images/AttireImages/Images5/image1d.jpg', 175.00, 'Semi formal classic outfit D', 45),
    (38, 38, 'Semi Formal Classic Outfit - E', '../assets/Images/AttireImages/Images5/image1e.jpg', 180.00, 'Semi formal classic outfit E', 45),

    -- Formal Classic Outfit Products
    (39, 39, 'Formal Classic Outfit - A', '../assets/Images/AttireImages/Images5/image2a.jpg', 170.00, 'Formal classic outfit A', 46),
    (40, 40, 'Formal Classic Outfit - B', '../assets/Images/AttireImages/Images5/image2b.jpg', 175.00, 'Formal classic outfit B', 46),
    (41, 41, 'Formal Classic Outfit - C', '../assets/Images/AttireImages/Images5/image2c.jpg', 180.00, 'Formal classic outfit C', 46),
    (42, 42, 'Formal Classic Outfit - D', '../assets/Images/AttireImages/Images5/image2d.jpg', 185.00, 'Formal classic outfit D', 46),
    (43, 43, 'Formal Classic Outfit - E', '../assets/Images/AttireImages/Images5/image2e.jpg', 190.00, 'Formal classic outfit E', 46),

    -- Especially For Hijabies Outfits Products
    (44, 44, 'Hijabies Outfit - A', '../assets/Images/AttireImages/Images5/image3a.jpg', 150.00, 'Hijabies outfit A', 47),
    (45, 45, 'Hijabies Outfit - B', '../assets/Images/AttireImages/Images5/image3b.jpg', 155.00, 'Hijabies outfit B', 47),
    (46, 46, 'Hijabies Outfit - C', '../assets/Images/AttireImages/Images5/image3c.jpg', 160.00, 'Hijabies outfit C', 47),
    (47, 47, 'Hijabies Outfit - D', '../assets/Images/AttireImages/Images5/image3d.jpg', 165.00, 'Hijabies outfit D', 47),
    (48, 48, 'Hijabies Outfit - E', '../assets/Images/AttireImages/Images5/image3e.jpg', 170.00, 'Hijabies outfit E', 47),

    -- Formal Men Classic Outfit Products
    (49, 49, 'Formal Men Classic Outfit - A', '../assets/Images/AttireImages/Images5/image4a.jpg', 180.00, 'Formal men classic outfit A', 48),
    (50, 50, 'Formal Men Classic Outfit - B', '../assets/Images/AttireImages/Images5/image4b.jpg', 185.00, 'Formal men classic outfit B', 48),
    (51, 51, 'Formal Men Classic Outfit - C', '../assets/Images/AttireImages/Images5/image4c.jpg', 190.00, 'Formal men classic outfit C', 48),
    (52, 52, 'Formal Men Classic Outfit - D', '../assets/Images/AttireImages/Images5/image4d.jpg', 195.00, 'Formal men classic outfit D', 48),
    (53, 53, 'Formal Men Classic Outfit - E', '../assets/Images/AttireImages/Images5/image4e.jpg', 200.00, 'Formal men classic outfit E', 48),
   
    -- Classic Black Graduation Outfit Products
    
(106, 6, 'Classic Black Graduation Outfit - A', '../assets/Images/AttireImages/Images2/image1a.jpg', 120, 'Classic black graduation outfit A', 55),
(107, 7, 'Classic Black Graduation Outfit - B', '../assets/Images/AttireImages/Images2/image1b.jpg', 125, 'Classic black graduation outfit B', 55),
(108, 8, 'Classic Black Graduation Outfit - C', '../assets/Images/AttireImages/Images2/image1c.jpg', 130, 'Classic black graduation outfit C', 55),
(109, 9, 'Classic Black Graduation Outfit - D', '../assets/Images/AttireImages/Images2/image1d.jpg', 135, 'Classic black graduation outfit D', 55),
(110, 10, 'Classic Black Graduation Outfit - E', '../assets/Images/AttireImages/Images2/image1e.jpg', 140, 'Classic black graduation outfit E', 55),
(111, 11, 'Soft Blue Graduation Outfit - A', '../assets/Images/AttireImages/Images2/image2a.jpg', 130, 'Soft blue graduation outfit A', 56),
(112, 12, 'Soft Blue Graduation Outfit - B', '../assets/Images/AttireImages/Images2/image2b.jpg', 135, 'Soft blue graduation outfit B', 56),
(113, 13, 'Soft Blue Graduation Outfit - C', '../assets/Images/AttireImages/Images2/image2c.jpg', 140, 'Soft blue graduation outfit C', 56),
(114, 14, 'Soft Blue Graduation Outfit - D', '../assets/Images/AttireImages/Images2/image2d.jpg', 145, 'Soft blue graduation outfit D', 56),
(115, 15, 'Soft Blue Graduation Outfit - E', '../assets/Images/AttireImages/Images2/image2e.jpg', 150, 'Soft blue graduation outfit E',56 ),
(116, 16, 'Baby Pink Graduation Outfit - A', '../assets/Images/AttireImages/Images2/image3a.jpg', 125, 'Baby pink graduation outfit A', 57),
(117, 17, 'Baby Pink Graduation Outfit - B', '../assets/Images/AttireImages/Images2/image3b.jpg', 130, 'Baby pink graduation outfit B', 57),
(118, 18, 'Baby Pink Graduation Outfit - C', '../assets/Images/AttireImages/Images2/image3c.jpg', 135, 'Baby pink graduation outfit C', 57),
(119, 19, 'Baby Pink Graduation Outfit - D', '../assets/Images/AttireImages/Images2/image3d.jpg', 140, 'Baby pink graduation outfit D', 57),
(120, 20, 'Baby Pink Graduation Outfit - E', '../assets/Images/AttireImages/Images2/image3e.jpg', 145, 'Baby pink graduation outfit E', 57),
(121, 21, 'Other Graduation Outfit - A', '../assets/Images/AttireImages/Images2/image4a.jpg', 140, 'Other graduation outfit A', 58),
(122, 22, 'Other Graduation Outfit - B', '../assets/Images/AttireImages/Images2/image4b.jpg', 145, 'Other graduation outfit B', 58),
(123, 23, 'Other Graduation Outfit - C', '../assets/Images/AttireImages/Images2/image4c.jpg', 150, 'Other graduation outfit C', 58),
(124, 24, 'Other Graduation Outfit - D', '../assets/Images/AttireImages/Images2/image4d.jpg', 155, 'Other graduation outfit D', 58),
(125, 25, 'Other Graduation Outfit - E', '../assets/Images/AttireImages/Images2/image4e.jpg', 160, 'Other graduation outfit E', 58),
    (126, 6, 'Celebrate the memories of your dream day - A', '../assets/Images/PhotographyImages/image1a.jpg', 200.00, 'Celebrate the memories of your dream day A', 1),
    (127, 7, 'Celebrate the memories of your dream day - B', '../assets/Images/PhotographyImages/image1b.jpg', 220.00, 'Celebrate the memories of your dream day B', 1),
    (128, 8, 'Celebrate the memories of your dream day - C', '../assets/Images/PhotographyImages/image1c.jpg', 240.00, 'Celebrate the memories of your dream day C', 1),
    (129, 9, 'Celebrate the memories of your dream day - D', '../assets/Images/PhotographyImages/image1d.jpg', 260.00, 'Celebrate the memories of your dream day D', 1),
    (130, 10, 'Celebrate the memories of your dream day - E', '../assets/Images/PhotographyImages/image1e.jpg', 280.00, 'Celebrate the memories of your dream day E', 1),

    -- Graduation Ceremony Products
    (131, 11, 'Capture Your Pride At Your Graduation Ceremony - A', '../assets/Images/PhotographyImages/image2a.jpg', 200.00, 'Capture Your Pride At Your Graduation Ceremony A', 2),
    (132, 12, 'Capture Your Pride At Your Graduation Ceremony - B', '../assets/Images/PhotographyImages/image2b.jpg', 220.00, 'Capture Your Pride At Your Graduation Ceremony B', 2),
    (133, 13, 'Capture Your Pride At Your Graduation Ceremony - C', '../assets/Images/PhotographyImages/image2c.jpg', 240.00, 'Capture Your Pride At Your Graduation Ceremony C', 2),
    (134, 14, 'Capture Your Pride At Your Graduation Ceremony - D', '../assets/Images/PhotographyImages/image2d.jpg', 260.00, 'Capture Your Pride At Your Graduation Ceremony D', 2),
    (135, 15, 'Capture Your Pride At Your Graduation Ceremony - E', '../assets/Images/PhotographyImages/image2e.jpg', 280.00, 'Capture Your Pride At Your Graduation Ceremony E', 2),

    -- Professional Achievement Products
    (136, 16, 'Honor your moments of professional achievement - A', '../assets/Images/PhotographyImages/image3a.jpg', 200.00, 'Honor your moments of professional achievement A', 3),
    (137, 17, 'Honor your moments of professional achievement - B', '../assets/Images/PhotographyImages/image3b.jpg', 220.00, 'Honor your moments of professional achievement B', 3),
    (138, 18, 'Honor your moments of professional achievement - C', '../assets/Images/PhotographyImages/image3c.jpg', 240.00, 'Honor your moments of professional achievement C', 3),
    (139, 19, 'Honor your moments of professional achievement - D', '../assets/Images/PhotographyImages/image3d.jpg', 260.00, 'Honor your moments of professional achievement D', 3),
    (140, 20, 'Honor your moments of professional achievement - E', '../assets/Images/PhotographyImages/image3e.jpg', 280.00, 'Honor your moments of professional achievement E', 3),

    -- Birthday Memories Products
    (141, 21, 'Let Your Birthday Memories Live Forever - A', '../assets/Images/PhotographyImages/image4a.jpg', 200.00, 'Let Your Birthday Memories Live Forever A', 4),
    (142, 22, 'Let Your Birthday Memories Live Forever - B', '../assets/Images/PhotographyImages/image4b.jpg', 220.00, 'Let Your Birthday Memories Live Forever B', 4),
    (143, 23, 'Let Your Birthday Memories Live Forever - C', '../assets/Images/PhotographyImages/image4c.jpg', 240.00, 'Let Your Birthday Memories Live Forever C', 4),
    (144, 24, 'Let Your Birthday Memories Live Forever - D', '../assets/Images/PhotographyImages/image4d.jpg', 260.00, 'Let Your Birthday Memories Live Forever D', 4),
    (145, 25, 'Let Your Birthday Memories Live Forever - E', '../assets/Images/PhotographyImages/image4e.jpg', 280.00, 'Let Your Birthday Memories Live Forever E', 4),

    -- Baby Photography Products
    (146, 26, 'Take The Loveliest Picture Of Your Baby - A', '../assets/Images/PhotographyImages/image5a.jpg', 200.00, 'Take The Loveliest Picture Of Your Baby A', 5),
    (147, 27, 'Take The Loveliest Picture Of Your Baby - B', '../assets/Images/PhotographyImages/image5b.jpg', 220.00, 'Take The Loveliest Picture Of Your Baby B', 5),
    (148, 28, 'Take The Loveliest Picture Of Your Baby - C', '../assets/Images/PhotographyImages/image5c.jpg', 240.00, 'Take The Loveliest Picture Of Your Baby C', 5),
    (149, 29, 'Take The Loveliest Picture Of Your Baby - D', '../assets/Images/PhotographyImages/image5d.jpg', 260.00, 'Take The Loveliest Picture Of Your Baby D', 5),
    (150, 30, 'Take The Loveliest Picture Of Your Baby - E', '../assets/Images/PhotographyImages/image5e.jpg', 280.00, 'Take The Loveliest Picture Of Your Baby E', 5);

COMMIT;
-- Update theme IDs for existing products

UPDATE `product` SET `theme_id` = 64 WHERE `product_id` = 151;
UPDATE `product` SET `theme_id` = 64 WHERE `product_id` = 152;
UPDATE `product` SET `theme_id` = 64 WHERE `product_id` = 153;
UPDATE `product` SET `theme_id` = 64 WHERE `product_id` = 154;
UPDATE `product` SET `theme_id` = 64 WHERE `product_id` = 155;

UPDATE `product` SET `theme_id` = 65 WHERE `product_id` = 156;
UPDATE `product` SET `theme_id` = 65 WHERE `product_id` = 157;
UPDATE `product` SET `theme_id` = 65 WHERE `product_id` = 158;
UPDATE `product` SET `theme_id` = 65 WHERE `product_id` = 159;
UPDATE `product` SET `theme_id` = 65 WHERE `product_id` = 160;

UPDATE `product` SET `theme_id` = 66 WHERE `product_id` = 161;
UPDATE `product` SET `theme_id` = 66 WHERE `product_id` = 162;
UPDATE `product` SET `theme_id` = 66 WHERE `product_id` = 163;
UPDATE `product` SET `theme_id` = 66 WHERE `product_id` = 164;
UPDATE `product` SET `theme_id` = 66 WHERE `product_id` = 165;

UPDATE `product` SET `theme_id` =67 WHERE `product_id` = 166;
UPDATE `product` SET `theme_id` =67 WHERE `product_id` = 167;
UPDATE `product` SET `theme_id` =67 WHERE `product_id` = 168;
UPDATE `product` SET `theme_id` =67 WHERE `product_id` = 169;
UPDATE `product` SET `theme_id` =67 WHERE `product_id` = 170;

UPDATE `product` SET `theme_id` =68 WHERE `product_id` = 171;
UPDATE `product` SET `theme_id` =68 WHERE `product_id` = 172;
UPDATE `product` SET `theme_id` =68 WHERE `product_id` = 173;
UPDATE `product` SET `theme_id` =68 WHERE `product_id` = 174;
UPDATE `product` SET `theme_id` =68 WHERE `product_id` = 175;

UPDATE `product` SET `theme_id` =69 WHERE `product_id` = 176;
UPDATE `product` SET `theme_id` =69 WHERE `product_id` = 177;
UPDATE `product` SET `theme_id` =69 WHERE `product_id` = 178;
UPDATE `product` SET `theme_id` =69 WHERE `product_id` = 179;
UPDATE `product` SET `theme_id` =69 WHERE `product_id` = 180;

UPDATE `product` SET `theme_id` =70 WHERE `product_id` = 181;
UPDATE `product` SET `theme_id` =70 WHERE `product_id` = 182;
UPDATE `product` SET `theme_id` =70 WHERE `product_id` = 183;
UPDATE `product` SET `theme_id` =70 WHERE `product_id` = 184;
UPDATE `product` SET `theme_id` =70 WHERE `product_id` = 185;

UPDATE `product` SET `theme_id` =71 WHERE `product_id` = 186;
UPDATE `product` SET `theme_id` =71 WHERE `product_id` = 187;
UPDATE `product` SET `theme_id` =71 WHERE `product_id` = 188;
UPDATE `product` SET `theme_id` =71 WHERE `product_id` = 189;
UPDATE `product` SET `theme_id` =71 WHERE `product_id` = 190;

UPDATE `product` SET `theme_id` =72 WHERE `product_id` = 191;
UPDATE `product` SET `theme_id` =72 WHERE `product_id` = 192;
UPDATE `product` SET `theme_id` =72 WHERE `product_id` = 193;
UPDATE `product` SET `theme_id` =72 WHERE `product_id` = 194;
UPDATE `product` SET `theme_id` =72 WHERE `product_id` = 195;

UPDATE `product` SET `theme_id` =73 WHERE `product_id` = 196;
UPDATE `product` SET `theme_id` =73 WHERE `product_id` = 197;
UPDATE `product` SET `theme_id` =73 WHERE `product_id` = 198;
UPDATE `product` SET `theme_id` =73 WHERE `product_id` = 199;
UPDATE `product` SET `theme_id` =73 WHERE `product_id` = 200;

UPDATE `product` SET `theme_id` =74 WHERE `product_id` = 201;
UPDATE `product` SET `theme_id` =74 WHERE `product_id` = 202;
UPDATE `product` SET `theme_id` =74 WHERE `product_id` = 203;
UPDATE `product` SET `theme_id` =74 WHERE `product_id` = 204;
UPDATE `product` SET `theme_id` =74 WHERE `product_id` = 205;