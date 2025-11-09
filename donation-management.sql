-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 09, 2025 at 08:06 AM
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
-- Database: `donation-management`
--

-- --------------------------------------------------------

--
-- Table structure for table `campaigns`
--

CREATE TABLE `campaigns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `org_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `goal_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('active','paused','closed') NOT NULL DEFAULT 'active',
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `campaigns`
--

INSERT INTO `campaigns` (`id`, `org_id`, `title`, `goal_amount`, `start_date`, `end_date`, `status`, `image`, `description`, `created_at`, `updated_at`) VALUES
(1, 1, 'rfdsgsdf', 5000.00, '2025-11-01', '2025-11-23', 'active', '1762150163_download.jpeg', 'asdfasdfasdf', '2025-10-31 22:50:39', '2025-11-03 00:09:23'),
(2, 2, 'treatment', 50000.00, '2025-11-02', '2025-11-10', 'active', '1762150212_download (1).jpeg', 'fsd gsdfgsdfg sdfg sdfgsdf', '2025-10-31 23:05:12', '2025-11-03 00:10:12'),
(3, 1, 'Flood', 100000.00, '2025-11-02', '2025-11-10', 'active', '1762408524_rsz_gettyimages-2167303154-612x612.jpg', 'null', '2025-10-31 23:10:01', '2025-11-06 00:24:02'),
(6, 2, 'Love for Old Baby', 50000.00, '2025-11-07', '2025-11-09', 'active', '1762410035_images.jpeg', '“He prayeth best, who loveth best\r\nAll things both great and small;\r\nFor the dear God who loveth us,\r\nHe made and loveth all.”', '2025-11-06 00:20:03', '2025-11-08 21:52:19'),
(7, 3, 'Tempale buid', 100000000.00, '2025-11-07', '2025-11-11', 'active', '1762660771_download (2).jpeg', '“He prayeth best, who loveth best\r\nAll things both great and small;\r\nFor the dear God who loveth us,', '2025-11-06 00:27:08', '2025-11-08 22:02:02'),
(8, 5, 'Free Education', 1000000.00, '2025-11-10', '2025-11-21', 'active', '1762661114_images (3).jpeg', 'a“He prayeth best, who loveth best All things both great and small; For the dear God who loveth us,', '2025-11-08 22:03:53', '2025-11-08 22:05:55'),
(9, 5, 'Free treatment', 1000000.00, '2025-11-10', '2025-11-21', 'active', '1762661666_download (3).jpeg', 'a', '2025-11-08 22:03:53', '2025-11-08 22:15:29'),
(10, 3, 'Food Distribution', 50000.00, '2025-11-11', '2025-11-14', 'active', '1762662004_download (4).jpeg', 'asdf', '2025-11-08 22:19:16', '2025-11-08 22:20:04'),
(11, 3, 'Vocational traininig', 200000.00, '2025-11-11', '2025-11-13', 'active', '1762662185_premium_photo-1726880460027-fab1b079b37a.jpeg', 'asdd', '2025-11-08 22:22:10', '2025-11-08 22:23:05');

-- --------------------------------------------------------

--
-- Table structure for table `donations`
--

CREATE TABLE `donations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `campaign_id` bigint(20) UNSIGNED NOT NULL,
  `donor_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `currency` varchar(10) NOT NULL DEFAULT 'USD',
  `method` varchar(255) DEFAULT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `status` enum('pending','confirmed','refunded') NOT NULL DEFAULT 'pending',
  `payment_meta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payment_meta`)),
  `receipt_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `donations`
--

INSERT INTO `donations` (`id`, `campaign_id`, `donor_id`, `amount`, `currency`, `method`, `transaction_id`, `status`, `payment_meta`, `receipt_id`, `created_at`, `updated_at`) VALUES
(7, 3, 7, 50000.00, 'BDT', 'mobile', 'sd1', 'confirmed', NULL, NULL, '2025-11-02 22:29:42', '2025-11-08 22:26:45'),
(8, 3, 8, 5000.00, 'BDT', 'mobile', 'ad5', 'confirmed', NULL, NULL, '2025-11-02 22:32:43', '2025-11-06 01:04:50'),
(12, 6, 5, 11255.00, 'BDT', 'mobile', 'adsff', 'pending', NULL, NULL, '2025-11-08 22:24:01', '2025-11-08 22:24:01'),
(16, 10, 1, 5444.00, 'BDT', 'mobile', 'adsf', 'pending', NULL, NULL, '2025-11-08 22:27:50', '2025-11-08 22:27:50'),
(17, 10, 1, 5444.00, 'BDT', 'mobile', 'adsf', 'pending', NULL, NULL, '2025-11-08 22:27:51', '2025-11-08 22:27:51'),
(18, 6, 9, 55.00, 'BDT', 'cash', 'a4', 'pending', NULL, NULL, '2025-11-08 22:43:29', '2025-11-08 22:43:29'),
(19, 6, 9, 55.00, 'BDT', 'cash', 'a4', 'pending', NULL, NULL, '2025-11-08 22:43:29', '2025-11-08 22:43:29');

