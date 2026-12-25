-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 25, 2026 at 02:19 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `subscription_billing`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint UNSIGNED NOT NULL,
  `merchant_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `external_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `merchant_id`, `name`, `email`, `external_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'Customer 1', 'customer1@example.com', 'CUS-1', '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(2, 1, 'Customer 2', 'customer2@example.com', 'CUS-2', '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(3, 1, 'Customer 3', 'customer3@example.com', 'CUS-3', '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(4, 1, 'Customer 4', 'customer4@example.com', 'CUS-4', '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(5, 1, 'Customer 5', 'customer5@example.com', 'CUS-5', '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(6, 1, 'Customer 6', 'customer6@example.com', 'CUS-6', '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(7, 1, 'Customer 7', 'customer7@example.com', 'CUS-7', '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(8, 1, 'Customer 8', 'customer8@example.com', 'CUS-8', '2026-12-24 00:48:14', '2026-12-24 00:48:14');

-- --------------------------------------------------------

--
-- Table structure for table `daily_usages`
--

CREATE TABLE `daily_usages` (
  `id` bigint UNSIGNED NOT NULL,
  `merchant_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `usage_date` date NOT NULL,
  `total_units` bigint UNSIGNED NOT NULL DEFAULT '0',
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
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` bigint UNSIGNED NOT NULL,
  `merchant_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `subscription_id` bigint UNSIGNED NOT NULL,
  `invoice_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `base_amount` decimal(12,2) NOT NULL,
  `overage_units` bigint UNSIGNED NOT NULL DEFAULT '0',
  `overage_amount` decimal(12,2) NOT NULL,
  `proration_factor` decimal(9,6) NOT NULL DEFAULT '1.000000',
  `total_amount` decimal(12,2) NOT NULL,
  `status` enum('draft','issued','paid','void') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'issued',
  `issued_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_lines`
--

CREATE TABLE `invoice_lines` (
  `id` bigint UNSIGNED NOT NULL,
  `invoice_id` bigint UNSIGNED NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` bigint UNSIGNED NOT NULL DEFAULT '1',
  `unit_price` decimal(12,4) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchants`
--

CREATE TABLE `merchants` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_key` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `merchants`
--

INSERT INTO `merchants` (`id`, `name`, `slug`, `api_key`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Acme Corp', 'acme-corp', 'demo_merchant_key_123456789', 1, '2026-12-24 00:48:14', '2026-12-24 00:48:14');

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
(1, '0001_01_01_000000_create_merchants_table', 1),
(2, '0001_01_01_000001_create_plans_customers_subscriptions_tables', 1),
(3, '0001_01_01_000002_create_usage_billing_tables', 1),
(4, '0001_01_01_000003_create_laravel_support_tables', 1);

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` bigint UNSIGNED NOT NULL,
  `merchant_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `base_price` decimal(12,2) NOT NULL,
  `billing_cycle` enum('monthly','yearly') COLLATE utf8mb4_unicode_ci NOT NULL,
  `included_units` bigint UNSIGNED NOT NULL DEFAULT '0',
  `overage_rate` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`id`, `merchant_id`, `name`, `base_price`, `billing_cycle`, `included_units`, `overage_rate`, `created_at`, `updated_at`) VALUES
