-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 12, 2026 at 08:09 PM
-- Server version: 8.0.46-0ubuntu0.24.04.5
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `googletrade2`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_menu`
--

CREATE TABLE `admin_menu` (
  `id` int UNSIGNED NOT NULL,
  `parent_id` int NOT NULL DEFAULT '0',
  `order` int DEFAULT NULL,
  `title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uri` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permission` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_menu`
--

INSERT INTO `admin_menu` (`id`, `parent_id`, `order`, `title`, `icon`, `uri`, `permission`, `created_at`, `updated_at`) VALUES
(1, 0, 1, 'Dashboard', 'icon-chart-bar', '/', NULL, NULL, NULL),
(2, 0, 2, 'Admin', 'icon-server', '', NULL, NULL, NULL),
(3, 2, 3, 'Users', 'icon-users', 'auth/users', NULL, NULL, NULL),
(4, 2, 4, 'Roles', 'icon-user', 'auth/roles', NULL, NULL, NULL),
(5, 2, 5, 'Permission', 'icon-ban', 'auth/permissions', NULL, NULL, NULL),
(6, 2, 6, 'Menu', 'icon-bars', 'auth/menu', NULL, NULL, NULL),
(7, 2, 7, 'Operation log', 'icon-history', 'auth/logs', NULL, NULL, NULL),
(8, 0, 7, 'Helpers', 'icon-cogs', '', NULL, '2026-11-23 23:40:03', '2026-11-23 23:40:03'),
(9, 8, 8, 'Scaffold', 'icon-keyboard', 'helpers/scaffold', NULL, '2026-11-23 23:40:03', '2026-11-23 23:40:03'),
(10, 8, 9, 'Database terminal', 'icon-database', 'helpers/terminal/database', NULL, '2026-11-23 23:40:03', '2026-11-23 23:40:03'),
(11, 8, 10, 'Laravel artisan', 'icon-terminal', 'helpers/terminal/artisan', NULL, '2026-11-23 23:40:03', '2026-11-23 23:40:03'),
(12, 8, 11, 'Routes', 'icon-list-alt', 'helpers/routes', NULL, '2026-11-23 23:40:03', '2026-11-23 23:40:03'),
(14, 0, 11, 'Users', 'icon-file', 'users', NULL, '2026-12-10 22:12:57', '2026-12-10 22:12:57'),
(15, 0, 11, 'Userplans', 'icon-file', 'userplans', NULL, '2026-12-10 22:27:07', '2026-12-10 22:27:07'),
(16, 0, 11, 'Investments', 'icon-file', 'investments', NULL, '2026-12-10 22:28:42', '2026-12-10 22:28:42'),
(17, 0, 11, 'Payments', 'icon-file', 'payments', NULL, '2026-12-10 22:30:10', '2026-12-10 22:30:10'),
(18, 0, 11, 'Withdrawals', 'icon-file', 'withdrawals', NULL, '2026-12-10 22:31:56', '2026-12-10 22:31:56'),
(19, 0, 11, 'Payupdates', 'icon-file', 'payupdates', NULL, '2026-12-10 22:34:13', '2026-12-10 22:34:13');

-- --------------------------------------------------------

--
-- Table structure for table `admin_operation_log`
--

CREATE TABLE `admin_operation_log` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `input` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_operation_log`
--

