-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2026 at 06:32 AM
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
-- Database: `db_aidatul_akmal`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-arif@gmail.com|127.0.0.1', 'i:2;', 1795665819),
('laravel-cache-arif@gmail.com|127.0.0.1:timer', 'i:1795665819;', 1795665819),
('laravel-cache-demo@gmail.com|127.0.0.1', 'i:1;', 1796275046),
('laravel-cache-demo@gmail.com|127.0.0.1:timer', 'i:1796275046;', 1796275046);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `size` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Setelan Anak Harian', 'setelan-anak-harian', '2026-11-26 03:56:59', '2026-11-26 03:56:59'),
(2, 'Atasan & Kemeja Anak', 'atasan-kemeja-anak', '2026-11-26 03:56:59', '2026-11-26 03:56:59'),
(3, 'Bawahan & Celana Anak', 'bawahan-celana-anak', '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(4, 'Dress & Gaun Anak', 'dress-gaun-anak', '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(5, 'Pakaian Bayi (0-2 Tahun)', 'pakaian-bayi-0-2-tahun', '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(6, 'Baju Muslim & Jilbab Anak', 'baju-muslim-jilbab-anak', '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(7, 'Piyama & Baju Tidur', 'piyama-baju-tidur', '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(8, 'Jaket & Sweater Anak', 'jaket-sweater-anak', '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(9, 'Sepatu & Sandal Anak', 'sepatu-sandal-anak', '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(10, 'Tas & Aksesoris Anak', 'tas-aksesoris-anak', '2026-11-26 03:57:00', '2026-11-26 03:57:00');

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
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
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
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_16_035201_create_categories_table', 1),
(5, '2026_11_16_035228_create_products_table', 1),
(6, '2026_11_16_035239_create_carts_table', 1),
(7, '2026_11_16_035248_create_orders_table', 1),
(8, '2026_11_16_035256_create_order_items_table', 1),
(9, '2026_11_17_022340_add_dosen_features_to_tables', 1),
(10, '2026_11_17_022400_create_reviews_table', 1),
(11, '2026_11_17_030752_add_extra_images_to_products_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_number` varchar(255) NOT NULL,
  `total_price` bigint(20) UNSIGNED NOT NULL,
  `shipping_address` text NOT NULL,
  `region` enum('dalam_pulau','luar_pulau') NOT NULL DEFAULT 'dalam_pulau',
  `shipping_cost` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `discount_amount` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `payment_method` varchar(50) NOT NULL,
  `payment_proof` varchar(255) DEFAULT NULL,
  `status` enum('pending','paid','shipped','completed','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `invoice_number`, `total_price`, `shipping_address`, `region`, `shipping_cost`, `discount_amount`, `payment_method`, `payment_proof`, `status`, `created_at`, `updated_at`) VALUES
(1, 12, 'INV-20260913-GBJQB', 250000, '[Kurir REGULER] Jl. Pagurawan No. 11, Kec. Medang Deras, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 15000, 0, 'ewallet', NULL, 'completed', '2026-09-12 22:57:00', '2026-09-12 22:57:00'),
(2, 13, 'INV-20260708-TJRBP', 116060, '[Kurir REGULER] Jl. Tebet Raya No. 10, Kec. Tebet, Jakarta Selatan, Prov. DKI Jakarta', 'luar_pulau', 45000, 12540, 'cod', NULL, 'completed', '2026-07-08 00:57:00', '2026-07-08 00:57:00'),
(3, 14, 'INV-20260818-25PHT', 57000, '[Kurir KARGO] Jl. Sei Balai No. 7, Kec. Sei Balai, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 12000, 0, 'transfer', NULL, 'completed', '2026-08-18 10:57:00', '2026-08-18 10:57:00'),
(4, 15, 'INV-20260928-TAJY8', 132100, '[Kurir LOKAL] Jl. Setia Budi No. 88, Kec. Medan Sunggal, Kota Medan, Prov. Sumatera Utara', 'dalam_pulau', 8000, 21900, 'ewallet', NULL, 'completed', '2026-09-28 13:57:00', '2026-09-28 13:57:00'),
(5, 16, 'INV-20260816-CZMQ2', 114500, '[Kurir KARGO] Jl. Dago No. 32, Kec. Coblong, Kota Bandung, Prov. Jawa Barat', 'luar_pulau', 32000, 0, 'cod', NULL, 'completed', '2026-08-15 18:57:00', '2026-08-15 18:57:00'),
(6, 17, 'INV-20260714-9VNMT', 308000, '[Kurir EXPRESS] Jl. Merdeka Simpang Dolok, Kec. Datuk Lima Puluh, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 28000, 0, 'transfer', NULL, 'completed', '2026-07-14 08:57:00', '2026-07-14 08:57:00'),
(7, 11, 'INV-20260821-4MYVW', 157000, '[Kurir KARGO] Jl. Jenderal Sudirman, Kec. Datuk Bandar, Kota Tanjungbalai, Prov. Sumatera Utara', 'dalam_pulau', 12000, 0, 'ewallet', NULL, 'completed', '2026-08-21 02:57:00', '2026-08-21 02:57:00'),
(8, 12, 'INV-20260705-O1SFT', 183000, '[Kurir LOKAL] Jl. Pagurawan No. 11, Kec. Medang Deras, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 8000, 0, 'cod', NULL, 'completed', '2026-07-04 20:57:00', '2026-07-04 20:57:00'),
(9, 13, 'INV-20260825-H3BS7', 88100, '[Kurir KARGO] Jl. Tebet Raya No. 10, Kec. Tebet, Jakarta Selatan, Prov. DKI Jakarta', 'luar_pulau', 32000, 9900, 'transfer', NULL, 'completed', '2026-08-25 09:57:00', '2026-08-25 09:57:00'),
(10, 14, 'INV-20260926-JDX8C', 238000, '[Kurir EXPRESS] Jl. Sei Balai No. 7, Kec. Sei Balai, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 28000, 0, 'ewallet', NULL, 'completed', '2026-09-26 08:57:00', '2026-09-26 08:57:00'),
(11, 15, 'INV-20260731-DDYZ7', 41750, '[Kurir KARGO] Jl. Setia Budi No. 88, Kec. Medan Sunggal, Kota Medan, Prov. Sumatera Utara', 'dalam_pulau', 12000, 5250, 'cod', NULL, 'completed', '2026-07-31 15:57:00', '2026-07-31 15:57:00'),
(12, 16, 'INV-20260907-P6RAI', 122000, '[Kurir REGULER] Jl. Dago No. 32, Kec. Coblong, Kota Bandung, Prov. Jawa Barat', 'luar_pulau', 45000, 0, 'transfer', NULL, 'completed', '2026-09-07 07:57:00', '2026-09-07 07:57:00'),
(13, 17, 'INV-20260811-1SJGE', 187000, '[Kurir REGULER] Jl. Merdeka Simpang Dolok, Kec. Datuk Lima Puluh, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 15000, 0, 'ewallet', NULL, 'completed', '2026-08-11 00:57:00', '2026-08-11 00:57:00'),
(14, 11, 'INV-20260725-ZPMZM', 63000, '[Kurir EXPRESS] Jl. Jenderal Sudirman, Kec. Datuk Bandar, Kota Tanjungbalai, Prov. Sumatera Utara', 'dalam_pulau', 28000, 0, 'cod', NULL, 'completed', '2026-07-24 18:57:00', '2026-07-24 18:57:00'),
(15, 12, 'INV-20260909-O797K', 170000, '[Kurir KARGO] Jl. Pagurawan No. 11, Kec. Medang Deras, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 12000, 0, 'transfer', NULL, 'completed', '2026-09-09 01:57:00', '2026-09-09 01:57:00'),
(16, 13, 'INV-20261016-K35AU', 80530, '[Kurir REGULER] Jl. Tebet Raya No. 10, Kec. Tebet, Jakarta Selatan, Prov. DKI Jakarta', 'luar_pulau', 45000, 6270, 'ewallet', NULL, 'completed', '2026-10-16 15:57:00', '2026-10-16 15:57:00'),
(17, 14, 'INV-20260723-ODIOM', 75000, '[Kurir REGULER] Jl. Sei Balai No. 7, Kec. Sei Balai, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 15000, 0, 'cod', NULL, 'completed', '2026-07-23 16:57:00', '2026-07-23 16:57:00'),
(18, 15, 'INV-20260727-8HFGA', 113000, '[Kurir EXPRESS] Jl. Setia Budi No. 88, Kec. Medan Sunggal, Kota Medan, Prov. Sumatera Utara', 'dalam_pulau', 28000, 15000, 'transfer', NULL, 'completed', '2026-07-26 23:57:00', '2026-07-26 23:57:00'),
(19, 6, 'INV-20261119-MM7DO', 114000, '[Kurir KARGO] Jl. Access Road Inalum, Kec. Sei Suka, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 12000, 0, 'ewallet', NULL, 'completed', '2026-11-19 08:57:00', '2026-11-19 08:57:00'),
(20, 7, 'INV-20261110-OUZR9', 108300, '[Kurir LOKAL] Dusun III Bogak, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 8000, 17700, 'cod', NULL, 'completed', '2026-11-09 20:57:00', '2026-11-09 20:57:00'),
(21, 8, 'INV-20261117-LRBR0', 161200, '[Kurir REGULER] Jl. Sisingamangaraja No. 45, Kec. Medan Amplas, Kota Medan, Prov. Sumatera Utara', 'dalam_pulau', 15000, 25800, 'transfer', NULL, 'completed', '2026-11-17 11:57:00', '2026-11-17 11:57:00'),
(22, 9, 'INV-20261112-SIIIJ', 149000, '[Kurir EXPRESS] Jl. Besar Talawi No. 19, Kec. Talawi, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 28000, 0, 'ewallet', NULL, 'completed', '2026-11-11 22:57:00', '2026-11-11 22:57:00'),
(23, 10, 'INV-20261029-YVAUM', 114000, '[Kurir KARGO] Jl. Lintas Sumatera, Kec. Air Putih, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 12000, 18000, 'cod', NULL, 'completed', '2026-10-29 15:57:00', '2026-10-29 15:57:00'),
(24, 3, 'INV-20261101-3WHND', 232000, '[Kurir LOKAL] Jl. Sudirman No. 8, Kec. Lima Puluh, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 8000, 0, 'transfer', NULL, 'completed', '2026-10-31 21:57:00', '2026-10-31 21:57:00'),
(25, 4, 'INV-20261114-CGH05', 278500, '[Kurir REGULER] Jl. Imam Bonjol No. 21, Kec. Kota Kisaran Timur, Kabupaten Asahan, Prov. Sumatera Utara', 'dalam_pulau', 15000, 46500, 'ewallet', NULL, 'completed', '2026-11-13 18:57:00', '2026-11-13 18:57:00'),
(26, 5, 'INV-20261111-G3WBW', 79000, '[Kurir EXPRESS] Jl. Pelabuhan No. 4, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 28000, 9000, 'cod', NULL, 'completed', '2026-11-11 12:57:00', '2026-11-11 12:57:00'),
(27, 6, 'INV-20261124-ILHTS', 142000, '[Kurir KARGO] Jl. Access Road Inalum, Kec. Sei Suka, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 12000, 0, 'transfer', NULL, 'completed', '2026-11-24 14:57:00', '2026-11-24 14:57:00'),
(28, 7, 'INV-20261114-QUGTA', 127000, '[Kurir LOKAL] Dusun III Bogak, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 8000, 21000, 'ewallet', NULL, 'completed', '2026-11-13 20:57:00', '2026-11-13 20:57:00'),
(29, 8, 'INV-20261111-YK1BE', 86400, '[Kurir REGULER] Jl. Sisingamangaraja No. 45, Kec. Medan Amplas, Kota Medan, Prov. Sumatera Utara', 'dalam_pulau', 15000, 12600, 'cod', NULL, 'completed', '2026-11-11 00:57:00', '2026-11-11 00:57:00'),
(30, 9, 'INV-20261108-B4EMQ', 188000, '[Kurir EXPRESS] Jl. Besar Talawi No. 19, Kec. Talawi, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 28000, 0, 'transfer', NULL, 'completed', '2026-11-07 23:57:00', '2026-11-07 23:57:00'),
(31, 10, 'INV-20261107-AKFJZ', 71500, '[Kurir KARGO] Jl. Lintas Sumatera, Kec. Air Putih, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 12000, 10500, 'ewallet', NULL, 'completed', '2026-11-07 15:57:00', '2026-11-07 15:57:00'),
(32, 3, 'INV-20261116-MFDON', 167000, '[Kurir LOKAL] Jl. Sudirman No. 8, Kec. Lima Puluh, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 8000, 0, 'cod', NULL, 'completed', '2026-11-16 15:57:00', '2026-11-16 15:57:00'),
(33, 4, 'INV-20261101-FRG2X', 210500, '[Kurir REGULER] Jl. Imam Bonjol No. 21, Kec. Kota Kisaran Timur, Kabupaten Asahan, Prov. Sumatera Utara', 'dalam_pulau', 15000, 34500, 'transfer', NULL, 'completed', '2026-10-31 18:57:00', '2026-10-31 18:57:00'),
(34, 5, 'INV-20261031-Y9ZCM', 125750, '[Kurir EXPRESS] Jl. Pelabuhan No. 4, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 28000, 17250, 'ewallet', NULL, 'completed', '2026-10-31 15:57:00', '2026-10-31 15:57:00'),
(35, 6, 'INV-20261104-WRRT2', 217000, '[Kurir KARGO] Jl. Access Road Inalum, Kec. Sei Suka, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 12000, 0, 'cod', NULL, 'completed', '2026-11-04 16:57:00', '2026-11-04 16:57:00'),
(36, 7, 'INV-20261106-WRPDV', 67500, '[Kurir LOKAL] Dusun III Bogak, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 8000, 10500, 'transfer', NULL, 'completed', '2026-11-05 17:57:00', '2026-11-05 17:57:00'),
(37, 8, 'INV-20261120-QIOSV', 115300, '[Kurir REGULER] Jl. Sisingamangaraja No. 45, Kec. Medan Amplas, Kota Medan, Prov. Sumatera Utara', 'dalam_pulau', 15000, 17700, 'ewallet', NULL, 'completed', '2026-11-20 15:57:00', '2026-11-20 15:57:00'),
(38, 9, 'INV-20261123-YYJCN', 118000, '[Kurir EXPRESS] Jl. Besar Talawi No. 19, Kec. Talawi, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 28000, 0, 'cod', NULL, 'completed', '2026-11-23 15:57:00', '2026-11-23 15:57:00'),
(39, 10, 'INV-20261125-9AYF9', 83400, '[Kurir KARGO] Jl. Lintas Sumatera, Kec. Air Putih, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 12000, 12600, 'transfer', NULL, 'completed', '2026-11-25 14:57:00', '2026-11-25 14:57:00'),
(40, 3, 'INV-20261117-XY7IF', 128000, '[Kurir LOKAL] Jl. Sudirman No. 8, Kec. Lima Puluh, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 8000, 0, 'ewallet', NULL, 'completed', '2026-11-17 14:57:00', '2026-11-17 14:57:00'),
(41, 4, 'INV-20261120-KUA54', 78750, '[Kurir REGULER] Jl. Imam Bonjol No. 21, Kec. Kota Kisaran Timur, Kabupaten Asahan, Prov. Sumatera Utara', 'dalam_pulau', 15000, 11250, 'cod', NULL, 'completed', '2026-11-20 11:57:00', '2026-11-20 11:57:00'),
(42, 5, 'INV-20261117-JF2XA', 87500, '[Kurir EXPRESS] Jl. Pelabuhan No. 4, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 28000, 10500, 'transfer', NULL, 'completed', '2026-11-16 18:57:00', '2026-11-16 18:57:00'),
(43, 6, 'INV-20261113-6OFFX', 158000, '[Kurir KARGO] Jl. Access Road Inalum, Kec. Sei Suka, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 12000, 0, 'ewallet', NULL, 'completed', '2026-11-13 02:57:00', '2026-11-13 02:57:00'),
(44, 7, 'INV-20261030-W5PKK', 67500, '[Kurir LOKAL] Dusun III Bogak, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 8000, 10500, 'cod', NULL, 'completed', '2026-10-30 16:57:00', '2026-10-30 16:57:00'),
(45, 8, 'INV-20261031-RTMAP', 91500, '[Kurir REGULER] Jl. Sisingamangaraja No. 45, Kec. Medan Amplas, Kota Medan, Prov. Sumatera Utara', 'dalam_pulau', 15000, 13500, 'transfer', NULL, 'completed', '2026-10-31 14:57:00', '2026-10-31 14:57:00'),
(46, 9, 'INV-20261120-16HC6', 143000, '[Kurir EXPRESS] Jl. Besar Talawi No. 19, Kec. Talawi, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 28000, 0, 'ewallet', NULL, 'completed', '2026-11-19 21:57:00', '2026-11-19 21:57:00'),
(47, 10, 'INV-20261028-L3FME', 47700, '[Kurir KARGO] Jl. Lintas Sumatera, Kec. Air Putih, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 12000, 6300, 'cod', NULL, 'completed', '2026-10-28 07:57:00', '2026-10-28 07:57:00'),
(48, 3, 'INV-20261115-GJ75P', 68000, '[Kurir LOKAL] Jl. Sudirman No. 8, Kec. Lima Puluh, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 8000, 0, 'transfer', NULL, 'shipped', '2026-11-14 22:57:00', '2026-11-14 22:57:00'),
(49, 13, 'INV-20261126-E2ZXK', 78750, '[Kurir REGULER] Jl. Tebet Raya No. 10, Kec. Tebet, Jakarta Selatan, Prov. DKI Jakarta, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 15000, 11250, 'transfer', 'payment_proofs/vmWr5c5xYDagdgWTad9IUT5DlS4IXO4d1u95Md7J.jpg', 'cancelled', '2026-11-26 06:46:04', '2026-11-26 07:33:16'),
(50, 3, 'INV-20261203-UAF37', 57000, '[Kurir REGULER] Jl. Sudirman No. 8, Kec. Lima Puluh, Kabupaten Batu Bara, Prov. Sumatera Utara, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 15000, 0, 'transfer', NULL, 'pending', '2026-12-03 05:21:17', '2026-12-03 05:21:17'),
(51, 4, 'INV-20261203-N2JHT', 70250, '[Kurir REGULER] Jl. Imam Bonjol No. 21, Kec. Kota Kisaran Timur, Kabupaten Asahan, Prov. Sumatera Utara, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'dalam_pulau', 15000, 9750, 'transfer', NULL, 'cancelled', '2026-12-03 06:21:39', '2026-12-03 06:25:24');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `size` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `size`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(1, 1, 4, 'XL', 1, 75000, '2026-09-12 22:57:00', '2026-09-12 22:57:00'),
(2, 1, 6, 'L', 2, 80000, '2026-09-12 22:57:00', '2026-09-12 22:57:00'),
(3, 2, 7, 'XL', 2, 41800, '2026-07-08 00:57:00', '2026-07-08 00:57:00'),
(4, 3, 10, 'M', 1, 45000, '2026-08-18 10:57:00', '2026-08-18 10:57:00'),
(5, 4, 5, 'M', 2, 35000, '2026-09-28 13:57:00', '2026-09-28 13:57:00'),
(6, 4, 7, 'XL', 2, 38000, '2026-09-28 13:57:00', '2026-09-28 13:57:00'),
(7, 5, 4, 'S', 1, 82500, '2026-08-15 18:57:00', '2026-08-15 18:57:00'),
(8, 6, 6, 'M', 2, 80000, '2026-07-14 08:57:00', '2026-07-14 08:57:00'),
(9, 6, 9, 'M', 2, 60000, '2026-07-14 08:57:00', '2026-07-14 08:57:00'),
(10, 7, 4, 'M', 1, 75000, '2026-08-21 02:57:00', '2026-08-21 02:57:00'),
(11, 7, 8, 'M', 1, 70000, '2026-08-21 02:57:00', '2026-08-21 02:57:00'),
(12, 8, 5, 'M', 1, 35000, '2026-07-04 20:57:00', '2026-07-04 20:57:00'),
(13, 8, 8, 'L', 2, 70000, '2026-07-04 20:57:00', '2026-07-04 20:57:00'),
(14, 9, 9, 'XL', 1, 66000, '2026-08-25 09:57:00', '2026-08-25 09:57:00'),
(15, 10, 1, 'L', 2, 35000, '2026-09-26 08:57:00', '2026-09-26 08:57:00'),
(16, 10, 8, 'M', 2, 70000, '2026-09-26 08:57:00', '2026-09-26 08:57:00'),
(17, 11, 5, 'S', 1, 35000, '2026-07-31 15:57:00', '2026-07-31 15:57:00'),
(18, 12, 5, 'S', 2, 38500, '2026-09-07 07:57:00', '2026-09-07 07:57:00'),
(19, 13, 2, 'S', 2, 65000, '2026-08-11 00:57:00', '2026-08-11 00:57:00'),
(20, 13, 3, 'S', 1, 42000, '2026-08-11 00:57:00', '2026-08-11 00:57:00'),
(21, 14, 5, 'XL', 1, 35000, '2026-07-24 18:57:00', '2026-07-24 18:57:00'),
(22, 15, 7, 'M', 1, 38000, '2026-09-09 01:57:00', '2026-09-09 01:57:00'),
(23, 15, 9, 'XL', 2, 60000, '2026-09-09 01:57:00', '2026-09-09 01:57:00'),
(24, 16, 7, 'XL', 1, 41800, '2026-10-16 15:57:00', '2026-10-16 15:57:00'),
(25, 17, 9, 'S', 1, 60000, '2026-07-23 16:57:00', '2026-07-23 16:57:00'),
(26, 18, 1, 'M', 1, 35000, '2026-07-26 23:57:00', '2026-07-26 23:57:00'),
(27, 18, 2, 'XL', 1, 65000, '2026-07-26 23:57:00', '2026-07-26 23:57:00'),
(28, 19, 3, 'XL', 1, 42000, '2026-11-19 08:57:00', '2026-11-19 08:57:00'),
(29, 19, 9, 'XL', 1, 60000, '2026-11-19 08:57:00', '2026-11-19 08:57:00'),
(30, 20, 3, 'M', 1, 42000, '2026-11-09 20:57:00', '2026-11-09 20:57:00'),
(31, 20, 7, 'S', 2, 38000, '2026-11-09 20:57:00', '2026-11-09 20:57:00'),
(32, 21, 2, 'L', 2, 65000, '2026-11-17 11:57:00', '2026-11-17 11:57:00'),
(33, 21, 3, 'L', 1, 42000, '2026-11-17 11:57:00', '2026-11-17 11:57:00'),
(34, 22, 7, 'XL', 2, 38000, '2026-11-11 22:57:00', '2026-11-11 22:57:00'),
(35, 22, 10, 'M', 1, 45000, '2026-11-11 22:57:00', '2026-11-11 22:57:00'),
(36, 23, 9, 'XL', 2, 60000, '2026-10-29 15:57:00', '2026-10-29 15:57:00'),
(37, 24, 3, 'M', 2, 42000, '2026-10-31 21:57:00', '2026-10-31 21:57:00'),
(38, 24, 8, 'L', 2, 70000, '2026-10-31 21:57:00', '2026-10-31 21:57:00'),
(39, 25, 4, 'XL', 2, 75000, '2026-11-13 18:57:00', '2026-11-13 18:57:00'),
(40, 25, 6, 'S', 2, 80000, '2026-11-13 18:57:00', '2026-11-13 18:57:00'),
(41, 26, 9, 'M', 1, 60000, '2026-11-11 12:57:00', '2026-11-11 12:57:00'),
(42, 27, 2, 'M', 2, 65000, '2026-11-24 14:57:00', '2026-11-24 14:57:00'),
(43, 28, 8, 'S', 2, 70000, '2026-11-13 20:57:00', '2026-11-13 20:57:00'),
(44, 29, 3, 'XL', 2, 42000, '2026-11-11 00:57:00', '2026-11-11 00:57:00'),
(45, 30, 6, 'S', 2, 80000, '2026-11-07 23:57:00', '2026-11-07 23:57:00'),
(46, 31, 1, 'L', 2, 35000, '2026-11-07 15:57:00', '2026-11-07 15:57:00'),
(47, 32, 3, 'XL', 2, 42000, '2026-11-16 15:57:00', '2026-11-16 15:57:00'),
(48, 32, 4, 'XL', 1, 75000, '2026-11-16 15:57:00', '2026-11-16 15:57:00'),
(49, 33, 4, 'S', 2, 75000, '2026-10-31 18:57:00', '2026-10-31 18:57:00'),
(50, 33, 6, 'M', 1, 80000, '2026-10-31 18:57:00', '2026-10-31 18:57:00'),
(51, 34, 5, 'XL', 2, 35000, '2026-10-31 15:57:00', '2026-10-31 15:57:00'),
(52, 34, 10, 'M', 1, 45000, '2026-10-31 15:57:00', '2026-10-31 15:57:00'),
(53, 35, 2, 'S', 2, 65000, '2026-11-04 16:57:00', '2026-11-04 16:57:00'),
(54, 35, 4, 'M', 1, 75000, '2026-11-04 16:57:00', '2026-11-04 16:57:00'),
(55, 36, 5, 'L', 2, 35000, '2026-11-05 17:57:00', '2026-11-05 17:57:00'),
(56, 37, 3, 'S', 1, 42000, '2026-11-20 15:57:00', '2026-11-20 15:57:00'),
(57, 37, 7, 'XL', 2, 38000, '2026-11-20 15:57:00', '2026-11-20 15:57:00'),
(58, 38, 10, 'L', 2, 45000, '2026-11-23 15:57:00', '2026-11-23 15:57:00'),
(59, 39, 3, 'XL', 2, 42000, '2026-11-25 14:57:00', '2026-11-25 14:57:00'),
(60, 40, 9, 'S', 2, 60000, '2026-11-17 14:57:00', '2026-11-17 14:57:00'),
(61, 41, 4, 'M', 1, 75000, '2026-11-20 11:57:00', '2026-11-20 11:57:00'),
(62, 42, 1, 'L', 2, 35000, '2026-11-16 18:57:00', '2026-11-16 18:57:00'),
(63, 43, 5, 'S', 2, 35000, '2026-11-13 02:57:00', '2026-11-13 02:57:00'),
(64, 43, 7, 'XL', 2, 38000, '2026-11-13 02:57:00', '2026-11-13 02:57:00'),
(65, 44, 1, 'M', 2, 35000, '2026-10-30 16:57:00', '2026-10-30 16:57:00'),
(66, 45, 10, 'S', 2, 45000, '2026-10-31 14:57:00', '2026-10-31 14:57:00'),
(67, 46, 8, 'XL', 1, 70000, '2026-11-19 21:57:00', '2026-11-19 21:57:00'),
(68, 46, 10, 'XL', 1, 45000, '2026-11-19 21:57:00', '2026-11-19 21:57:00'),
(69, 47, 3, 'XL', 1, 42000, '2026-10-28 07:57:00', '2026-10-28 07:57:00'),
(70, 48, 9, 'M', 1, 60000, '2026-11-14 22:57:00', '2026-11-14 22:57:00'),
(71, 49, 4, 'S', 1, 75000, '2026-11-26 06:46:04', '2026-11-26 06:46:04'),
(72, 50, 3, 'S', 1, 42000, '2026-12-03 05:21:17', '2026-12-03 05:21:17'),
(73, 51, 2, 'S', 1, 65000, '2026-12-03 06:21:39', '2026-12-03 06:21:39');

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
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` bigint(20) UNSIGNED NOT NULL,
  `cost_price` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `stock` int(11) NOT NULL DEFAULT 0,
  `sizes` varchar(255) NOT NULL DEFAULT 'S, M, L, XL',
  `image` varchar(255) DEFAULT NULL,
  `image_2` varchar(255) DEFAULT NULL,
  `image_3` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `price`, `cost_price`, `stock`, `sizes`, `image`, `image_2`, `image_3`, `created_at`, `updated_at`) VALUES
(1, 1, 'Setelan Baju & Celana Anak Harian', 'setelan-baju-celana-anak-harian-ezka', 'Setelan kaos dan celana harian anak bahan katun adem menyerap keringat.', 35000, 23000, 50, 'S, M, L, XL', 'products/setelan-1-1.jpg', 'products/setelan-1-2.jpg', 'products/setelan-1-3.jpg', '2026-11-26 03:56:59', '2026-11-26 03:56:59'),
(2, 2, 'Kemeja Casual Anak Motif Lucu', 'kemeja-casual-anak-motif-lucu-L54r', 'Kemeja anak bahan katun oxford lembut, cocok untuk acara santai maupun pesta.', 65000, 45000, 50, 'S, M, L, XL', 'products/HcvSlkX2OebSglFzFsLlwQRs6EywpaTbdjUXCHUb.jpg', 'products/atasan-1-2.jpg', 'products/atasan-1-3.jpg', '2026-11-26 03:57:00', '2026-12-03 06:25:24'),
(3, 3, 'Celana Panjang & Jogger Anak', 'celana-panjang-jogger-anak-0fgs', 'Celana anak pinggang karet elastis yang nyaman dan tidak mudah melar.', 42000, 28000, 49, 'S, M, L, XL', 'products/bawahan-1-1.jpg', 'products/bawahan-1-2.jpg', NULL, '2026-11-26 03:57:00', '2026-12-03 05:21:17'),
(4, 4, 'Dress Pesta & Santai Anak Perempuan', 'dress-pesta-santai-anak-perempuan-Du6H', 'Gaun cantik anak perempuan dengan kombinasi kain lembut dan motif menawan.', 75000, 50000, 50, 'S, M, L, XL', 'products/dress-1-1.jpg', 'products/dress-1-2.jpg', 'products/dress-1-3.jpg', '2026-11-26 03:57:00', '2026-11-26 07:33:16'),
(5, 5, 'Jumper & Setelan Bayi Lembut', 'jumper-setelan-bayi-lembut-oKST', 'Pakaian khusus bayi usia 0-2 tahun dengan bahan hypoallergenic aman untuk kulit sensitif.', 35000, 22000, 50, 'S, M, L', 'products/bayi-1-1.jpg', 'products/bayi-1-2.jpg', 'products/bayi-1-3.jpg', '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(6, 6, 'Setelan Gamis & Hijab Instan Anak', 'setelan-gamis-hijab-instan-anak-NT6u', 'Busana muslim anak perempuan lengkap dengan jilbab instan syari yang adem.', 80000, 55000, 50, 'S, M, L, XL', 'products/muslim-1-1.jpg', 'products/muslim-1-2.jpg', 'products/muslim-1-3.jpg', '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(7, 7, 'Piyama Tidur Anak Lengan Panjang', 'piyama-tidur-anak-lengan-panjang-LJJW', 'Baju tidur anak bahan kaos lembut agar tidur si kecil lebih nyenyak.', 38000, 25000, 50, 'S, M, L, XL', 'products/piyama-1-1.jpg', 'products/piyama-1-2.jpg', NULL, '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(8, 8, 'Jaket Hoodie & Sweater Hangat Anak', 'jaket-hoodie-sweater-hangat-anak-mK9Q', 'Jaket anak bahan fleece lembut untuk melindungi anak saat cuaca dingin atau bepergian.', 70000, 48000, 50, 'M, L, XL', 'products/jaket-1-1.jpg', 'products/jaket-1-2.jpg', NULL, '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(9, 9, 'Sepatu Sneakers & Sandal Karakter Anak', 'sepatu-sneakers-sandal-karakter-anak-RJx2', 'Alas kaki anak ringan dengan sol anti-slip yang aman untuk anak aktif.', 60000, 40000, 50, 'S, M, L, XL', 'products/sepatu-1-1.jpg', 'products/sepatu-1-2.jpg', NULL, '2026-11-26 03:57:00', '2026-11-26 03:57:00'),
(10, 10, 'Tas Ransel Sekolah & Topi Anak', 'tas-ransel-sekolah-topi-anak-zEaS', 'Tas ransel anak TK/SD dengan desain ceria dan bahan tahan percikan air.', 45000, 30000, 50, 'All Size', 'products/tas-1-1.jpg', 'products/tas-1-2.jpg', NULL, '2026-11-26 03:57:00', '2026-11-26 03:57:00');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `order_id`, `rating`, `comment`, `created_at`, `updated_at`) VALUES
(1, 12, 4, 1, 5, 'Bahannya adem dan jahitannya rapi banget, anak saya suka sekali!', '2026-09-14 22:57:00', '2026-09-14 22:57:00'),
(2, 12, 6, 1, 5, 'Bahannya adem dan jahitannya rapi banget, anak saya suka sekali!', '2026-09-14 22:57:00', '2026-09-13 22:57:00'),
(3, 13, 7, 2, 5, 'Bahannya adem dan jahitannya rapi banget, anak saya suka sekali!', '2026-07-10 00:57:00', '2026-07-10 00:57:00'),
(4, 14, 10, 3, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-08-20 10:57:00', '2026-08-19 10:57:00'),
(5, 15, 5, 4, 5, 'Pengiriman cepat sampai Tanjung Tiram, ukuran pas sesuai deskripsi.', '2026-10-01 13:57:00', '2026-09-29 13:57:00'),
(6, 15, 7, 4, 5, 'Seller ramah, packing aman, barang sampai dengan selamat dan sesuai foto.', '2026-10-01 13:57:00', '2026-09-29 13:57:00'),
(7, 16, 4, 5, 5, 'Pengiriman cepat sampai Tanjung Tiram, ukuran pas sesuai deskripsi.', '2026-08-18 18:57:00', '2026-08-17 18:57:00'),
(8, 17, 6, 6, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-07-15 08:57:00', '2026-07-15 08:57:00'),
(9, 17, 9, 6, 5, 'Bahannya adem dan jahitannya rapi banget, anak saya suka sekali!', '2026-07-16 08:57:00', '2026-07-17 08:57:00'),
(10, 11, 4, 7, 5, 'Pengiriman cepat sampai Tanjung Tiram, ukuran pas sesuai deskripsi.', '2026-08-23 02:57:00', '2026-08-23 02:57:00'),
(11, 11, 8, 7, 5, 'Pengiriman cepat sampai Tanjung Tiram, ukuran pas sesuai deskripsi.', '2026-08-24 02:57:00', '2026-08-24 02:57:00'),
(12, 12, 5, 8, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-07-06 20:57:00', '2026-07-07 20:57:00'),
(13, 12, 8, 8, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-07-05 20:57:00', '2026-07-06 20:57:00'),
(14, 13, 9, 9, 4, 'Sesuai pesanan, warna cerah dan kainnya cukup tebal.', '2026-08-27 09:57:00', '2026-08-28 09:57:00'),
(15, 14, 1, 10, 4, 'Barang bagus dan nyaman dipakai, pengiriman standar sesuai estimasi.', '2026-09-29 08:57:00', '2026-09-27 08:57:00'),
(16, 14, 8, 10, 5, 'Seller ramah, packing aman, barang sampai dengan selamat dan sesuai foto.', '2026-09-27 08:57:00', '2026-09-29 08:57:00'),
(17, 15, 5, 11, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-08-03 15:57:00', '2026-08-01 15:57:00'),
(18, 16, 5, 12, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-09-08 07:57:00', '2026-09-10 07:57:00'),
(19, 17, 2, 13, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-08-12 00:57:00', '2026-08-13 00:57:00'),
(20, 17, 3, 13, 4, 'Sesuai pesanan, warna cerah dan kainnya cukup tebal.', '2026-08-13 00:57:00', '2026-08-12 00:57:00'),
(21, 11, 5, 14, 5, 'Pengiriman cepat sampai Tanjung Tiram, ukuran pas sesuai deskripsi.', '2026-07-25 18:57:00', '2026-07-25 18:57:00'),
(22, 12, 7, 15, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-09-10 01:57:00', '2026-09-12 01:57:00'),
(23, 12, 9, 15, 4, 'Ukuran sedikit longgar tapi masih oke banget dipakai, bahan lembut.', '2026-09-11 01:57:00', '2026-09-11 01:57:00'),
(24, 13, 7, 16, 5, 'Pengiriman cepat sampai Tanjung Tiram, ukuran pas sesuai deskripsi.', '2026-10-17 15:57:00', '2026-10-17 15:57:00'),
(25, 14, 9, 17, 5, 'Bahannya adem dan jahitannya rapi banget, anak saya suka sekali!', '2026-07-25 16:57:00', '2026-07-24 16:57:00'),
(26, 15, 1, 18, 5, 'Seller ramah, packing aman, barang sampai dengan selamat dan sesuai foto.', '2026-07-28 23:57:00', '2026-07-28 23:57:00'),
(27, 15, 2, 18, 4, 'Sesuai pesanan, warna cerah dan kainnya cukup tebal.', '2026-07-28 23:57:00', '2026-07-27 23:57:00'),
(28, 6, 3, 19, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-11-20 08:57:00', '2026-11-21 08:57:00'),
(29, 6, 9, 19, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-11-21 08:57:00', '2026-11-21 08:57:00'),
(30, 7, 3, 20, 5, 'Pengiriman cepat sampai Tanjung Tiram, ukuran pas sesuai deskripsi.', '2026-11-10 20:57:00', '2026-11-11 20:57:00'),
(31, 7, 7, 20, 5, 'Bahannya adem dan jahitannya rapi banget, anak saya suka sekali!', '2026-11-10 20:57:00', '2026-11-11 20:57:00'),
(32, 8, 2, 21, 4, 'Ukuran sedikit longgar tapi masih oke banget dipakai, bahan lembut.', '2026-11-18 11:57:00', '2026-11-18 11:57:00'),
(33, 8, 3, 21, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-11-20 11:57:00', '2026-11-19 11:57:00'),
(34, 9, 7, 22, 5, 'Bahannya adem dan jahitannya rapi banget, anak saya suka sekali!', '2026-11-12 22:57:00', '2026-11-13 22:57:00'),
(35, 9, 10, 22, 4, 'Sesuai pesanan, warna cerah dan kainnya cukup tebal.', '2026-11-12 22:57:00', '2026-11-12 22:57:00'),
(36, 10, 9, 23, 4, 'Ukuran sedikit longgar tapi masih oke banget dipakai, bahan lembut.', '2026-10-31 15:57:00', '2026-10-30 15:57:00'),
(37, 3, 3, 24, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-11-03 21:57:00', '2026-11-01 21:57:00'),
(38, 3, 8, 24, 4, 'Ukuran sedikit longgar tapi masih oke banget dipakai, bahan lembut.', '2026-11-02 21:57:00', '2026-11-02 21:57:00'),
(39, 4, 4, 25, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-11-15 18:57:00', '2026-11-14 18:57:00'),
(40, 4, 6, 25, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-11-14 18:57:00', '2026-11-16 18:57:00'),
(41, 5, 9, 26, 5, 'Pengiriman cepat sampai Tanjung Tiram, ukuran pas sesuai deskripsi.', '2026-11-14 12:57:00', '2026-11-14 12:57:00'),
(42, 6, 2, 27, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-11-25 14:57:00', '2026-11-27 14:57:00'),
(43, 7, 8, 28, 5, 'Pengiriman cepat sampai Tanjung Tiram, ukuran pas sesuai deskripsi.', '2026-11-15 20:57:00', '2026-11-15 20:57:00'),
(44, 8, 3, 29, 5, 'Seller ramah, packing aman, barang sampai dengan selamat dan sesuai foto.', '2026-11-14 00:57:00', '2026-11-12 00:57:00'),
(45, 9, 6, 30, 5, 'Seller ramah, packing aman, barang sampai dengan selamat dan sesuai foto.', '2026-11-10 23:57:00', '2026-11-10 23:57:00'),
(46, 10, 1, 31, 5, 'Bahannya adem dan jahitannya rapi banget, anak saya suka sekali!', '2026-11-09 15:57:00', '2026-11-10 15:57:00'),
(47, 3, 3, 32, 4, 'Barang bagus dan nyaman dipakai, pengiriman standar sesuai estimasi.', '2026-11-19 15:57:00', '2026-11-17 15:57:00'),
(48, 3, 4, 32, 4, 'Barang bagus dan nyaman dipakai, pengiriman standar sesuai estimasi.', '2026-11-17 15:57:00', '2026-11-17 15:57:00'),
(49, 4, 4, 33, 5, 'Seller ramah, packing aman, barang sampai dengan selamat dan sesuai foto.', '2026-11-01 18:57:00', '2026-11-03 18:57:00'),
(50, 4, 6, 33, 5, 'Seller ramah, packing aman, barang sampai dengan selamat dan sesuai foto.', '2026-11-01 18:57:00', '2026-11-03 18:57:00'),
(51, 5, 5, 34, 5, 'Pengiriman cepat sampai Tanjung Tiram, ukuran pas sesuai deskripsi.', '2026-11-02 15:57:00', '2026-11-01 15:57:00'),
(52, 5, 10, 34, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-11-02 15:57:00', '2026-11-02 15:57:00'),
(53, 6, 2, 35, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-11-06 16:57:00', '2026-11-07 16:57:00'),
(54, 6, 4, 35, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-11-06 16:57:00', '2026-11-06 16:57:00'),
(55, 7, 5, 36, 4, 'Ukuran sedikit longgar tapi masih oke banget dipakai, bahan lembut.', '2026-11-06 17:57:00', '2026-11-07 17:57:00'),
(56, 8, 3, 37, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-11-22 15:57:00', '2026-11-21 15:57:00'),
(57, 8, 7, 37, 5, 'Seller ramah, packing aman, barang sampai dengan selamat dan sesuai foto.', '2026-11-23 15:57:00', '2026-11-21 15:57:00'),
(58, 9, 10, 38, 5, 'Seller ramah, packing aman, barang sampai dengan selamat dan sesuai foto.', '2026-11-25 15:57:00', '2026-11-24 15:57:00'),
(59, 10, 3, 39, 5, 'Seller ramah, packing aman, barang sampai dengan selamat dan sesuai foto.', '2026-11-28 14:57:00', '2026-11-27 14:57:00'),
(60, 3, 9, 40, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-11-19 14:57:00', '2026-11-18 14:57:00'),
(61, 4, 4, 41, 4, 'Sesuai pesanan, warna cerah dan kainnya cukup tebal.', '2026-11-21 11:57:00', '2026-11-21 11:57:00'),
(62, 5, 1, 42, 4, 'Ukuran sedikit longgar tapi masih oke banget dipakai, bahan lembut.', '2026-11-18 18:57:00', '2026-11-19 18:57:00'),
(63, 6, 5, 43, 4, 'Barang bagus dan nyaman dipakai, pengiriman standar sesuai estimasi.', '2026-11-16 02:57:00', '2026-11-15 02:57:00'),
(64, 6, 7, 43, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-11-16 02:57:00', '2026-11-14 02:57:00'),
(65, 7, 1, 44, 5, 'Bahannya adem dan jahitannya rapi banget, anak saya suka sekali!', '2026-11-02 16:57:00', '2026-10-31 16:57:00'),
(66, 8, 10, 45, 5, 'Bahannya adem dan jahitannya rapi banget, anak saya suka sekali!', '2026-11-02 14:57:00', '2026-11-03 14:57:00'),
(67, 9, 8, 46, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-11-20 21:57:00', '2026-11-22 21:57:00'),
(68, 9, 10, 46, 5, 'Kualitas kain bagus, tidak luntur saat dicuci. Bakal langganan di Toko Aidatul Akmal.', '2026-11-21 21:57:00', '2026-11-21 21:57:00'),
(69, 10, 3, 47, 5, 'Harga terjangkau tapi kualitasnya mantap, recommended!', '2026-10-29 07:57:00', '2026-10-29 07:57:00');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('Ja76zPAOD2OvShfg5gEAYSUAhJPOOsj3YoHZ0VId', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoidXpGWlNuVTc2U1hydTFiZGNjcUFZOUYycHliaHBZQUpheDYwckxKUSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9vd25lci9yZXBvcnQvcGRmIjtzOjU6InJvdXRlIjtzOjE2OiJvd25lci5yZXBvcnQucGRmIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MjtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiZWFmNTE5MzEzMWUxMjdkMjZhOGNiMzhmM2ZlMjhlZmYyMmJmYjFmODE2MTMwNzRiNDE3NTY1NDQyMjQ3MDM2NSI7fQ==', 1796279259),
('LgNDlyYZJAPPtcDAhQ1OWprVfNN8oyXYPOpHPKLx', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.149.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRm01bG1TZVNRejNlR0lmdjM1VUJmdWxtQzRWV3dQeWFYajIzMHc1TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1797305546),
('pKdqaM1Bri9z8taKwtZni8DIV0zumGFqOXKM7kBy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicHFpT0xvTjRKYlFTUHhIZzFNMFM3TFI2NlR3ZDZWd1pjNnBOYnB1dyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9fQ==', 1797307180),
('WznUnU39UuNbIcUvqnthMOxrtpdpHIrLoehrXPru', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmp6U09tVmNlZlhJRjQ4dlBKb1l6RjFQMWJza2FFMnJtU2J4RUliRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796274818);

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
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `role` enum('admin','owner','customer') NOT NULL DEFAULT 'customer',
  `is_member` tinyint(1) NOT NULL DEFAULT 0,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `phone`, `address`, `role`, `is_member`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin Toko Aidatul Akmal', 'admin@aidatulakmal.com', NULL, '$2y$12$aueIxZQO4cLq7Pw3tWr48u.BfB0E0y7dVUnlFHGX33/RWI4rdfXsW', '081260000001', 'Jl. Merdeka No. 15, Kec. Tanjung Tiram, Kab. Batu Bara', 'admin', 0, NULL, '2026-11-26 03:56:53', '2026-11-26 03:56:53'),
(2, 'Pemilik Toko Aidatul Akmal', 'owner@aidatulakmal.com', NULL, '$2y$12$lxFlk0BGDHPt.MDFYyddtuNiBJBThoeOpwo3lhi5X6JvX2pHZJel.', '081370001111', 'Jl. Merdeka No. 15, Kec. Tanjung Tiram, Kab. Batu Bara', 'owner', 0, NULL, '2026-11-26 03:56:54', '2026-11-26 03:56:54'),
(3, 'Budi Santoso', 'customer@gmail.com', NULL, '$2y$12$zef.aTAyP4euobPCkjaZDeaDN6Q7QogTGzYBCYjZZA7eZAvuqbiw.', '082160000002', 'Jl. Sudirman No. 8, Kec. Lima Puluh, Kabupaten Batu Bara, Prov. Sumatera Utara', 'customer', 1, NULL, '2026-11-26 03:56:54', '2026-12-03 05:21:17'),
(4, 'Siti Aminah (Member)', 'member@gmail.com', NULL, '$2y$12$v14jpRsl16wtquKoknazBuwt/SYn.BQKcmMPQ8clLt8Wbrtcfb1gK', '085261112222', 'Jl. Imam Bonjol No. 21, Kec. Kota Kisaran Timur, Kabupaten Asahan, Prov. Sumatera Utara', 'customer', 1, NULL, '2026-11-26 03:56:54', '2026-11-26 03:56:54'),
(5, 'Rina Marlina', 'rina.marlina@gmail.com', NULL, '$2y$12$HZ2Htxp3CyRBocRVGx.H7.a6wCnt4Wq4r76B/fx6KbWbd.VNZoFLq', '081362110003', 'Jl. Pelabuhan No. 4, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'customer', 1, NULL, '2026-11-26 03:56:55', '2026-11-26 03:56:55'),
(6, 'Hendra Gunawan', 'hendra.g@gmail.com', NULL, '$2y$12$A6d7xplDmckEvPukNIUZme1HFTfVVW4HFNmyc4YYIeslN2uKSeSLy', '082274110004', 'Jl. Access Road Inalum, Kec. Sei Suka, Kabupaten Batu Bara, Prov. Sumatera Utara', 'customer', 0, NULL, '2026-11-26 03:56:55', '2026-11-26 03:56:55'),
(7, 'Nurul Hidayah', 'nurul.hidayah@gmail.com', NULL, '$2y$12$hgBGikISST/Pm/WzYVT3zOWgIbuWmCGe7vLtkQig7Jy2ajn9v6Jki', '085370110005', 'Dusun III Bogak, Kec. Tanjung Tiram, Kabupaten Batu Bara, Prov. Sumatera Utara', 'customer', 1, NULL, '2026-11-26 03:56:56', '2026-11-26 03:56:56'),
(8, 'Fajar Pratama', 'fajar.pratama@gmail.com', NULL, '$2y$12$DAJoDW.0ytJ4k5k/Ov91q.jxr7y47S51lvLGT8sQwiQ.A3axg7XYe', '081265110006', 'Jl. Sisingamangaraja No. 45, Kec. Medan Amplas, Kota Medan, Prov. Sumatera Utara', 'customer', 1, NULL, '2026-11-26 03:56:56', '2026-11-26 03:56:56'),
(9, 'Dewi Sartika', 'dewi.sartika@gmail.com', NULL, '$2y$12$8H/LcdzeTa7Xbio1chd9PeDCW57mUrKTcFaB9I69wcowHGHjj6SVS', '082168110007', 'Jl. Besar Talawi No. 19, Kec. Talawi, Kabupaten Batu Bara, Prov. Sumatera Utara', 'customer', 0, NULL, '2026-11-26 03:56:56', '2026-11-26 03:56:56'),
(10, 'Rizky Ananda', 'rizky.ananda@gmail.com', NULL, '$2y$12$0Bssc6xjK.DQvE176YgAzu0gHZ7ZhV09Aofoj/SCtwR9C9cRzRwW2', '081375110008', 'Jl. Lintas Sumatera, Kec. Air Putih, Kabupaten Batu Bara, Prov. Sumatera Utara', 'customer', 1, NULL, '2026-11-26 03:56:57', '2026-11-26 03:56:57'),
(11, 'Maya Sari', 'maya.sari@gmail.com', NULL, '$2y$12$b7qhglMj3NvsmfysbAK3N.aH4Pq7/mbEbHIJAbvjrSFKp6B9dS9jG', '085269110009', 'Jl. Jenderal Sudirman, Kec. Datuk Bandar, Kota Tanjungbalai, Prov. Sumatera Utara', 'customer', 0, NULL, '2026-11-26 03:56:57', '2026-11-26 03:56:57'),
(12, 'Andi Saputra', 'andi.saputra@gmail.com', NULL, '$2y$12$PZ7kLas2p7l7SPfrSCrB5OEtYdzXqJKbSX1/fph4D7zRmt/00KppS', '082277110010', 'Jl. Pagurawan No. 11, Kec. Medang Deras, Kabupaten Batu Bara, Prov. Sumatera Utara', 'customer', 0, NULL, '2026-11-26 03:56:58', '2026-11-26 03:56:58'),
(13, 'Putri Rahmadani', 'putri.rahma@gmail.com', NULL, '$2y$12$poWKqY23a54Kkx/bcVhsFOnpiMHep9OuwK6NKXiofXXXL1arhNdXG', '081280110011', 'Jl. Tebet Raya No. 10, Kec. Tebet, Jakarta Selatan, Prov. DKI Jakarta', 'customer', 1, NULL, '2026-11-26 03:56:58', '2026-11-26 03:56:58'),
(14, 'Dedi Kurniawan', 'dedi.kurniawan@gmail.com', NULL, '$2y$12$Gk5.PMJii.kE.x5/mgs9pu0nZQlriXB4Frts6prlpLPO4PfiKOB0G', '085361110012', 'Jl. Sei Balai No. 7, Kec. Sei Balai, Kabupaten Batu Bara, Prov. Sumatera Utara', 'customer', 0, NULL, '2026-11-26 03:56:58', '2026-11-26 03:56:58'),
(15, 'Fitriani Lubis', 'fitriani.lubis@gmail.com', NULL, '$2y$12$tw78X7WMJLIuU.ycbyoxR.WmZy8RVnruDzROyUex48S4EG5XVTsDC', '082163110013', 'Jl. Setia Budi No. 88, Kec. Medan Sunggal, Kota Medan, Prov. Sumatera Utara', 'customer', 1, NULL, '2026-11-26 03:56:59', '2026-11-26 03:56:59'),
(16, 'Ahmad Fauzi', 'ahmad.fauzi@gmail.com', NULL, '$2y$12$Ee0lDKHSOU25xOD5jnAAk.w.Ez3y6b9YlviGol2loJOMBjGR1tO3a', '081360110014', 'Jl. Dago No. 32, Kec. Coblong, Kota Bandung, Prov. Jawa Barat', 'customer', 0, NULL, '2026-11-26 03:56:59', '2026-11-26 03:56:59'),
(17, 'Laila Majnun', 'laila.majnun@gmail.com', NULL, '$2y$12$JwYHT.X/iwuRmOtxapQawOs83lZ0eHJeCqYzGh3xZwlcQ.8S/Tx2a', '085270110015', 'Jl. Merdeka Simpang Dolok, Kec. Datuk Lima Puluh, Kabupaten Batu Bara, Prov. Sumatera Utara', 'customer', 0, NULL, '2026-11-26 03:56:59', '2026-11-26 03:56:59');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`),
  ADD KEY `carts_product_id_foreign` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_invoice_number_unique` (`invoice_number`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_product_id_foreign` (`product_id`),
  ADD KEY `reviews_order_id_foreign` (`order_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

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
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
