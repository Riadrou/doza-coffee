-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 19, 2026 at 09:17 PM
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
-- Database: `coffeedoza`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `slug` varchar(50) NOT NULL,
  `name` varchar(80) NOT NULL,
  `emoji` varchar(10) NOT NULL DEFAULT '☕',
  `sort_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `slug`, `name`, `emoji`, `sort_order`) VALUES
(1, 'hot-coffee', 'Hot Coffee', '☕', 1),
(2, 'capsules', 'Capsules', '🫘', 2),
(3, 'hot-drinks', 'Hot Drinks', '🍵', 3),
(4, 'ice-coffee', 'Ice Coffee', '🧊', 4),
(5, 'iced-tea', 'Iced Tea', '🍋', 5),
(6, 'frappuccino', 'Frappuccino', '🧋', 6),
(7, 'milkshake', 'Milkshake', '🥤', 7),
(8, 'smoothie', 'Smoothie', '🍓', 8),
(9, 'jus', 'Jus Pressé', '🍊', 9),
(10, 'mojito', 'Mojito', '🍃', 10),
(11, 'mocktail', 'Mocktail', '🍹', 11),
(12, 'asian', 'Asian Drinks', '🥥', 12),
(13, 'boissons', 'Boissons', '💧', 13),
(14, 'dessert', 'Desserts', '🍫', 14),
(15, 'supplement', 'Supplements', '✨', 15);

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `emoji` varchar(10) NOT NULL DEFAULT '☕',
  `price` decimal(8,2) NOT NULL,
  `tag` varchar(50) DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`id`, `category_id`, `name`, `emoji`, `price`, `tag`, `is_available`, `created_at`) VALUES
(1, 1, 'Espresso', '☕', 100.00, 'Classic', 1, '2026-05-09 22:28:22'),
(2, 1, 'Ristretto', '☕', 100.00, NULL, 1, '2026-05-09 22:28:22'),
(3, 1, 'Lungo', '☕', 100.00, NULL, 1, '2026-05-09 22:28:22'),
(4, 1, 'Americano', '☕', 100.00, NULL, 1, '2026-05-09 22:28:22'),
(5, 1, 'Latte', '🥛', 200.00, NULL, 1, '2026-05-09 22:28:22'),
(6, 1, 'Espresso Macchiato', '☕', 200.00, NULL, 1, '2026-05-09 22:28:22'),
(7, 1, 'Cappuccino', '☕', 250.00, 'Fan Fav', 1, '2026-05-09 22:28:22'),
(8, 1, 'Mocha', '🍫', 250.00, NULL, 1, '2026-05-09 22:28:22'),
(9, 1, 'Latte Macchiato', '🥛', 250.00, NULL, 1, '2026-05-09 22:28:22'),
(10, 1, 'Mochaccino', '☕', 300.00, NULL, 1, '2026-05-09 22:28:22'),
(11, 1, 'Pistachio Coffee', '☕', 300.00, 'Special', 1, '2026-05-09 22:28:22'),
(12, 1, 'Chocolat Chaud', '🍫', 300.00, NULL, 1, '2026-05-09 22:28:22'),
(13, 1, 'Spanish Coffee', '☕', 350.00, NULL, 1, '2026-05-09 22:28:22'),
(14, 1, 'Irish Coffee', '☕', 350.00, NULL, 1, '2026-05-09 22:28:22'),
(15, 2, 'Caps', '🫘', 150.00, NULL, 1, '2026-05-09 22:28:22'),
(16, 2, 'L\'Or', '🫘', 200.00, NULL, 1, '2026-05-09 22:28:22'),
(17, 2, 'Nespresso', '🫘', 250.00, NULL, 1, '2026-05-09 22:28:22'),
(18, 2, 'Lavazza', '🫘', 300.00, NULL, 1, '2026-05-09 22:28:22'),
(19, 2, 'Dolce Gusto', '🫘', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(20, 2, 'Starbucks', '🫘', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(21, 3, 'Thé Infusion', '🍵', 150.00, NULL, 1, '2026-05-09 22:28:22'),
(22, 3, 'Tisane', '🍵', 150.00, NULL, 1, '2026-05-09 22:28:22'),
(23, 3, 'Tisane Natuxir', '🍵', 200.00, NULL, 1, '2026-05-09 22:28:22'),
(24, 3, 'Thé Lipton', '🍵', 250.00, NULL, 1, '2026-05-09 22:28:22'),
(25, 4, 'Ice Latte Caramel / Noisette / Vanille', '🧊', 350.00, 'Best Seller', 1, '2026-05-09 22:28:22'),
(26, 4, 'Ice Latte Chocolat', '🧊', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(27, 4, 'Ice Latte Mocha', '🧊', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(28, 4, 'Ice Latte Cookies', '🧊', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(29, 4, 'Ice Latte Pistache', '🧊', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(30, 5, 'Iced Tea Citron', '🍋', 350.00, NULL, 1, '2026-05-09 22:28:22'),
(31, 5, 'Iced Tea Pêche', '🍑', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(32, 5, 'Iced Tea Fruits Rouges', '🍓', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(33, 5, 'Iced Tea Mango', '🥭', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(34, 5, 'Iced Tea Kiwi', '🥝', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(35, 5, 'Iced Tea Abricot', '🍑', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(36, 5, 'Iced Tea Tropical', '🌴', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(37, 6, 'Frappuccino Chocolat', '🧋', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(38, 6, 'Frappuccino Caramel / Noisette / Vanille', '🧋', 450.00, 'Popular', 1, '2026-05-09 22:28:22'),
(39, 6, 'Frappuccino Cookies', '🧋', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(40, 6, 'Frappuccino Pistache', '🧋', 500.00, NULL, 1, '2026-05-09 22:28:22'),
(41, 6, 'Frappuccino Nutella', '🧋', 500.00, NULL, 1, '2026-05-09 22:28:22'),
(42, 6, 'Frappuccino Lotus', '🧋', 550.00, NULL, 1, '2026-05-09 22:28:22'),
(43, 6, 'Frappuccino Oreo / Raffaello / Bueno', '🧋', 600.00, 'Premium', 1, '2026-05-09 22:28:22'),
(44, 7, 'Milkshake Chocolat', '🥤', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(45, 7, 'Milkshake Caramel / Noisette / Vanille', '🥤', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(46, 7, 'Milkshake Cookies', '🥤', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(47, 7, 'Milkshake Fruits Rouges', '🥤', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(48, 7, 'Milkshake Nutella', '🥤', 500.00, NULL, 1, '2026-05-09 22:28:22'),
(49, 7, 'Milkshake Pistache', '🥤', 500.00, 'Fan Fav', 1, '2026-05-09 22:28:22'),
(50, 7, 'Milkshake Fruits de Saison', '🥤', 500.00, NULL, 1, '2026-05-09 22:28:22'),
(51, 7, 'Milkshake Lotus', '🥤', 550.00, NULL, 1, '2026-05-09 22:28:22'),
(52, 7, 'Milkshake Oreo / Raffaello / Bueno', '🥤', 600.00, 'Premium', 1, '2026-05-09 22:28:22'),
(53, 8, 'Smoothie Banane', '🍌', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(54, 8, 'Smoothie Fraise', '🍓', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(55, 8, 'Smoothie Blueberry', '🫐', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(56, 8, 'Smoothie Fruits Rouges', '🍓', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(57, 8, 'Smoothie Tropical', '🥭', 500.00, NULL, 1, '2026-05-09 22:28:22'),
(58, 8, 'Smoothie Fruits de Saison', '🍇', 500.00, NULL, 1, '2026-05-09 22:28:22'),
(59, 9, 'Jus de Orange', '🍊', 300.00, NULL, 1, '2026-05-09 22:28:22'),
(60, 9, 'Jus de Citron', '🍋', 350.00, NULL, 1, '2026-05-09 22:28:22'),
(61, 9, 'Jus de Fraise', '🍓', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(62, 9, 'Citronnade', '🍋', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(63, 9, 'Lait de Poule', '🥛', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(64, 10, 'Mojito Virgin', '🍃', 300.00, NULL, 1, '2026-05-09 22:28:22'),
(65, 10, 'Mojito Classique', '🍃', 350.00, NULL, 1, '2026-05-09 22:28:22'),
(66, 10, 'Mojito Red', '🍃', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(67, 10, 'Mojito Blue', '🍃', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(68, 10, 'Mojito Tropical', '🍃', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(69, 10, 'Mojito Energy', '🍃', 500.00, NULL, 1, '2026-05-09 22:28:22'),
(70, 10, 'Mojito Black', '🍃', 500.00, NULL, 1, '2026-05-09 22:28:22'),
(71, 11, 'Pink Lady', '🍹', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(72, 11, 'Blue Lagoon', '🍹', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(73, 11, 'Sunset', '🍹', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(74, 11, 'American Dreams', '🍹', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(75, 11, 'Pina Colada', '🍹', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(76, 12, 'Blueberry Cacao', '🫐', 350.00, NULL, 1, '2026-05-09 22:28:22'),
(77, 12, 'Sparkling Ice Tea', '✨', 350.00, NULL, 1, '2026-05-09 22:28:22'),
(78, 12, 'Coconut Americano', '🥥', 400.00, NULL, 1, '2026-05-09 22:28:22'),
(79, 12, 'Honey Lemon Soda', '🍯', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(80, 13, 'Eau Minérale', '💧', 50.00, NULL, 1, '2026-05-09 22:28:22'),
(81, 13, 'Eau Pétillante', '💧', 100.00, NULL, 1, '2026-05-09 22:28:22'),
(82, 13, 'Soda / Jus Canettes', '🥤', 150.00, NULL, 1, '2026-05-09 22:28:22'),
(83, 13, 'Soda Importation', '🥤', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(84, 13, 'Red Bull', '⚡', 800.00, NULL, 1, '2026-05-09 22:28:22'),
(85, 13, 'Monster', '💚', 950.00, NULL, 1, '2026-05-09 22:28:22'),
(86, 14, 'Crêpe Chocolat', '🍫', 350.00, NULL, 1, '2026-05-09 22:28:22'),
(87, 14, 'Crêpe Nutella', '🍫', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(88, 14, 'Crêpe Chocolat Fruits', '🍓', 450.00, NULL, 1, '2026-05-09 22:28:22'),
(89, 14, 'Crêpe Nutella Fruits', '🍓', 550.00, NULL, 1, '2026-05-09 22:28:22'),
(90, 14, 'Crêpe Doza', '⭐', 650.00, 'Signature', 1, '2026-05-09 22:28:22'),
(91, 14, 'Granola Bowl', '🥣', 500.00, NULL, 1, '2026-05-09 22:28:22'),
(92, 15, 'Arôme', '✨', 100.00, NULL, 1, '2026-05-09 22:28:22'),
(93, 15, 'Candy Canes', '🍬', 150.00, NULL, 1, '2026-05-09 22:28:22'),
(94, 15, 'Twix / Mars / Snickers', '🍫', 300.00, NULL, 1, '2026-05-09 22:28:22');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `customer_name` varchar(100) NOT NULL,
  `table_number` tinyint(3) UNSIGNED NOT NULL,
  `order_type` enum('dine-in','pickup','delivery') NOT NULL DEFAULT 'dine-in',
  `delivery_address` varchar(300) DEFAULT NULL,
  `delivery_fee` decimal(8,2) NOT NULL DEFAULT 0.00,
  `note` text DEFAULT NULL,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending','preparing','ready','delivered','cancelled') NOT NULL DEFAULT 'pending',
  `points_earned` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `points_spent` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `customer_name`, `table_number`, `order_type`, `delivery_address`, `delivery_fee`, `note`, `total`, `status`, `points_earned`, `points_spent`, `created_at`, `updated_at`) VALUES
(1, 2, 'Houioua mohamed Riad', 4, 'dine-in', NULL, 0.00, NULL, 350.00, 'delivered', 35, 0, '2026-05-10 20:15:09', '2026-05-10 20:24:12'),
(2, NULL, 'eefe', 1, 'dine-in', NULL, 0.00, NULL, 300.00, 'pending', 0, 0, '2026-05-10 20:40:40', '2026-05-10 20:40:40'),
(3, NULL, 'salah', 10, 'dine-in', NULL, 0.00, NULL, 400.00, 'pending', 0, 0, '2026-05-12 14:14:36', '2026-05-12 14:14:36');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `menu_item_id` int(10) UNSIGNED NOT NULL,
  `item_name` varchar(150) NOT NULL,
  `item_emoji` varchar(10) NOT NULL DEFAULT '☕',
  `unit_price` decimal(8,2) NOT NULL,
  `quantity` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `menu_item_id`, `item_name`, `item_emoji`, `unit_price`, `quantity`, `subtotal`) VALUES
(1, 1, 4, 'Americano', '☕', 100.00, 1, 100.00),
(2, 1, 7, 'Cappuccino', '☕', 250.00, 1, 250.00),
(3, 2, 12, 'Chocolat Chaud', '🍫', 300.00, 1, 300.00),
(4, 3, 4, 'Americano', '☕', 100.00, 1, 100.00),
(5, 3, 12, 'Chocolat Chaud', '🍫', 300.00, 1, 300.00);

-- --------------------------------------------------------

--
-- Table structure for table `points_log`
--

CREATE TABLE `points_log` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED DEFAULT NULL,
  `type` enum('earned','spent','adjusted') NOT NULL,
  `points` int(11) NOT NULL,
  `note` varchar(200) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `points_log`
--

INSERT INTO `points_log` (`id`, `user_id`, `order_id`, `type`, `points`, `note`, `created_at`) VALUES
(1, 2, 1, 'earned', 35, 'Earned from order #1', '2026-05-10 20:15:09');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('customer','admin') NOT NULL DEFAULT 'customer',
  `points` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password`, `role`, `points`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@coffeedoza.com', NULL, '123456789', 'admin', 0, '2026-05-09 22:28:22', '2026-05-17 17:07:38'),
