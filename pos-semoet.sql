-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 10, 2026 at 07:06 PM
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
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

--
-- Dumping data for table `pma__export_templates`
--

INSERT INTO `pma__export_templates` (`id`, `username`, `export_type`, `template_name`, `template_data`) VALUES
(1, 'root', 'server', 'pos-semoet', '{\"quick_or_custom\":\"quick\",\"what\":\"sql\",\"db_select[]\":[\"phpmyadmin\",\"pos-semoet\",\"test\"],\"aliases_new\":\"\",\"output_format\":\"sendit\",\"filename_template\":\"@SERVER@\",\"remember_template\":\"on\",\"charset\":\"utf-8\",\"compression\":\"none\",\"maxsize\":\"\",\"codegen_structure_or_data\":\"data\",\"codegen_format\":\"0\",\"csv_separator\":\",\",\"csv_enclosed\":\"\\\"\",\"csv_escaped\":\"\\\"\",\"csv_terminated\":\"AUTO\",\"csv_null\":\"NULL\",\"csv_columns\":\"something\",\"csv_structure_or_data\":\"data\",\"excel_null\":\"NULL\",\"excel_columns\":\"something\",\"excel_edition\":\"win\",\"excel_structure_or_data\":\"data\",\"json_structure_or_data\":\"data\",\"json_unicode\":\"something\",\"latex_caption\":\"something\",\"latex_structure_or_data\":\"structure_and_data\",\"latex_structure_caption\":\"Structure of table @TABLE@\",\"latex_structure_continued_caption\":\"Structure of table @TABLE@ (continued)\",\"latex_structure_label\":\"tab:@TABLE@-structure\",\"latex_relation\":\"something\",\"latex_comments\":\"something\",\"latex_mime\":\"something\",\"latex_columns\":\"something\",\"latex_data_caption\":\"Content of table @TABLE@\",\"latex_data_continued_caption\":\"Content of table @TABLE@ (continued)\",\"latex_data_label\":\"tab:@TABLE@-data\",\"latex_null\":\"\\\\textit{NULL}\",\"mediawiki_structure_or_data\":\"data\",\"mediawiki_caption\":\"something\",\"mediawiki_headers\":\"something\",\"htmlword_structure_or_data\":\"structure_and_data\",\"htmlword_null\":\"NULL\",\"ods_null\":\"NULL\",\"ods_structure_or_data\":\"data\",\"odt_structure_or_data\":\"structure_and_data\",\"odt_relation\":\"something\",\"odt_comments\":\"something\",\"odt_mime\":\"something\",\"odt_columns\":\"something\",\"odt_null\":\"NULL\",\"pdf_report_title\":\"\",\"pdf_structure_or_data\":\"data\",\"phparray_structure_or_data\":\"data\",\"sql_include_comments\":\"something\",\"sql_header_comment\":\"\",\"sql_use_transaction\":\"something\",\"sql_compatibility\":\"NONE\",\"sql_structure_or_data\":\"structure_and_data\",\"sql_create_table\":\"something\",\"sql_auto_increment\":\"something\",\"sql_create_view\":\"something\",\"sql_create_trigger\":\"something\",\"sql_backquotes\":\"something\",\"sql_type\":\"INSERT\",\"sql_insert_syntax\":\"both\",\"sql_max_query_size\":\"50000\",\"sql_hex_for_binary\":\"something\",\"sql_utc_time\":\"something\",\"texytext_structure_or_data\":\"structure_and_data\",\"texytext_null\":\"NULL\",\"yaml_structure_or_data\":\"data\",\"\":null,\"as_separate_files\":null,\"csv_removeCRLF\":null,\"excel_removeCRLF\":null,\"json_pretty_print\":null,\"htmlword_columns\":null,\"ods_columns\":null,\"sql_dates\":null,\"sql_relation\":null,\"sql_mime\":null,\"sql_disable_fk\":null,\"sql_views_as_tables\":null,\"sql_metadata\":null,\"sql_drop_database\":null,\"sql_drop_table\":null,\"sql_if_not_exists\":null,\"sql_simple_view_export\":null,\"sql_view_current_user\":null,\"sql_or_replace_view\":null,\"sql_procedure_function\":null,\"sql_truncate\":null,\"sql_delayed\":null,\"sql_ignore\":null,\"texytext_columns\":null}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"pos-semoet\",\"table\":\"transactions\"},{\"db\":\"pos-semoet\",\"table\":\"promotions\"},{\"db\":\"pos-semoet\",\"table\":\"outlets\"},{\"db\":\"pos-semoet\",\"table\":\"migrations\"},{\"db\":\"pos-semoet\",\"table\":\"jobs\"},{\"db\":\"pos-semoet\",\"table\":\"categories\"},{\"db\":\"pos-semoet\",\"table\":\"cache\"},{\"db\":\"pos-semoet\",\"table\":\"products\"},{\"db\":\"pos-semoet\",\"table\":\"reports\"},{\"db\":\"pos-semoet\",\"table\":\"promotion_products\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-06-10 17:06:21', '{\"Console\\/Mode\":\"collapse\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `pos-semoet`
--
CREATE DATABASE IF NOT EXISTS `pos-semoet` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `pos-semoet`;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'Minuman', NULL, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(2, 'Makanan', NULL, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(3, 'Dessert', NULL, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(4, 'Snack', NULL, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(5, 'Paket', NULL, '2026-06-09 06:10:06', '2026-06-09 06:10:06');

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
(4, '2026_06_09_090242_create_outlets_table', 1),
(5, '2026_06_09_090248_create_suppliers_table', 1),
(6, '2026_06_09_090252_create_categories_table', 1),
(7, '2026_06_09_090256_create_products_table', 1),
(8, '2026_06_09_090303_create_promotions_table', 1),
(9, '2026_06_09_090307_create_promotion_products_table', 1),
(10, '2026_06_09_090311_create_transactions_table', 1),
(11, '2026_06_09_090316_create_transaction_items_table', 1),
(12, '2026_06_09_090320_create_reports_table', 1),
(13, '2026_06_09_124357_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `outlets`
--

CREATE TABLE `outlets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `outlets`
--

INSERT INTO `outlets` (`id`, `name`, `address`, `phone`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Semoet Cafe', 'Jl. Margonda Raya No. 123, Depok', '021-12345678', 1, '2026-06-09 06:10:05', '2026-06-09 06:10:05');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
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
(1, 'App\\Models\\User', 1, 'pos-token', 'f9466a00c5cbf9c38e61a97eba8921cf75e0ff2feeb07d606cd29e16c2f22e35', '[\"*\"]', '2026-06-09 06:16:07', NULL, '2026-06-09 06:11:48', '2026-06-09 06:16:07'),
(2, 'App\\Models\\User', 1, 'pos-token', 'fcd53773e7023d0e3210c0cdf8e01c432a3b91cd5bba572603b0104e0a4460d6', '[\"*\"]', NULL, NULL, '2026-06-10 05:56:51', '2026-06-10 05:56:51');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `cost_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `sell_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stock` int(11) NOT NULL DEFAULT 0,
  `stock_min` int(11) NOT NULL DEFAULT 5,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `supplier_id`, `name`, `photo`, `cost_price`, `sell_price`, `stock`, `stock_min`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Kopi Susu', NULL, 8000.00, 18000.00, 50, 5, 1, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(2, 1, 1, 'Es Teh Manis', NULL, 3000.00, 8000.00, 80, 5, 1, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(3, 1, 1, 'Cappuccino', NULL, 10000.00, 22000.00, 40, 5, 1, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(4, 1, 1, 'Matcha Latte', NULL, 12000.00, 25000.00, 30, 5, 1, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(5, 2, 2, 'Mie Goreng', NULL, 12000.00, 25000.00, 35, 5, 1, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(6, 2, 2, 'Nasi Goreng', NULL, 15000.00, 30000.00, 25, 5, 1, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(7, 2, 2, 'Roti Bakar', NULL, 8000.00, 15000.00, 4, 5, 1, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(8, 3, 2, 'Pisang Goreng', NULL, 5000.00, 12000.00, 3, 5, 1, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(9, 4, 2, 'Kentang Goreng', NULL, 7000.00, 15000.00, 20, 5, 1, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(10, 5, 2, 'Paket Hemat A', NULL, 20000.00, 38000.00, 15, 5, 1, '2026-06-09 06:10:06', '2026-06-09 06:10:06');

-- --------------------------------------------------------

--
-- Table structure for table `promotions`
--

CREATE TABLE `promotions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` enum('percent','nominal','happy_hour') NOT NULL,
  `value` decimal(12,2) NOT NULL DEFAULT 0.00,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promotion_products`
--

CREATE TABLE `promotion_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `promotion_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `outlet_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('harian','mingguan','bulanan','custom') NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `contact` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `contact`, `phone`, `address`, `created_at`, `updated_at`) VALUES
(1, 'Supplier Kopi Nusantara', 'Budi', '08123456789', 'Jakarta Selatan', '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(2, 'Distributor Bahan Makanan', 'Sari', '08987654321', 'Depok', '2026-06-09 06:10:06', '2026-06-09 06:10:06');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `outlet_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_no` varchar(255) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `payment_method` enum('tunai','qris','transfer') NOT NULL,
  `status` enum('selesai','dibatalkan') NOT NULL DEFAULT 'selesai',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `outlet_id`, `invoice_no`, `subtotal`, `discount_amount`, `total`, `payment_method`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'INV/2026/00041', 114000.00, 0.00, 114000.00, 'tunai', 'selesai', '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(2, 2, 1, 'INV/2026/00042', 155000.00, 0.00, 155000.00, 'transfer', 'selesai', '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(3, 2, 1, 'INV/2026/00043', 87000.00, 0.00, 87000.00, 'qris', 'selesai', '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(4, 2, 1, 'INV/2026/00044', 22000.00, 0.00, 22000.00, 'qris', 'selesai', '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(5, 2, 1, 'INV/2026/00045', 65000.00, 0.00, 65000.00, 'tunai', 'selesai', '2026-06-04 06:10:06', '2026-06-04 06:10:06'),
(6, 2, 1, 'INV/2026/00046', 16000.00, 0.00, 16000.00, 'qris', 'selesai', '2026-06-04 06:10:06', '2026-06-04 06:10:06'),
(7, 2, 1, 'INV/2026/00047', 126000.00, 0.00, 126000.00, 'qris', 'selesai', '2026-06-04 06:10:06', '2026-06-04 06:10:06'),
(8, 2, 1, 'INV/2026/00048', 54000.00, 0.00, 54000.00, 'transfer', 'selesai', '2026-06-05 06:10:06', '2026-06-05 06:10:06'),
(9, 2, 1, 'INV/2026/00049', 75000.00, 0.00, 75000.00, 'qris', 'selesai', '2026-06-05 06:10:06', '2026-06-05 06:10:06'),
(10, 2, 1, 'INV/2026/00050', 111000.00, 0.00, 111000.00, 'tunai', 'selesai', '2026-06-05 06:10:06', '2026-06-05 06:10:06'),
(11, 2, 1, 'INV/2026/00051', 46000.00, 0.00, 46000.00, 'qris', 'selesai', '2026-06-06 06:10:06', '2026-06-06 06:10:06'),
(12, 2, 1, 'INV/2026/00052', 16000.00, 0.00, 16000.00, 'tunai', 'selesai', '2026-06-06 06:10:06', '2026-06-06 06:10:06'),
(13, 2, 1, 'INV/2026/00053', 69000.00, 0.00, 69000.00, 'qris', 'selesai', '2026-06-06 06:10:06', '2026-06-06 06:10:06'),
(14, 2, 1, 'INV/2026/00054', 25000.00, 0.00, 25000.00, 'qris', 'selesai', '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(15, 2, 1, 'INV/2026/00055', 75000.00, 0.00, 75000.00, 'qris', 'selesai', '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(16, 2, 1, 'INV/2026/00056', 81000.00, 0.00, 81000.00, 'transfer', 'selesai', '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(17, 2, 1, 'INV/2026/00057', 125000.00, 0.00, 125000.00, 'qris', 'selesai', '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(18, 2, 1, 'INV/2026/00058', 114000.00, 0.00, 114000.00, 'qris', 'selesai', '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(19, 2, 1, 'INV/2026/00059', 49000.00, 0.00, 49000.00, 'transfer', 'selesai', '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(20, 2, 1, 'INV/2026/00060', 264000.00, 0.00, 264000.00, 'transfer', 'selesai', '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(21, 2, 1, 'INV/2026/00061', 78000.00, 0.00, 78000.00, 'transfer', 'selesai', '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(22, 2, 1, 'INV/2026/00062', 194000.00, 0.00, 194000.00, 'transfer', 'selesai', '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(23, 2, 1, 'INV/2026/00063', 24000.00, 0.00, 24000.00, 'transfer', 'selesai', '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(24, 2, 1, 'INV/2026/00064', 140000.00, 0.00, 140000.00, 'qris', 'selesai', '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(25, 2, 1, 'INV/2026/00065', 74000.00, 0.00, 74000.00, 'qris', 'selesai', '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(26, 2, 1, 'INV/2026/00066', 30000.00, 0.00, 30000.00, 'transfer', 'selesai', '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(27, 2, 1, 'INV/2026/00067', 38000.00, 0.00, 38000.00, 'tunai', 'selesai', '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(28, 2, 1, 'INV/2026/00068', 45000.00, 0.00, 45000.00, 'tunai', 'selesai', '2026-06-09 06:10:06', '2026-06-09 06:10:06');

-- --------------------------------------------------------

--
-- Table structure for table `transaction_items`
--

CREATE TABLE `transaction_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `unit_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `cost_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaction_items`
--

INSERT INTO `transaction_items` (`id`, `transaction_id`, `product_id`, `qty`, `unit_price`, `cost_price`, `discount`, `subtotal`, `created_at`, `updated_at`) VALUES
(1, 1, 10, 3, 38000.00, 20000.00, 0.00, 114000.00, '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(2, 2, 5, 3, 25000.00, 12000.00, 0.00, 75000.00, '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(3, 2, 7, 2, 15000.00, 8000.00, 0.00, 30000.00, '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(4, 2, 4, 2, 25000.00, 12000.00, 0.00, 50000.00, '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(5, 3, 8, 1, 12000.00, 5000.00, 0.00, 12000.00, '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(6, 3, 4, 3, 25000.00, 12000.00, 0.00, 75000.00, '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(7, 4, 3, 1, 22000.00, 10000.00, 0.00, 22000.00, '2026-06-03 06:10:06', '2026-06-03 06:10:06'),
(8, 5, 9, 1, 15000.00, 7000.00, 0.00, 15000.00, '2026-06-04 06:10:06', '2026-06-04 06:10:06'),
(9, 5, 4, 2, 25000.00, 12000.00, 0.00, 50000.00, '2026-06-04 06:10:06', '2026-06-04 06:10:06'),
(10, 6, 2, 2, 8000.00, 3000.00, 0.00, 16000.00, '2026-06-04 06:10:06', '2026-06-04 06:10:06'),
(11, 7, 9, 3, 15000.00, 7000.00, 0.00, 45000.00, '2026-06-04 06:10:06', '2026-06-04 06:10:06'),
(12, 7, 3, 3, 22000.00, 10000.00, 0.00, 66000.00, '2026-06-04 06:10:06', '2026-06-04 06:10:06'),
(13, 7, 9, 1, 15000.00, 7000.00, 0.00, 15000.00, '2026-06-04 06:10:06', '2026-06-04 06:10:06'),
(14, 8, 1, 3, 18000.00, 8000.00, 0.00, 54000.00, '2026-06-05 06:10:06', '2026-06-05 06:10:06'),
(15, 9, 3, 1, 22000.00, 10000.00, 0.00, 22000.00, '2026-06-05 06:10:06', '2026-06-05 06:10:06'),
(16, 9, 10, 1, 38000.00, 20000.00, 0.00, 38000.00, '2026-06-05 06:10:06', '2026-06-05 06:10:06'),
(17, 9, 9, 1, 15000.00, 7000.00, 0.00, 15000.00, '2026-06-05 06:10:06', '2026-06-05 06:10:06'),
(18, 10, 1, 2, 18000.00, 8000.00, 0.00, 36000.00, '2026-06-05 06:10:06', '2026-06-05 06:10:06'),
(19, 10, 5, 2, 25000.00, 12000.00, 0.00, 50000.00, '2026-06-05 06:10:06', '2026-06-05 06:10:06'),
(20, 10, 4, 1, 25000.00, 12000.00, 0.00, 25000.00, '2026-06-05 06:10:06', '2026-06-05 06:10:06'),
(21, 11, 2, 2, 8000.00, 3000.00, 0.00, 16000.00, '2026-06-06 06:10:06', '2026-06-06 06:10:06'),
(22, 11, 6, 1, 30000.00, 15000.00, 0.00, 30000.00, '2026-06-06 06:10:06', '2026-06-06 06:10:06'),
(23, 12, 2, 2, 8000.00, 3000.00, 0.00, 16000.00, '2026-06-06 06:10:06', '2026-06-06 06:10:06'),
(24, 13, 2, 3, 8000.00, 3000.00, 0.00, 24000.00, '2026-06-06 06:10:06', '2026-06-06 06:10:06'),
(25, 13, 9, 3, 15000.00, 7000.00, 0.00, 45000.00, '2026-06-06 06:10:06', '2026-06-06 06:10:06'),
(26, 14, 4, 1, 25000.00, 12000.00, 0.00, 25000.00, '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(27, 15, 5, 3, 25000.00, 12000.00, 0.00, 75000.00, '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(28, 16, 3, 3, 22000.00, 10000.00, 0.00, 66000.00, '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(29, 16, 9, 1, 15000.00, 7000.00, 0.00, 15000.00, '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(30, 17, 4, 3, 25000.00, 12000.00, 0.00, 75000.00, '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(31, 17, 4, 2, 25000.00, 12000.00, 0.00, 50000.00, '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(32, 18, 10, 1, 38000.00, 20000.00, 0.00, 38000.00, '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(33, 18, 10, 2, 38000.00, 20000.00, 0.00, 76000.00, '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(34, 19, 8, 2, 12000.00, 5000.00, 0.00, 24000.00, '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(35, 19, 4, 1, 25000.00, 12000.00, 0.00, 25000.00, '2026-06-07 06:10:06', '2026-06-07 06:10:06'),
(36, 20, 10, 3, 38000.00, 20000.00, 0.00, 114000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(37, 20, 5, 3, 25000.00, 12000.00, 0.00, 75000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(38, 20, 4, 3, 25000.00, 12000.00, 0.00, 75000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(39, 21, 7, 2, 15000.00, 8000.00, 0.00, 30000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(40, 21, 6, 1, 30000.00, 15000.00, 0.00, 30000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(41, 21, 1, 1, 18000.00, 8000.00, 0.00, 18000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(42, 22, 9, 2, 15000.00, 7000.00, 0.00, 30000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(43, 22, 4, 2, 25000.00, 12000.00, 0.00, 50000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(44, 22, 10, 3, 38000.00, 20000.00, 0.00, 114000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(45, 23, 2, 3, 8000.00, 3000.00, 0.00, 24000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(46, 24, 6, 3, 30000.00, 15000.00, 0.00, 90000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(47, 24, 5, 2, 25000.00, 12000.00, 0.00, 50000.00, '2026-06-08 06:10:06', '2026-06-08 06:10:06'),
(48, 25, 8, 3, 12000.00, 5000.00, 0.00, 36000.00, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(49, 25, 10, 1, 38000.00, 20000.00, 0.00, 38000.00, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(50, 26, 9, 2, 15000.00, 7000.00, 0.00, 30000.00, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(51, 27, 10, 1, 38000.00, 20000.00, 0.00, 38000.00, '2026-06-09 06:10:06', '2026-06-09 06:10:06'),
(52, 28, 9, 3, 15000.00, 7000.00, 0.00, 45000.00, '2026-06-09 06:10:06', '2026-06-09 06:10:06');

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
  `role` enum('admin','kasir') NOT NULL DEFAULT 'kasir',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `is_active`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin Semoet', 'admin@semoet.com', NULL, '$2y$12$P.PojS2DI1OJrFZYxpSDoe7m7bEbyxzn84wz/gPtZbeOukH72YvEG', 'admin', 1, NULL, '2026-06-09 06:10:05', '2026-06-09 06:10:05'),
(2, 'Fauzan Falah', 'kasir@semoet.com', NULL, '$2y$12$XI7p4b/ueGG20NNdBTvPUuKQEd30m7K7qOljQ1kvhnyrczxLA0wQm', 'kasir', 1, NULL, '2026-06-09 06:10:06', '2026-06-09 06:10:06');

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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `outlets`
--
ALTER TABLE `outlets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_supplier_id_foreign` (`supplier_id`);

--
-- Indexes for table `promotions`
--
ALTER TABLE `promotions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `promotion_products`
--
ALTER TABLE `promotion_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `promotion_products_promotion_id_foreign` (`promotion_id`),
  ADD KEY `promotion_products_product_id_foreign` (`product_id`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reports_user_id_foreign` (`user_id`),
  ADD KEY `reports_outlet_id_foreign` (`outlet_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_invoice_no_unique` (`invoice_no`),
  ADD KEY `transactions_user_id_foreign` (`user_id`),
  ADD KEY `transactions_outlet_id_foreign` (`outlet_id`);

--
-- Indexes for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_items_transaction_id_foreign` (`transaction_id`),
  ADD KEY `transaction_items_product_id_foreign` (`product_id`);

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
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `outlets`
--
ALTER TABLE `outlets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `promotions`
--
ALTER TABLE `promotions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `promotion_products`
--
ALTER TABLE `promotion_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `transaction_items`
--
ALTER TABLE `transaction_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `promotion_products`
--
ALTER TABLE `promotion_products`
  ADD CONSTRAINT `promotion_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `promotion_products_promotion_id_foreign` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_outlet_id_foreign` FOREIGN KEY (`outlet_id`) REFERENCES `outlets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_outlet_id_foreign` FOREIGN KEY (`outlet_id`) REFERENCES `outlets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD CONSTRAINT `transaction_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_items_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
