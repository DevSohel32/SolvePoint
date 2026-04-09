-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 28, 2026 at 11:42 AM
-- Server version: 8.0.45-0ubuntu0.24.04.1
-- PHP Version: 8.5.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `handypro`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biography` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `biography`, `photo`, `password`, `token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', NULL, 'admin_1774697529.jpg', '$2y$12$MC4vcrnQgxy9U3i.8vi8Ney0/8XzXUHv9mdiW5oROSR1zx/KFQIT6', '', '2026-03-17 23:17:29', '2026-03-28 05:32:09');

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
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint UNSIGNED NOT NULL,
  `post_id` int NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `email` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint UNSIGNED NOT NULL,
  `question` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `question`, `answer`, `created_at`, `updated_at`) VALUES
(15, 'What construction services do you provide ?', 'We provide a wide range of professional construction services designed to meet residential, commercial, and industrial needs. Our services include building construction, structural design, renovation, remodeling, and interior finishing. We also offer project planning, site preparation, foundation work, and quality material sourcing to ensure long-lasting results.', '2026-01-31 10:23:09', '2026-01-31 10:26:39'),
(16, 'Do you handle both small and large projects ?', 'Yes, we handle both small and large construction projects with the same level of professionalism and care. Whether it is a minor renovation, a small residential build, or a large-scale commercial or industrial project, our experienced team is fully equipped to manage it efficiently. We tailor our approach based on the size, scope, and budget of each project to ensure quality results, timely completion.', '2026-01-31 10:23:28', '2026-01-31 10:27:06'),
(17, 'How long does a construction project take ?', 'The duration of a construction project depends on several factors, including the size, complexity, design requirements, and site conditions. Small projects such as renovations or repairs may take a few weeks, while medium-sized residential or commercial projects can take several months. Large or complex developments may take a year or more.', '2026-01-31 10:23:47', '2026-01-31 10:27:35'),
(18, 'Do you provide a cost estimate before starting?', 'Yes, we provide a detailed and transparent cost estimate before starting any construction project. After assessing your requirements, project scope, and design specifications, our team prepares an itemized estimate covering materials, labor, and other expenses. This ensures you have a clear understanding of the total cost upfront, with no hidden charges.', '2026-01-31 10:24:04', '2026-01-31 10:28:04'),
(19, 'Are your engineers and workers qualified?', 'Yes, all our engineers, project managers, and construction workers are fully qualified and experienced in their respective fields. Our team includes certified professionals who follow industry standards, safety regulations, and best practices to ensure high-quality workmanship. We regularly train our staff on the latest construction techniques, materials, and safety protocols.', '2026-01-31 10:24:21', '2026-01-31 10:28:37'),
(20, 'Do you help with design and planning?', 'Yes, we provide comprehensive design and planning support for all construction projects. Our team works closely with clients to understand their vision, requirements, and budget. We offer architectural design, structural planning, project scheduling, and material selection to ensure every aspect of the project is carefully organized. By integrating design and planning from the start.', '2026-01-31 10:24:36', '2026-01-31 10:29:38'),
(21, 'What materials do you use?', 'We use only high-quality, durable, and industry-approved construction materials to ensure long-lasting results. This includes premium cement, steel, bricks, concrete, timber, and finishing materials that meet safety and quality standards. We carefully select materials based on project requirements, structural needs, and client preferences. Using reliable materials helps enhance the strength.', '2026-01-31 10:24:51', '2026-01-31 10:30:05'),
(22, 'Is safety maintained on the construction site?', 'Absolutely. Safety is our top priority on every construction site. We strictly follow industry safety standards and regulations to protect workers, clients, and visitors. Our team conducts regular safety audits, provides proper training, and ensures that all equipment and materials are handled correctly. Personal protective equipment (PPE) is mandatory, and emergency procedures are clearly established.', '2026-01-31 10:25:10', '2026-01-31 10:31:38');

-- --------------------------------------------------------

--
-- Table structure for table `features`
--

