-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Apr 15, 2026 at 03:10 PM
-- Server version: 8.2.0
-- PHP Version: 8.3.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `greenfield_hub`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `log_id` int NOT NULL,
  `user_id` int NOT NULL,
  `action_type` varchar(50) NOT NULL,
  `table_affected` varchar(50) NOT NULL,
  `record_id` int NOT NULL,
  `action_timestamp` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int NOT NULL,
  `category_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `storage_type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `notes` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `storage_type`, `notes`) VALUES
(1, 'Vegetables', NULL, NULL),
(2, 'Fruits', NULL, NULL),
(3, 'Dairy', NULL, NULL),
(4, 'Seasonal', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `collection_delivery_schedule`
--

CREATE TABLE `collection_delivery_schedule` (
  `schedule_id` int NOT NULL,
  `order_id` int NOT NULL,
  `method` varchar(20) NOT NULL,
  `scheduled_date` datetime NOT NULL,
  `actual_date` datetime DEFAULT NULL,
  `delivery_status` varchar(20) NOT NULL DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `farmers`
--

CREATE TABLE `farmers` (
  `farmer_id` int NOT NULL,
  `farmer_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `phone_number` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `farm_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `farmers`
--

INSERT INTO `farmers` (`farmer_id`, `farmer_name`, `phone_number`, `email`, `address`, `farm_name`) VALUES
(1, 'Michael Divine', '07123456789', 'greenfieldfarm@email.com', '19 Greenfield Lane', 'Greenfield Farm'),
(2, 'Mason Fitzpatrick', '07111111111', 'masonfarmer@greenfieldhub.com', '12 Oak Farm Road, Countryside CF10 2AB', 'Oak Valley Farm'),
(3, 'Temitope Ibrahim', '07222222222', 'temitopefarmer@greenfieldhub.com', '8 Riverbank Lane, Countryside CF14 5TT', 'Riverbank Produce Farm');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int NOT NULL,
  `user_id` int NOT NULL,
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `collection_point` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Pending',
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `order_date`, `collection_point`, `status`, `total_amount`) VALUES
(1, 1, '2026-04-15 12:09:43', NULL, 'Pending', 0.00),
(2, 1, '2026-04-15 13:32:51', 'Greenfield Main Hub', 'Pending', 7.00),
(3, 1, '2026-04-15 13:49:47', 'Greenfield Main Hub', 'Pending', 7.60),
(4, 1, '2026-04-15 14:07:50', 'Community Market Stand', 'Pending', 4.00),
(5, 1, '2026-04-15 14:29:38', 'Community Market Stand', 'Completed', 4.10);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int NOT NULL,
  `order_id` int NOT NULL,
  `produce_id` int NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `produce_id`, `quantity`, `unit_price`, `subtotal`) VALUES
(1, 1, 13, 1, 0.00, 0.00),
(2, 1, 6, 1, 0.00, 0.00),
(3, 2, 15, 1, 3.60, 3.60),
(4, 2, 8, 1, 1.90, 1.90),
(5, 3, 6, 1, 2.50, 2.50),
(6, 3, 15, 1, 3.60, 3.60),
(7, 4, 6, 1, 2.50, 2.50),
(8, 5, 11, 1, 2.60, 2.60);

-- --------------------------------------------------------

--
-- Table structure for table `produce`
--

CREATE TABLE `produce` (
  `produce_id` int NOT NULL,
  `produce_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `quantity_available` int DEFAULT '0',
  `farmer_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `harvest_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `storage_location` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produce`
--

INSERT INTO `produce` (`produce_id`, `produce_name`, `unit_price`, `quantity_available`, `farmer_id`, `category_id`, `harvest_date`, `expiry_date`, `storage_location`, `image_path`) VALUES
(1, 'Carrots', 1.50, 120, 1, 1, '2026-03-08', '2026-04-10', 'Cold Room A', 'images/carrot.png'),
(2, 'Strawberries', 3.20, 18, 1, 2, '2026-03-10', '2026-03-16', 'Cold Room B', 'images/strawberries.jpg'),
(3, 'Milk', 1.20, 65, 1, 3, '2026-03-07', '2026-03-18', 'Refrigerated Shelf 2', 'images/milk.jpg'),
(4, 'Pumpkin', 4.00, 40, 1, 4, NULL, NULL, NULL, 'images/pumpkin.jpg'),
(5, 'Tomatoes', 2.30, 40, 1, 1, '2026-03-09', '2026-04-12', 'Cold Room A', 'images/tomatoes.jpg'),
(6, 'Broccoli', 2.50, 19, 1, 1, '2026-03-20', '2026-04-18', 'Cold Room A', 'images/broccoli.png'),
(7, 'Lettuce', 1.80, 45, 2, 1, '2026-03-05', '2026-04-09', 'Cold Room A', 'images/lettuce.jpg'),
(8, 'Cucumbers', 1.90, 34, 2, 1, '2026-03-14', '2026-04-10', 'Cold Room B', 'images/cucumber.jpg'),
(9, 'Potatoes', 3.40, 90, 1, 1, '2026-03-01', '2026-05-01', 'Dry Storage', 'images/potatoes.jpg'),
(10, 'Onions', 2.10, 75, 3, 1, '2026-03-02', '2026-04-30', 'Dry Storage', 'images/onion.jpg'),
(11, 'Bananas', 2.60, 54, 2, 2, '2026-03-10', '2026-03-18', 'Cold Room B', 'images/banana.jpg'),
(12, 'Grapes', 3.80, 28, 3, 2, '2026-03-09', '2026-03-17', 'Cold Room B', 'images/grapes.jpg'),
(13, 'Cheese', 4.20, 29, 1, 3, '2026-03-07', '2026-04-20', 'Refrigerated Shelf 2', 'images/cheese.jpg'),
(14, 'Yoghurt', 1.40, 48, 1, 3, '2026-03-08', '2026-03-25', 'Refrigerated Shelf 2', 'images/yoghurt.jpg'),
(15, 'Butternut Squash', 3.60, 24, 3, 4, '2026-03-01', '2026-04-25', 'Dry Storage', 'images/butternut-squash.jpg'),
(16, 'Pears', 2.70, 37, 2, 2, '2026-03-06', '2026-03-22', 'Cold Room B', 'images/pear.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE `stock` (
  `stock_id` int NOT NULL,
  `produce_id` int NOT NULL,
  `quantity_available` int DEFAULT '0',
  `reorder_level` int NOT NULL DEFAULT '20',
  `stock_status` varchar(20) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'In Stock',
  `last_updated` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `username` varchar(55) COLLATE utf8mb4_general_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_role` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `phone_number` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `registration_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `username`, `password_hash`, `user_role`, `email`, `phone_number`, `registration_date`, `last_login`) VALUES
(1, 'Divine', 'michaelfamirojudivine@gmail.com', '$2y$10$BA/dTy1yIPzpCdzbe5rf9uOtWGfkp86mEgZk3ltq0iU.1s8U3C6MW', 'customer', 'michaelfamirojudivine@gmail.com', '07446745844', '2026-04-14 19:07:46', NULL),
(2, 'mason fitzap', 'mason@gmail.com', '$2y$10$K5sOG81lI1AioaNgXOFNMOQSasKqbnqY0Nb3ptavbUDikQrmmBUgm', 'customer', 'mason@gmail.com', '+447446745845', '2026-04-14 19:51:32', NULL),
(3, 'Admin User', 'admin', '$2y$10$BA/dTy1yIPzpCdzbe5rf9uOtWGfkp86mEgZk3ltq0iU.1s8U3C6MW', 'admin', 'admin@gmail.com', '07000000000', '2026-04-14 23:08:52', NULL),
(4, 'Mason Fitzpatrick', 'masonfarmer', '$2y$10$BA/dTy1yIPzpCdzbe5rf9uOtWGfkp86mEgZk3ltq0iU.1s8U3C6MW', 'farmer', 'masonfarmer@greenfieldhub.com', '07111111111', '2026-04-14 23:09:49', NULL),
(5, 'Temitope Ibrahim', 'temitopefarmer', '$2y$10$BA/dTy1yIPzpCdzbe5rf9uOtWGfkp86mEgZk3ltq0iU.1s8U3C6MW', 'farmer', 'temitopefarmer@greenfieldhub.com', '07222222222', '2026-04-14 23:09:49', NULL),
(6, 'Greenfield Farmer', 'greenfieldfarmer', '$2y$10$BA/dTy1yIPzpCdzbe5rf9uOtWGfkp86mEgZk3ltq0iU.1s8U3C6MW', 'farmer', 'farmer@greenfieldhub.com', '07333333333', '2026-04-14 23:09:49', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `collection_delivery_schedule`
--
ALTER TABLE `collection_delivery_schedule`
  ADD PRIMARY KEY (`schedule_id`);

--
-- Indexes for table `farmers`
--
ALTER TABLE `farmers`
  ADD PRIMARY KEY (`farmer_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`);

--
-- Indexes for table `produce`
--
ALTER TABLE `produce`
  ADD PRIMARY KEY (`produce_id`);

--
-- Indexes for table `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`stock_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `log_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `collection_delivery_schedule`
--
ALTER TABLE `collection_delivery_schedule`
  MODIFY `schedule_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `farmers`
--
ALTER TABLE `farmers`
  MODIFY `farmer_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `produce`
--
ALTER TABLE `produce`
  MODIFY `produce_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `stock`
--
ALTER TABLE `stock`
  MODIFY `stock_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
