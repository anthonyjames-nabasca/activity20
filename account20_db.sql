-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 01, 2026 at 04:47 AM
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
-- Database: `account20_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `account_items`
--

CREATE TABLE `account_items` (
  `account_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `site` varchar(150) NOT NULL,
  `account_username` varchar(150) NOT NULL,
  `account_password` varchar(255) NOT NULL,
  `account_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `account_items`
--

INSERT INTO `account_items` (`account_id`, `user_id`, `site`, `account_username`, `account_password`, `account_image`, `created_at`, `updated_at`) VALUES
(2, 5, 'facebook.com', 'anthonyjames.nabasca', '12345678', NULL, '2026-03-30 16:20:42', '2026-03-30 16:31:42');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `fullname` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `token` varchar(255) DEFAULT '',
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  `verification_token` varchar(255) DEFAULT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_token_expires` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `fullname`, `email`, `password`, `profile_image`, `token`, `is_verified`, `verification_token`, `reset_token`, `reset_token_expires`, `created_at`, `updated_at`) VALUES
(1, 'testuser1', 'Test User One', 'testuser1@example.com', '$2y$10$.FLHcOXUc8tqdGt4k0w5reoBBGbkSqavuyfFhcYgVPHxjC5d.IEpS', NULL, '', 0, 'e12c49810a17490b5589629f80eb8b01d3403d6f45f80484bf91dfa3312468ce', NULL, NULL, '2026-03-30 15:48:23', '2026-03-30 15:48:23'),
(5, 'anthonyjames.nabasca', 'Anthony James Nabasca', 'anthonyjames.nabasca001@deped.gov.ph', '$2y$10$7JWvuRB6D5hJvFBSFgzo6uejE2YE2AkxY6kjxbLnLH2fR3PqTRtKi', NULL, 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjo1LCJ1c2VybmFtZSI6ImFudGhvbnlqYW1lcy5uYWJhc2NhIiwiZW1haWwiOiJhbnRob255amFtZXMubmFiYXNjYTAwMUBkZXBlZC5nb3YucGgiLCJpYXQiOjE3NzQ4ODczODMsImV4cCI6MTc3NDk3Mzc4M30.H2CbPqDkSmZ2dq9hrYTDVDxCE8H40w7SIwNhMdNWHtI', 1, NULL, NULL, NULL, '2026-03-30 16:02:14', '2026-03-30 16:16:23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account_items`
--
ALTER TABLE `account_items`
  ADD PRIMARY KEY (`account_id`),
  ADD UNIQUE KEY `uq_account_items_user_site_username` (`user_id`,`site`,`account_username`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `account_items`
--
ALTER TABLE `account_items`
  MODIFY `account_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `account_items`
--
ALTER TABLE `account_items`
  ADD CONSTRAINT `fk_account_items_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