CREATE TABLE `features` (
  `id` bigint UNSIGNED NOT NULL,
  `icon_code` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `features`
--

INSERT INTO `features` (`id`, `icon_code`, `name`, `content`, `created_at`, `updated_at`) VALUES
(1, '<svg width=\"80\" height=\"80\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"#3A9480\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\">\r\n  <path d=\"M19 14c1.49 0 2.5-1.01 2.5-2.5S20.49 9 19 9s-2.5 1.01-2.5 2.5c0 .62.2 1.19.55 1.65L14 16l-3-3-4 4\"></path>\r\n</svg>', 'Expertise & Building', 'Years of industry experience and a team of certified construction  ensure that every project is delivered with outstanding results.', '2025-10-27 06:20:52', '2026-01-31 07:55:54'),
(3, '<svg width=\"80\" height=\"80\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"#3A9480\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\">\r\n  <path d=\"M20.42 4.58a5.4 5.4 0 0 0-7.63 0L12 5.38l-.79-.8a5.4 5.4 0 0 0-7.63 7.63L12 20.59l8.42-8.38a5.4 5.4 0 0 0 0-7.63z\"></path>\r\n  <path d=\"M12 13v.01\"></path>\r\n  <path d=\"M18 10h.01\"></path>\r\n  <path d=\"M6 10h.01\"></path>\r\n</svg>', 'Client-Focused', 'We prioritize understanding every client’s unique project needs and goals to deliver personalized construction solutions.', '2025-10-27 06:22:08', '2026-01-31 07:51:26'),
(5, '<svg width=\"80\" height=\"80\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"#3A9480\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\">\r\n  <path d=\"M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2\"></path>\r\n  <circle cx=\"9\" cy=\"7\" r=\"4\"></circle>\r\n  <path d=\"M22 21v-2a4 4 0 0 0-3-3.87\"></path>\r\n  <path d=\"M16 3.13a4 4 0 0 1 0 7.75\"></path>\r\n</svg>', 'Collaborative Building', 'Our multidisciplinary team and a engineers, architects construction specialists brings diverse expertise to deliver seamless project.', '2026-01-31 07:50:15', '2026-01-31 07:58:22'),
(6, '<svg width=\"80\" height=\"80\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"#3A9480\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\">\r\n  <circle cx=\"12\" cy=\"12\" r=\"3\"></circle>\r\n  <path d=\"M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z\"></path>\r\n</svg>', 'Innovative  Solutions', 'Creative thinking and analytical insight help us design forward-looking strategies that adapt to changing project.', '2026-01-31 07:54:58', '2026-01-31 07:57:45');

-- --------------------------------------------------------

--
-- Table structure for table `handyman_categories`
--

CREATE TABLE `handyman_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `handyman_categories`
--

INSERT INTO `handyman_categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Air Conditioning', 'air-conditioning', '2026-03-28 00:25:26', '2026-03-28 00:26:00'),
(2, 'Electrical', 'electrical', '2026-03-28 00:27:01', '2026-03-28 00:27:01'),
(3, 'Plumbing', 'plumbing', '2026-03-28 00:27:24', '2026-03-28 00:27:24');

-- --------------------------------------------------------

--
-- Table structure for table `handymen`
--

CREATE TABLE `handymen` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rate_per_hour` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `biography` text COLLATE utf8mb4_unicode_ci,
  `experience_details` text COLLATE utf8mb4_unicode_ci,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `age` int DEFAULT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `year_of_experience` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `project_completed` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `service_details` text COLLATE utf8mb4_unicode_ci,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `facebook` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkedin` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `instagram` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `youtube` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_title` text COLLATE utf8mb4_unicode_ci,
  `seo_meta_description` text COLLATE utf8mb4_unicode_ci,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0=pending, 1=active, 2=suspended',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `handymen`
--

INSERT INTO `handymen` (`id`, `name`, `email`, `password`, `photo`, `phone`, `rate_per_hour`, `biography`, `experience_details`, `address`, `age`, `category_id`, `year_of_experience`, `project_completed`, `service_details`, `website`, `facebook`, `linkedin`, `twitter`, `instagram`, `youtube`, `seo_title`, `seo_meta_description`, `token`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Engr. Tanvir Ahmed', 'sarah.ahmed@gmail.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'team_member_1769854818.png', '111-222-4444', NULL, 'Engr. Tanvir Ahmed is a dedicated Project Engineer with over 8 years of experience in managing construction projects from planning to completion. He is responsible for coordinating between architects, contractors, and site teams to ensure smooth project execution. Tanvir has strong skills in scheduling, cost control, and progress reporting. \r\n\r\nHe is well-versed in reading drawings and resolving on-site technical issues quickly. His problem-solving mindset helps minimize delays and reduce project risks. Tanvir always focuses on quality workmanship and follows industry best practices. He is passionate about teamwork and believes clear communication is the key to successful construction projects.', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '#', '#', '#', '#', NULL, 'Engr. Tanvir Ahmed', 'Engr. Tanvir Ahmed', NULL, 1, '2025-10-27 00:56:47', '2026-01-31 05:16:08'),
(3, 'Engr. Sazzad Rahman', 'michael.Lee@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'team_member_1769856871.png', '111-222-5555', NULL, 'Engr. Sazzad Rahman is a skilled Structural Engineer with expertise in reinforced concrete and steel structure design. He has more than 7 years of experience in analyzing and designing safe, economical, and sustainable structures. Sazzad works closely with architects and construction teams to ensure structural integrity and compliance with building codes.\r\n\r\n He uses modern engineering software to perform accurate calculations and simulations. His attention to detail helps prevent structural issues and improves long-term building performance. Sazzad is committed to safety and always prioritizes structural reliability. He continuously learns new design methods to deliver innovative engineering solutions.', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '#', '#', '#', '#', NULL, 'Engr. Sazzad Rahman', 'Engr. Sazzad Rahman', NULL, 1, '2025-10-27 00:57:42', '2026-01-31 05:16:59'),
(4, 'Engr. Rakibul Islam', 'davidKhan@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'team_member_1769856945.png', '111-222-6666', NULL, 'Engr. Rakibul Islam is an experienced Site Engineer with strong hands-on knowledge of on-site construction activities. He supervises daily work, manages labor, and ensures materials are used correctly according to drawings and specifications. With over 6 years of field experience, Rakibul is skilled in solving site-related challenges efficiently.\r\n\r\n He closely monitors work quality, safety procedures, and project progress. His ability to coordinate with contractors and suppliers helps maintain smooth site operations. Rakibul believes that disciplined site management is essential for timely project completion. His dedication and practical approach make him a valuable asset to the construction team.', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '#', '#', '#', '#', NULL, 'Engr. Rakibul Islam', 'Engr. Rakibul Islam', NULL, 1, '2025-10-27 04:29:34', '2026-01-31 05:17:43'),
(5, 'Engr. Mahmudul Hasan', 'alex.martinez@gmail.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'team_member_1769856897.png', '111-222-7777', NULL, 'Engr. Mahmudul Hasan serves as a Quality Control Engineer with a strong focus on maintaining construction standards and material quality. He has over 5 years of experience in inspecting construction work and testing materials such as concrete and steel. Mahmudul ensures that all activities comply with approved specifications, drawings, and safety regulations. \r\n\r\nHe prepares quality reports and works closely with site and project engineers to correct any issues. His systematic inspection process helps reduce rework and ensures long-lasting structures. Mahmudul believes quality is the foundation of trust and project success.', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '#', '#', '#', '#', NULL, 'Engr. Mahmudul Hasan', 'Engr. Mahmudul Hasan', NULL, 1, '2025-10-27 04:30:50', '2026-01-31 05:18:52'),
(6, 'Engr. Naim Uddin', 'danielthomas@gmail.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'team_member_1769856996.png', '111-222-8888', NULL, 'Engr. Naim Uddin is a detail-oriented Planning and Billing Engineer with expertise in project scheduling, quantity estimation, and cost analysis. He has more than 6 years of experience in preparing work schedules, progress reports, and client bills. Naim uses modern planning tools to track project performance and support management decisions. \r\n\r\nHis accurate quantity take-offs help control project costs and avoid budget overruns. He works closely with site and accounts teams to ensure transparent financial reporting. Naim believes proper planning is the backbone of successful construction projects.', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, '#', '#', '#', '#', NULL, 'Engr. Naim Uddin', 'Engr. Naim Uddin', NULL, 1, '2025-10-27 04:31:46', '2026-01-31 05:19:40');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Home', 'Show', NULL, '2026-01-31 23:21:16'),
(2, 'About', 'Show', NULL, '2026-01-31 23:21:16'),
(3, 'Services', 'Show', NULL, '2026-01-31 23:21:16'),
(4, 'FAQ', 'Show', NULL, '2026-01-31 23:21:16'),
(5, 'Projects', 'Show', NULL, '2026-01-31 23:21:16'),
(6, 'Handymen', 'Show', NULL, '2026-01-31 23:21:16'),
(7, 'Pricing', 'Show', NULL, '2026-01-31 23:21:16'),
(8, 'Photo Gallery', 'Show', NULL, '2026-01-31 23:21:16'),
(9, 'Video Gallery', 'Show', NULL, '2026-01-31 23:21:16'),
(10, 'Blog', 'Show', NULL, '2026-01-31 23:21:16'),
(11, 'Contact', 'Show', NULL, '2026-01-31 23:21:16'),
(12, 'Booking', 'Show', NULL, '2026-01-31 23:21:16'),
(13, 'Terms', 'Show', NULL, '2026-01-31 23:21:16'),
(14, 'Privacy', 'Show', NULL, '2026-01-31 23:21:16');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_04_18_114235_create_admins_table', 1),
(5, '2025_10_19_054554_create_testimonials_table', 1),
(6, '2025_10_19_095734_create_faqs_table', 1),
(7, '2025_10_19_101703_create_photos_table', 1),
(8, '2025_10_19_110424_create_videos_table', 1),
(9, '2025_10_19_112350_create_posts_table', 1),
(10, '2025_10_21_092343_create_subscribers_table', 1),
(11, '2025_10_23_005328_create_settings_table', 1),
(12, '2025_10_27_105244_create_services_table', 1),
(13, '2025_10_27_121019_create_features_table', 1),
(14, '2025_10_27_173834_create_sliders_table', 1),
(15, '2025_10_28_000848_create_post_categories_table', 1),
(16, '2025_10_28_043551_create_page_items_table', 1),
(17, '2025_10_29_064210_create_counter_items_table', 1),
(18, '2025_10_29_071545_create_packages_table', 1),
(19, '2025_10_29_084405_create_package_features_table', 1),
(20, '2025_10_30_041838_create_comments_table', 1),
(21, '2025_10_30_042013_create_replies_table', 1),
(22, '2025_10_31_153938_create_menus_table', 1),
(23, '2026_01_04_103534_create_team_members_table', 1),
(24, '2026_01_04_121625_create_projects_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` bigint UNSIGNED NOT NULL,
  `photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `price` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `billing_cycle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `button_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`id`, `photo`, `price`, `billing_cycle`, `name`, `description`, `button_text`, `created_at`, `updated_at`) VALUES
(1, 'package_1769878524.png', '2,500', 'One-time', 'Basic Build', 'Entry-level construction package for small projects or renovations.', 'Get Started', '2025-10-29 01:46:21', '2026-01-31 10:55:24'),
(2, 'package_1769878609.png', '5,000', 'One-time', 'Standard Build', 'Ideal for medium projects with full project management support.', 'Book Now', '2025-10-29 01:52:41', '2026-01-31 10:56:49'),
(3, 'package_1769878719.png', '10,000', 'One-time', 'Premium Build', 'In-depth diagnostic services including blood panels, imaging, and specialist consultations for early detection and management of chronic conditions.', 'Book Now', '2025-10-29 01:53:16', '2026-01-31 10:58:39'),
(5, 'package_1769878807.png', '450', 'Monthly', 'Maintenance Plan', 'Ongoing maintenance and preventive checks for existing structures.', 'Subscribe Now', '2026-01-04 11:11:02', '2026-01-31 11:00:07'),
(6, 'package_1769878894.png', '4,500', 'One-time', 'Renovation Package', 'Renovation and remodeling services for homes and offices.', 'Renovate Now', '2026-01-04 11:15:13', '2026-01-31 11:01:34'),
(7, 'package_1769878976.png', '200', 'Hourly', 'Consultation Plan', 'Expert construction consulting, planning, and project advisory services.', 'Consult Now', '2026-01-04 11:25:33', '2026-01-31 11:02:56');

-- --------------------------------------------------------

--
-- Table structure for table `package_features`
--

CREATE TABLE `package_features` (
  `id` bigint UNSIGNED NOT NULL,
  `package_id` bigint UNSIGNED NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_available` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `package_features`
--

INSERT INTO `package_features` (`id`, `package_id`, `name`, `is_available`, `created_at`, `updated_at`) VALUES
(29, 5, 'Heart & blood vessel check', 'Yes', '2026-01-04 11:11:27', '2026-01-04 11:11:27'),
(30, 5, 'Bone density scan', 'No', '2026-01-04 11:11:37', '2026-01-04 11:11:37'),
(31, 5, 'Diabetes & cholesterol screening', 'Yes', '2026-01-04 11:11:49', '2026-01-04 11:11:49'),
(32, 5, 'Team Member consultation & report', 'Yes', '2026-01-04 11:12:01', '2026-01-04 11:12:01'),
(46, 1, 'Site inspection & survey', 'Yes', '2026-01-31 10:44:26', '2026-01-31 10:44:26'),
(47, 1, 'Material quality check', 'No', '2026-01-31 10:44:37', '2026-01-31 10:44:37'),
(48, 1, 'Basic project planning', 'Yes', '2026-01-31 10:44:45', '2026-01-31 10:44:45'),
(49, 1, 'Project manager consultation', 'Yes', '2026-01-31 10:44:56', '2026-01-31 10:44:56'),
(50, 2, 'Site inspection & survey', 'Yes', '2026-01-31 10:47:01', '2026-01-31 10:47:01'),
(51, 2, 'Structural integrity check', 'Yes', '2026-01-31 10:47:12', '2026-01-31 10:47:12'),
(52, 2, 'Material & resource planning', 'No', '2026-01-31 10:47:23', '2026-01-31 10:47:23'),
(53, 2, 'Project manager consultation', 'Yes', '2026-01-31 10:47:31', '2026-01-31 10:47:31'),
(54, 3, 'Structural design & survey', 'Yes', '2026-01-31 10:47:59', '2026-01-31 10:47:59'),
(55, 3, 'Material quality & testing', 'Yes', '2026-01-31 10:48:08', '2026-01-31 10:48:08'),
(56, 3, 'Workflow & timeline check', 'Yes', '2026-01-31 10:48:15', '2026-01-31 10:48:15'),
(57, 3, 'Project manager consultation', 'Yes', '2026-01-31 10:48:23', '2026-01-31 10:48:23'),
(62, 6, 'Structural assessment survey', 'Yes', '2026-01-31 10:50:08', '2026-01-31 10:50:08'),
(63, 6, 'Material quality & upgrade', 'Yes', '2026-01-31 10:50:15', '2026-01-31 10:50:15'),
(64, 6, 'Design & layout planning', 'Yes', '2026-01-31 10:50:22', '2026-01-31 10:50:22'),
(65, 6, 'Project manager consultation', 'Yes', '2026-01-31 10:50:28', '2026-01-31 10:50:28'),
(66, 7, 'Site analysis & survey', 'Yes', '2026-01-31 10:50:47', '2026-01-31 10:50:47'),
(67, 7, 'Risk & workflow assessment', 'Yes', '2026-01-31 10:50:54', '2026-01-31 10:50:54'),
(68, 7, 'Material & process review', 'Yes', '2026-01-31 10:51:01', '2026-01-31 10:51:01'),
(69, 7, 'Project manager consultation', 'Yes', '2026-01-31 10:51:08', '2026-01-31 10:51:08');

-- --------------------------------------------------------

--
-- Table structure for table `page_items`
--

CREATE TABLE `page_items` (
  `id` bigint UNSIGNED NOT NULL,
  `home_about_subheading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_about_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_about_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_about_list_items` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_about_phone` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_about_photo1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_about_photo2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_about_button_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_about_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_feature_subheading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_feature_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_feature_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_handymen_subheading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_handymen_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_handymen_total` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_handymen_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_service_subheading` text COLLATE utf8mb4_unicode_ci,
  `home_service_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_service_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `home_testimonial_subheading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_testimonial_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_testimonial_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_blog_subheading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_blog_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_blog_total` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_blog_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `home_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_about_subheading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_about_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_about_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_about_list_items` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_about_phone` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_about_photo1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_about_photo2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_about_button_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_about_button_link` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_about_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_handymen_subheading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_handymen_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_handymen_total` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_handymen_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `about_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `services_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `services_per_page` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `services_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `services_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `service_widget_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `service_widget_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `service_widget_button_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `projects_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `projects_per_page` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `projects_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `projects_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `project_widget_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `project_widget_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `project_widget_button_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `project_cta_subheading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `project_cta_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `project_cta_button_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `project_cta_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `handymen_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `handymen_per_page` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `handymen_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `handymen_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `faq_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `faq_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `faq_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `pricing_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `pricing_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `pricing_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `photo_gallery_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `photo_gallery_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `photo_gallery_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_form_subheading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_form_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_form_button_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_map_code` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_map_photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_map_phone_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_map_phone` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_map_email_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_map_email` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_map_address_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_map_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_map_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `contact_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_per_page` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_category_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_category_per_page` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_category_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_category_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_tag_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_tag_per_page` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_tag_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_tag_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_search_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_search_per_page` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_search_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_search_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_detail_tag_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_detail_share_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_detail_author_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_detail_comment_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_sidebar_search_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_sidebar_category_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_sidebar_recent_post_total` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_sidebar_recent_post_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `blog_sidebar_tag_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `terms_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `terms_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `terms_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `terms_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `privacy_page_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `privacy_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `privacy_seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `privacy_seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_items`
--

INSERT INTO `page_items` (`id`, `home_about_subheading`, `home_about_heading`, `home_about_text`, `home_about_list_items`, `home_about_phone`, `home_about_photo1`, `home_about_photo2`, `home_about_button_text`, `home_about_status`, `home_feature_subheading`, `home_feature_heading`, `home_feature_status`, `home_handymen_subheading`, `home_handymen_heading`, `home_handymen_total`, `home_handymen_status`, `home_service_subheading`, `home_service_heading`, `home_service_status`, `home_testimonial_subheading`, `home_testimonial_heading`, `home_testimonial_status`, `home_blog_subheading`, `home_blog_heading`, `home_blog_total`, `home_blog_status`, `home_seo_title`, `home_seo_meta_description`, `about_page_title`, `about_about_subheading`, `about_about_heading`, `about_about_text`, `about_about_list_items`, `about_about_phone`, `about_about_photo1`, `about_about_photo2`, `about_about_button_text`, `about_about_button_link`, `about_about_status`, `about_handymen_subheading`, `about_handymen_heading`, `about_handymen_total`, `about_handymen_status`, `about_seo_title`, `about_seo_meta_description`, `services_page_title`, `services_per_page`, `services_seo_title`, `services_seo_meta_description`, `service_widget_title`, `service_widget_text`, `service_widget_button_text`, `projects_page_title`, `projects_per_page`, `projects_seo_title`, `projects_seo_meta_description`, `project_widget_title`, `project_widget_text`, `project_widget_button_text`, `project_cta_subheading`, `project_cta_heading`, `project_cta_button_text`, `project_cta_status`, `handymen_page_title`, `handymen_per_page`, `handymen_seo_title`, `handymen_seo_meta_description`, `faq_page_title`, `faq_seo_title`, `faq_seo_meta_description`, `pricing_page_title`, `pricing_seo_title`, `pricing_seo_meta_description`, `photo_gallery_page_title`, `photo_gallery_seo_title`, `photo_gallery_seo_meta_description`, `contact_page_title`, `contact_form_subheading`, `contact_form_heading`, `contact_form_button_text`, `contact_map_code`, `contact_map_photo`, `contact_map_phone_title`, `contact_map_phone`, `contact_map_email_title`, `contact_map_email`, `contact_map_address_title`, `contact_map_address`, `contact_map_status`, `contact_seo_title`, `contact_seo_meta_description`, `blog_page_title`, `blog_per_page`, `blog_seo_title`, `blog_seo_meta_description`, `blog_category_page_title`, `blog_category_per_page`, `blog_category_seo_title`, `blog_category_seo_meta_description`, `blog_tag_page_title`, `blog_tag_per_page`, `blog_tag_seo_title`, `blog_tag_seo_meta_description`, `blog_search_page_title`, `blog_search_per_page`, `blog_search_seo_title`, `blog_search_seo_meta_description`, `blog_detail_tag_status`, `blog_detail_share_status`, `blog_detail_author_status`, `blog_detail_comment_status`, `blog_sidebar_search_status`, `blog_sidebar_category_status`, `blog_sidebar_recent_post_total`, `blog_sidebar_recent_post_status`, `blog_sidebar_tag_status`, `terms_page_title`, `terms_content`, `terms_seo_title`, `terms_seo_meta_description`, `privacy_page_title`, `privacy_content`, `privacy_seo_title`, `privacy_seo_meta_description`, `created_at`, `updated_at`) VALUES
(1, 'Compassionate Care, Professional Insights', 'We’re Trusted\r\nProfessional Medical \r\nConsultancy', 'Our medical consultancy stands as a trusted partner in healthcare, providing expert guidance and innovative solutions to hospitals, clinics, and healthcare organizations. With a Team Member of experienced professionals, we deliver strategic insights that help medical institutions achieve excellence in patient care and operational efficiency.', '<li>Stay flexible and responsive to evolving healthcare needs and patient demands.</li>\r\n<li>Empower healthcare Team Members through training, knowledge sharing, and fostering a culture of continuous improvement.</li>', '+525-3756-1523', 'home_about_photo1_1769885423.png', 'home_about_photo2_1769852698.png', 'Book a Consultation', 'Show', 'Our Features', 'Why Trust HandyPro', 'Show', 'Team Members', 'Our Construction Professionals', '4', 'Show', 'Our Services', 'We are always here to serve', 'Show', 'Project Testimonials', 'Hear From Our Clients\r\nAbout Arefindigital', 'Show', 'Recent Posts', 'Latest News & Updates', '3', 'Show', 'Construction, Engineering and Project Management Website CMS', 'Construction, Engineering and Project Management Website CMS', 'About Us', 'Quality Craftsmanship, Professional Expertise', 'We’re Trusted\r\nProfessional Construction\r\nConsultancy', 'Our construction consultancy stands as a trusted partner in the building industry, providing expert guidance and innovative solutions to developers, contractors, and construction organizations. With a team of experienced professionals, we deliver strategic insights that help construction projects achieve excellence in quality, safety, and operational efficiency.', '<li>Remain flexible and adaptive to swiftly respond to changing project demands and client requirements.</li>\r\n<li>Empower clients through knowledge sharing, skill development, and fostering a culture of independence.</li>', '+525-3756-1523', 'about_about_photo1_1769852127.png', 'about_about_photo2_1769852487.png', 'Make An Appointment', NULL, 'Show', 'Handyman', 'Our Dedicated People', '3', 'Show', 'About Page', 'About Page', 'Services', '6', 'Services', 'Services', 'Have any Questions? \r\nCall us Today!', 'Bichir sand dab chimaera glowlight danio bombay duck.', 'Contact Us', 'Projects', '6', 'Projects', 'Projects', 'Have any Questions? \r\nCall us Today!', 'Chimaera  a deep-sea fish, sometimes called ghost shark', 'Contact Us', 'About Amazing Company', 'Do You Have Similar Service \r\nRequirements?', 'Contact With Us', 'Show', 'Handymen\'s', '6', 'Handyman\'s', 'Handymen\'s', 'FAQ (Frequently Asked Questions)', 'FAQ', 'FAQ', 'Pricing', 'Pricing', 'Pricing', 'Photo Gallery', 'Photo Gallery', 'Photo Gallery', 'Contact', 'Get In Touch', 'Needs Help? Let’s Get in Touch', 'Send Message', '<iframe src=\"https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d48409.69813174607!2d-74.05163325136718!3d40.68264649999998!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x89c25bae694479a3%3A0xb9949385da52e69e!2sBarclays%20Center!5e0!3m2!1sen!2sbd!4v1684309529719!5m2!1sen!2sbd\" style=\"border:0;\" allowfullscreen=\"\" loading=\"lazy\" referrerpolicy=\"no-referrer-when-downgrade\"></iframe>', 'contact_map_photo_1769870617.png', 'Call Us 24/7', '+584 (25) 21453', 'Make a Quote', 'info@example.com', 'Service Station', '25 Hilton Street, Aus.', 'Show', 'Contact', 'Contact', 'Blog', '6', 'Blog', 'Blog', 'Category:', '6', 'Category', 'Category', 'Tag:', '6', 'Tag', 'Tag', 'Search By:', '6', 'Search', 'Search', 'Show', 'Show', 'Show', 'Show', 'Show', 'Show', '3', 'Show', 'Show', 'Terms of Use', '<h2>Heading Item</h2>\r\n<p>Omnes virtute ceteros est at, sale equidem eos ne. Ei eam populo iisque maluisset, id docendi dissentias mel, an impetus antiopam deterruisset nam. Dicat argumentum nec te, eu debitis tincidunt neglegentur vix. An nec sensibus appellantur. Mei postea periculis no, nihil copiosae rationibus eu per. Vis timeam admodum ne. Mea ea vide suavitate. An invenire iracundia vim.</p>\r\n<h3>Heading Item</h3>\r\n<p>Duo ne labore tamquam. Nam aeterno lobortis dissentias eu, eu virtute definiebas deterruisset vix. Commune scribentur ne vis. Et novum cetero facilisi eos, eam at minim dictas definitiones, ius bonorum vocibus ceteros ex. Per ad zril percipit platonem, mea euripidis vituperatoribus cu, admodum consulatu an vix. Nec et eleifend intellegam. Quo paulo veritus id. Nec docendi disputationi ea, has tale eius feugait ei. Posse tamquam efficiantur ut eum.</p>\r\n<h4>Heading Item</h4>\r\n<p>Eum minim exerci tincidunt at. Et cum doming scaevola. Viris dicunt eum ut. Usu ad numquam pertinacia, vel ad labore diceret laboramus. Luptatum intellegat ex mea, et sed modus quaerendum dissentiet, sea virtute principes complectitur ad. Eum vidit putant ea, cum quis autem ea. Est equidem mnesarchum ullamcorper te, qui rebum decore vituperata no, et laudem populo quo. Nec ut forensibus instructior. Clita philosophia comprehensam in mea, invidunt interesset disputando vim cu. Sint dicunt habemus in eam. Nam et oblique aliquid eligendi, summo clita quidam no quo.</p>\r\n<h5>Heading Item</h5>\r\n<p>Ut elit accusata vix, ei libris possit alienum qui. Labores suavitate ea duo, at pro everti corpora. Ut mucius vidisse prodesset mea. Ut quaeque reprehendunt nec, everti discere pericula cum ut. Nec an mazim melius singulis, at cum facer option. Sale fabulas adipisci ei sit, vel in unum pericula accusamus. Vel nonumy laoreet lobortis in, stet necessitatibus ei eum. Te malis dolorum mnesarchum sed. Et dicam iriure interesset cum, cum impedit efficiendi eu.</p>\r\n<h6>Heading Item</h6>\r\n<p>In ius nostrud legendos, debitis facilisi oportere qui at. Te eripuit qualisque definitionem vis, oratio aeterno neglegentur id nam, iudico splendide te nam. Te melius sensibus vis. Ea mea veri evertitur deterruisset, quas prima adhuc cum cu. Esse nusquam dissentiet est ei, commune partiendo tincidunt ne est. Appetere necessitatibus an per, usu omittantur philosophia in. Pri id omnium contentiones, oblique eligendi et eos, idque laoreet in mei. Dicunt verterem mea et. Usu id iriure appareat omittantur. Te impetus nostrud eam.</p>', 'Terms of Use', 'Terms of Use', 'Privacy Policy', '<h2>Heading Item</h2>\r\n<p>Omnes virtute ceteros est at, sale equidem eos ne. Ei eam populo iisque maluisset, id docendi dissentias mel, an impetus antiopam deterruisset nam. Dicat argumentum nec te, eu debitis tincidunt neglegentur vix. An nec sensibus appellantur. Mei postea periculis no, nihil copiosae rationibus eu per. Vis timeam admodum ne. Mea ea vide suavitate. An invenire iracundia vim.</p>\r\n<h3>Heading Item</h3>\r\n<p>Duo ne labore tamquam. Nam aeterno lobortis dissentias eu, eu virtute definiebas deterruisset vix. Commune scribentur ne vis. Et novum cetero facilisi eos, eam at minim dictas definitiones, ius bonorum vocibus ceteros ex. Per ad zril percipit platonem, mea euripidis vituperatoribus cu, admodum consulatu an vix. Nec et eleifend intellegam. Quo paulo veritus id. Nec docendi disputationi ea, has tale eius feugait ei. Posse tamquam efficiantur ut eum.</p>\r\n<h4>Heading Item</h4>\r\n<p>Eum minim exerci tincidunt at. Et cum doming scaevola. Viris dicunt eum ut. Usu ad numquam pertinacia, vel ad labore diceret laboramus. Luptatum intellegat ex mea, et sed modus quaerendum dissentiet, sea virtute principes complectitur ad. Eum vidit putant ea, cum quis autem ea. Est equidem mnesarchum ullamcorper te, qui rebum decore vituperata no, et laudem populo quo. Nec ut forensibus instructior. Clita philosophia comprehensam in mea, invidunt interesset disputando vim cu. Sint dicunt habemus in eam. Nam et oblique aliquid eligendi, summo clita quidam no quo.</p>\r\n<h5>Heading Item</h5>\r\n<p>Ut elit accusata vix, ei libris possit alienum qui. Labores suavitate ea duo, at pro everti corpora. Ut mucius vidisse prodesset mea. Ut quaeque reprehendunt nec, everti discere pericula cum ut. Nec an mazim melius singulis, at cum facer option. Sale fabulas adipisci ei sit, vel in unum pericula accusamus. Vel nonumy laoreet lobortis in, stet necessitatibus ei eum. Te malis dolorum mnesarchum sed. Et dicam iriure interesset cum, cum impedit efficiendi eu.</p>\r\n<h6>Heading Item</h6>\r\n<p>In ius nostrud legendos, debitis facilisi oportere qui at. Te eripuit qualisque definitionem vis, oratio aeterno neglegentur id nam, iudico splendide te nam. Te melius sensibus vis. Ea mea veri evertitur deterruisset, quas prima adhuc cum cu. Esse nusquam dissentiet est ei, commune partiendo tincidunt ne est. Appetere necessitatibus an per, usu omittantur philosophia in. Pri id omnium contentiones, oblique eligendi et eos, idque laoreet in mei. Dicunt verterem mea et. Usu id iriure appareat omittantur. Te impetus nostrud eam.</p>', 'Privacy Policy', 'Privacy Policy', NULL, '2026-03-18 00:19:01');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `photos`
--

CREATE TABLE `photos` (
  `id` bigint UNSIGNED NOT NULL,
  `photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `caption` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `photos`
--

INSERT INTO `photos` (`id`, `photo`, `caption`, `created_at`, `updated_at`) VALUES
(13, 'photo_1769871363.png', 'Modern Architecture Planning', '2026-01-31 08:56:03', '2026-01-31 12:56:27'),
(14, 'photo_1769871509.png', 'Professional Consultation', '2026-01-31 08:58:29', '2026-01-31 12:56:47'),
(15, 'photo_1769871589.png', 'Site Supervision', '2026-01-31 08:59:49', '2026-01-31 12:57:34'),
(17, 'photo_1769884424.png', 'Precision Engineering', '2026-01-31 12:33:44', '2026-01-31 12:57:45'),
(18, 'photo_1769884496.png', 'Steel Structure Inspection', '2026-01-31 12:34:56', '2026-01-31 12:58:04'),
(19, 'photo_1769884575.png', 'Collaborative Design', '2026-01-31 12:36:15', '2026-01-31 12:58:25'),
(20, 'photo_1769884635.png', 'Quality Craftsmanship', '2026-01-31 12:37:15', '2026-01-31 12:58:39'),
(21, 'photo_1769884744.png', 'Teamwork on Site', '2026-01-31 12:39:04', '2026-01-31 12:58:53'),
(22, 'photo_1769885001.png', 'Strategic Planning', '2026-01-31 12:43:21', '2026-01-31 12:59:07');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint UNSIGNED NOT NULL,
  `post_category_id` bigint UNSIGNED DEFAULT NULL,
  `photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `slug` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `short_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tags` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `post_category_id`, `photo`, `title`, `slug`, `short_description`, `description`, `tags`, `seo_title`, `seo_meta_description`, `created_at`, `updated_at`) VALUES
(9, 1, 'post_1769863210.png', 'Top 10 Construction Technology Trends Shaping 2026', 'top-10-construction-technology-trends-shaping-2026', 'The ubiquitous digital infrastructure, AI, and renewables from the future of technology in construction have arrived! We are now operating in an architecture, engineering, and construction (AEC) sector where technology separates the men from the boys, so to speak – the digital trends in construction suggest that implementing future-ready software will be the great growth.', '<p data-start=\"288\" data-end=\"666\">The ubiquitous digital infrastructure, AI, and renewables from the future of technology in construction have arrived! We are now operating in an architecture, engineering, and construction (AEC) sector where technology separates the men from the boys, so to speak – the digital trends in construction suggest that implementing future-ready software will be the great growth enabler this year and beyond.</p>\r\n<p data-start=\"668\" data-end=\"850\">Digital construction technologies like Building Information Modeling (BIM) have lost their novelty status. We’ll get better at using them and other new construction technology, maturing in our adoption as we respond to the complex needs of a modern landscape. Having examined the 2026 construction industry trends, we now turn our attention to the new trends in construction technology pushing efficiency, sustainability, and innovation across the sector. Let’s begin.</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"852\" data-end=\"1248\">Precision and collaboration – and any software solution that empowers both – will be key to performance. Digital connection throughout a construction project lifecycle ties it all together, providing visibility across the various stages and relationships, informing smart decision-making.</p>', 'Modern Construction Techniques,Construction 2026,Building Innovations,Construction Technology,Sustainable Construction,Project Management,Architecture Trends', 'Top 10 Construction Technology Trends Shaping 2026', 'The ubiquitous digital infrastructure, AI, and renewables from the future of technology in construction have arrived! We are now operating in an architecture, engineering, and construction (AEC) sector where technology separates the men from the boys, so to speak – the digital trends in construction suggest that implementing future-ready software will be the great growth enabler this year and beyond.', '2026-01-31 06:22:14', '2026-01-31 07:40:35'),
(10, 1, 'post_1769863558.png', 'How to Plan a Successful Residential Construction Project', 'how-to-plan-a-successful-residential-construction-project', 'This early stage involves careful planning. It includes setting a timeline for the work and estimating costs.Think of it as the behind-the-scenes work that makes the actual construction go smoothly. Good construction project planning means putting in all the right steps for efficiency, minimized risk, and budget control. Without a solid construction project plan you risk delays, budget blowouts', '<p data-start=\"288\" data-end=\"666\">This is where the detailed planning occurs. It involves breaking the project down into smaller tasks and defining the project timeline, required resources (resource planning) and budget.This stage also includes risk assessment where potential risks and challenges are identified and a risk management plan is developed. This stage is crucial for setting realistic expectations and ensuring the project is well structured and organized.</p>\r\n<p data-start=\"668\" data-end=\"850\">Make sure you understand the client’s needs, project goals and all technical specs. Engage with stakeholders early and often to get all requirements documented correctly. This ties in with a construction project planning checklist. Overspending is a common problem in construction. Create a comprehensive and realistic budget that includes all costs, including contingencies. Working with a qualified quantity surveyor or cost consultant is a must.A well defined and achievable project schedule is critical. Consider task dependencies, resource availability and external factors that could impact the construction project timeline. Use construction scheduling software to help with this</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"852\" data-end=\"1248\">The success of any construction project depends on the expertise of the project team. Choose people with the right skills, experience and track record. Every project stakeholder\'s experience supports the build in one way or another.Make sure you have all the necessary resources, labor, materials, equipment and technology. Collaborate with suppliers and vendors early to ensure timely availability and best pricing. This is a key part of construction resource planning.Compliance with all relevant laws, regulations and industry standards is non negotiable. Research and understand these requirements to avoid legal issues, fines and delays. Understanding Building code is an important part of work to keep construction activity flowing</p>', 'Residential,Project Planning,Construction Tips,Budgeting,Timeline,Home Building,Contractor Advice', 'How to Plan a Successful Residential Construction Project', 'This early stage involves careful planning. It includes setting a timeline for the work and estimating costs.Think of it as the behind-the-scenes work that makes the actual construction go smoothly. Good construction project planning means putting in all the right steps for efficiency, minimized risk, and budget control. Without a solid construction project plan you risk delays, budget blowouts and a final result that’s short of the mark.', '2026-01-31 06:45:58', '2026-01-31 07:39:35'),
(11, 2, 'post_1769864355.png', 'Key Safety Precautions Every Construction Site Needs to Follow', 'key-safety-precautions-every-construction-site-needs-to-follow', 'Construction site accidents can have serious consequences. Injuries and deaths affect workers and their families. These incidents also create financial burdens for companies. Accidents can cause project delays, increase costs due to medical expenses and workers’ compensation claims, and even lead to legal issues. Other than the financial consequences accidents.', '<p data-start=\"288\" data-end=\"666\">Construction sites contain moving machinery, hazardous materials, and high-stakes projects.Without proper safety precautions, they can also be ticking time bombs for accidents, delays, and compliance nightmares.But here’s the good news: it’s easy to prevent risks. All you need is a solid plan, the right training, and a team of safety professionals keeping things in check.Here’s everything you need to know to keep your construction site safer.Before jumping into the list, let’s reiterate the importance of safety precautions in a construction site.</p>\r\n<p data-start=\"668\" data-end=\"850\">On-site safety professionals identify and mitigate hazards in a construction site. This reduces the risk of accidents and injuries. These professionals also ensure compliance with all relevant OSHA regulations, so you won’t have to face legal penalties.Safety professionals also encourage a strong safety culture to improve worker morale and reduce disruptions caused by accidents. This reduces downtime which increases productivity and lowers overall project costs.Menotti Enterprise offers safety services to support construction companies in New York City:</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"852\" data-end=\"1248\">Safety should be the top priority on every construction site in New York City. By taking the right safety precautions, companies can reduce the risk of accidents and injuries. This includes preventing falls, using scaffolds safely, and taking precautions in excavations.Every construction site should have a safety plan in place, and regular inspections should be conducted to identify and address any potential hazards.Partner with a safety consulting firm like Menotti Enterprise; we can help you create a safer work environment.\r\nSafety precautions in a construction site are also good for business. By investing in safety, construction companies can create a safer work environment, protect their workers, and achieve greater success.\r\n</p>', 'Safety,Construction Site,Compliance,Regulations,Worker Safety,Best Practices,Construction Tips', 'Key Safety Precautions Every Construction Site Needs to Follow', 'Key Safety Precautions Every Construction Site Needs to Follow', '2026-01-31 06:56:39', '2026-01-31 07:39:12'),
(12, 2, 'post_1769865191.png', 'How Technology is Transforming the Construction Industry', 'how-technology-is-transforming-the-construction-industry', 'The Industrial Revolution completely transformed construction. It gained massive popularity as a profession as well as scientific breakthroughs led to expansive alternatives of building materials. Almost a century later, the Bessemer Process revolutionized steel production, making materials more affordable. Steel, combined with advancements in equipment, allowed engineers .', '<p data-start=\"288\" data-end=\"666\">Depending on how you define construction, it may be older than modern humans. The oldest evidence of a hominin structure is 1.8 million years old. Construction as we know it, producing large buildings and roads, dates to Mesopotamia 6,000 years ago, where bricks were the primary building material.</p>\r\n<p data-start=\"668\" data-end=\"850\">The Industrial Revolution completely transformed construction. It gained massive popularity as a profession as well as scientific breakthroughs led to expansive alternatives of building materials. Almost a century later, the Bessemer Process revolutionized steel production, making materials more affordable. Steel, combined with advancements in equipment, allowed engineers to design taller buildings than ever before. Until recently, many job sites looked the same as in the 1980s. </p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"852\" data-end=\"1248\">Thanks to technology, we’re seeing a massive increase in job site efficiency by optimizing labor usage and performing basic tasks. With technology, land is surveyed faster, problems are detected earlier, and scheduling is easier. This leads to smoother operations and greatly reduces the chance of delays, ultimately speeding up project timelines.Another area that has seen improvement is the quality of construction. Robots and 3D printing both offer greater precision and consistency with construction tasks, while laser-based tools ensure accurate measurements. These technologies work together to reduce errors, enhance the durability of structures, and elevate overall construction standards.</p>', 'Construction Tech,Innovation,Smart Buildings,Automation,Digital Tools,Industry Trends', 'How Technology is Transforming the Construction Industry', 'How Technology is Transforming the Construction Industry', '2026-01-31 07:13:11', '2026-01-31 07:14:32'),
(13, 3, 'post_1769865814.png', 'Step-by-Step Guide to Renovating Efficiently', 'step-by-step-guide-to-renovating-efficiently', 'Begin with a room-by-room walkthrough to identify areas that need attention. Look for both visible and hidden issues. For example, outdated spaces or rooms that no longer serve their purpose could be prime candidates for renovation. Pay close attention to structural elements - check for cracks in walls or ceilings, uneven floors, or water damage near windows and doors.', '<p data-start=\"288\" data-end=\"666\">Once you’ve completed your inspection, revisit your renovation goals. Prioritize the updates that align most closely with those objectives, starting with any safety or structural concerns. Focusing on high-impact improvements first will help you make smarter decisions and stick to your budget.Creating a realistic budget is crucial for any renovation project. Without a clear financial plan, you might face delays or even unplanned debt. A well-thought-out budget ensures you can make smart choices about materials, labor, and the overall scope of your project while avoiding surprises.\r\nA good budget considers both obvious and hidden expenses. While materials and labor often take up the largest portion, additional costs - like permits, temporary housing, or delays - can quickly add to the total.</p>\r\n<p data-start=\"668\" data-end=\"850\">Once you understand the importance of budgeting, the next step is researching local renovation costs. Expenses can vary widely depending on your location, labor rates, material availability, and local building codes. Online tools like those from HomeAdvisor, Angi, or Remodeling Magazine can give you a breakdown of costs tailored to your project type and region.\r\n\r\nFor more specific insights, visit local home improvement stores like Home Depot or Lowe’s. Staff there can provide up-to-date pricing on materials and even tips on seasonal sales or price trends. Talking to neighbors who’ve recently done similar renovations can also offer valuable information about costs and any unexpected challenges they encountered.</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"852\" data-end=\"1248\">Reaching out to local contractors for initial estimates is another smart move. Most reputable contractors provide free consultations, which can give you an idea of labor costs and potential project hurdles. This groundwork will help you build a more accurate and thorough budget.To avoid financial surprises, your budget should cover every potential expense - not just the obvious ones. While labor and materials are the primary costs, don’t forget about permits, inspections, and other fees. Permit costs can vary, so check with your local building department to get accurate figures. Some projects may also require additional services, like architectural plans or engineering reports, which can add to your total.</p>', 'Renovation,Home Improvement,Construction Tips,Project Planning,Budgeting,Contractors', 'Step-by-Step Guide to Renovating Your Home Efficiently', 'Step-by-Step Guide to Renovating Your Home Efficiently', '2026-01-31 07:23:34', '2026-01-31 08:00:07'),
(14, 3, 'post_1769866335.png', 'Building a Commercial Complex From Scratch', 'building-a-commercial-complex-from-scratch', 'With society’s everchanging taste in aesthetic preferences, architects must ensure that projects are not only built to withstand years of weathering, but also boast a timeless yet contemporary appeal. The architectural design must be supplemented by building products that offer the durability, sustainability, and innovation to maintain premier performance.', '<p data-start=\"288\" data-end=\"666\">At approximately 180,000 square feet, Kingsland Junction is the largest QuickPanel® Systems project in North America to date. Kingsland Junction is a five-building multi-family property in Calgary boasting retail, commercial, and rental residences. With a substantial emphasis on rental properties, the project team selected QuickPanel® Systems to allow for maintenance-free upkeep.Near the Heritage LRT Station by Macleod Trail in south Calgary, ARFAi envisioned the aesthetic being appropriate for an urban environment, quoting “we wanted to do something a bit higher tech.” With an eye for a flat roof and cantilevered eyebrows, Principal Architect Fritz believed QuickPanel® Systems responded perfectly to the vision.</p>\r\n<p data-start=\"668\" data-end=\"850\">During the initial consultation phase, Trico Communities wanted to ensure the exterior colors were able to match that of their logo. By utilizing QuickPanel® Systems’ patented ColorMatch® technology, the panels were a direct reflection of Trico Communities’ red and blue logo. On the Kingsland Junction project, the QuickPanel® Systems used are Alucoil® with a durable PVDF Kynar® finish. Principal Architect Fritz proves delighted when reviewing the outcome: “It’s nice when the outcome exceeds expectations. To have something that is impervious, beautiful, and will stand the test of time—it’s exciting.” Elaborating further, Principal Architect Fritz believes “You can’t quantify ethereal success.</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"852\" data-end=\"1248\">Initially introduced to QuickPanel® Systems by Wayne Chiu and Wes Reinheller of Trico Communities, ARFAi sought to use a product that would carry a long warranty on the durability and finish of material. DCORE Project Solutions Inc.—a company with a longstanding relationship with Trico Communities—recommended changing from cementitious panels to QuickPanel® Systems: a change that would allow for increased durability, and faster and easier installation. “The fit, finish, durability, and outcome is phenomenal,” states Principal Architect Fritz. “QuickPanel® Systems responded perfectly to the vision for something higher-tech—something more contemporary.</p>', 'Case Study,Commercial Construction,Project Management,Architecture,Engineering,Building,Success Story', 'Case Study: Building a Commercial Complex From Scratch', 'Case Study: Building a Commercial Complex From Scratch', '2026-01-31 07:32:15', '2026-01-31 07:59:37'),
(15, 4, 'post_1769866620.png', 'Common Mistakes to Avoid in Construction Projects', 'common-mistakes-to-avoid-in-construction-projects', 'Robotics and automated processes continue to reduce the frequency of errors in construction, but many common problems can never be fully eliminated. Construction mistakes can have serious consequences, with just one miscalculation potentially leading to financial, safety, legal, and schedule issues that put projects in jeopardy.', '<p data-start=\"288\" data-end=\"666\">In this blog post, we review ten common types of errors in construction, and the best ways to avoid them. We also provide some useful suggestions for managing these mistakes by creating a culture of continuous improvement.Mistakes have always been an accepted part of every construction project, but as buildings and budgets grow larger and timelines get tighter, the margins for error get smaller. The common mistakes we have highlighted include avoidable issues that occur early in the conceptual or preconstruction phase, and problems that are experienced throughout the project lifespan.\r\n\r\n</p>\r\n<p data-start=\"668\" data-end=\"850\">An inaccurate construction cost estimation process is one of the most serious mistakes, since it can lead to cost overruns, contract disputes, and dissatisfied clients when expectations do not align with reality. A lack of timely and complete design, material, and labor information is one leading cause of inaccurate estimates, and manual quantity takeoff methods can also lead to errors as the information is transferred from drawings to spreadsheets. Even when the right tools and practices are in place, shifting market conditions can render estimates obsolete if they are not continuously reviewed.</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"852\" data-end=\"1248\">Despite the best intentions of project managers, contractors, architects, and other team members, over 85% of large-scale construction projects are still delivered late. This reveals the common problem of overly aggressive schedules that are caused by a combination of pressure from clients, poor resource management, and failure to plan for unexpected events and changes. Unrealistic schedules can create excitement at the beginning of the project that is overshadowed by disappointment at the end.</p>', 'Construction Mistakes,Project Management,Planning,Budgeting,Contractors,Best Practices', 'Common Mistakes to Avoid in Construction Projects', 'Common Mistakes to Avoid in Construction Projects', '2026-01-31 07:37:00', '2026-01-31 07:40:53');

-- --------------------------------------------------------

--
-- Table structure for table `post_categories`
--

CREATE TABLE `post_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `post_categories`
--

INSERT INTO `post_categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Design Efficiency', 'design-efficiency', '2026-03-28 02:44:08', '2026-03-28 02:44:08'),
(2, 'Home Repairs', 'home-repairs', '2026-03-28 02:44:16', '2026-03-28 02:44:16'),
(3, 'Home Tips', 'home-tips', '2026-03-28 02:44:27', '2026-03-28 02:44:27'),
(4, 'Washing', 'washing', '2026-03-28 02:44:35', '2026-03-28 02:44:35');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` bigint UNSIGNED NOT NULL,
  `photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `slug` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `short_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `project_date` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `client` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `location` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `website` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `phone` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `quote_person` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `quote_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `seo_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `seo_meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `photo`, `title`, `slug`, `short_description`, `description`, `project_date`, `client`, `location`, `website`, `phone`, `quote_person`, `quote_text`, `seo_title`, `seo_meta_description`, `created_at`, `updated_at`) VALUES
(1, 'project_1769886483.png', 'Urban Skyline Residency', 'urban-skyline-residency', 'Modern multi-story residential complex designed for premium city living with luxury amenities.', '<p data-start=\"101\" data-end=\"534\">Our clinic specializes in heart and cardiovascular health, providing comprehensive care for patients of all ages. We focus on the prevention, diagnosis, and treatment of heart-related conditions, ensuring that every patient receives personalized attention tailored to their unique cardiovascular needs. From routine check-ups to advanced cardiac care, our Team Member is dedicated to promoting long-term heart wellness.</p>\r\n<p data-start=\"101\" data-end=\"534\">We offer a wide range of services, including diagnostic tests such as ECG, echocardiograms, stress tests, and advanced imaging techniques to detect and monitor heart conditions. Our experienced cardiologists use the latest medical technologies and evidence-based practices to accurately assess cardiovascular health and develop effective treatment plans.</p>\r\n<p data-start=\"913\" data-end=\"1281\">Beyond treatment, we emphasize education and lifestyle management as key components of heart health. Patients receive guidance on diet, exercise, and stress management to reduce risk factors and improve overall cardiovascular function. Our preventive approach helps patients maintain optimal heart health and avoid complications before they arise.</p>', '2026-01-05', 'John Doe Clinic', 'Berlin, Germany', 'https://www.silverline101.com', '122-222-8888', 'Jonathan Wells', '\"BUILDING MORE THAN JUST HOMES; WE’RE BUILDING THE FUTURE OF CITY LIVING.\"', 'Urban Skyline Residency', 'Urban Skyline Residency', '2025-10-19 21:41:15', '2026-01-31 13:35:07'),
(2, 'project_1769886600.png', 'Evergreen Heights', 'evergreen-heights', 'Sustainable eco-friendly housing project integrating green spaces with contemporary architecture.', '<p data-start=\"115\" data-end=\"601\">A neurologist is a medical specialist dedicated to the study, diagnosis, and treatment of disorders affecting the brain, spinal cord, and nervous system. These professionals play a crucial role in identifying complex neurological conditions that can significantly impact a person&rsquo;s quality of life. Their work involves careful evaluation of symptoms such as headaches, seizures, memory problems, and movement difficulties, which may indicate underlying brain or nervous system issues.</p>\r\n<p data-start=\"603\" data-end=\"1042\">Diagnosis is a critical part of a neurologist&rsquo;s practice. Using a combination of patient history, physical examinations, and advanced diagnostic tools like MRI, CT scans, EEG, and blood tests, neurologists can pinpoint the root causes of neurological symptoms. This process requires precision and expertise, as many brain disorders present with overlapping or subtle signs that can easily be misinterpreted without specialized knowledge.</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"1044\" data-end=\"1535\">Once a diagnosis is made, treatment plans are carefully tailored to each patient&rsquo;s specific condition and needs. Treatment may involve medication to manage symptoms, surgical interventions for certain brain or spinal conditions, and rehabilitation therapies such as physical, occupational, or speech therapy. Neurologists often work in collaboration with other healthcare professionals, including neurosurgeons, psychologists, and rehabilitation specialists, to provide comprehensive care.</p>', '2026-01-05', 'BrainCare Ltd', 'Kuala Lumpur, Malaysia', 'https://www.novatech101.com', '122-222-8844', 'Emily Sanchez', '\"WHERE MODERN ARCHITECTURE MEETS THE SERENITY OF NATURE.\"', 'Evergreen Heights', 'Evergreen Heights', '2025-10-19 21:44:05', '2026-01-31 13:35:24'),
(3, 'project_1769886855.png', 'Blue Water Estate', 'blue-water-estate', 'Exclusive waterfront development featuring serene designs and advanced structural engineering.', '<p data-start=\"111\" data-end=\"549\">Comprehensive care for infants, children, and teens ensures that every stage of a child&rsquo;s growth is supported with expert medical guidance. From the earliest days of life, pediatric care focuses on preventive measures, routine checkups, and vaccinations to safeguard health and promote optimal development. Early identification of potential health issues allows for timely interventions, giving children the best possible start in life.</p>\r\n<p data-start=\"551\" data-end=\"1005\">As children grow, their physical, emotional, and cognitive needs evolve. Comprehensive pediatric care addresses not only common illnesses but also developmental milestones, nutrition, and behavioral guidance. Regular screenings and consultations with specialists help monitor growth patterns and ensure that children meet key health benchmarks. Families receive personalized advice and support to foster healthy habits and prevent future complications.</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"1007\" data-end=\"1457\">For teens, comprehensive care takes on added importance as they navigate the challenges of adolescence. Pediatric care for this age group emphasizes mental health, sexual and reproductive health, and risk prevention, including guidance on nutrition, exercise, and safe lifestyle choices. Open communication with healthcare providers ensures that teenagers feel supported and informed, helping them make responsible decisions about their well-being.</p>', '2026-01-05', 'KidsFirst', 'New York, USA', 'https://www.crestpoint101.com', '122-222-8111', 'Ethan Roy', '\"DESIGNING TRANQUIL SPACES THAT FLOW WITH THE RHYTHM OF LIFE.\"', 'Blue Water Estate', 'Blue Water Estate', '2025-10-19 21:44:58', '2026-01-31 13:35:36'),
(4, 'project_1769886968.png', 'Golden Arch Business Hub', 'golden-arch-business-hub', 'State-of-the-art commercial plaza featuring flexible office spaces and modern business facilities.', '<p data-start=\"168\" data-end=\"557\">Specializing in musculoskeletal care, this service focuses on diagnosing, managing, and treating a wide range of conditions affecting the muscles, bones, joints, and connective tissues. From chronic pain and postural issues to acute injuries, patients receive personalized care aimed at restoring mobility, reducing discomfort, and improving overall physical function.</p>\r\n<p data-start=\"168\" data-end=\"557\">Whether it&rsquo;s a sports-related injury, work-related strain, or age-related degeneration, treatments are designed to address the root cause of the problem, not just the symptoms. Utilizing a combination of physical therapy, manual techniques, exercise programs, and modern rehabilitation methods, the approach ensures long-term recovery and prevents recurring issues.</p>\r\n<p data-start=\"947\" data-end=\"1326\">Patient-centered care is at the heart of every treatment plan. Each session is tailored to the individual&rsquo;s needs, taking into account their lifestyle, activity level, and personal goals. This holistic approach ensures that recovery is effective, safe, and sustainable, helping patients regain strength, flexibility, and confidence in their daily activities.</p>', '2026-01-05', 'OrthoPro', 'Sydney, Australia', 'https://www.bluewave101.com', '122-224-1277', 'Olivia Karim', '\"A FOUNDATION FOR SUCCESS AND A GATEWAY TO PROFESSIONAL EXCELLENCE.\"', 'Golden Arch Business Hub', 'Golden Arch Business Hub', '2025-10-19 21:45:40', '2026-01-31 13:35:53'),
(5, 'project_1769887158.png', 'Heritage Square Restoration', 'dermatology', 'Historic building renovation project focusing on structural strengthening and architectural preservation.', '<p data-start=\"108\" data-end=\"483\">Healthy, radiant skin is essential at every stage of life. From young adults dealing with acne and early signs of aging to older individuals seeking to maintain firmness and glow, proper skin care lays the foundation for confidence and overall well-being. Tailored treatments and preventive measures can address specific skin concerns while promoting long-term skin health.</p>\r\n<p data-start=\"485\" data-end=\"893\">Modern cosmetic treatments offer safe and effective solutions for a wide range of skin issues. Procedures such as chemical peels, microdermabrasion, laser therapy, and non-invasive anti-aging treatments help reduce blemishes, improve texture, and restore natural luminosity. These interventions are designed to complement daily skincare routines, ensuring results that are both noticeable and long-lasting.</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"895\" data-end=\"1324\">Skin health is not just about appearance&mdash;it reflects lifestyle, diet, and overall wellness. Regular consultations with skincare professionals allow individuals of all ages to receive personalized recommendations, from hydrating therapies for dry skin to targeted treatments for hyperpigmentation or fine lines. Combining expert guidance with consistent at-home care can significantly enhance the skin&rsquo;s resilience and vitality.</p>', '2026-01-05', 'SkinClinic', 'Toronto, Canada', 'https://www.vertex101.com', '343-232-1112', 'Lucas Bennett', '\"PRESERVING THE PAST WHILE ENGINEERING THE COMFORT OF THE FUTURE.\"', 'Heritage Square Restoration', 'Heritage Square Restoration', '2025-10-19 21:46:36', '2026-01-31 13:36:05'),
(6, 'project_1769887279.png', 'Skyview Luxury Villas', 'skyview-luxury-villas', 'High-end private villa project featuring custom interiors and panoramic architectural views.', '<p data-start=\"145\" data-end=\"586\">Our medical imaging project offers a comprehensive range of diagnostic services, including X-rays, CT scans, MRI, and advanced imaging tests. Equipped with state-of-the-art technology, we ensure accurate and timely imaging to support the diagnosis and treatment of a wide variety of medical conditions. Our Team Member of skilled radiologists and technicians are dedicated to providing high-quality care with precision and attention to detail.</p>\r\n<p data-start=\"588\" data-end=\"931\">X-ray imaging is one of the most commonly used diagnostic tools in our facility. It allows for a quick and non-invasive assessment of bones, joints, and certain soft tissues. Whether it&rsquo;s for detecting fractures, monitoring healing, or screening for specific conditions, our X-ray services are designed to deliver clear and reliable results.</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"933\" data-end=\"1313\">CT (Computed Tomography) scans provide detailed cross-sectional images of the body, enabling Team Members to see internal organs, blood vessels, and tissues with remarkable clarity. Our advanced CT technology ensures minimal radiation exposure while producing highly detailed images, aiding in the accurate diagnosis of conditions ranging from injuries to complex internal disorders.</p>', 'January 23, 2025', 'MedScan Ltd', 'London, United Kingdom', 'https://www.summit101.com', '122-342-1255', 'Daniel Crawford', '\"REDEFINING LUXURY THROUGH PRECISION, ELEGANCE, AND A VIEW FROM THE TOP.\"', 'Skyview Luxury Villas', 'Skyview Luxury Villas', '2025-10-19 21:47:11', '2026-01-31 13:36:20'),
(7, 'project_1769887592.png', 'Apex Industrial Park', 'apex-industrial-park', 'Heavy-duty industrial facility constructed for maximum durability and operational efficiency.', '<p data-start=\"121\" data-end=\"600\">Our center is dedicated to providing comprehensive mental health care designed to support individuals through life&rsquo;s challenges. We understand that mental well-being is just as important as physical health, and we are committed to creating a safe, non-judgmental environment where every individual feels heard and understood. Whether you are facing stress, anxiety, depression, or other emotional struggles, our Team Member is here to guide you toward a healthier, more balanced life.</p>\r\n<p data-start=\"602\" data-end=\"989\">Our counseling services are tailored to meet the unique needs of each client. We focus on helping individuals explore their thoughts and emotions, identify patterns, and develop effective coping strategies. Through one-on-one sessions or group counseling, clients gain insights and practical tools that empower them to overcome difficulties and improve their overall mental resilience.</p>\r\n<p>&nbsp;</p>\r\n<p data-start=\"991\" data-end=\"1431\">Therapy at our center is grounded in evidence-based approaches delivered by trained professionals. From cognitive-behavioral therapy (CBT) to mindfulness-based techniques, we utilize proven methods to help clients address the root causes of their challenges. Our therapists work collaboratively with clients to set achievable goals, track progress, and foster personal growth, ensuring that every session is meaningful and transformative.</p>', 'January 23, 2025', 'Atlas Trading Group', 'Dubai, UAE', 'https://www.atlas101.com', '122-342-5535', 'Ariana Mendez', '\"STRENGTH, STABILITY, AND THE STRUCTURAL BACKBONE OF MODERN INDUSTRY.\"', 'Apex Industrial Park', 'Apex Industrial Park', '2025-10-19 21:47:57', '2026-01-31 13:36:36');

-- --------------------------------------------------------

--
-- Table structure for table `replies`
--

CREATE TABLE `replies` (
  `id` bigint UNSIGNED NOT NULL,
  `comment_id` int NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `email` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `reply` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `user_type` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` bigint UNSIGNED NOT NULL,
  `service_category_id` bigint UNSIGNED DEFAULT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` text COLLATE utf8mb4_unicode_ci,
  `slug` text COLLATE utf8mb4_unicode_ci,
  `short_description` text COLLATE utf8mb4_unicode_ci,
  `description` text COLLATE utf8mb4_unicode_ci,
  `icon_code` text COLLATE utf8mb4_unicode_ci,
  `phone` text COLLATE utf8mb4_unicode_ci,
  `seo_title` text COLLATE utf8mb4_unicode_ci,
  `seo_meta_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `service_categories`
--

CREATE TABLE `service_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('wRnucIhlyDXssXD192mQcKpdo19yegi4aIKb9J5Y', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiM2dRVDhCc2NLZkV4ZENJNllkQUZEbGNRUDNicmdIb0F1UVU5VTVVYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDc6Imh0dHBzOi8vaGFuZHlwcm8udGVzdC9hZG1pbi9wb3N0LWNhdGVnb3J5L2luZGV4IjtzOjU6InJvdXRlIjtzOjI1OiJhZG1pbl9wb3N0X2NhdGVnb3J5X2luZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MjoibG9naW5fYWRtaW5fNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1774697653);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `logo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `logo_white` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `favicon` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `banner` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `not_found_photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `not_found_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `not_found_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `not_found_button_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `not_found_button_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `top_bar_phone` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `top_bar_email` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `top_bar_faq_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `top_bar_contact_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `top_bar_facebook` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `top_bar_twitter` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `top_bar_linkedin` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `top_bar_instagram` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_address_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_phone_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_phone` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_email_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_email` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_facebook` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_twitter` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_instagram` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_linkedin` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_copyright` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_column1_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_column1_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_column2_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_column3_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_column4_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_column4_subscriber_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_column4_subscriber_placeholder_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `footer_column4_subscriber_button_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cookie_consent_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cookie_consent_button_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cookie_consent_text_color` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cookie_consent_bg_color` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cookie_consent_button_text_color` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cookie_consent_button_bg_color` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cookie_consent_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `google_analytic_measurement_id` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `google_analytic_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tawk_live_chat_property_id` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tawk_live_chat_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sticky_header_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `preloader_photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `preloader_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `layout_direction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `theme_color_1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `theme_color_2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `theme_color_3` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency_symbol` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `captcha_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maintenance_mode_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maintenance_mode_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maintenance_mode_logo_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maintenance_mode_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maintenance_mode_countdown_heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maintenance_mode_countdown_date` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maintenance_mode_countdown_time` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maintenance_mode_countdown_status` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `logo`, `logo_white`, `favicon`, `banner`, `not_found_photo`, `not_found_heading`, `not_found_text`, `not_found_button_text`, `not_found_button_status`, `top_bar_phone`, `top_bar_email`, `top_bar_faq_status`, `top_bar_contact_status`, `top_bar_facebook`, `top_bar_twitter`, `top_bar_linkedin`, `top_bar_instagram`, `footer_address_heading`, `footer_address`, `footer_phone_heading`, `footer_phone`, `footer_email_heading`, `footer_email`, `footer_facebook`, `footer_twitter`, `footer_instagram`, `footer_linkedin`, `footer_copyright`, `footer_column1_heading`, `footer_column1_text`, `footer_column2_heading`, `footer_column3_heading`, `footer_column4_heading`, `footer_column4_subscriber_text`, `footer_column4_subscriber_placeholder_text`, `footer_column4_subscriber_button_text`, `cookie_consent_message`, `cookie_consent_button_text`, `cookie_consent_text_color`, `cookie_consent_bg_color`, `cookie_consent_button_text_color`, `cookie_consent_button_bg_color`, `cookie_consent_status`, `google_analytic_measurement_id`, `google_analytic_status`, `tawk_live_chat_property_id`, `tawk_live_chat_status`, `sticky_header_status`, `preloader_photo`, `preloader_status`, `layout_direction`, `theme_color_1`, `theme_color_2`, `theme_color_3`, `currency_symbol`, `captcha_status`, `maintenance_mode_heading`, `maintenance_mode_text`, `maintenance_mode_logo_status`, `maintenance_mode_status`, `maintenance_mode_countdown_heading`, `maintenance_mode_countdown_date`, `maintenance_mode_countdown_time`, `maintenance_mode_countdown_status`, `created_at`, `updated_at`) VALUES
(1, 'logo_1769890849.jpg', 'logo_white_1761501930.png', 'favicon_1770304617.png', 'banner_1769883134.png', 'not_found_photo_1761892563.svg', 'Oops! Nothing Was Found.', '<p>Sorry, we couldn&rsquo;t find the page you where looking for.<br />We suggest that you return to homepage.</p>', 'Back to Home Page', 'Show', '+1 (234) 433-2356', 'info@consultine.com', 'Show', 'Show', 'https://www.facebook.com', 'https://www.x.com', 'https://www.linkedin.com', 'https://www.instagram.com', 'Location', '34 Antiger Lane, \r\nNYC, USA, 12937', 'Contact Us', '+1 (123) 235-4322\r\n+1 (123) 235-6755', 'Working Emails', 'contact@example.com\r\nsupport@example.com', '#', '#', '#', '#', 'Copyright © 2025, Consultine. All Rights Reserved.', 'About Us', 'We are one of the best consultancy firm in our city. We are working from 2004 and provide quality service to our valuable clients.', 'Links', 'Explore', 'Get In Touch', 'If you want to get regular update from us, then please do not forget to subscribe.', 'Email Address', 'Subscribe', 'This website uses cookies to ensure you get the best experience on our website.', 'ACCEPT', 'D2FFE2', '000000', '000000', 'FFFFFF', 'Show', 'G-1A2BC3DE45', 'Show', '5a7c31ded7591465c7077c48', 'Hide', 'Show', 'preloader_photo_1761821200.svg', 'Hide', 'LTR', 'E8A000', '364951', '27343A', '$', 'Hide', 'Website is under maintenance', '<p>Sorry, our website is undermaintenance mode. We will come back to you very soon.<br />If you have any query, contact us here: <a title=\"info@example.com\" href=\"mailto:info@example.com\">info@example.com</a><br />You can also call us here: +1 (343) 433-2356</p>', 'Show', 'Disabled', 'We will be back in:', '2026-10-17', '09:00', 'Show', '2025-10-30 04:21:01', '2026-02-05 09:16:58');

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint UNSIGNED NOT NULL,
  `photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `subheading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `heading` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `button1_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `button1_link` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `button2_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `button2_link` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `photo`, `subheading`, `heading`, `button1_text`, `button1_link`, `button2_text`, `button2_link`, `created_at`, `updated_at`) VALUES
(4, 'slider_1769885114.png', 'Trusted Construction Professionals Deliver Exceptional Results', 'Skilled Care\r\nfor Every\r\nProject', 'Talk to Our Experts', NULL, 'Contact Us', NULL, '2026-01-31 11:27:50', '2026-01-31 12:45:14'),
(5, 'slider_1769881894.jpg', 'Skilled Team Delivering Reliable Construction Solutions', 'Knowledge\r\n& Project\r\nManagement', 'Schedule Expert Advice', NULL, 'Contacts', NULL, '2026-01-31 11:32:08', '2026-01-31 11:51:34'),
(6, 'slider_1769883724.jpg', 'Skilled Team Delivering Reliable Construction Solutions', 'Skills & \r\nConstruction\r\nSolutions', 'Get Professional Guidance', NULL, 'Contact us', NULL, '2026-01-31 11:39:18', '2026-01-31 12:22:04');

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` bigint UNSIGNED NOT NULL,
  `email` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `token` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` tinyint DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscribers`
--

INSERT INTO `subscribers` (`id`, `email`, `token`, `status`, `created_at`, `updated_at`) VALUES
(1, 'sub1@example.com', '', 1, '2025-10-21 03:37:56', '2025-10-21 03:38:33'),
(3, 'sub2@example.com', '', 1, '2025-10-21 03:39:47', '2025-10-21 03:39:59'),
(5, 'sub4@example.com', '4cd564a02e5c70d1246c91b57999f3ceedf3905b13f03904539107648bb6e5c0', 0, '2025-10-21 03:40:16', '2025-10-21 03:40:16'),
(6, 'sub5@example.com', '', 1, '2025-10-29 07:20:27', '2025-10-29 07:23:17'),
(7, 'sub6@example.com', '', 1, '2025-10-29 07:21:29', '2025-10-29 07:23:21'),
(12, 'temofon@mailinator.com', 'a6f38bc539436292adcaf7304f8316812a95c663a53934e8be59973248c378bb', 0, '2026-01-03 10:11:00', '2026-01-03 10:11:00'),
(13, 'xinewer@mailinator.com', '9733e5db44fe8e126f494b8a01d903018afaede6e5fbda925b948b35b526ad9f', 0, '2026-01-06 08:15:01', '2026-01-06 08:15:01'),
(14, 'sujauddoulasohel352@gmail.com', '1d5818f7a9cdddd6d3da89efaab65ec3e3d930033f186e4ee9680ff2b6ef6448', 0, '2026-01-06 13:16:05', '2026-01-06 13:16:05');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint UNSIGNED NOT NULL,
  `photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `designation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `photo`, `name`, `designation`, `comment`, `created_at`, `updated_at`) VALUES
(1, 'testimonial_1760853398.jpg', 'Robert Krol', 'Director, Nexora Consulting', '“The business consultation team members helped us identify hidden opportunities we’d been overlooking for years. Their insights streamlined our workflow and raised our client satisfaction by 45%. It feels like we  our company’s full.”', '2025-10-18 23:56:38', '2026-01-31 08:03:02'),
(2, 'testimonial_1760853431.jpg', 'Jon Kircher', 'Director, Strivon Group', '“Working with their consultants has been a game changer. We now make decisions backed by data and strategy, not guesswork. Our revenue curve has gone up remarkably within just two quarters — true professionals who deliver results.”', '2025-10-18 23:57:11', '2025-10-27 13:00:52'),
(3, 'testimonial_1760853456.jpg', 'Harold Johnson', 'Director, Venturea Partners', '“Their tailored growth plan gave our startup the clarity and direction we needed. From restructuring operations to building stronger marketing funnels, everything now runs with purpose. The impact on our overall performance is simply.”', '2025-10-18 23:57:36', '2026-01-31 08:01:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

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
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `features`
--
ALTER TABLE `features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `handyman_categories`
--
ALTER TABLE `handyman_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `handyman_categories_slug_unique` (`slug`);

--
-- Indexes for table `handymen`
--
ALTER TABLE `handymen`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `handymen_email_unique` (`email`),
  ADD KEY `handymen_category_id_foreign` (`category_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `package_features`
--
ALTER TABLE `package_features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `page_items`
--
ALTER TABLE `page_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `photos`
--
ALTER TABLE `photos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `post_categories`
--
ALTER TABLE `post_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `post_categories_slug_unique` (`slug`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `replies`
--
ALTER TABLE `replies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `services_service_category_id_foreign` (`service_category_id`);

--
-- Indexes for table `service_categories`
--
ALTER TABLE `service_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `features`
--
ALTER TABLE `features`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `handyman_categories`
--
ALTER TABLE `handyman_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `handymen`
--
ALTER TABLE `handymen`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `package_features`
--
ALTER TABLE `package_features`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `page_items`
--
ALTER TABLE `page_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `photos`
--
ALTER TABLE `photos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `post_categories`
--
ALTER TABLE `post_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `replies`
--
ALTER TABLE `replies`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `service_categories`
--
ALTER TABLE `service_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `handymen`
--
ALTER TABLE `handymen`
  ADD CONSTRAINT `handymen_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `handyman_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `services_service_category_id_foreign` FOREIGN KEY (`service_category_id`) REFERENCES `service_categories` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