(2, 'Houioua mohamed Riad', 'houiouariad33@gmail.com', '0675543377', '123456789', 'customer', 35, '2026-05-10 20:14:46', '2026-05-17 17:07:19'),
(3, 'Houioua mohamed Riad', 'houiouaria3@gmail.com', '0675543377', '$2y$10$n.TVaEiCfGMeGuZMHkh23ugb75neEzphSMDVVZ26XRd3XmkMBqALi', 'customer', 0, '2026-05-17 17:09:06', '2026-05-17 17:09:06');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_menu_full`
-- (See below for the actual view)
--
CREATE TABLE `v_menu_full` (
`id` int(10) unsigned
,`name` varchar(150)
,`emoji` varchar(10)
,`price` decimal(8,2)
,`tag` varchar(50)
,`is_available` tinyint(1)
,`category_name` varchar(80)
,`category_slug` varchar(50)
,`category_emoji` varchar(10)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_orders_summary`
-- (See below for the actual view)
--
CREATE TABLE `v_orders_summary` (
`id` int(10) unsigned
,`customer_name` varchar(100)
,`table_number` tinyint(3) unsigned
,`status` enum('pending','preparing','ready','delivered','cancelled')
,`total` decimal(10,2)
,`points_earned` int(10) unsigned
,`created_at` datetime
,`item_lines` bigint(21)
,`total_qty` decimal(25,0)
,`user_email` varchar(150)
);