INSERT INTO `admin_operation_log` (`id`, `user_id`, `path`, `method`, `ip`, `input`, `created_at`, `updated_at`) VALUES
(1, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-11-23 23:19:32', '2026-11-23 23:19:32'),
(2, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-11-23 23:19:41', '2026-11-23 23:19:41'),
(3, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-11-23 23:19:45', '2026-11-23 23:19:45'),
(4, 1, 'admin/auth/permissions', 'GET', '127.0.0.1', '[]', '2026-11-23 23:19:48', '2026-11-23 23:19:48'),
(5, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-11-23 23:19:50', '2026-11-23 23:19:50'),
(6, 1, 'admin/auth/permissions', 'GET', '127.0.0.1', '[]', '2026-11-23 23:20:12', '2026-11-23 23:20:12'),
(7, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-11-23 23:20:24', '2026-11-23 23:20:24'),
(8, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-11-23 23:20:26', '2026-11-23 23:20:26'),
(9, 1, 'admin/auth/permissions', 'GET', '127.0.0.1', '[]', '2026-11-23 23:20:28', '2026-11-23 23:20:28'),
(10, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-11-23 23:20:34', '2026-11-23 23:20:34'),
(11, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-11-23 23:21:05', '2026-11-23 23:21:05'),
(12, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-11-23 23:21:25', '2026-11-23 23:21:25'),
(13, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-11-23 23:21:34', '2026-11-23 23:21:34'),
(14, 1, 'admin/auth/menu/1/edit', 'GET', '127.0.0.1', '[]', '2026-11-23 23:21:41', '2026-11-23 23:21:41'),
(15, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-11-23 23:21:46', '2026-11-23 23:21:46'),
(16, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-11-23 23:22:33', '2026-11-23 23:22:33'),
(17, 1, 'admin/auth/roles/1/edit', 'GET', '127.0.0.1', '[]', '2026-11-23 23:22:37', '2026-11-23 23:22:37'),
(18, 1, 'admin/auth/roles/1', 'PUT', '127.0.0.1', '{\"slug\":\"administrator\",\"name\":\"Administrator\",\"permissions\":[\"1\",\"2\",\"3\",\"4\",\"5\",null],\"_token\":\"lFeX48ErRTPhsbE3zZjgPNf8yYIlHu6MhBO85rER\",\"_method\":\"PUT\"}', '2026-11-23 23:23:04', '2026-11-23 23:23:04'),
(19, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:04', '2026-11-23 23:23:04'),
(20, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:13', '2026-11-23 23:23:13'),
(21, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:15', '2026-11-23 23:23:15'),
(22, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:23', '2026-11-23 23:23:23'),
(23, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:26', '2026-11-23 23:23:26'),
(24, 1, 'admin/auth/permissions', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:28', '2026-11-23 23:23:28'),
(25, 1, 'admin/auth/permissions/create', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:34', '2026-11-23 23:23:34'),
(26, 1, 'admin/auth/permissions', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:40', '2026-11-23 23:23:40'),
(27, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:43', '2026-11-23 23:23:43'),
(28, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:44', '2026-11-23 23:23:44'),
(29, 1, 'admin/auth/roles', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:45', '2026-11-23 23:23:45'),
(30, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-11-23 23:23:47', '2026-11-23 23:23:47'),
(31, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-11-23 23:37:54', '2026-11-23 23:37:54'),
(32, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-11-23 23:37:55', '2026-11-23 23:37:55'),
(33, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-11-23 23:38:00', '2026-11-23 23:38:00'),
(34, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-11-23 23:38:08', '2026-11-23 23:38:08'),
(35, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-11-23 23:40:13', '2026-11-23 23:40:13'),
(36, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-11-23 23:40:20', '2026-11-23 23:40:20'),
(37, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-12-10 21:15:03', '2026-12-10 21:15:03'),
(38, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-12-10 21:15:10', '2026-12-10 21:15:10'),
(39, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-12-10 22:00:38', '2026-12-10 22:00:38'),
(40, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:00:48', '2026-12-10 22:00:48'),
(41, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"Users\",\"model_name\":\"App\\\\Models\\\\\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\\",\"create\":[\"menu_item\"],\"fields\":[{\"name\":\"Users\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"7ruKBUdmZ2nLnt3osjBQzGjLxGejIthTY2IAmT6n\"}', '2026-12-10 22:02:46', '2026-12-10 22:02:46'),
(42, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:02:47', '2026-12-10 22:02:47'),
(43, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:02:51', '2026-12-10 22:02:51'),
(44, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:03:00', '2026-12-10 22:03:00'),
(45, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"users\",\"model_name\":\"App\\\\Models\\\\User\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\UserController\",\"create\":[\"menu_item\"],\"fields\":[{\"name\":\"Users\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"7ruKBUdmZ2nLnt3osjBQzGjLxGejIthTY2IAmT6n\"}', '2026-12-10 22:12:57', '2026-12-10 22:12:57'),
(46, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:12:57', '2026-12-10 22:12:57'),
(47, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:13:00', '2026-12-10 22:13:00'),
(48, 1, 'admin/users', 'GET', '127.0.0.1', '[]', '2026-12-10 22:13:02', '2026-12-10 22:13:02'),
(49, 1, 'admin/users', 'GET', '127.0.0.1', '[]', '2026-12-10 22:13:14', '2026-12-10 22:13:14'),
(50, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:13:19', '2026-12-10 22:13:19'),
(51, 1, 'admin/helpers/terminal/database', 'GET', '127.0.0.1', '[]', '2026-12-10 22:13:49', '2026-12-10 22:13:49'),
(52, 1, 'admin/helpers/terminal/artisan', 'GET', '127.0.0.1', '[]', '2026-12-10 22:13:57', '2026-12-10 22:13:57'),
(53, 1, 'admin/helpers/routes', 'GET', '127.0.0.1', '[]', '2026-12-10 22:14:01', '2026-12-10 22:14:01'),
(54, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:14:41', '2026-12-10 22:14:41'),
(55, 1, 'admin/auth/users', 'GET', '127.0.0.1', '[]', '2026-12-10 22:14:46', '2026-12-10 22:14:46'),
(56, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-12-10 22:14:49', '2026-12-10 22:14:49'),
(57, 1, 'admin/auth/menu/13', 'DELETE', '127.0.0.1', '{\"_method\":\"delete\",\"_token\":\"7ruKBUdmZ2nLnt3osjBQzGjLxGejIthTY2IAmT6n\"}', '2026-12-10 22:14:57', '2026-12-10 22:14:57'),
(58, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-12-10 22:14:58', '2026-12-10 22:14:58'),
(59, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-12-10 22:15:01', '2026-12-10 22:15:01'),
(60, 1, 'admin/users', 'GET', '127.0.0.1', '[]', '2026-12-10 22:15:04', '2026-12-10 22:15:04'),
(61, 1, 'admin/users/1/edit', 'GET', '127.0.0.1', '[]', '2026-12-10 22:15:08', '2026-12-10 22:15:08'),
(62, 1, 'admin/users/1', 'PUT', '127.0.0.1', '{\"name\":\"alexander\",\"username\":\"lexpanda\",\"email\":\"ozougwu971@gmail.com\",\"balance\":\"300\",\"old_balance\":\"0\",\"phone\":\"07030950700\",\"country\":\"Biafra\",\"address\":null,\"city\":null,\"zip\":null,\"gender\":null,\"dob\":null,\"account_status\":\"active\",\"plan_type\":null,\"kyc_image\":null,\"kyc_status\":\"unverified\",\"invested_amount\":\"0\",\"email_verified_at\":\"2026-12-10 17:15:09\",\"remember_token\":null,\"_token\":\"7ruKBUdmZ2nLnt3osjBQzGjLxGejIthTY2IAmT6n\",\"_method\":\"PUT\"}', '2026-12-10 22:15:51', '2026-12-10 22:15:51'),
(63, 1, 'admin/users', 'GET', '127.0.0.1', '[]', '2026-12-10 22:15:51', '2026-12-10 22:15:51'),
(64, 1, 'admin/users/3/edit', 'GET', '127.0.0.1', '[]', '2026-12-10 22:16:48', '2026-12-10 22:16:48'),
(65, 1, 'admin/users/3', 'PUT', '127.0.0.1', '{\"name\":\"alexanda3\",\"username\":\"lexpanda3\",\"email\":\"ozougwu973@gmail.com\",\"balance\":\"350\",\"old_balance\":\"0\",\"phone\":\"07030950703\",\"country\":\"Biafra\",\"address\":null,\"city\":null,\"zip\":null,\"gender\":null,\"dob\":null,\"account_status\":\"active\",\"plan_type\":null,\"kyc_image\":null,\"kyc_status\":\"unverified\",\"invested_amount\":\"0\",\"email_verified_at\":\"2026-12-10 11:50:53\",\"remember_token\":null,\"_token\":\"7ruKBUdmZ2nLnt3osjBQzGjLxGejIthTY2IAmT6n\",\"_method\":\"PUT\"}', '2026-12-10 22:16:59', '2026-12-10 22:16:59'),
(66, 1, 'admin/users', 'GET', '127.0.0.1', '[]', '2026-12-10 22:16:59', '2026-12-10 22:16:59'),
(67, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:24:48', '2026-12-10 22:24:48'),
(68, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"userplans\",\"model_name\":\"App\\\\Models\\\\Userplan\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\UserplanController\",\"create\":[\"menu_item\"],\"fields\":[{\"name\":\"User Plans\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"7ruKBUdmZ2nLnt3osjBQzGjLxGejIthTY2IAmT6n\"}', '2026-12-10 22:27:07', '2026-12-10 22:27:07'),
(69, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:27:07', '2026-12-10 22:27:07'),
(70, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:27:10', '2026-12-10 22:27:10'),
(71, 1, 'admin/userplans', 'GET', '127.0.0.1', '[]', '2026-12-10 22:27:12', '2026-12-10 22:27:12'),
(72, 1, 'admin/users', 'GET', '127.0.0.1', '[]', '2026-12-10 22:27:21', '2026-12-10 22:27:21'),
(73, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:27:23', '2026-12-10 22:27:23'),
(74, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"investments\",\"model_name\":\"App\\\\Models\\\\Investment\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\InvestmentController\",\"create\":[\"menu_item\"],\"fields\":[{\"name\":\"Investments\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"7ruKBUdmZ2nLnt3osjBQzGjLxGejIthTY2IAmT6n\"}', '2026-12-10 22:28:42', '2026-12-10 22:28:42'),
(75, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:28:42', '2026-12-10 22:28:42'),
(76, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"payments\",\"model_name\":\"App\\\\Models\\\\Payment\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\PaymentController\",\"create\":[\"menu_item\"],\"fields\":[{\"name\":\"Payments\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"7ruKBUdmZ2nLnt3osjBQzGjLxGejIthTY2IAmT6n\"}', '2026-12-10 22:30:10', '2026-12-10 22:30:10'),
(77, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:30:11', '2026-12-10 22:30:11'),
(78, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"withdrawals\",\"model_name\":\"App\\\\Models\\\\Withdrawal\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\WithdrawalController\",\"create\":[\"menu_item\"],\"fields\":[{\"name\":\"Withdrawals\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"7ruKBUdmZ2nLnt3osjBQzGjLxGejIthTY2IAmT6n\"}', '2026-12-10 22:31:56', '2026-12-10 22:31:56'),
(79, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:31:57', '2026-12-10 22:31:57'),
(80, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:32:00', '2026-12-10 22:32:00'),
(81, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"payupdates\",\"model_name\":\"App\\\\Models\\\\Payupdate\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\PayupdateController\",\"create\":[\"menu_item\"],\"fields\":[{\"name\":\"Payupdates\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"7ruKBUdmZ2nLnt3osjBQzGjLxGejIthTY2IAmT6n\"}', '2026-12-10 22:34:13', '2026-12-10 22:34:13'),
(82, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:34:13', '2026-12-10 22:34:13'),
(83, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:35:06', '2026-12-10 22:35:06'),
(84, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:36:37', '2026-12-10 22:36:37'),
(85, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:37:55', '2026-12-10 22:37:55'),
(86, 1, 'admin/users', 'GET', '127.0.0.1', '[]', '2026-12-10 22:38:07', '2026-12-10 22:38:07'),
(87, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-10 22:40:33', '2026-12-10 22:40:33'),
(88, 1, 'admin/users', 'GET', '127.0.0.1', '[]', '2026-12-10 22:40:35', '2026-12-10 22:40:35'),
(89, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-12-10 23:08:16', '2026-12-10 23:08:16'),
(90, 1, 'admin/users', 'GET', '127.0.0.1', '[]', '2026-12-10 23:08:20', '2026-12-10 23:08:20'),
(91, 1, 'admin/users/1/edit', 'GET', '127.0.0.1', '[]', '2026-12-10 23:08:23', '2026-12-10 23:08:23'),
(92, 1, 'admin/users', 'GET', '127.0.0.1', '[]', '2026-12-10 23:08:37', '2026-12-10 23:08:37'),
(93, 1, 'admin/investments', 'GET', '127.0.0.1', '[]', '2026-12-10 23:09:46', '2026-12-10 23:09:46'),
(94, 1, 'admin/investments/create', 'GET', '127.0.0.1', '[]', '2026-12-10 23:09:51', '2026-12-10 23:09:51'),
(95, 1, 'admin/investments', 'POST', '127.0.0.1', '{\"plan\":\"Basic\",\"min_amount\":\"50\",\"max_amount\":\"1000\",\"daily_earning\":\"2\",\"duration\":\"1 year\",\"_token\":\"WAjbjnLpL5tMp3TSxEWNpJQQobIjD2PUcF8RO430\"}', '2026-12-10 23:10:43', '2026-12-10 23:10:43'),
(96, 1, 'admin/investments', 'GET', '127.0.0.1', '[]', '2026-12-10 23:10:43', '2026-12-10 23:10:43'),
(97, 1, 'admin/investments/1/edit', 'GET', '127.0.0.1', '[]', '2026-12-10 23:10:46', '2026-12-10 23:10:46'),
(98, 1, 'admin/investments/1', 'PUT', '127.0.0.1', '{\"plan\":\"Basic\",\"min_amount\":\"50\",\"max_amount\":\"1000\",\"daily_earning\":\"2\",\"duration\":\"1 year\",\"_token\":\"WAjbjnLpL5tMp3TSxEWNpJQQobIjD2PUcF8RO430\",\"_method\":\"PUT\"}', '2026-12-10 23:10:56', '2026-12-10 23:10:56'),
(99, 1, 'admin/investments', 'GET', '127.0.0.1', '[]', '2026-12-10 23:10:56', '2026-12-10 23:10:56'),
(100, 1, 'admin/investments/create', 'GET', '127.0.0.1', '[]', '2026-12-10 23:10:59', '2026-12-10 23:10:59'),
(101, 1, 'admin/investments', 'POST', '127.0.0.1', '{\"plan\":\"Gold\",\"min_amount\":\"1000\",\"max_amount\":\"10000\",\"daily_earning\":\"5\",\"duration\":\"1 year\",\"_token\":\"WAjbjnLpL5tMp3TSxEWNpJQQobIjD2PUcF8RO430\"}', '2026-12-10 23:11:47', '2026-12-10 23:11:47'),
(102, 1, 'admin/investments', 'GET', '127.0.0.1', '[]', '2026-12-10 23:11:47', '2026-12-10 23:11:47'),
(103, 1, 'admin/investments/1/edit', 'GET', '127.0.0.1', '[]', '2026-12-10 23:11:49', '2026-12-10 23:11:49'),
(104, 1, 'admin/investments/1', 'PUT', '127.0.0.1', '{\"plan\":\"Basic\",\"min_amount\":\"50\",\"max_amount\":\"999\",\"daily_earning\":\"2\",\"duration\":\"1 year\",\"_token\":\"WAjbjnLpL5tMp3TSxEWNpJQQobIjD2PUcF8RO430\",\"_method\":\"PUT\"}', '2026-12-10 23:11:54', '2026-12-10 23:11:54'),
(105, 1, 'admin/investments', 'GET', '127.0.0.1', '[]', '2026-12-10 23:11:54', '2026-12-10 23:11:54'),
(106, 1, 'admin/investments/create', 'GET', '127.0.0.1', '[]', '2026-12-10 23:11:58', '2026-12-10 23:11:58'),
(107, 1, 'admin/investments', 'POST', '127.0.0.1', '{\"plan\":\"Max\",\"min_amount\":\"10000\",\"max_amount\":\"999999\",\"daily_earning\":\"20\",\"duration\":\"1 year\",\"_token\":\"WAjbjnLpL5tMp3TSxEWNpJQQobIjD2PUcF8RO430\"}', '2026-12-10 23:13:23', '2026-12-10 23:13:23'),
(108, 1, 'admin/investments', 'GET', '127.0.0.1', '[]', '2026-12-10 23:13:23', '2026-12-10 23:13:23'),
(109, 1, 'admin/investments/2/edit', 'GET', '127.0.0.1', '[]', '2026-12-10 23:13:26', '2026-12-10 23:13:26'),
(110, 1, 'admin/investments/2', 'PUT', '127.0.0.1', '{\"plan\":\"Gold\",\"min_amount\":\"1000\",\"max_amount\":\"9999\",\"daily_earning\":\"5\",\"duration\":\"1 year\",\"_token\":\"WAjbjnLpL5tMp3TSxEWNpJQQobIjD2PUcF8RO430\",\"_method\":\"PUT\"}', '2026-12-10 23:13:30', '2026-12-10 23:13:30'),
(111, 1, 'admin/investments', 'GET', '127.0.0.1', '[]', '2026-12-10 23:13:30', '2026-12-10 23:13:30'),
(112, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-12-11 04:49:19', '2026-12-11 04:49:19'),
(113, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 05:34:54', '2026-12-11 05:34:54'),
(114, 1, 'admin/payments/1/edit', 'GET', '127.0.0.1', '[]', '2026-12-11 05:34:57', '2026-12-11 05:34:57'),
(115, 1, 'admin/payupdates', 'GET', '127.0.0.1', '[]', '2026-12-11 05:35:11', '2026-12-11 05:35:11'),
(116, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 05:35:16', '2026-12-11 05:35:16'),
(117, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 05:46:16', '2026-12-11 05:46:16'),
(118, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 05:46:18', '2026-12-11 05:46:18'),
(119, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 05:46:19', '2026-12-11 05:46:19'),
(120, 1, 'admin/payupdates', 'GET', '127.0.0.1', '[]', '2026-12-11 05:46:22', '2026-12-11 05:46:22'),
(121, 1, 'admin/payupdates/1/edit', 'GET', '127.0.0.1', '[]', '2026-12-11 05:46:33', '2026-12-11 05:46:33'),
(122, 1, 'admin/payupdates/1', 'PUT', '127.0.0.1', '{\"user_email\":\"ozougwu971@gmail.com\",\"payment_id\":\"NQKEGC2PX6O4\",\"payment_address\":\"0x7B349423612E1f2805541427591B483844Eb34Bd\",\"payment_method\":\"Tether\",\"amount\":\"600\",\"hash\":\"r7ituodfjfo;opfkfkfd\",\"payment_verified\":\"true\",\"_token\":\"tdIWxeTNozpdkgSfrUZzAs5TADp8V4I47xmK5Zm6\",\"_method\":\"PUT\"}', '2026-12-11 05:46:41', '2026-12-11 05:46:41'),
(123, 1, 'admin/payupdates', 'GET', '127.0.0.1', '[]', '2026-12-11 05:46:41', '2026-12-11 05:46:41'),
(124, 1, 'admin/payupdates', 'GET', '127.0.0.1', '[]', '2026-12-11 05:46:46', '2026-12-11 05:46:46'),
(125, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 05:46:50', '2026-12-11 05:46:50'),
(126, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 05:46:53', '2026-12-11 05:46:53'),
(127, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 05:50:31', '2026-12-11 05:50:31'),
(128, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 05:50:33', '2026-12-11 05:50:33'),
(129, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 05:50:35', '2026-12-11 05:50:35'),
(130, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 06:05:19', '2026-12-11 06:05:19'),
(131, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-11 06:05:21', '2026-12-11 06:05:21'),
(132, 1, 'admin/investments', 'GET', '127.0.0.1', '[]', '2026-12-11 06:12:12', '2026-12-11 06:12:12'),
(133, 1, 'admin/userplans', 'GET', '127.0.0.1', '[]', '2026-12-11 06:12:36', '2026-12-11 06:12:36'),
(134, 1, 'admin', 'GET', '127.0.0.1', '[]', '2026-12-13 00:13:05', '2026-12-13 00:13:05'),
(135, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:13:14', '2026-12-13 00:13:14'),
(136, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"wallet_addresses\",\"model_name\":\"App\\\\Models\\\\WalletAddress\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\OtherPaymentController\",\"create\":[\"migration\",\"model\",\"controller\",\"migrate\",\"menu_item\"],\"fields\":[{\"name\":\"Wallet Addresses\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"6XcUevUo9saN70BThc4w3Q2gq4ijMeTvzAKF7Yuc\"}', '2026-12-13 00:16:04', '2026-12-13 00:16:04'),
(137, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:16:04', '2026-12-13 00:16:04'),
(138, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"wallet_addresses\",\"model_name\":\"App\\\\Models\\\\WalletAddress\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\OtherPaymentController\",\"create\":[\"migration\",\"controller\",\"migrate\",\"menu_item\"],\"fields\":[{\"name\":\"Wallet Addresses\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"6XcUevUo9saN70BThc4w3Q2gq4ijMeTvzAKF7Yuc\"}', '2026-12-13 00:16:27', '2026-12-13 00:16:27'),
(139, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:16:28', '2026-12-13 00:16:28'),
(140, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"wallet_addresses\",\"model_name\":\"App\\\\Models\\\\WalletAddress\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\OtherPaymentController\",\"create\":[\"controller\",\"menu_item\"],\"fields\":[{\"name\":\"Wallet Addresses\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"6XcUevUo9saN70BThc4w3Q2gq4ijMeTvzAKF7Yuc\"}', '2026-12-13 00:17:00', '2026-12-13 00:17:00'),
(141, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:17:00', '2026-12-13 00:17:00'),
(142, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:17:06', '2026-12-13 00:17:06'),
(143, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-12-13 00:17:18', '2026-12-13 00:17:18'),
(144, 1, 'admin/auth/menu/20', 'DELETE', '127.0.0.1', '{\"_method\":\"delete\",\"_token\":\"6XcUevUo9saN70BThc4w3Q2gq4ijMeTvzAKF7Yuc\"}', '2026-12-13 00:17:28', '2026-12-13 00:17:28'),
(145, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-12-13 00:17:29', '2026-12-13 00:17:29'),
(146, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:17:41', '2026-12-13 00:17:41'),
(147, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"wallet_addresses\",\"model_name\":\"App\\\\Models\\\\WalletAddress\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\OtherPaymentController\",\"create\":[\"controller\",\"migrate\",\"menu_item\"],\"fields\":[{\"name\":null,\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"6XcUevUo9saN70BThc4w3Q2gq4ijMeTvzAKF7Yuc\"}', '2026-12-13 00:18:28', '2026-12-13 00:18:28'),
(148, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:18:28', '2026-12-13 00:18:28'),
(149, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:18:43', '2026-12-13 00:18:43'),
(150, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-12-13 00:19:30', '2026-12-13 00:19:30'),
(151, 1, 'admin/auth/menu/21', 'DELETE', '127.0.0.1', '{\"_method\":\"delete\",\"_token\":\"6XcUevUo9saN70BThc4w3Q2gq4ijMeTvzAKF7Yuc\"}', '2026-12-13 00:19:34', '2026-12-13 00:19:34'),
(152, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-12-13 00:19:34', '2026-12-13 00:19:34'),
(153, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-12-13 00:19:39', '2026-12-13 00:19:39'),
(154, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:19:43', '2026-12-13 00:19:43'),
(155, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"wallet_addresses\",\"model_name\":\"App\\\\Models\\\\WalletAddress\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\WalletAddressController\",\"create\":[\"migration\",\"model\",\"controller\",\"migrate\",\"menu_item\"],\"fields\":[{\"name\":\"Wallet Addresses\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"6XcUevUo9saN70BThc4w3Q2gq4ijMeTvzAKF7Yuc\"}', '2026-12-13 00:22:28', '2026-12-13 00:22:28'),
(156, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:22:28', '2026-12-13 00:22:28'),
(157, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"wallet_addresses\",\"model_name\":\"App\\\\Models\\\\WalletAddress\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\WalletAddressController\",\"create\":[\"migration\",\"controller\",\"migrate\",\"menu_item\"],\"fields\":[{\"name\":\"Wallet Addresses\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"6XcUevUo9saN70BThc4w3Q2gq4ijMeTvzAKF7Yuc\"}', '2026-12-13 00:22:37', '2026-12-13 00:22:37'),
(158, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:22:37', '2026-12-13 00:22:37'),
(159, 1, 'admin/helpers/scaffold', 'POST', '127.0.0.1', '{\"table_name\":\"wallet_addresses\",\"model_name\":\"App\\\\Models\\\\WalletAddress\",\"controller_name\":\"App\\\\Admin\\\\Controllers\\\\WalletAddressController\",\"create\":[\"controller\",\"migrate\",\"menu_item\"],\"fields\":[{\"name\":\"Wallet Addresses\",\"type\":\"string\",\"nullable\":\"on\",\"key\":null,\"default\":null,\"comment\":null}],\"timestamps\":\"on\",\"primary_key\":\"id\",\"_token\":\"6XcUevUo9saN70BThc4w3Q2gq4ijMeTvzAKF7Yuc\"}', '2026-12-13 00:22:48', '2026-12-13 00:22:48'),
(160, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:22:48', '2026-12-13 00:22:48'),
(161, 1, 'admin/helpers/scaffold', 'GET', '127.0.0.1', '[]', '2026-12-13 00:23:03', '2026-12-13 00:23:03'),
(162, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-12-13 00:23:14', '2026-12-13 00:23:14'),
(163, 1, 'admin/auth/menu/22', 'DELETE', '127.0.0.1', '{\"_method\":\"delete\",\"_token\":\"6XcUevUo9saN70BThc4w3Q2gq4ijMeTvzAKF7Yuc\"}', '2026-12-13 00:23:18', '2026-12-13 00:23:18'),
(164, 1, 'admin/auth/menu', 'GET', '127.0.0.1', '[]', '2026-12-13 00:23:18', '2026-12-13 00:23:18'),
(165, 1, 'admin/payupdates', 'GET', '127.0.0.1', '[]', '2026-12-13 00:39:16', '2026-12-13 00:39:16'),
(166, 1, 'admin/payments', 'GET', '127.0.0.1', '[]', '2026-12-13 00:39:19', '2026-12-13 00:39:19');

-- --------------------------------------------------------

--
-- Table structure for table `admin_permissions`
--

CREATE TABLE `admin_permissions` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `http_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `http_path` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_permissions`
--

INSERT INTO `admin_permissions` (`id`, `name`, `slug`, `http_method`, `http_path`, `created_at`, `updated_at`) VALUES
(1, 'All permission', '*', '', '*', NULL, NULL),
(2, 'Dashboard', 'dashboard', 'GET', '/', NULL, NULL),
(3, 'Login', 'auth.login', '', '/auth/login\r\n/auth/logout', NULL, NULL),
(4, 'User setting', 'auth.setting', 'GET,PUT', '/auth/setting', NULL, NULL),
(5, 'Auth management', 'auth.management', '', '/auth/roles\r\n/auth/permissions\r\n/auth/menu\r\n/auth/logs', NULL, NULL),
(6, 'Admin helpers', 'ext.helpers', '', '/helpers/*', '2026-11-23 23:40:03', '2026-11-23 23:40:03');

-- --------------------------------------------------------

--
-- Table structure for table `admin_roles`
--

CREATE TABLE `admin_roles` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_roles`
--

INSERT INTO `admin_roles` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'administrator', '2026-11-23 23:18:41', '2026-11-23 23:18:41');

-- --------------------------------------------------------

--
-- Table structure for table `admin_role_menu`
--

CREATE TABLE `admin_role_menu` (
  `role_id` int NOT NULL,
  `menu_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_role_menu`
--

INSERT INTO `admin_role_menu` (`role_id`, `menu_id`, `created_at`, `updated_at`) VALUES
(1, 2, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admin_role_permissions`
--

CREATE TABLE `admin_role_permissions` (
  `role_id` int NOT NULL,
  `permission_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_role_permissions`
--

INSERT INTO `admin_role_permissions` (`role_id`, `permission_id`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL),
(1, 2, NULL, NULL),
(1, 3, NULL, NULL),
(1, 4, NULL, NULL),
(1, 5, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admin_role_users`
--

CREATE TABLE `admin_role_users` (
  `role_id` int NOT NULL,
  `user_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_role_users`
--

INSERT INTO `admin_role_users` (`role_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int UNSIGNED NOT NULL,
  `username` varchar(190) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password`, `name`, `avatar`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2y$12$cTGDUMosSGWyInO/UKgA9unuCAPtIqmZmjm6RvXJj1wRYvLDW2NkW', 'Administrator', NULL, NULL, '2026-11-23 23:18:41', '2026-11-23 23:18:41');

-- --------------------------------------------------------

--
-- Table structure for table `admin_user_permissions`
--

CREATE TABLE `admin_user_permissions` (
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `investments`
--

CREATE TABLE `investments` (
  `id` bigint UNSIGNED NOT NULL,
  `plan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `min_amount` bigint NOT NULL,
  `max_amount` bigint NOT NULL,
  `daily_earning` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1 year',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `investments`
--

INSERT INTO `investments` (`id`, `plan`, `min_amount`, `max_amount`, `daily_earning`, `duration`, `created_at`, `updated_at`) VALUES
(1, 'Basic', 50, 999, '4', '30', '2026-12-10 23:10:43', '2026-12-10 23:11:54'),
(2, 'Gold', 1000, 9999, '7', '90', '2026-12-10 23:11:47', '2026-12-10 23:13:30'),
(3, 'Max', 10000, 999999, '20', '356', '2026-12-10 23:13:23', '2026-12-10 23:13:23');

-- --------------------------------------------------------

--
-- Table structure for table `kins`
--

CREATE TABLE `kins` (
  `id` bigint UNSIGNED NOT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fullname` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `relation` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `specify_relation` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` bigint UNSIGNED NOT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `browser` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unique_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `logs`
--

INSERT INTO `logs` (`id`, `user_email`, `browser`, `ip`, `unique_id`, `created_at`, `updated_at`) VALUES
(1, 'ozougwu971@gmail.com', 'Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:151.0) Gecko/20100101 Firefox/151.0', '127.0.0.1', '9pocqkkfq', '2026-12-10 23:08:55', '2026-12-10 23:08:55');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2016_01_04_173148_create_admin_tables', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2024_01_23_150240_update_user_table_add_address_field', 1),
(7, '2024_02_08_025350_create_payments_table', 1),
(8, '2024_02_10_041354_create_logs_table', 1),
(9, '2024_02_12_231559_create_kins_table', 1),
(10, '2024_02_17_002029_create_investments_table', 1),
(11, '2024_02_27_000526_create_userplans_table', 1),
(12, '2024_03_07_155949_create_payupdates_table', 1),
(13, '2024_03_18_012636_create_withdrawals_table', 1),
(14, '2026_12_12_173539_create_wallet_addresses_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint UNSIGNED NOT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payer_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payer_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ended_at` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `user_email`, `payment_id`, `amount`, `currency`, `payer_name`, `payer_email`, `payment_status`, `payment_method`, `payment_address`, `ended_at`, `created_at`, `updated_at`) VALUES
(1, 'ozougwu971@gmail.com', 'NQKEGC2PX6O4', '600', 'USD', NULL, NULL, 'COMPLETED', 'Tether', '0x7B349423612E1f2805541427591B483844Eb34Bd', '2026-12-11 01:21:40', '2026-12-11 05:21:40', '2026-12-11 06:05:00'),
(2, 'ozougwu971@gmail.com', '3KIMSTL3D0W0', '60', 'USD', NULL, NULL, 'pending', 'Bitcoin', 'bc1qxzynvjqa5u6fx53vkekm4vhtjefu2h34szy0xr', '2026-12-12 19:37:27', '2026-12-12 23:37:27', '2026-12-12 23:37:27'),
(3, 'ozougwu971@gmail.com', 'SLVSAP1IM9WG', '70', 'USD', NULL, NULL, 'pending', 'Bitcoin', 'bc1qxzynvjqa5u6fx53vkekm4vhtjefu2h34szy0xr', '2026-12-12 19:46:50', '2026-12-12 23:46:50', '2026-12-12 23:46:50'),
(4, 'ozougwu971@gmail.com', '3UQBIAHCTNOK', '70', 'USD', NULL, NULL, 'pending', 'Bitcoin', 'bc1qxzynvjqa5u6fx53vkekm4vhtjefu2h34szy0xr', '2026-12-12 19:47:29', '2026-12-12 23:47:29', '2026-12-12 23:47:29'),
(5, 'ozougwu971@gmail.com', 'RUNQOMT5AGGO', '70', 'USD', NULL, NULL, 'pending', 'Bitcoin', 'bc1qxzynvjqa5u6fx53vkekm4vhtjefu2h34szy0xr', '2026-12-12 20:07:30', '2026-12-13 00:07:30', '2026-12-13 00:07:30'),
(6, 'ozougwu971@gmail.com', 'AXMVHA1C12WW', '70', 'USD', NULL, NULL, 'pending', 'Ethereum', '0xd3d5506BF217f4EFaB0258ad3157cdC91C1DcdEf', '2026-12-12 20:07:52', '2026-12-13 00:07:52', '2026-12-13 00:07:52'),
(7, 'ozougwu971@gmail.com', 'HDXYF4C71U04', '70', 'USD', NULL, NULL, 'pending', 'Tether', '0x7B349423612E1f2805541427591B483844Eb34Bd', '2026-12-12 20:08:44', '2026-12-13 00:08:44', '2026-12-13 00:08:44'),
(8, 'ozougwu971@gmail.com', 'S0D93RQPVOGG', '70', 'USD', NULL, NULL, 'pending', 'Ethereum', '0xd3d5506BF217f4EFaB0258ad3157cdC91C1DcdEf', '2026-12-12 20:31:58', '2026-12-13 00:31:58', '2026-12-13 00:31:58'),
(9, 'ozougwu971@gmail.com', 'S4S3KV4G4YOG', '70', 'USD', NULL, NULL, 'pending', 'Bitcoin', 'bc1qxzynvjqa5u6fx53vkekm4vhtjefu2h34szy0xr', '2026-12-12 20:32:14', '2026-12-13 00:32:14', '2026-12-13 00:32:14'),
(10, 'ozougwu971@gmail.com', 'FE9JTQL954GS', '70', 'USD', NULL, NULL, 'pending', 'Ethereum', '0xd3d5506BF217f4EFaB0258ad3157cdC91C1DcdEf', '2026-12-12 20:32:45', '2026-12-13 00:32:45', '2026-12-13 00:32:45');

-- --------------------------------------------------------

--
-- Table structure for table `payupdates`
--

CREATE TABLE `payupdates` (
  `id` bigint UNSIGNED NOT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint NOT NULL,
  `hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_verified` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payupdates`
--

INSERT INTO `payupdates` (`id`, `user_email`, `payment_id`, `payment_address`, `payment_method`, `amount`, `hash`, `payment_verified`, `created_at`, `updated_at`) VALUES
(1, 'ozougwu971@gmail.com', 'NQKEGC2PX6O4', '0x7B349423612E1f2805541427591B483844Eb34Bd', 'Tether', 600, 'r7ituodfjfo;opfkfkfd', 'done', '2026-12-11 05:45:51', '2026-12-11 06:05:00');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `userplans`
--

CREATE TABLE `userplans` (
  `id` bigint UNSIGNED NOT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `selected_amount` bigint NOT NULL,
  `plan_balance` bigint NOT NULL,
  `daily_earnings` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `plan_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `plan_duration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remaining_duration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `userplans`
--

INSERT INTO `userplans` (`id`, `user_email`, `selected_amount`, `plan_balance`, `daily_earnings`, `plan_type`, `plan_duration`, `remaining_duration`, `created_at`, `updated_at`) VALUES
(1, 'ozougwu971@gmail.com', 500, 0, '6', 'Basic', '30', '30', '2026-12-11 06:06:06', '2026-12-11 06:16:29');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `balance` int DEFAULT '0',
  `old_balance` int DEFAULT '0',
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip` int DEFAULT NULL,
  `gender` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dob` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'active',
  `plan_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kyc_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kyc_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'unverified',
  `invested_amount` bigint DEFAULT '0',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `email`, `balance`, `old_balance`, `phone`, `country`, `address`, `city`, `zip`, `gender`, `dob`, `avatar`, `account_status`, `plan_type`, `kyc_image`, `kyc_status`, `invested_amount`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'alexander', 'lexpanda', 'ozougwu971@gmail.com', 400, 0, '07030950700', 'Biafra', NULL, NULL, NULL, NULL, '09/13/2000', 'avatars/ZarB1SOtCJVVGwHaKv4SJguo2XT2vMvBDiKIbv52.png', 'active', 'Basic', NULL, 'unverified', 500, '2026-12-10 22:15:09', '$2y$12$wx8ui.FMSn2iaCMhJnd0nO63Y5EbgTnnQJMe/WSPSVYwRrRsOZ8Oy', NULL, '2026-12-10 21:27:18', '2026-12-11 06:16:29'),
(2, 'alexanda', 'lexpanda2', 'ozougwu972@gmail.com', 0, 0, '07030950701', 'Biafra', NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, 'unverified', 0, NULL, '$2y$12$e1ignVSvBujjC11FgXejtuAPUEth6HkqVzjvOrvdlHGaq9YY2Wf2S', NULL, '2026-12-10 21:36:06', '2026-12-10 21:36:06'),
(3, 'alexanda3', 'lexpanda3', 'ozougwu973@gmail.com', 350, 0, '07030950703', 'Biafra', NULL, NULL, NULL, NULL, NULL, NULL, 'active', NULL, NULL, 'unverified', 0, '2026-12-10 16:50:53', '$2y$12$fWSeJipb6Vr2wAumj85Dfu/r1LRjlmvm.JidscOBt7d3./0BBXc5O', NULL, '2026-12-10 21:47:59', '2026-12-10 22:16:59');

-- --------------------------------------------------------

--
-- Table structure for table `wallet_addresses`
--

CREATE TABLE `wallet_addresses` (
  `id` bigint UNSIGNED NOT NULL,
  `wallet_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wallet_short_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wallet_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wallet_addresses`
--

INSERT INTO `wallet_addresses` (`id`, `wallet_name`, `wallet_short_name`, `wallet_address`, `created_at`, `updated_at`) VALUES
(1, 'Bitcoin', 'BTC', 'bc1qxzynvjqa5u6fx53vkekm4vhtjefu2h34szy0xr', NULL, NULL),
(2, 'Ethereum', 'ETH', '0xd3d5506BF217f4EFaB0258ad3157cdC91C1DcdEf', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `withdrawals`
--

CREATE TABLE `withdrawals` (
  `id` bigint UNSIGNED NOT NULL,
  `user_email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint NOT NULL,
  `withdrawal_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `withdrawal_address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `withdrawal_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `withdrawal_verified` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `withdrawal_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_menu`
--
ALTER TABLE `admin_menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_operation_log`
--
ALTER TABLE `admin_operation_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `admin_operation_log_user_id_index` (`user_id`);

--
-- Indexes for table `admin_permissions`
--
ALTER TABLE `admin_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_permissions_name_unique` (`name`),
  ADD UNIQUE KEY `admin_permissions_slug_unique` (`slug`);

--
-- Indexes for table `admin_roles`
--
ALTER TABLE `admin_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_roles_name_unique` (`name`),
  ADD UNIQUE KEY `admin_roles_slug_unique` (`slug`);

--
-- Indexes for table `admin_role_menu`
--
ALTER TABLE `admin_role_menu`
  ADD KEY `admin_role_menu_role_id_menu_id_index` (`role_id`,`menu_id`);

--
-- Indexes for table `admin_role_permissions`
--
ALTER TABLE `admin_role_permissions`
  ADD KEY `admin_role_permissions_role_id_permission_id_index` (`role_id`,`permission_id`);

--
-- Indexes for table `admin_role_users`
--
ALTER TABLE `admin_role_users`
  ADD KEY `admin_role_users_role_id_user_id_index` (`role_id`,`user_id`);

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_users_username_unique` (`username`);

--
-- Indexes for table `admin_user_permissions`
--
ALTER TABLE `admin_user_permissions`
  ADD KEY `admin_user_permissions_user_id_permission_id_index` (`user_id`,`permission_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `investments`
--
ALTER TABLE `investments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kins`
--
ALTER TABLE `kins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payupdates`
--
ALTER TABLE `payupdates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payupdates_payment_id_unique` (`payment_id`),
  ADD UNIQUE KEY `payupdates_hash_unique` (`hash`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `userplans`
--
ALTER TABLE `userplans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `wallet_addresses`
--
ALTER TABLE `wallet_addresses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wallet_addresses_wallet_address_unique` (`wallet_address`);

--
-- Indexes for table `withdrawals`
--
ALTER TABLE `withdrawals`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_menu`
--
ALTER TABLE `admin_menu`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `admin_operation_log`
--
ALTER TABLE `admin_operation_log`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=167;

--
-- AUTO_INCREMENT for table `admin_permissions`
--
ALTER TABLE `admin_permissions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `admin_roles`
--
ALTER TABLE `admin_roles`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `investments`
--
ALTER TABLE `investments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `kins`
--
ALTER TABLE `kins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `payupdates`
--
ALTER TABLE `payupdates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `userplans`
--
ALTER TABLE `userplans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wallet_addresses`
--
ALTER TABLE `wallet_addresses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `withdrawals`
--
ALTER TABLE `withdrawals`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