(1, 1, 'Growth Monthly', 1999.00, 'monthly', 250000, 0.2500, '2026-12-24 00:48:14', '2026-12-24 00:48:14');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('9uTZA1cj0UVwe0htHRrEzbwzRXcxnoz4LCIytg8W', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHdPY1FWc2tiRDNsbnJVbE5DMUhYRkpnOEp0VWxOV0ZNc3FZQTU2dSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1798093227),
('iETrYTKOHJML4cyaAKtvLT0rAc39NpIPCJMDkFcI', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWFYZnBqOUJndGtqdUNsVGVFYldvVG9veFdkaTJCYjB1ZXZ6S004NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1798094005),
('of30WYHgJNyCpbXICXwqWCtjqH1kAeazHmrxaPQ8', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXhKT2xZcmxRVWVEQ00yOEk2WnhFOGdlRFIyRTFYSWdUMmppVWRPRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1798206362),
('VaPfdBmwYqgxYW2Hr7t0xQcq57BRjtEoccIgX02D', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXQ3QVhOZXVyanZSdXV4VWFkN21MNTVaZm1FS241SzBMVFlHVUIwdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1798095181);

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` bigint UNSIGNED NOT NULL,
  `merchant_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `plan_id` bigint UNSIGNED NOT NULL,
  `status` enum('active','cancelled','expired') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `started_at` timestamp NOT NULL,
  `current_period_start` timestamp NOT NULL,
  `current_period_end` timestamp NOT NULL,
  `ended_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `merchant_id`, `customer_id`, `plan_id`, `status`, `started_at`, `current_period_start`, `current_period_end`, `ended_at`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 'active', '2026-12-04 00:48:14', '2026-11-30 18:30:00', '2026-12-31 18:29:59', NULL, '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(2, 1, 2, 1, 'active', '2026-12-04 00:48:14', '2026-11-30 18:30:00', '2026-12-31 18:29:59', NULL, '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(3, 1, 3, 1, 'active', '2026-12-04 00:48:14', '2026-11-30 18:30:00', '2026-12-31 18:29:59', NULL, '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(4, 1, 4, 1, 'active', '2026-12-04 00:48:14', '2026-11-30 18:30:00', '2026-12-31 18:29:59', NULL, '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(5, 1, 5, 1, 'active', '2026-12-04 00:48:14', '2026-11-30 18:30:00', '2026-12-31 18:29:59', NULL, '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(6, 1, 6, 1, 'active', '2026-12-04 00:48:14', '2026-11-30 18:30:00', '2026-12-31 18:29:59', NULL, '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(7, 1, 7, 1, 'active', '2026-12-04 00:48:14', '2026-11-30 18:30:00', '2026-12-31 18:29:59', NULL, '2026-12-24 00:48:14', '2026-12-24 00:48:14'),
(8, 1, 8, 1, 'active', '2026-12-04 00:48:14', '2026-11-30 18:30:00', '2026-12-31 18:29:59', NULL, '2026-12-24 00:48:14', '2026-12-24 00:48:14');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plan_changes`
--