-- --------------------------------------------------------

--
-- Structure for view `v_menu_full`
--
DROP TABLE IF EXISTS `v_menu_full`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_menu_full`  AS SELECT `mi`.`id` AS `id`, `mi`.`name` AS `name`, `mi`.`emoji` AS `emoji`, `mi`.`price` AS `price`, `mi`.`tag` AS `tag`, `mi`.`is_available` AS `is_available`, `c`.`name` AS `category_name`, `c`.`slug` AS `category_slug`, `c`.`emoji` AS `category_emoji` FROM (`menu_items` `mi` join `categories` `c` on(`c`.`id` = `mi`.`category_id`)) ORDER BY `c`.`sort_order` ASC, `mi`.`name` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `v_orders_summary`
--
DROP TABLE IF EXISTS `v_orders_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_orders_summary`  AS SELECT `o`.`id` AS `id`, `o`.`customer_name` AS `customer_name`, `o`.`table_number` AS `table_number`, `o`.`status` AS `status`, `o`.`total` AS `total`, `o`.`points_earned` AS `points_earned`, `o`.`created_at` AS `created_at`, count(`oi`.`id`) AS `item_lines`, sum(`oi`.`quantity`) AS `total_qty`, `u`.`email` AS `user_email` FROM ((`orders` `o` left join `order_items` `oi` on(`oi`.`order_id` = `o`.`id`)) left join `users` `u` on(`u`.`id` = `o`.`user_id`)) GROUP BY `o`.`id` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_category` (`category_id`),
  ADD KEY `idx_available` (`is_available`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_order` (`order_id`),
  ADD KEY `idx_menuitem` (`menu_item_id`);

--
-- Indexes for table `points_log`
--
ALTER TABLE `points_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pl_user` (`user_id`),
  ADD KEY `idx_pl_order` (`order_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role` (`role`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `points_log`
--
ALTER TABLE `points_log`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `fk_item_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_oi_item` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_oi_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `points_log`
--
ALTER TABLE `points_log`
  ADD CONSTRAINT `fk_pl_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pl_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