-- --------------------------------------------------------

--
-- Table structure for table `donors`
--

CREATE TABLE `donors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `type` enum('individual','organization') NOT NULL DEFAULT 'individual',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `donors`
--

INSERT INTO `donors` (`id`, `name`, `email`, `phone`, `type`, `created_at`, `updated_at`) VALUES
(1, 'world Health 6', 'hasan@gmail.com', '13', 'organization', '2025-10-31 22:06:43', '2025-10-31 22:13:13'),
(4, 'sadfa', 'hasan1@gmail.com', 'asdf', 'organization', '2025-10-31 22:08:51', '2025-10-31 22:08:51'),
(5, 'kamal', 'kamal@yahoo.com', '445', 'individual', '2025-11-02 21:57:07', '2025-11-02 21:57:07'),
(7, 'tanvir', 'tanvir@gmail.com', '123', 'individual', '2025-11-02 22:29:41', '2025-11-02 22:29:41'),
(8, 'akib', 'akib@gmail.com', '234', 'individual', '2025-11-02 22:32:43', '2025-11-02 22:32:43'),
(9, 'kaies', 'kaies@gmail.com', '122', 'individual', '2025-11-08 22:43:29', '2025-11-08 22:43:29');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_10_28_034019_create_organizations_table', 2),
(6, '2025_10_28_034804_create_campaigns_table', 2),
(7, '2025_10_28_034834_create_donors_table', 2),
(8, '2025_10_28_034904_create_donations_table', 2),
(10, '2025_11_02_065132_add_column_to_campaigns', 3);

-- --------------------------------------------------------

--
-- Table structure for table `organizations`
--

CREATE TABLE `organizations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `tax_id` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organizations`
--

INSERT INTO `organizations` (`id`, `name`, `tax_id`, `address`, `created_at`, `updated_at`) VALUES
(1, 'Org 4', NULL, 'chattogram', '2025-10-31 21:40:09', '2025-10-31 23:52:07'),
(2, 'Ahsania mission', NULL, 'Dhaka', '2025-10-31 23:03:08', '2025-10-31 23:03:08'),
(3, 'REd Crisent', NULL, 'Dhaka', '2025-10-31 23:04:00', '2025-10-31 23:04:00'),
(5, 'world Health 6', NULL, 'Dhaka', '2025-11-06 01:04:24', '2025-11-06 01:04:24');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 5, 'kamal-AuthToken', '65be5549d77a8343b5202c88d0246dc334c453326c9087bb5a1a6840774ffd22', '[\"*\"]', NULL, NULL, '2025-10-27 00:06:46', '2025-10-27 00:06:46'),
(2, 'App\\Models\\User', 5, 'kamal-AuthToken', '34dc80cec99823291d2e352725531675328a0dd3b7daf7273a21dbad824fc097', '[\"*\"]', NULL, NULL, '2025-10-27 00:07:40', '2025-10-27 00:07:40'),
(3, 'App\\Models\\User', 5, 'kamal-AuthToken', '35b0c6a3cd114d638ac9ffd5442b9729fac94c5b17e8d0ed8ab41519022d7d63', '[\"*\"]', NULL, NULL, '2025-10-27 00:07:54', '2025-10-27 00:07:54'),
(4, 'App\\Models\\User', 5, 'kamal-AuthToken', '5768e8d6da6b47f522b6539525280fc476e7a81eaf1e3f8e36238504b9249297', '[\"*\"]', NULL, NULL, '2025-10-27 00:08:28', '2025-10-27 00:08:28'),
(5, 'App\\Models\\User', 6, 'nayeem-AuthToken', '237b266220ad66905796eb390cf8f83c9bf582e3856488c36901fb7f1e6f39e6', '[\"*\"]', NULL, NULL, '2025-10-27 00:11:06', '2025-10-27 00:11:06'),
(6, 'App\\Models\\User', 1, 'hasan-AuthToken', '414567d78eef576561d15048d0baba0dbef2f6dc99cd7b0ed36a27ab69b6e555', '[\"*\"]', NULL, NULL, '2025-10-28 23:43:42', '2025-10-28 23:43:42'),
(7, 'App\\Models\\User', 1, 'hasan-AuthToken', 'f1286bbebc012608a709bdc7d9f129b2bb7a530102275dcff0644c2205651ce7', '[\"*\"]', NULL, NULL, '2025-10-29 00:58:47', '2025-10-29 00:58:47'),
(8, 'App\\Models\\User', 1, 'hasan-AuthToken', '5c5a3725d4924d821cce9adc718a29966c1a06fad6a38e40803af11d6a5d4ed9', '[\"*\"]', NULL, NULL, '2025-10-31 21:37:28', '2025-10-31 21:37:28'),
(9, 'App\\Models\\User', 1, 'hasan-AuthToken', '898008ae391f497cb55044561d8e6450f56b341d03c7b2e47ff17451dd13c0ae', '[\"*\"]', NULL, NULL, '2025-11-01 21:04:55', '2025-11-01 21:04:55'),
(10, 'App\\Models\\User', 1, 'hasan-AuthToken', 'd4974bf6b5e495c37bd3ee26c234dcb7c9e6d02338fa4dd56788790b5afec067', '[\"*\"]', NULL, NULL, '2025-11-02 22:00:33', '2025-11-02 22:00:33'),
(11, 'App\\Models\\User', 1, 'hasan-AuthToken', '772c770c67e2bbc5600ced10f559a12477dc006f8c05f4195f8618088f99c1b9', '[\"*\"]', NULL, NULL, '2025-11-05 23:25:39', '2025-11-05 23:25:39'),
(12, 'App\\Models\\User', 2, 'kamal-AuthToken', 'a29d65f1487feab11eef519f33fae1448f7e63fca2f226bc2105bb3b1831c593', '[\"*\"]', NULL, NULL, '2025-11-08 21:38:49', '2025-11-08 21:38:49');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'hasan', 'hasan@gmail.com', NULL, '$2y$12$iqRAjAK/oGjwEULFKUWaQ.Bi545xoHoaS.NuNF/jc/KoNhoGO8pva', NULL, '2025-10-26 23:06:36', '2025-10-26 23:06:36'),
(2, 'kamal', 'kamal@yahoo.com', NULL, '$2y$12$7SILerPB2.oAwcgJCjTA0.kCsvJ1CbcieBWIgOs0tYz1L/oxXfxUO', NULL, '2025-10-27 00:02:35', '2025-10-27 00:02:35'),
(3, 'kamal', 'kamal@gmail.com', NULL, '$2y$12$gJwcD0sn12SbbyMe4af0O.jODKbnY2uL0qEPRl.zNCsT2VG5z.j9S', NULL, '2025-10-27 00:03:10', '2025-10-27 00:03:10'),
(4, 'kamal', 'jamal@gmail.com', NULL, '$2y$12$8LecPd7kyWnhJcs/TRK0SOw8AHmktrMyv5vLvKcDcdBFQTnyao2fa', NULL, '2025-10-27 00:03:43', '2025-10-27 00:03:43'),
(5, 'kamal', 'jamal1@gmail.com', NULL, '$2y$12$buvifIL4k1okxa1vvZVbF.gtC8JtGbqKB1yDPQO3ywMszk9mBnHFu', NULL, '2025-10-27 00:06:39', '2025-10-27 00:06:39'),
(6, 'nayeem', 'nayeem@gmail.com', NULL, '$2y$12$p3E1Vfd/Jd2EtsKyvQeoBed0fZs7.mVEh68BygPZ3o7uiO7BPmSW6', NULL, '2025-10-27 00:10:35', '2025-10-27 00:10:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `campaigns`
--
ALTER TABLE `campaigns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `campaigns_org_id_foreign` (`org_id`);

--
-- Indexes for table `donations`
--
ALTER TABLE `donations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `donations_campaign_id_foreign` (`campaign_id`),
  ADD KEY `donations_donor_id_foreign` (`donor_id`);

--
-- Indexes for table `donors`
--
ALTER TABLE `donors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `donors_email_unique` (`email`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `organizations`
--
ALTER TABLE `organizations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `campaigns`
--
ALTER TABLE `campaigns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `donations`
--
ALTER TABLE `donations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `donors`
--
ALTER TABLE `donors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `organizations`
--
ALTER TABLE `organizations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `campaigns`
--
ALTER TABLE `campaigns`
  ADD CONSTRAINT `campaigns_org_id_foreign` FOREIGN KEY (`org_id`) REFERENCES `organizations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `donations`
--
ALTER TABLE `donations`
  ADD CONSTRAINT `donations_campaign_id_foreign` FOREIGN KEY (`campaign_id`) REFERENCES `campaigns` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `donations_donor_id_foreign` FOREIGN KEY (`donor_id`) REFERENCES `donors` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