CREATE TABLE `subscription_plan_changes` (
  `id` bigint UNSIGNED NOT NULL,
  `subscription_id` bigint UNSIGNED NOT NULL,
  `from_plan_id` bigint UNSIGNED NOT NULL,
  `to_plan_id` bigint UNSIGNED NOT NULL,
  `effective_at` timestamp NOT NULL,
  `proration_credit` decimal(12,2) NOT NULL DEFAULT '0.00',
  `proration_charge` decimal(12,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `usage_events`
--

CREATE TABLE `usage_events` (
  `id` bigint UNSIGNED NOT NULL,
  `merchant_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `idempotency_key` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int UNSIGNED NOT NULL,
  `occurred_at` timestamp NOT NULL,
  `event_date` date NOT NULL,
  `aggregated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `usage_events`
--

INSERT INTO `usage_events` (`id`, `merchant_id`, `customer_id`, `idempotency_key`, `quantity`, `occurred_at`, `event_date`, `aggregated_at`) VALUES
(1, 1, 1, 'seed-1-1', 1684, '2026-11-30 18:30:00', '2026-12-01', NULL),
(2, 1, 1, 'seed-1-2', 1583, '2026-12-01 18:30:00', '2026-12-02', NULL),
(3, 1, 1, 'seed-1-3', 4382, '2026-12-02 18:30:00', '2026-12-03', NULL),
(4, 1, 1, 'seed-1-4', 8124, '2026-12-03 18:30:00', '2026-12-04', NULL),
(5, 1, 1, 'seed-1-5', 6210, '2026-12-04 18:30:00', '2026-12-05', NULL),
(6, 1, 1, 'seed-1-6', 6439, '2026-12-05 18:30:00', '2026-12-06', NULL),
(7, 1, 1, 'seed-1-7', 3109, '2026-12-06 18:30:00', '2026-12-07', NULL),
(8, 1, 1, 'seed-1-8', 2558, '2026-12-07 18:30:00', '2026-12-08', NULL),
(9, 1, 1, 'seed-1-9', 6960, '2026-12-08 18:30:00', '2026-12-09', NULL),
(10, 1, 1, 'seed-1-10', 3352, '2026-12-09 18:30:00', '2026-12-10', NULL),
(11, 1, 1, 'seed-1-11', 3457, '2026-12-10 18:30:00', '2026-12-11', NULL),
(12, 1, 1, 'seed-1-12', 3813, '2026-12-11 18:30:00', '2026-12-12', NULL),
(13, 1, 1, 'seed-1-13', 1085, '2026-12-12 18:30:00', '2026-12-13', NULL),
(14, 1, 1, 'seed-1-14', 3445, '2026-12-13 18:30:00', '2026-12-14', NULL),
(15, 1, 1, 'seed-1-15', 4657, '2026-12-14 18:30:00', '2026-12-15', NULL),
(16, 1, 1, 'seed-1-16', 3693, '2026-12-15 18:30:00', '2026-12-16', NULL),
(17, 1, 1, 'seed-1-17', 5608, '2026-12-16 18:30:00', '2026-12-17', NULL),
(18, 1, 1, 'seed-1-18', 5040, '2026-12-17 18:30:00', '2026-12-18', NULL),
(19, 1, 1, 'seed-1-19', 8209, '2026-12-18 18:30:00', '2026-12-19', NULL),
(20, 1, 1, 'seed-1-20', 6137, '2026-12-19 18:30:00', '2026-12-20', NULL),
(21, 1, 1, 'seed-1-21', 6132, '2026-12-20 18:30:00', '2026-12-21', NULL),
(22, 1, 1, 'seed-1-22', 4084, '2026-12-21 18:30:00', '2026-12-22', NULL),
(23, 1, 1, 'seed-1-23', 2513, '2026-12-22 18:30:00', '2026-12-23', NULL),
(24, 1, 1, 'seed-1-24', 4068, '2026-12-23 18:30:00', '2026-12-24', NULL),
(25, 1, 2, 'seed-2-1', 5179, '2026-11-30 18:30:00', '2026-12-01', NULL),
(26, 1, 2, 'seed-2-2', 2718, '2026-12-01 18:30:00', '2026-12-02', NULL),
(27, 1, 2, 'seed-2-3', 3100, '2026-12-02 18:30:00', '2026-12-03', NULL),
(28, 1, 2, 'seed-2-4', 5412, '2026-12-03 18:30:00', '2026-12-04', NULL),
(29, 1, 2, 'seed-2-5', 1722, '2026-12-04 18:30:00', '2026-12-05', NULL),
(30, 1, 2, 'seed-2-6', 4432, '2026-12-05 18:30:00', '2026-12-06', NULL),
(31, 1, 2, 'seed-2-7', 5877, '2026-12-06 18:30:00', '2026-12-07', NULL),
(32, 1, 2, 'seed-2-8', 6506, '2026-12-07 18:30:00', '2026-12-08', NULL),
(33, 1, 2, 'seed-2-9', 7279, '2026-12-08 18:30:00', '2026-12-09', NULL),
(34, 1, 2, 'seed-2-10', 2067, '2026-12-09 18:30:00', '2026-12-10', NULL),
(35, 1, 2, 'seed-2-11', 3324, '2026-12-10 18:30:00', '2026-12-11', NULL),
(36, 1, 2, 'seed-2-12', 8076, '2026-12-11 18:30:00', '2026-12-12', NULL),
(37, 1, 2, 'seed-2-13', 7943, '2026-12-12 18:30:00', '2026-12-13', NULL),
(38, 1, 2, 'seed-2-14', 3401, '2026-12-13 18:30:00', '2026-12-14', NULL),
(39, 1, 2, 'seed-2-15', 6642, '2026-12-14 18:30:00', '2026-12-15', NULL),
(40, 1, 2, 'seed-2-16', 4220, '2026-12-15 18:30:00', '2026-12-16', NULL),
(41, 1, 2, 'seed-2-17', 6765, '2026-12-16 18:30:00', '2026-12-17', NULL),
(42, 1, 2, 'seed-2-18', 7266, '2026-12-17 18:30:00', '2026-12-18', NULL),
(43, 1, 2, 'seed-2-19', 4933, '2026-12-18 18:30:00', '2026-12-19', NULL),
(44, 1, 2, 'seed-2-20', 3464, '2026-12-19 18:30:00', '2026-12-20', NULL),
(45, 1, 2, 'seed-2-21', 6202, '2026-12-20 18:30:00', '2026-12-21', NULL),
(46, 1, 2, 'seed-2-22', 4731, '2026-12-21 18:30:00', '2026-12-22', NULL),
(47, 1, 2, 'seed-2-23', 5311, '2026-12-22 18:30:00', '2026-12-23', NULL),
(48, 1, 2, 'seed-2-24', 1189, '2026-12-23 18:30:00', '2026-12-24', NULL),
(49, 1, 3, 'seed-3-1', 5102, '2026-11-30 18:30:00', '2026-12-01', NULL),
(50, 1, 3, 'seed-3-2', 4346, '2026-12-01 18:30:00', '2026-12-02', NULL),
(51, 1, 3, 'seed-3-3', 6986, '2026-12-02 18:30:00', '2026-12-03', NULL),
(52, 1, 3, 'seed-3-4', 3339, '2026-12-03 18:30:00', '2026-12-04', NULL),
(53, 1, 3, 'seed-3-5', 2785, '2026-12-04 18:30:00', '2026-12-05', NULL),
(54, 1, 3, 'seed-3-6', 8568, '2026-12-05 18:30:00', '2026-12-06', NULL),
(55, 1, 3, 'seed-3-7', 1015, '2026-12-06 18:30:00', '2026-12-07', NULL),
(56, 1, 3, 'seed-3-8', 5244, '2026-12-07 18:30:00', '2026-12-08', NULL),
(57, 1, 3, 'seed-3-9', 3114, '2026-12-08 18:30:00', '2026-12-09', NULL),
(58, 1, 3, 'seed-3-10', 7389, '2026-12-09 18:30:00', '2026-12-10', NULL),
(59, 1, 3, 'seed-3-11', 4288, '2026-12-10 18:30:00', '2026-12-11', NULL),
(60, 1, 3, 'seed-3-12', 2158, '2026-12-11 18:30:00', '2026-12-12', NULL),
(61, 1, 3, 'seed-3-13', 3500, '2026-12-12 18:30:00', '2026-12-13', NULL),
(62, 1, 3, 'seed-3-14', 2390, '2026-12-13 18:30:00', '2026-12-14', NULL),
(63, 1, 3, 'seed-3-15', 7916, '2026-12-14 18:30:00', '2026-12-15', NULL),
(64, 1, 3, 'seed-3-16', 4386, '2026-12-15 18:30:00', '2026-12-16', NULL),
(65, 1, 3, 'seed-3-17', 3739, '2026-12-16 18:30:00', '2026-12-17', NULL),
(66, 1, 3, 'seed-3-18', 7140, '2026-12-17 18:30:00', '2026-12-18', NULL),
(67, 1, 3, 'seed-3-19', 8938, '2026-12-18 18:30:00', '2026-12-19', NULL),
(68, 1, 3, 'seed-3-20', 2275, '2026-12-19 18:30:00', '2026-12-20', NULL),
(69, 1, 3, 'seed-3-21', 8999, '2026-12-20 18:30:00', '2026-12-21', NULL),
(70, 1, 3, 'seed-3-22', 1062, '2026-12-21 18:30:00', '2026-12-22', NULL),
(71, 1, 3, 'seed-3-23', 5810, '2026-12-22 18:30:00', '2026-12-23', NULL),
(72, 1, 3, 'seed-3-24', 8258, '2026-12-23 18:30:00', '2026-12-24', NULL),
(73, 1, 4, 'seed-4-1', 1692, '2026-11-30 18:30:00', '2026-12-01', NULL),
(74, 1, 4, 'seed-4-2', 6410, '2026-12-01 18:30:00', '2026-12-02', NULL),
(75, 1, 4, 'seed-4-3', 7914, '2026-12-02 18:30:00', '2026-12-03', NULL),
(76, 1, 4, 'seed-4-4', 2849, '2026-12-03 18:30:00', '2026-12-04', NULL),
(77, 1, 4, 'seed-4-5', 5017, '2026-12-04 18:30:00', '2026-12-05', NULL),
(78, 1, 4, 'seed-4-6', 3692, '2026-12-05 18:30:00', '2026-12-06', NULL),
(79, 1, 4, 'seed-4-7', 6261, '2026-12-06 18:30:00', '2026-12-07', NULL),
(80, 1, 4, 'seed-4-8', 7238, '2026-12-07 18:30:00', '2026-12-08', NULL),
(81, 1, 4, 'seed-4-9', 5788, '2026-12-08 18:30:00', '2026-12-09', NULL),
(82, 1, 4, 'seed-4-10', 3162, '2026-12-09 18:30:00', '2026-12-10', NULL),
(83, 1, 4, 'seed-4-11', 2055, '2026-12-10 18:30:00', '2026-12-11', NULL),
(84, 1, 4, 'seed-4-12', 8020, '2026-12-11 18:30:00', '2026-12-12', NULL),
(85, 1, 4, 'seed-4-13', 5411, '2026-12-12 18:30:00', '2026-12-13', NULL),
(86, 1, 4, 'seed-4-14', 4090, '2026-12-13 18:30:00', '2026-12-14', NULL),
(87, 1, 4, 'seed-4-15', 6843, '2026-12-14 18:30:00', '2026-12-15', NULL),
(88, 1, 4, 'seed-4-16', 6716, '2026-12-15 18:30:00', '2026-12-16', NULL),
(89, 1, 4, 'seed-4-17', 3597, '2026-12-16 18:30:00', '2026-12-17', NULL),
(90, 1, 4, 'seed-4-18', 7461, '2026-12-17 18:30:00', '2026-12-18', NULL),
(91, 1, 4, 'seed-4-19', 3173, '2026-12-18 18:30:00', '2026-12-19', NULL),
(92, 1, 4, 'seed-4-20', 8303, '2026-12-19 18:30:00', '2026-12-20', NULL),
(93, 1, 4, 'seed-4-21', 8165, '2026-12-20 18:30:00', '2026-12-21', NULL),
(94, 1, 4, 'seed-4-22', 3253, '2026-12-21 18:30:00', '2026-12-22', NULL),
(95, 1, 4, 'seed-4-23', 3933, '2026-12-22 18:30:00', '2026-12-23', NULL),
(96, 1, 4, 'seed-4-24', 4464, '2026-12-23 18:30:00', '2026-12-24', NULL),
(97, 1, 5, 'seed-5-1', 8906, '2026-11-30 18:30:00', '2026-12-01', NULL),
(98, 1, 5, 'seed-5-2', 3908, '2026-12-01 18:30:00', '2026-12-02', NULL),
(99, 1, 5, 'seed-5-3', 6092, '2026-12-02 18:30:00', '2026-12-03', NULL),
(100, 1, 5, 'seed-5-4', 5229, '2026-12-03 18:30:00', '2026-12-04', NULL),
(101, 1, 5, 'seed-5-5', 3981, '2026-12-04 18:30:00', '2026-12-05', NULL),
(102, 1, 5, 'seed-5-6', 3126, '2026-12-05 18:30:00', '2026-12-06', NULL),
(103, 1, 5, 'seed-5-7', 7782, '2026-12-06 18:30:00', '2026-12-07', NULL),
(104, 1, 5, 'seed-5-8', 7261, '2026-12-07 18:30:00', '2026-12-08', NULL),
(105, 1, 5, 'seed-5-9', 2925, '2026-12-08 18:30:00', '2026-12-09', NULL),
(106, 1, 5, 'seed-5-10', 8823, '2026-12-09 18:30:00', '2026-12-10', NULL),
(107, 1, 5, 'seed-5-11', 7003, '2026-12-10 18:30:00', '2026-12-11', NULL),
(108, 1, 5, 'seed-5-12', 7573, '2026-12-11 18:30:00', '2026-12-12', NULL),
(109, 1, 5, 'seed-5-13', 3583, '2026-12-12 18:30:00', '2026-12-13', NULL),
(110, 1, 5, 'seed-5-14', 8154, '2026-12-13 18:30:00', '2026-12-14', NULL),
(111, 1, 5, 'seed-5-15', 5735, '2026-12-14 18:30:00', '2026-12-15', NULL),
(112, 1, 5, 'seed-5-16', 8172, '2026-12-15 18:30:00', '2026-12-16', NULL),
(113, 1, 5, 'seed-5-17', 6415, '2026-12-16 18:30:00', '2026-12-17', NULL),
(114, 1, 5, 'seed-5-18', 1832, '2026-12-17 18:30:00', '2026-12-18', NULL),
(115, 1, 5, 'seed-5-19', 2629, '2026-12-18 18:30:00', '2026-12-19', NULL),
(116, 1, 5, 'seed-5-20', 5515, '2026-12-19 18:30:00', '2026-12-20', NULL),
(117, 1, 5, 'seed-5-21', 8627, '2026-12-20 18:30:00', '2026-12-21', NULL),
(118, 1, 5, 'seed-5-22', 2423, '2026-12-21 18:30:00', '2026-12-22', NULL),
(119, 1, 5, 'seed-5-23', 4700, '2026-12-22 18:30:00', '2026-12-23', NULL),
(120, 1, 5, 'seed-5-24', 4645, '2026-12-23 18:30:00', '2026-12-24', NULL),
(121, 1, 6, 'seed-6-1', 6565, '2026-11-30 18:30:00', '2026-12-01', NULL),
(122, 1, 6, 'seed-6-2', 2075, '2026-12-01 18:30:00', '2026-12-02', NULL),
(123, 1, 6, 'seed-6-3', 2252, '2026-12-02 18:30:00', '2026-12-03', NULL),
(124, 1, 6, 'seed-6-4', 3604, '2026-12-03 18:30:00', '2026-12-04', NULL),
(125, 1, 6, 'seed-6-5', 8350, '2026-12-04 18:30:00', '2026-12-05', NULL),
(126, 1, 6, 'seed-6-6', 2462, '2026-12-05 18:30:00', '2026-12-06', NULL),
(127, 1, 6, 'seed-6-7', 7711, '2026-12-06 18:30:00', '2026-12-07', NULL),
(128, 1, 6, 'seed-6-8', 2732, '2026-12-07 18:30:00', '2026-12-08', NULL),
(129, 1, 6, 'seed-6-9', 7956, '2026-12-08 18:30:00', '2026-12-09', NULL),
(130, 1, 6, 'seed-6-10', 7559, '2026-12-09 18:30:00', '2026-12-10', NULL),
(131, 1, 6, 'seed-6-11', 2802, '2026-12-10 18:30:00', '2026-12-11', NULL),
(132, 1, 6, 'seed-6-12', 1619, '2026-12-11 18:30:00', '2026-12-12', NULL),
(133, 1, 6, 'seed-6-13', 7980, '2026-12-12 18:30:00', '2026-12-13', NULL),
(134, 1, 6, 'seed-6-14', 3095, '2026-12-13 18:30:00', '2026-12-14', NULL),
(135, 1, 6, 'seed-6-15', 3052, '2026-12-14 18:30:00', '2026-12-15', NULL),
(136, 1, 6, 'seed-6-16', 2228, '2026-12-15 18:30:00', '2026-12-16', NULL),
(137, 1, 6, 'seed-6-17', 6512, '2026-12-16 18:30:00', '2026-12-17', NULL),
(138, 1, 6, 'seed-6-18', 4332, '2026-12-17 18:30:00', '2026-12-18', NULL),
(139, 1, 6, 'seed-6-19', 3107, '2026-12-18 18:30:00', '2026-12-19', NULL),
(140, 1, 6, 'seed-6-20', 7266, '2026-12-19 18:30:00', '2026-12-20', NULL),
(141, 1, 6, 'seed-6-21', 3858, '2026-12-20 18:30:00', '2026-12-21', NULL),
(142, 1, 6, 'seed-6-22', 7179, '2026-12-21 18:30:00', '2026-12-22', NULL),
(143, 1, 6, 'seed-6-23', 5131, '2026-12-22 18:30:00', '2026-12-23', NULL),
(144, 1, 6, 'seed-6-24', 7331, '2026-12-23 18:30:00', '2026-12-24', NULL),
(145, 1, 7, 'seed-7-1', 2537, '2026-11-30 18:30:00', '2026-12-01', NULL),
(146, 1, 7, 'seed-7-2', 6643, '2026-12-01 18:30:00', '2026-12-02', NULL),
(147, 1, 7, 'seed-7-3', 8356, '2026-12-02 18:30:00', '2026-12-03', NULL),
(148, 1, 7, 'seed-7-4', 6085, '2026-12-03 18:30:00', '2026-12-04', NULL),
(149, 1, 7, 'seed-7-5', 7073, '2026-12-04 18:30:00', '2026-12-05', NULL),
(150, 1, 7, 'seed-7-6', 7875, '2026-12-05 18:30:00', '2026-12-06', NULL),
(151, 1, 7, 'seed-7-7', 1961, '2026-12-06 18:30:00', '2026-12-07', NULL),
(152, 1, 7, 'seed-7-8', 4013, '2026-12-07 18:30:00', '2026-12-08', NULL),
(153, 1, 7, 'seed-7-9', 2490, '2026-12-08 18:30:00', '2026-12-09', NULL),
(154, 1, 7, 'seed-7-10', 4343, '2026-12-09 18:30:00', '2026-12-10', NULL),
(155, 1, 7, 'seed-7-11', 8438, '2026-12-10 18:30:00', '2026-12-11', NULL),
(156, 1, 7, 'seed-7-12', 1436, '2026-12-11 18:30:00', '2026-12-12', NULL),
(157, 1, 7, 'seed-7-13', 6659, '2026-12-12 18:30:00', '2026-12-13', NULL),
(158, 1, 7, 'seed-7-14', 2986, '2026-12-13 18:30:00', '2026-12-14', NULL),
(159, 1, 7, 'seed-7-15', 2232, '2026-12-14 18:30:00', '2026-12-15', NULL),
(160, 1, 7, 'seed-7-16', 4416, '2026-12-15 18:30:00', '2026-12-16', NULL),
(161, 1, 7, 'seed-7-17', 1515, '2026-12-16 18:30:00', '2026-12-17', NULL),
(162, 1, 7, 'seed-7-18', 2507, '2026-12-17 18:30:00', '2026-12-18', NULL),
(163, 1, 7, 'seed-7-19', 3196, '2026-12-18 18:30:00', '2026-12-19', NULL),
(164, 1, 7, 'seed-7-20', 3566, '2026-12-19 18:30:00', '2026-12-20', NULL),
(165, 1, 7, 'seed-7-21', 4842, '2026-12-20 18:30:00', '2026-12-21', NULL),
(166, 1, 7, 'seed-7-22', 7596, '2026-12-21 18:30:00', '2026-12-22', NULL),
(167, 1, 7, 'seed-7-23', 3156, '2026-12-22 18:30:00', '2026-12-23', NULL),
(168, 1, 7, 'seed-7-24', 7291, '2026-12-23 18:30:00', '2026-12-24', NULL),
(169, 1, 8, 'seed-8-1', 1636, '2026-11-30 18:30:00', '2026-12-01', NULL),
(170, 1, 8, 'seed-8-2', 3516, '2026-12-01 18:30:00', '2026-12-02', NULL),
(171, 1, 8, 'seed-8-3', 6979, '2026-12-02 18:30:00', '2026-12-03', NULL),
(172, 1, 8, 'seed-8-4', 8308, '2026-12-03 18:30:00', '2026-12-04', NULL),
(173, 1, 8, 'seed-8-5', 6181, '2026-12-04 18:30:00', '2026-12-05', NULL),
(174, 1, 8, 'seed-8-6', 1093, '2026-12-05 18:30:00', '2026-12-06', NULL),
(175, 1, 8, 'seed-8-7', 6630, '2026-12-06 18:30:00', '2026-12-07', NULL),
(176, 1, 8, 'seed-8-8', 3621, '2026-12-07 18:30:00', '2026-12-08', NULL),
(177, 1, 8, 'seed-8-9', 8406, '2026-12-08 18:30:00', '2026-12-09', NULL),
(178, 1, 8, 'seed-8-10', 6751, '2026-12-09 18:30:00', '2026-12-10', NULL),
(179, 1, 8, 'seed-8-11', 8495, '2026-12-10 18:30:00', '2026-12-11', NULL),
(180, 1, 8, 'seed-8-12', 7214, '2026-12-11 18:30:00', '2026-12-12', NULL),
(181, 1, 8, 'seed-8-13', 4827, '2026-12-12 18:30:00', '2026-12-13', NULL),
(182, 1, 8, 'seed-8-14', 1948, '2026-12-13 18:30:00', '2026-12-14', NULL),
(183, 1, 8, 'seed-8-15', 3893, '2026-12-14 18:30:00', '2026-12-15', NULL),
(184, 1, 8, 'seed-8-16', 5607, '2026-12-15 18:30:00', '2026-12-16', NULL),
(185, 1, 8, 'seed-8-17', 5347, '2026-12-16 18:30:00', '2026-12-17', NULL),
(186, 1, 8, 'seed-8-18', 1103, '2026-12-17 18:30:00', '2026-12-18', NULL),
(187, 1, 8, 'seed-8-19', 7630, '2026-12-18 18:30:00', '2026-12-19', NULL),
(188, 1, 8, 'seed-8-20', 6770, '2026-12-19 18:30:00', '2026-12-20', NULL),
(189, 1, 8, 'seed-8-21', 7898, '2026-12-20 18:30:00', '2026-12-21', NULL),
(190, 1, 8, 'seed-8-22', 8818, '2026-12-21 18:30:00', '2026-12-22', NULL),
(191, 1, 8, 'seed-8-23', 4352, '2026-12-22 18:30:00', '2026-12-23', NULL),
(192, 1, 8, 'seed-8-24', 8805, '2026-12-23 18:30:00', '2026-12-24', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customers_merchant_id_email_unique` (`merchant_id`,`email`),
  ADD UNIQUE KEY `customers_merchant_id_external_id_unique` (`merchant_id`,`external_id`),
  ADD KEY `customers_merchant_id_created_at_index` (`merchant_id`,`created_at`);

--
-- Indexes for table `daily_usages`
--
ALTER TABLE `daily_usages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `daily_usages_merchant_id_customer_id_usage_date_unique` (`merchant_id`,`customer_id`,`usage_date`),
  ADD KEY `daily_usages_customer_id_foreign` (`customer_id`),
  ADD KEY `daily_usages_merchant_id_usage_date_total_units_index` (`merchant_id`,`usage_date`,`total_units`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoices_subscription_id_period_start_period_end_unique` (`subscription_id`,`period_start`,`period_end`),
  ADD UNIQUE KEY `invoices_invoice_number_unique` (`invoice_number`),
  ADD KEY `invoices_customer_id_foreign` (`customer_id`),
  ADD KEY `invoices_merchant_id_period_start_index` (`merchant_id`,`period_start`);

--
-- Indexes for table `invoice_lines`
--
ALTER TABLE `invoice_lines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_lines_invoice_id_foreign` (`invoice_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `merchants`
--
ALTER TABLE `merchants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `merchants_slug_unique` (`slug`),
  ADD UNIQUE KEY `merchants_api_key_unique` (`api_key`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `plans_merchant_id_name_index` (`merchant_id`,`name`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscriptions_plan_id_foreign` (`plan_id`),
  ADD KEY `subscriptions_merchant_id_status_current_period_end_index` (`merchant_id`,`status`,`current_period_end`),
  ADD KEY `subscriptions_customer_id_status_index` (`customer_id`,`status`);

--
-- Indexes for table `subscription_plan_changes`
--
ALTER TABLE `subscription_plan_changes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscription_plan_changes_from_plan_id_foreign` (`from_plan_id`),
  ADD KEY `subscription_plan_changes_to_plan_id_foreign` (`to_plan_id`),
  ADD KEY `subscription_plan_changes_subscription_id_effective_at_index` (`subscription_id`,`effective_at`);

--
-- Indexes for table `usage_events`
--
ALTER TABLE `usage_events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usage_events_merchant_id_idempotency_key_unique` (`merchant_id`,`idempotency_key`),
  ADD KEY `usage_events_customer_id_foreign` (`customer_id`),
  ADD KEY `usage_events_merchant_id_event_date_customer_id_index` (`merchant_id`,`event_date`,`customer_id`),
  ADD KEY `usage_events_aggregated_at_id_index` (`aggregated_at`,`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `daily_usages`
--
ALTER TABLE `daily_usages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice_lines`
--
ALTER TABLE `invoice_lines`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchants`
--
ALTER TABLE `merchants`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `subscription_plan_changes`
--
ALTER TABLE `subscription_plan_changes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `usage_events`
--
ALTER TABLE `usage_events`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `daily_usages`
--
ALTER TABLE `daily_usages`
  ADD CONSTRAINT `daily_usages_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `daily_usages_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invoices_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invoices_subscription_id_foreign` FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `invoice_lines`
--
ALTER TABLE `invoice_lines`
  ADD CONSTRAINT `invoice_lines_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `plans`
--
ALTER TABLE `plans`
  ADD CONSTRAINT `plans_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `subscriptions_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `subscriptions_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `subscriptions_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `subscription_plan_changes`
--
ALTER TABLE `subscription_plan_changes`
  ADD CONSTRAINT `subscription_plan_changes_from_plan_id_foreign` FOREIGN KEY (`from_plan_id`) REFERENCES `plans` (`id`),
  ADD CONSTRAINT `subscription_plan_changes_subscription_id_foreign` FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `subscription_plan_changes_to_plan_id_foreign` FOREIGN KEY (`to_plan_id`) REFERENCES `plans` (`id`);

--
-- Constraints for table `usage_events`
--
ALTER TABLE `usage_events`
  ADD CONSTRAINT `usage_events_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `usage_events_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
