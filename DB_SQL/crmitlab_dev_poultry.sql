-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 23, 2025 at 03:05 PM
-- Server version: 10.6.24-MariaDB
-- PHP Version: 8.4.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `crmitlab_dev_poultry`
--

-- --------------------------------------------------------

--
-- Table structure for table `ac_banks`
--

CREATE TABLE `ac_banks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bank_name` varchar(127) NOT NULL,
  `bank_head_office_address` varchar(127) DEFAULT NULL,
  `division_id` bigint(20) UNSIGNED DEFAULT NULL,
  `district_id` bigint(20) UNSIGNED DEFAULT NULL,
  `upazila_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_web_address` varchar(127) DEFAULT NULL,
  `bank_swift_code` varchar(55) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ac_banks`
--

INSERT INTO `ac_banks` (`id`, `bank_name`, `bank_head_office_address`, `division_id`, `district_id`, `upazila_id`, `bank_web_address`, `bank_swift_code`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Bkash', 'Dhaka, Bangladesh', NULL, NULL, NULL, 'https://www.bkash.com', 'BKASHBDDH', NULL, NULL, 1, '2025-08-25 23:07:14', '2025-08-25 23:07:14'),
(3, 'Rocket', 'Dhaka, Bangladesh', NULL, NULL, NULL, 'https://www.dutchbanglabank.com/rocket', 'DBBLBDDH', NULL, NULL, 1, '2025-08-25 23:07:14', '2025-08-25 23:07:14'),
(4, 'Nagad', 'Dhaka, Bangladesh', NULL, NULL, NULL, 'https://www.nagad.com.bd', 'NAGADBDDH', NULL, NULL, 1, '2025-08-25 23:07:14', '2025-08-25 23:07:14'),
(5, 'Bkash', 'Dhaka, Bangladesh', NULL, NULL, NULL, 'https://www.bkash.com', 'BKASHBDDH', NULL, NULL, 1, '2025-08-25 23:07:30', '2025-08-25 23:07:30'),
(6, 'Rocket', 'Dhaka, Bangladesh', NULL, NULL, NULL, 'https://www.dutchbanglabank.com/rocket', 'DBBLBDDH', NULL, NULL, 1, '2025-08-25 23:07:30', '2025-08-25 23:07:30'),
(7, 'Nagad', 'Dhaka, Bangladesh', NULL, NULL, NULL, 'https://www.nagad.com.bd', 'NAGADBDDH', NULL, NULL, 1, '2025-08-25 23:07:30', '2025-08-25 23:07:30');

-- --------------------------------------------------------

--
-- Table structure for table `ac_bank_accounts`
--

CREATE TABLE `ac_bank_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_account_title` varchar(127) NOT NULL,
  `number` varchar(127) DEFAULT NULL,
  `bank_account_type` tinyint(4) NOT NULL COMMENT '1=Personal, 2=Company, 3=Current, 4=Savings, 5=Salary, 6=MFS',
  `bank_account_opening_date` datetime NOT NULL,
  `bank_account_opening_amount` double NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_bank_books`
--

CREATE TABLE `ac_bank_books` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_ac_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_reference` varchar(55) DEFAULT NULL,
  `bank_reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_transaction_for` varchar(55) DEFAULT NULL,
  `bank_transaction_for_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_transaction_event` varchar(55) DEFAULT NULL,
  `bank_transaction_event_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_transaction_date` datetime DEFAULT NULL,
  `bank_transaction_type` varchar(55) DEFAULT NULL,
  `client_bank_account` varchar(55) DEFAULT NULL,
  `client_bank_name` varchar(55) DEFAULT NULL,
  `client_cheque_no` varchar(55) DEFAULT NULL,
  `client_cheque_date` date DEFAULT NULL,
  `bank_cheque_action` varchar(55) DEFAULT NULL,
  `bank_cheque_action_date` datetime DEFAULT NULL,
  `bank_transaction_number` varchar(127) DEFAULT NULL,
  `bank_transaction_amount_in` double DEFAULT 0,
  `bank_transaction_amount_out` double DEFAULT 0,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_bank_branches`
--

CREATE TABLE `ac_bank_branches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bank_id` bigint(20) UNSIGNED DEFAULT NULL,
  `division_id` bigint(20) UNSIGNED DEFAULT NULL,
  `district_id` bigint(20) UNSIGNED DEFAULT NULL,
  `upazila_id` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_address` varchar(127) NOT NULL,
  `branch_swift_code` varchar(55) NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_cash_accounts`
--

CREATE TABLE `ac_cash_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_account_title` varchar(127) NOT NULL COMMENT 'main_cash, patty_cash, counter_cash',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_cash_books`
--

CREATE TABLE `ac_cash_books` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_ac_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_reference` varchar(55) DEFAULT NULL,
  `cash_reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_transaction_for` varchar(55) DEFAULT NULL,
  `cash_transaction_for_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_transaction_event` varchar(55) DEFAULT NULL,
  `cash_transaction_event_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_transaction_date` datetime NOT NULL,
  `cash_transaction_amount_in` double NOT NULL DEFAULT 0,
  `cash_transaction_amount_out` double NOT NULL DEFAULT 0,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_fixed_assets`
--

CREATE TABLE `ac_fixed_assets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fixed_asset_source_type` int(11) DEFAULT NULL COMMENT 'Opening time asset = 1 | purchase asset = 2 | valuation = 3',
  `fixed_asset_source_id` int(11) DEFAULT NULL,
  `fixed_asset_type` bigint(20) UNSIGNED DEFAULT NULL,
  `fixed_asset_date` datetime DEFAULT NULL,
  `fixed_asset_price` double DEFAULT NULL,
  `fixed_asset_life_year` double DEFAULT NULL,
  `fixed_asset_yearly_depriciation_percent` double DEFAULT NULL,
  `fixed_asset_yearly_depriciation_amount` double DEFAULT NULL,
  `fixed_asset_note` varchar(256) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_fixed_asset_lists`
--

CREATE TABLE `ac_fixed_asset_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fixed_asset_id` bigint(20) UNSIGNED NOT NULL,
  `fixed_asset_type` bigint(20) UNSIGNED DEFAULT NULL,
  `fixed_asset_name` varchar(255) DEFAULT NULL,
  `fixed_asset_list_price` double DEFAULT NULL,
  `fixed_asset_life_year` double DEFAULT NULL,
  `fixed_asset_yearly_depriciation_percent` double DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_fixed_asset_types`
--

CREATE TABLE `ac_fixed_asset_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fixed_asset_type_title` varchar(127) NOT NULL COMMENT 'Like: land, printer, office space, building, computer etc',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_heads`
--

CREATE TABLE `ac_heads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `parent_head_id` bigint(20) UNSIGNED DEFAULT NULL,
  `accept_child` tinyint(1) NOT NULL COMMENT '1=yes | 0=No',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_investments`
--

CREATE TABLE `ac_investments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED NOT NULL,
  `invest_date` datetime NOT NULL,
  `invest_amount` double NOT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_loans`
--

CREATE TABLE `ac_loans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `loan_date` datetime NOT NULL,
  `loan_duration` double DEFAULT NULL,
  `loan_interest_rate` double DEFAULT NULL,
  `loan_interest_amount` double DEFAULT NULL,
  `loan_amount` double DEFAULT NULL,
  `loan_note` varchar(256) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_loan_details`
--

CREATE TABLE `ac_loan_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `loan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `loan_amount` double DEFAULT NULL,
  `loan_interest_amount` double DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_loan_payments`
--

CREATE TABLE `ac_loan_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `loan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `loan_payment_date` datetime DEFAULT NULL,
  `loan_payment_amount` double DEFAULT NULL,
  `loan_interest_amount` double DEFAULT NULL,
  `loan_payment_note` longtext DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ac_transactions`
--

CREATE TABLE `ac_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_book_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_book_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_reference` varchar(55) DEFAULT NULL,
  `transaction_reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_for` varchar(55) DEFAULT NULL,
  `transaction_for_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_event` varchar(55) DEFAULT NULL,
  `transaction_event_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_date` datetime NOT NULL,
  `head_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_amount_dr` double NOT NULL DEFAULT 0,
  `transaction_amount_cr` double NOT NULL DEFAULT 0,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance_types`
--

CREATE TABLE `attendance_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attendence_type` varchar(57) NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `basic_setups`
--

CREATE TABLE `basic_setups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `language_id` bigint(20) UNSIGNED DEFAULT NULL,
  `timezone_id` bigint(20) UNSIGNED DEFAULT NULL,
  `dateformat_id` bigint(20) UNSIGNED DEFAULT NULL,
  `currency_id` bigint(20) UNSIGNED DEFAULT NULL,
  `theme_color_id` bigint(20) UNSIGNED DEFAULT NULL,
  `print_setup_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_setup_id` bigint(20) UNSIGNED DEFAULT NULL,
  `decimal_point_length` tinyint(3) UNSIGNED DEFAULT NULL,
  `working_day` tinyint(3) UNSIGNED DEFAULT NULL,
  `number_of_week` tinyint(3) UNSIGNED DEFAULT NULL,
  `number_of_day_of_year` tinyint(3) UNSIGNED DEFAULT NULL,
  `number_of_month` tinyint(3) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `batches`
--

CREATE TABLE `batches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shade_id` bigint(20) UNSIGNED NOT NULL,
  `batch_number` varchar(55) NOT NULL,
  `batch_title` varchar(127) NOT NULL,
  `batch_note` varchar(256) DEFAULT NULL,
  `production_item_type` varchar(55) NOT NULL COMMENT 'broiler | layer',
  `batch_standard_quantity` int(11) NOT NULL COMMENT 'How many chicks should be placed',
  `batch_start_date` datetime NOT NULL,
  `batch_end_date` datetime DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 2=ready for sale | 3=sold | 4=delivered and close batch | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `branch_name` varchar(255) NOT NULL,
  `branch_address` text DEFAULT NULL,
  `company_mobile` varchar(255) DEFAULT NULL,
  `company_email` varchar(255) DEFAULT NULL,
  `branch_manager` varchar(255) DEFAULT NULL,
  `branch_manager_id` varchar(255) DEFAULT NULL,
  `branch_reg_no` varchar(255) DEFAULT NULL,
  `branch_start_date` date DEFAULT NULL,
  `branch_last_reg_date` date DEFAULT NULL,
  `branch_next_reg_renewal_date` date DEFAULT NULL,
  `created_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branch_users`
--

CREATE TABLE `branch_users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('adminsumona@gmail.com|103.176.2.185', 'i:2;', 1761739082),
('adminsumona@gmail.com|103.176.2.185:timer', 'i:1761739082;', 1761739082),
('adminsumona@gmail.com|127.0.0.1', 'i:1;', 1760356900),
('adminsumona@gmail.com|127.0.0.1:timer', 'i:1760356900;', 1760356900),
('fieldofficer@gmail.com|103.176.2.185', 'i:2;', 1761475935),
('fieldofficer@gmail.com|103.176.2.185:timer', 'i:1761475935;', 1761475935),
('fieldofficer@gmail.com|118.179.207.109', 'i:3;', 1762945984),
('fieldofficer@gmail.com|118.179.207.109:timer', 'i:1762945984;', 1762945984),
('manager@gmail.com|42.0.4.209', 'i:1;', 1761495530),
('manager@gmail.com|42.0.4.209:timer', 'i:1761495530;', 1761495530),
('test@g.com|103.176.2.185', 'i:1;', 1762844063),
('test@g.com|103.176.2.185:timer', 'i:1762844063;', 1762844063),
('test@g.com|103.59.39.100', 'i:1;', 1762520259),
('test@g.com|103.59.39.100:timer', 'i:1762520259;', 1762520259);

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
-- Table structure for table `company_setups`
--

CREATE TABLE `company_setups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `moto` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `owner_name` varchar(255) DEFAULT NULL,
  `company_reg_no` varchar(255) DEFAULT NULL,
  `company_reg_date` datetime DEFAULT NULL,
  `company_last_reg_date` datetime DEFAULT NULL,
  `company_next_renewal_date` datetime DEFAULT NULL,
  `domain` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `created_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `value` varchar(255) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `damage_records`
--

CREATE TABLE `damage_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `damage_record_date` datetime DEFAULT NULL,
  `damage_record_amount` double DEFAULT NULL,
  `damage_record_discount_amount` double DEFAULT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `damage_record_items`
--

CREATE TABLE `damage_record_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `damage_record_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `damage_return_product_quantity` int(11) DEFAULT NULL,
  `damage_return_product_price` double DEFAULT NULL,
  `damage_return_item_discount` double DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `date_formats`
--

CREATE TABLE `date_formats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `value` varchar(255) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `designations`
--

CREATE TABLE `designations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `designation_title` varchar(127) NOT NULL,
  `designation_type` varchar(55) NOT NULL,
  `designation_note` varchar(256) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `districts`
--

CREATE TABLE `districts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `division_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(127) NOT NULL,
  `bn_name` varchar(127) DEFAULT NULL,
  `url` varchar(127) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `divisions`
--

CREATE TABLE `divisions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(127) NOT NULL,
  `bn_name` varchar(127) DEFAULT NULL,
  `url` varchar(127) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `domains`
--

CREATE TABLE `domains` (
  `id` int(10) UNSIGNED NOT NULL,
  `domain` varchar(255) NOT NULL,
  `tenant_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `egg_collections`
--

CREATE TABLE `egg_collections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `field_officer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `egg_collection_date` datetime NOT NULL,
  `egg_category` varchar(7) NOT NULL COMMENT 'A,B,C,D,E,F',
  `egg_collection_quantity` int(11) NOT NULL,
  `egg_collection_on_live_chicken` int(11) DEFAULT NULL COMMENT 'How many chicken live in this stock',
  `egg_collection_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `egg_sales`
--

CREATE TABLE `egg_sales` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `egg_sale_date` datetime NOT NULL,
  `egg_sale_category` varchar(7) DEFAULT NULL,
  `egg_sale_quantity` int(11) DEFAULT NULL,
  `egg_sale_rate` double NOT NULL,
  `egg_sale_collection_amount` double NOT NULL,
  `egg_sale_by` int(11) DEFAULT NULL COMMENT 'Who sale this',
  `egg_sale_delivery_by` bigint(20) UNSIGNED DEFAULT NULL,
  `egg_sale_delivery_quantity` int(11) DEFAULT NULL,
  `egg_sale_delivery_date` datetime DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employe_daily_attendances`
--

CREATE TABLE `employe_daily_attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `emp_att_date` datetime NOT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `attendence_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emp_current_infos`
--

CREATE TABLE `emp_current_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `designation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sal_desig_basic` double NOT NULL DEFAULT 0,
  `sal_desig_medical` double NOT NULL DEFAULT 0,
  `sal_desig_house_rent` double NOT NULL DEFAULT 0,
  `sal_desig_transport_allowance` double NOT NULL DEFAULT 0,
  `sal_desig_dining_allowance` double NOT NULL DEFAULT 0,
  `sal_desig_attendance_bonus` double NOT NULL DEFAULT 0,
  `sal_desig_other_pay` double NOT NULL DEFAULT 0,
  `sal_desig_effective_from` date NOT NULL,
  `sal_desig_effective_to` date DEFAULT NULL,
  `sal_desig_note` varchar(256) DEFAULT NULL,
  `performance_score` double NOT NULL DEFAULT 0,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emp_education_infos`
--

CREATE TABLE `emp_education_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `examination` varchar(100) NOT NULL,
  `year` int(11) NOT NULL,
  `gpa` decimal(3,2) NOT NULL,
  `institution` varchar(255) DEFAULT NULL,
  `board` varchar(100) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emp_experience_infos`
--

CREATE TABLE `emp_experience_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `position` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense_vouchers`
--

CREATE TABLE `expense_vouchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED NOT NULL,
  `head_id` bigint(20) UNSIGNED NOT NULL,
  `exp_voucher_date` datetime NOT NULL,
  `exp_voucehr_note` varchar(512) NOT NULL,
  `exp_voucerh_amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense_voucher_payments`
--

CREATE TABLE `expense_voucher_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED NOT NULL,
  `exp_vou_id` bigint(20) UNSIGNED NOT NULL,
  `exp_vou_pay_date` datetime NOT NULL,
  `exp_vou_pay_amount` double NOT NULL,
  `exp_vou_pay_note` varchar(512) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `feed_reports`
--

CREATE TABLE `feed_reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `field_officer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `feed_report_consume` double NOT NULL DEFAULT 0,
  `feed_report_consume_actual` double NOT NULL DEFAULT 0,
  `feed_report_weight_actual` double NOT NULL DEFAULT 0,
  `feed_report_deth_count` int(11) NOT NULL DEFAULT 0,
  `feed_report_time` datetime NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feed_report_parameters`
--

CREATE TABLE `feed_report_parameters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `feed_param_age` int(11) NOT NULL,
  `feed_param_standard_feed` double NOT NULL DEFAULT 0,
  `feed_param_standard_weight` double NOT NULL DEFAULT 0,
  `feed_param_work_schedule` varchar(512) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `field_officers`
--

CREATE TABLE `field_officers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `officer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `assigned_date` datetime DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 2=inactive | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `images`
--

CREATE TABLE `images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `img_url_id` int(11) DEFAULT NULL,
  `img_name` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `image_urls`
--

CREATE TABLE `image_urls` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `img_base_url` varchar(255) DEFAULT NULL,
  `img_folder_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `income_vouchers`
--

CREATE TABLE `income_vouchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED NOT NULL,
  `head_id` bigint(20) UNSIGNED NOT NULL,
  `inc_voucher_date` datetime NOT NULL,
  `inc_voucehr_note` varchar(512) NOT NULL,
  `inc_voucerh_amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `income_voucher_payments`
--

CREATE TABLE `income_voucher_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED NOT NULL,
  `inc_vou_id` bigint(20) UNSIGNED NOT NULL,
  `inc_vou_pay_date` datetime NOT NULL,
  `inc_vou_pay_amount` double NOT NULL,
  `inc_vou_pay_note` varchar(512) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_setups`
--

CREATE TABLE `invoice_setups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `header_type` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `brief` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `header_banner` varchar(255) DEFAULT NULL,
  `footer_type` varchar(255) DEFAULT NULL,
  `show_date` tinyint(1) NOT NULL DEFAULT 0,
  `show_time` tinyint(1) NOT NULL DEFAULT 0,
  `show_page_number` tinyint(1) NOT NULL DEFAULT 0,
  `show_printed_by` tinyint(1) NOT NULL DEFAULT 0,
  `org_mail` varchar(255) DEFAULT NULL,
  `org_phone` varchar(255) DEFAULT NULL,
  `org_website` varchar(255) DEFAULT NULL,
  `org_address` varchar(255) DEFAULT NULL,
  `footer_banner` varchar(255) DEFAULT NULL,
  `watermark_type` varchar(255) DEFAULT NULL,
  `watermark_text` varchar(255) DEFAULT NULL,
  `watermark_image` varchar(255) DEFAULT NULL,
  `white_print` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `manufacturers`
--

CREATE TABLE `manufacturers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `manuf_name` varchar(127) NOT NULL,
  `manuf_address` varchar(127) DEFAULT NULL,
  `division_id` bigint(20) UNSIGNED DEFAULT NULL,
  `district_id` bigint(20) UNSIGNED DEFAULT NULL,
  `upazila_id` bigint(20) UNSIGNED DEFAULT NULL,
  `manuf_origin` varchar(127) DEFAULT NULL,
  `manuf_phone` varchar(27) DEFAULT NULL,
  `manuf_email` varchar(55) DEFAULT NULL,
  `manuf_web_address` varchar(127) DEFAULT NULL,
  `manuf_note` varchar(256) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `medicine_reports`
--

CREATE TABLE `medicine_reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `field_officer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `medicine_report_at_six_eleven_id` bigint(20) UNSIGNED DEFAULT NULL,
  `medicine_report_at_six_eleven_quantity` double NOT NULL DEFAULT 0,
  `medicine_report_at_twelve_four_id` bigint(20) UNSIGNED DEFAULT NULL,
  `medicine_report_at_twelve_four_quantity` double NOT NULL DEFAULT 0,
  `medicine_report_at_five_ten_id` bigint(20) UNSIGNED DEFAULT NULL,
  `medicine_report_at_five_ten_quantity` double NOT NULL DEFAULT 0,
  `medicine_report_with_food_id` bigint(20) UNSIGNED DEFAULT NULL,
  `medicine_report_with_food_quantity` double NOT NULL DEFAULT 0,
  `medicine_report_fided_by` bigint(20) UNSIGNED DEFAULT NULL COMMENT 'Who feed the medicine, e.g. khamari id',
  `medicine_report_time` datetime NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=created, 1=approved, 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
(4, '2019_09_15_000010_create_tenants_table', 1),
(5, '2019_09_15_000020_create_domains_table', 1),
(6, '2025_06_22_042832_create_subscription_requests_table', 1),
(7, '2025_06_22_051445_create_tenant_infos_table', 1),
(8, '2025_06_22_080015_create_divisions_table', 1),
(9, '2025_06_22_080016_create_districts_table', 1),
(10, '2025_06_22_080017_create_upazilas_table', 1),
(11, '2025_06_22_080018_create_unions_table', 1),
(12, '2025_06_22_080019_create_module_setups_table', 1),
(13, '2025_06_22_153121_create_sub_module_setups_table', 1),
(14, '2025_06_22_153122_create_permission_tables', 1),
(15, '2025_07_03_065816_create_timezones_table', 1),
(16, '2025_07_03_074944_create_date_formats_table', 1),
(17, '2025_07_03_074958_create_currencies_table', 1),
(18, '2025_07_03_075048_create_languages_table', 1),
(19, '2025_07_03_075049_create_image_urls_table', 1),
(20, '2025_07_03_075050_create_images_table', 1),
(21, '2025_07_03_090935_create_print_setups_table', 1),
(22, '2025_07_03_090950_create_invoice_setups_table', 1),
(23, '2025_07_03_110548_create_theme_colors_table', 1),
(24, '2025_07_03_113203_create_basic_setups_table', 1),
(25, '2025_07_13_081937_create_company_setups_table', 1),
(26, '2025_07_13_092339_create_branches_table', 1),
(27, '2025_07_13_092412_create_party_types_table', 1),
(28, '2025_07_13_092413_create_parties_table', 1),
(29, '2025_07_14_072324_create_shades_table', 1),
(30, '2025_07_15_054652_create_notes_table', 1),
(31, '2025_07_15_054653_create_ac_heads_table', 1),
(32, '2025_07_15_054709_create_ac_cash_accounts_table', 1),
(33, '2025_07_15_054725_create_ac_cash_books_table', 1),
(34, '2025_07_15_054738_create_ac_banks_table', 1),
(35, '2025_07_16_095243_create_ac_bank_branches_table', 1),
(36, '2025_07_16_114313_create_ac_bank_accounts_table', 1),
(37, '2025_07_16_121041_create_ac_bank_books_table', 1),
(38, '2025_07_16_130007_create_ac_transactions_table', 1),
(39, '2025_07_17_053046_create_shade_equipment_table', 1),
(40, '2025_07_17_053444_create_batches_table', 1),
(41, '2025_07_17_060713_create_manufacturers_table', 1),
(42, '2025_07_17_071852_create_units_table', 1),
(43, '2025_07_17_071854_create_product_categories_table', 1),
(44, '2025_07_17_071927_create_products_table', 1),
(45, '2025_07_17_102848_create_purchase_invoices_table', 1),
(46, '2025_07_17_103240_create_purchase_invoice_items_table', 1),
(47, '2025_07_17_103250_create_purchase_invoice_payments_table', 1),
(48, '2025_07_17_103301_create_stores_table', 1),
(49, '2025_07_17_103309_create_store_logs_table', 1),
(50, '2025_07_20_114233_create_branch_users_table', 1),
(51, '2025_07_21_050016_create_sale_invoices_table', 1),
(52, '2025_07_21_050024_create_sale_invoice_items_table', 1),
(53, '2025_07_21_050125_create_sale_invoice_payments_table', 1),
(54, '2025_07_23_180034_create_purchase_returns_table', 1),
(55, '2025_07_23_180058_create_purchase_return_items_table', 1),
(56, '2025_07_23_180121_create_sale_returns_table', 1),
(57, '2025_07_23_180127_create_sale_return_items_table', 1),
(58, '2025_07_24_095938_create_damage_records_table', 1),
(59, '2025_07_24_095944_create_damage_record_items_table', 1),
(60, '2025_07_27_121603_create_income_vouchers_table', 1),
(61, '2025_07_27_121615_create_income_voucher_payments_table', 1),
(62, '2025_07_27_121630_create_expense_vouchers_table', 1),
(63, '2025_07_27_121638_create_expense_voucher_payments_table', 1),
(64, '2025_07_30_075349_create_shade_stores_table', 1),
(65, '2025_07_30_075355_create_shade_store_logs_table', 1),
(66, '2025_07_30_090812_create_medicine_reports_table', 1),
(67, '2025_07_30_153741_create_egg_collections_table', 1),
(68, '2025_07_30_153747_create_egg_sales_table', 1),
(69, '2025_07_31_052458_create_ac_investments_table', 2),
(70, '2025_07_31_052521_create_ac_fixed_asset_types_table', 2),
(71, '2025_07_31_052526_create_ac_fixed_assets_table', 2),
(72, '2025_07_31_052540_create_ac_loans_table', 2),
(73, '2025_07_31_052552_create_ac_loan_details_table', 2),
(74, '2025_07_31_052600_create_ac_loan_payments_table', 2),
(75, '2025_08_06_112321_create_designations_table', 3),
(76, '2025_08_06_112333_create_attendance_types_table', 3),
(77, '2025_08_06_112413_create_employe_daily_attendances_table', 3),
(78, '2025_08_07_040853_create_salary_setup_designation_wises_table', 3),
(79, '2025_08_07_040921_create_salary_setup_employee_extra_benefits_table', 3),
(80, '2025_08_07_041004_create_salary_pay_advances_table', 3),
(81, '2025_08_07_041052_create_salary_setup_monthlies_table', 3),
(82, '2025_08_07_041138_create_salary_pay_monthlies_table', 3),
(83, '2025_08_10_072359_create_field_officers_table', 3),
(84, '2025_08_10_103706_create_feed_report_parameters_table', 3),
(85, '2025_08_10_103714_create_feed_reports_table', 3),
(86, '2025_08_28_111418_create_ac_fixed_asset_lists_table', 4),
(87, '2025_08_29_175521_create_emp_education_infos_table', 4),
(88, '2025_08_29_175613_create_emp_experience_infos_table', 4),
(89, '2025_08_29_175631_create_emp_current_infos_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 24);

-- --------------------------------------------------------

--
-- Table structure for table `module_setups`
--

CREATE TABLE `module_setups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `created_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `module_setups`
--

INSERT INTO `module_setups` (`id`, `title`, `description`, `status`, `created_by_id`, `updated_by_id`, `created_at`, `updated_at`) VALUES
(1, 'purchase', NULL, 1, NULL, NULL, '2025-09-10 01:11:17', '2025-09-10 01:11:17'),
(2, 'basic setup', 'basic setup module', 1, NULL, NULL, '2025-09-10 04:36:55', '2025-09-10 04:36:55');

-- --------------------------------------------------------

--
-- Table structure for table `notes`
--

CREATE TABLE `notes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `parties`
--

CREATE TABLE `parties` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_img_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_name` varchar(255) NOT NULL,
  `party_mobile` varchar(255) DEFAULT NULL,
  `party_email` varchar(255) DEFAULT NULL,
  `party_present_address` text DEFAULT NULL,
  `party_present_ps` varchar(255) DEFAULT NULL,
  `party_present_district` varchar(255) DEFAULT NULL,
  `party_parmanent_address` text DEFAULT NULL,
  `party_parmanent_ps` varchar(255) DEFAULT NULL,
  `party_parmanent_district` varchar(255) DEFAULT NULL,
  `created_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `party_types`
--

CREATE TABLE `party_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_type_title` varchar(255) NOT NULL,
  `created_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `submodule_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `submodule_id`, `created_at`, `updated_at`) VALUES
(1, 'add', 'web', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `print_setups`
--

CREATE TABLE `print_setups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `header_type` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `brief` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `header_banner` varchar(255) DEFAULT NULL,
  `footer_type` varchar(255) DEFAULT NULL,
  `show_date` tinyint(1) NOT NULL DEFAULT 0,
  `show_time` tinyint(1) NOT NULL DEFAULT 0,
  `show_page_number` tinyint(1) NOT NULL DEFAULT 0,
  `show_printed_by` tinyint(1) NOT NULL DEFAULT 0,
  `org_mail` varchar(255) DEFAULT NULL,
  `org_phone` varchar(255) DEFAULT NULL,
  `org_website` varchar(255) DEFAULT NULL,
  `org_address` varchar(255) DEFAULT NULL,
  `footer_banner` varchar(255) DEFAULT NULL,
  `watermark_type` varchar(255) DEFAULT NULL,
  `watermark_text` varchar(255) DEFAULT NULL,
  `watermark_image` varchar(255) DEFAULT NULL,
  `white_print` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_manuf_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(127) NOT NULL,
  `product_detail` varchar(256) DEFAULT NULL,
  `product_weight` double DEFAULT NULL,
  `product_color` varchar(255) DEFAULT NULL,
  `product_warranty` tinyint(1) NOT NULL DEFAULT 0 COMMENT '0=no warranty | 1=have warranty',
  `product_warranty_duration` varchar(55) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_category_name` varchar(127) NOT NULL,
  `product_category_note` varchar(256) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_invoices`
--

CREATE TABLE `purchase_invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `purchase_chalan_number` varchar(55) DEFAULT NULL,
  `purhcase_chalan_date` datetime DEFAULT NULL,
  `purchase_inv_date` datetime NOT NULL,
  `purchase_inv_gross_amount` double DEFAULT NULL,
  `purchase_inv_vat_amount` double DEFAULT NULL,
  `purchase_inv_tax_amount` double DEFAULT NULL,
  `purchase_inv_gst_amount` double DEFAULT NULL,
  `purchase_inv_adjustment_up_amount` double DEFAULT NULL,
  `purchase_inv_adjustment_down_amount` double DEFAULT NULL,
  `purchase_inv_discount_percent` double DEFAULT NULL,
  `purchase_inv_discount_amount` double DEFAULT NULL,
  `purchase_inv_neet_amount` double NOT NULL,
  `purchase_inv_paid_amount` double DEFAULT NULL,
  `purchase_inv_due_amount` double DEFAULT NULL,
  `purchase_inv_return_amount` double DEFAULT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1 COMMENT '0=inactive | [default]1=active | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_invoice_items`
--

CREATE TABLE `purchase_invoice_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_inv_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `purchase_prduct_quantity` int(10) UNSIGNED DEFAULT NULL,
  `purchase_price` double DEFAULT NULL,
  `product_mrp` double DEFAULT NULL,
  `product_sale_price` double DEFAULT NULL,
  `product_whole_sale_price` double DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1 COMMENT '0=inactive | [default]1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_invoice_payments`
--

CREATE TABLE `purchase_invoice_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `purchase_inv_id` bigint(20) UNSIGNED DEFAULT NULL,
  `purchase_inv_payment_date` datetime NOT NULL,
  `purchase_inv_payment_amount` double NOT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_book_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_book_id` bigint(20) UNSIGNED DEFAULT NULL,
  `collection_method` int(11) NOT NULL COMMENT '1=cash | 2=bank | 3=mfs',
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1 COMMENT '0=inactive | [default]1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_returns`
--

CREATE TABLE `purchase_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `purchase_inv_id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_return_date` datetime NOT NULL,
  `purchase_return_amount` double NOT NULL,
  `purchase_return_paid_amount` double DEFAULT NULL,
  `purchase_return_due_amount` double DEFAULT NULL,
  `purchase_return_return_amount` double DEFAULT NULL,
  `purchase_return_adj_amount` double DEFAULT NULL,
  `purchase_return_discount_amount` double DEFAULT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_return_items`
--

CREATE TABLE `purchase_return_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_return_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_return_product_quantity` int(10) UNSIGNED NOT NULL,
  `purchase_return_product_price` double NOT NULL,
  `purchase_return_item_discount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `salary_pay_advances`
--

CREATE TABLE `salary_pay_advances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sal_pay_advance_for_month` tinyint(4) NOT NULL,
  `sal_pay_advance_for_year` smallint(6) NOT NULL,
  `sal_pay_advance_date` datetime NOT NULL,
  `sal_pay_advance_amount` double NOT NULL DEFAULT 0,
  `sal_pay_advance_note` varchar(256) NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_pay_monthlies`
--

CREATE TABLE `salary_pay_monthlies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sal_setup_monthly_id` bigint(20) UNSIGNED DEFAULT NULL,
  `salary_pay_for_month` tinyint(4) NOT NULL,
  `salary_pay_for_year` smallint(6) NOT NULL,
  `salary_pay_date` datetime NOT NULL,
  `salary_pay_amount` double NOT NULL DEFAULT 0,
  `salary_pay_note` varchar(256) NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_setup_designation_wises`
--

CREATE TABLE `salary_setup_designation_wises` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `designition_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sal_desig_basic` double NOT NULL DEFAULT 0,
  `sal_desig_medical` double NOT NULL DEFAULT 0,
  `sal_desig_house_rent` double NOT NULL DEFAULT 0,
  `sal_desig_transport_allowence` double NOT NULL DEFAULT 0,
  `sal_desig_dining_allowance` double NOT NULL DEFAULT 0,
  `sal_desig_attendence_bounus` double NOT NULL DEFAULT 0,
  `sal_desig_other_pay` double NOT NULL DEFAULT 0,
  `sal_desig_effective_from` date NOT NULL,
  `sal_desig_effective_to` date DEFAULT NULL,
  `sal_desig_note` varchar(256) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_setup_employee_extra_benefits`
--

CREATE TABLE `salary_setup_employee_extra_benefits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sal_emp_ext_benifit_transport_allowence` double NOT NULL DEFAULT 0,
  `sal_emp_ext_benifit_dining_allowance` double NOT NULL DEFAULT 0,
  `sal_emp_ext_benifit_attendence_bonus` double NOT NULL DEFAULT 0,
  `sal_emp_ext_benifit_other_pay` double NOT NULL DEFAULT 0,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_setup_monthlies`
--

CREATE TABLE `salary_setup_monthlies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sal_setup_monthly_for_month` tinyint(4) NOT NULL,
  `sal_setup_monthly_for_year` smallint(6) NOT NULL,
  `sal_setup_monthly_basic` double NOT NULL DEFAULT 0,
  `sal_setup_monthly_medical` double NOT NULL DEFAULT 0,
  `sal_setup_monthly_house_rent` double NOT NULL DEFAULT 0,
  `sal_setup_monthly_transport_allowence` double NOT NULL DEFAULT 0,
  `sal_setup_monthly_dining_allowance` double NOT NULL DEFAULT 0,
  `sal_setup_monthly_attendence_bonus` double NOT NULL DEFAULT 0,
  `sal_setup_monthly_other_pay` double NOT NULL DEFAULT 0,
  `sal_setup_monthly_absent_deduction` double NOT NULL DEFAULT 0,
  `sal_setup_monthly_other_deduction` double NOT NULL DEFAULT 0,
  `sal_setup_monthly_advance_deduction` double NOT NULL DEFAULT 0,
  `salary_pay_pf_deduction` double NOT NULL DEFAULT 0,
  `salary_pay_gratuity_deduction` double NOT NULL DEFAULT 0,
  `sal_setup_monthly_note` varchar(256) NOT NULL,
  `sal_setup_date` datetime NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale_invoices`
--

CREATE TABLE `sale_invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sale_inv_memo_no` varchar(12) DEFAULT NULL COMMENT 'X manual memo or receipt number if have',
  `sale_inv_quantity` int(11) NOT NULL,
  `sale_inv_date` datetime NOT NULL,
  `sale_inv_gross_amount` double DEFAULT NULL,
  `sale_inv_discount_percent` double DEFAULT NULL,
  `sale_inv_discount_amount` double DEFAULT NULL,
  `slae_inv_vat_amount` double DEFAULT NULL,
  `slae_inv_gst_amount` double DEFAULT NULL,
  `sale_inv_adjustment_up_amount` double DEFAULT NULL,
  `sale_inv_adjustment_down_amount` double DEFAULT NULL,
  `sale_inv_neet_amount` double NOT NULL,
  `sale_inv_paid_amount` double DEFAULT NULL,
  `sale_inv_due_amount` double DEFAULT NULL,
  `sale_inv_return_amount` double DEFAULT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1 COMMENT '0=created | [default] 1=delivered | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale_invoice_items`
--

CREATE TABLE `sale_invoice_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sale_inv_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `product_unit` bigint(20) UNSIGNED DEFAULT NULL,
  `product_quantity` double NOT NULL,
  `sale_inv_item_price` double NOT NULL,
  `sale_inv_item_setup_discount` double NOT NULL,
  `sale_inv_item_sale_discount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1 COMMENT '0=created | [default] 1=delivered | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale_invoice_payments`
--

CREATE TABLE `sale_invoice_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sale_inv_id` bigint(20) UNSIGNED NOT NULL,
  `sale_payment_date` datetime NOT NULL,
  `sale_payment_amount` double NOT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_book_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_book_id` bigint(20) UNSIGNED DEFAULT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1 COMMENT '0=created | [default] 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale_returns`
--

CREATE TABLE `sale_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sale_inv_id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED NOT NULL,
  `sale_return_date` datetime NOT NULL,
  `sale_return_amount` double NOT NULL,
  `sale_return_discount_amount` double DEFAULT NULL,
  `sale_return_paid_amount` double DEFAULT NULL,
  `sale_return_due_amount` double DEFAULT NULL,
  `sale_return_return_amount` double DEFAULT NULL,
  `sale_return_adj_amount` double DEFAULT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sale_return_items`
--

CREATE TABLE `sale_return_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sale_return_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `sale_return_product_quantity` int(10) UNSIGNED NOT NULL,
  `sale_return_product_price` double NOT NULL,
  `sale_return_item_discount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('fwPLbSLv2W94bBXmLg8PUHcdLaOAZLEieFTvphj0', NULL, '103.59.39.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiT2VMZUxybTVBdFR0bEdmSGpyV2V5NUF1bmdhYjhnVFNBSlBQeHJRaSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0OToiaHR0cHM6Ly9kZXYucG91bHRyeS5jcm0uaXRsYWIuc29sdXRpb25zL2Rhc2hib2FyZCI7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQ1OiJodHRwczovL2Rldi5wb3VsdHJ5LmNybS5pdGxhYi5zb2x1dGlvbnMvbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1763873144),
('N4LV5F3Ri36pzuOcsg1KvIqxZGlK1jGHtetUCUrM', NULL, '103.136.204.32', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQVh4Z0pmTFhsRFhIbDJJUHJ6Q1Z4ZTl0S3lhbUQ3Qkxtc1BpZ1lDaiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozOToiaHR0cHM6Ly9kZXYucG91bHRyeS5jcm0uaXRsYWIuc29sdXRpb25zIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDU6Imh0dHBzOi8vZGV2LnBvdWx0cnkuY3JtLml0bGFiLnNvbHV0aW9ucy9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1763871833),
('oyGlucXOLWa3mBsj7AS4BsJXORurHpEl1sKFR4YF', 24, '103.87.251.173', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo3OntzOjY6Il90b2tlbiI7czo0MDoicGpMNFZjNjRhNlY5N2xoajRnTUNjZjBCYUFRWVA0MHlvd043bk1PZiI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQ5OiJodHRwczovL2Rldi5wb3VsdHJ5LmNybS5pdGxhYi5zb2x1dGlvbnMvZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MjQ7czoxMDoiY29ubmVjdGlvbiI7czo2OiJ0ZW5hbnQiO3M6ODoiZGF0YWJhc2UiO3M6MzM6ImNybWl0bGFiX2Rldl9wb3VsdHJ5X3RhbmVudF9lbXJ1bCI7fQ==', 1763871083);

-- --------------------------------------------------------

--
-- Table structure for table `shades`
--

CREATE TABLE `shades` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `khamari_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_name` varchar(155) NOT NULL,
  `shade_address` varchar(227) DEFAULT NULL,
  `shade_upazila_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_district_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_width` int(11) DEFAULT NULL COMMENT 'in feet',
  `shade_length` int(11) DEFAULT NULL COMMENT 'in feet',
  `shade_height` int(11) DEFAULT NULL COMMENT 'in feet',
  `shade_capacity` int(11) DEFAULT NULL COMMENT 'in feet',
  `shade_condition` varchar(127) DEFAULT NULL COMMENT 'Note about shade current condition. Like: Chicks batch is running, it over heating and need to update heating system',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '1=active | 0=inactive | 2=production running | 3=need to clean | 4=ready for new batch'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shade_equipment`
--

CREATE TABLE `shade_equipment` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shade_equipment_number` varchar(7) NOT NULL,
  `shade_equipment_name` varchar(127) NOT NULL,
  `shade_equipment_add_date` datetime NOT NULL,
  `shade_equipment_warenty` datetime DEFAULT NULL,
  `shade_equipment_gauranty` datetime DEFAULT NULL,
  `shade_equipment_expirity_date` datetime DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 2=expire | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shade_stores`
--

CREATE TABLE `shade_stores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_minimum_stock_quantity` double NOT NULL,
  `shade_average_buy_price` double NOT NULL,
  `shade_average_sale_price` double NOT NULL,
  `shade_average_mrp` double NOT NULL,
  `shade_average_whole_sale_price` double NOT NULL,
  `shade_last_buy_price` double DEFAULT NULL,
  `shade_last_mrp` double DEFAULT NULL,
  `shade_last_sale_price` double DEFAULT NULL,
  `shade_last_whole_sale_price` double DEFAULT NULL,
  `shade_stock_quantity` double NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shade_store_logs`
--

CREATE TABLE `shade_store_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_store_log_event_id` bigint(20) UNSIGNED DEFAULT NULL,
  `store_log_reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_store_log_reference` varchar(55) DEFAULT NULL,
  `shade_store_log_event` varchar(55) DEFAULT NULL,
  `shade_average_buy_price` double DEFAULT NULL,
  `shade_product_mrp` double DEFAULT NULL,
  `shade_sale_inv_item_price` double DEFAULT NULL,
  `shade_whole_sale_price` double DEFAULT NULL,
  `shade_store_log_in_quantity` double DEFAULT NULL,
  `shade_store_log_out_quantity` double DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 2 COMMENT '0=created | 1=delivered | 2=received by shade | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stores`
--

CREATE TABLE `stores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `minimum_stock_quantity` double DEFAULT NULL,
  `average_buy_price` double DEFAULT NULL,
  `average_sale_price` double DEFAULT NULL,
  `average_mrp` double DEFAULT NULL,
  `average_whole_sale_price` double DEFAULT NULL,
  `last_buy_price` double DEFAULT NULL,
  `last_mrp` double DEFAULT NULL,
  `last_sale_price` double DEFAULT NULL,
  `last_whole_sale_price` double DEFAULT NULL,
  `stock_quantity` double DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1 COMMENT '0=inactive | [default]1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `store_logs`
--

CREATE TABLE `store_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `store_log_reference` varchar(55) DEFAULT NULL,
  `store_log_reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `store_log_event` varchar(55) DEFAULT NULL,
  `store_log_event_id` bigint(20) UNSIGNED DEFAULT NULL,
  `store_log_in_quantity` double DEFAULT NULL,
  `store_log_out_quantity` double DEFAULT NULL,
  `average_buy_price` double DEFAULT NULL,
  `product_mrp` double DEFAULT NULL,
  `sale_inv_item_price` double DEFAULT NULL,
  `whole_sale_price` double DEFAULT NULL,
  `shade_log_in_quantity` double DEFAULT NULL,
  `shade_log_out_quantity` double DEFAULT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 2 COMMENT '0=created | 1=delivered | [default]2=received by shade | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscription_requests`
--

CREATE TABLE `subscription_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subscriber_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `domain` varchar(255) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_requests`
--

INSERT INTO `subscription_requests` (`id`, `subscriber_name`, `email`, `password`, `domain`, `status`, `created_at`, `updated_at`) VALUES
(5, 'a', 'a@gmail.com', '$2y$12$a8tKWEv1clTBLV09CHrAuuakQ..nmgGrXLwefs5D9GWKInlCLSdKy', 'a', 1, '2025-08-03 12:05:07', '2025-08-03 12:05:07'),
(6, 'b', 'b@gmail.com', '$2y$12$Tn.wPINcG4AIltip9tw5Q.jf4hNrC4hlw6BTCEFsdfvw3bw6CqMme', 'b', 1, '2025-08-03 13:04:09', '2025-08-03 13:04:09'),
(7, 'c', 'c@gmail.com', '$2y$12$esa39pzN5XO3AZFFtWkX2e3Iv9rzVGTIFPSKMb0EYB8i6vEzsrqka', 'c', 1, '2025-08-06 07:26:18', '2025-08-06 07:26:18'),
(8, 'Stack', 'stack@gmail.com', '$2y$12$CTjK4h3G8ph6PjDm9rg75.yr6VJriQgtaBc3bzOov165bjKOmzzHO', 'Stack', 1, '2025-08-06 07:29:09', '2025-08-06 07:29:09'),
(14, 'test', 'test@gmail.com', '$2y$12$bmeuZmlLVrqoxwj3oVA5xuFHwo8j3yHAzJRL59hKJdVjQzahoZud2', 'test', 1, '2025-08-21 02:21:22', '2025-08-21 02:21:22'),
(15, 'abc', 'abc@gmail.com', '$2y$12$SacEiApJfK4GkHDsfqtbCe5Y8OQ..EPCaPsTqdJuLMHPBPSp3wWc6', 'abc', 1, '2025-09-09 12:11:00', '2025-09-09 12:11:01');

-- --------------------------------------------------------

--
-- Table structure for table `sub_module_setups`
--

CREATE TABLE `sub_module_setups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `module_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_module_setups`
--

INSERT INTO `sub_module_setups` (`id`, `title`, `description`, `module_id`, `created_at`, `updated_at`) VALUES
(1, 'purchase_invoice', 'purchase_invoice', 1, '2025-09-10 01:17:45', '2025-09-10 01:17:45');

-- --------------------------------------------------------

--
-- Table structure for table `tenants`
--

CREATE TABLE `tenants` (
  `id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tenant_infos`
--

CREATE TABLE `tenant_infos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `domain` varchar(255) DEFAULT NULL,
  `database` varchar(255) DEFAULT NULL,
  `db_username` varchar(255) DEFAULT NULL,
  `db_password` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tenant_infos`
--

INSERT INTO `tenant_infos` (`id`, `user_id`, `name`, `domain`, `database`, `db_username`, `db_password`, `created_at`, `updated_at`) VALUES
(9, 11, 'a', 'a', 'poultry_a_g0efru', NULL, NULL, '2025-08-03 12:05:07', '2025-08-03 12:05:07'),
(10, 12, 'b', 'b', 'poultry_b_s97qwk', NULL, NULL, '2025-08-03 13:04:09', '2025-08-03 13:04:09'),
(13, 15, 'Nishat', 'b', 'poultry_b_s97qwk', NULL, NULL, '2025-08-06 05:11:03', '2025-08-06 05:11:03'),
(14, 16, 'c', 'c', 'poultry_c_sonipx', NULL, NULL, '2025-08-06 07:26:18', '2025-08-06 07:26:18'),
(15, 17, 'Stack', 'stack', 'poultry_stack_sjhkjw', NULL, NULL, '2025-08-06 07:29:09', '2025-08-06 07:29:09'),
(22, 24, 'abc', 'abc', 'crmitlab_dev_poultry_tanent_emrul', NULL, NULL, '2025-09-09 12:11:01', '2025-09-09 12:11:01'),
(23, 25, 'test', 'abc', 'crmitlab_dev_poultry_tanent_emrul', NULL, NULL, '2025-09-10 04:46:58', '2025-09-10 04:46:58'),
(24, 26, 'Test sumona poulty', 'abc', 'crmitlab_dev_poultry_tanent_emrul', NULL, NULL, '2025-09-10 20:03:29', '2025-09-10 20:03:29'),
(25, 27, 'Test sumona poulty', 'abc', 'crmitlab_dev_poultry_tanent_emrul', NULL, NULL, '2025-09-10 20:04:57', '2025-09-10 20:04:57'),
(26, 28, 'Test Sumona poulty', 'abc', 'crmitlab_dev_poultry_tanent_emrul', NULL, NULL, '2025-09-10 20:13:16', '2025-09-10 20:13:16'),
(27, 29, 'super admin', 'abc', 'crmitlab_dev_poultry_tanent_emrul', NULL, NULL, '2025-09-11 03:20:41', '2025-09-11 03:20:41'),
(28, 30, 'field officer 2', 'abc', 'crmitlab_dev_poultry_tanent_emrul', NULL, NULL, '2025-10-26 08:20:57', '2025-10-26 08:20:57');

-- --------------------------------------------------------

--
-- Table structure for table `theme_colors`
--

CREATE TABLE `theme_colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `value` varchar(255) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `timezones`
--

CREATE TABLE `timezones` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `value` varchar(255) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `unions`
--

CREATE TABLE `unions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `upazila_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(127) NOT NULL,
  `bn_name` varchar(127) DEFAULT NULL,
  `url` varchar(127) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `unit_name` varchar(55) NOT NULL,
  `unit_note` varchar(127) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `upazilas`
--

CREATE TABLE `upazilas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `district_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(127) NOT NULL,
  `bn_name` varchar(127) DEFAULT NULL,
  `url` varchar(127) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL DEFAULT 'tenant',
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `photo` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `connection`, `role`, `photo`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@gmail.com', 'master', 'user', NULL, NULL, '$2y$12$6AoJNMUUN6I80AKXwVACUOlrRAiUULsJAponLouZC40KR1RHRhXui', NULL, '2025-08-02 10:00:35', '2025-08-02 10:00:35'),
(11, 'a', 'a@gmail.com', 'tenant', 'user', NULL, NULL, '$2y$12$a8tKWEv1clTBLV09CHrAuuakQ..nmgGrXLwefs5D9GWKInlCLSdKy', NULL, '2025-08-03 12:05:07', '2025-08-03 12:05:07'),
(12, 'b', 'b@gmail.com', 'tenant', 'user', NULL, NULL, '$2y$12$Tn.wPINcG4AIltip9tw5Q.jf4hNrC4hlw6BTCEFsdfvw3bw6CqMme', NULL, '2025-08-03 13:04:09', '2025-08-03 13:04:09'),
(15, 'Nishat', 'nishat@gmail.com', 'tenant', 'user', NULL, NULL, '$2y$12$Tn.wPINcG4AIltip9tw5Q.jf4hNrC4hlw6BTCEFsdfvw3bw6CqMme', NULL, '2025-08-06 05:11:03', '2025-08-06 05:11:03'),
(16, 'c', 'c@gmail.com', 'tenant', 'user', NULL, NULL, '$2y$12$esa39pzN5XO3AZFFtWkX2e3Iv9rzVGTIFPSKMb0EYB8i6vEzsrqka', NULL, '2025-08-06 07:26:18', '2025-08-06 07:26:18'),
(17, 'Stack', 'stack@gmail.com', 'tenant', 'user', NULL, NULL, '$2y$12$CTjK4h3G8ph6PjDm9rg75.yr6VJriQgtaBc3bzOov165bjKOmzzHO', NULL, '2025-08-06 07:29:09', '2025-08-06 07:29:09'),
(24, 'abc', 'abc@gmail.com', 'tenant', 'user', NULL, NULL, '$2y$12$SacEiApJfK4GkHDsfqtbCe5Y8OQ..EPCaPsTqdJuLMHPBPSp3wWc6', NULL, '2025-09-09 12:11:01', '2025-09-09 12:11:01'),
(25, 'test', 'test@gmail.com', 'tenant', 'Admin', NULL, NULL, '$2y$12$cLGfa97QU56dU7UYMxueBu1zWg5evHrIbhf9fxWHDR3Wm6869I.T6', NULL, '2025-09-10 04:46:58', '2025-09-10 04:46:58'),
(26, 'Test sumona poulty', 'fieldofficer@gmail.com', 'tenant', 'Field officer', NULL, NULL, '$2y$12$AiZMdodLIytBruqWNhL.Su/l/ZxJnBhPQ9SEhOw2h8xV46IJ4kJk6', NULL, '2025-09-10 20:03:29', '2025-09-10 20:03:29'),
(27, 'Test sumona poulty', 'manager@gmail.com', 'tenant', 'Manager', NULL, NULL, '$2y$12$474vdjL2BV5zVrRuc1TfbuKDMu5NAsHoWD9qMVTUBr6hcFLza6Z3.', NULL, '2025-09-10 20:04:57', '2025-09-10 20:04:57'),
(28, 'Test Sumona poulty', 'admin1@gmail.com', 'tenant', 'Admin', NULL, NULL, '$2y$12$VBw29GfSRH1Uy.itg03UreMpSow4u.VOpDgaycpILeeU.jnh26Yxu', NULL, '2025-09-10 20:13:16', '2025-09-10 20:13:16'),
(29, 'super admin', 'superadmin@gmail.com', 'tenant', 'Admin', NULL, NULL, '$2y$12$0kFzKhPnyVYt5YrlQVKXqOjEOcpDu/.gyvTTuOVUF8ndS2lEYtE0a', NULL, '2025-09-11 03:20:41', '2025-09-11 03:20:41'),
(30, 'field officer 2', 'fieldofficer2@gmail.com', 'tenant', 'Field officer', NULL, NULL, '$2y$12$12iGVpgOboyzwuATEtDvQuk9mJtUR5/1siQv8CmixkLsS93.48UWy', NULL, '2025-10-26 08:20:57', '2025-10-26 08:20:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ac_banks`
--
ALTER TABLE `ac_banks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_banks_division_id_foreign` (`division_id`),
  ADD KEY `ac_banks_district_id_foreign` (`district_id`),
  ADD KEY `ac_banks_upazila_id_foreign` (`upazila_id`),
  ADD KEY `ac_banks_created_by_foreign` (`created_by`),
  ADD KEY `ac_banks_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_bank_accounts`
--
ALTER TABLE `ac_bank_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_bank_accounts_branch_id_foreign` (`branch_id`),
  ADD KEY `ac_bank_accounts_bank_id_foreign` (`bank_id`),
  ADD KEY `ac_bank_accounts_created_by_foreign` (`created_by`),
  ADD KEY `ac_bank_accounts_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_bank_books`
--
ALTER TABLE `ac_bank_books`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_bank_books_branch_id_foreign` (`branch_id`),
  ADD KEY `ac_bank_books_bank_ac_id_foreign` (`bank_ac_id`),
  ADD KEY `ac_bank_books_bank_transaction_for_id_foreign` (`bank_transaction_for_id`),
  ADD KEY `ac_bank_books_created_by_foreign` (`created_by`),
  ADD KEY `ac_bank_books_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_bank_branches`
--
ALTER TABLE `ac_bank_branches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_bank_branches_bank_id_foreign` (`bank_id`),
  ADD KEY `ac_bank_branches_division_id_foreign` (`division_id`),
  ADD KEY `ac_bank_branches_district_id_foreign` (`district_id`),
  ADD KEY `ac_bank_branches_upazila_id_foreign` (`upazila_id`),
  ADD KEY `ac_bank_branches_created_by_foreign` (`created_by`),
  ADD KEY `ac_bank_branches_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_cash_accounts`
--
ALTER TABLE `ac_cash_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_cash_accounts_created_by_foreign` (`created_by`),
  ADD KEY `ac_cash_accounts_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_cash_books`
--
ALTER TABLE `ac_cash_books`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_cash_books_branch_id_foreign` (`branch_id`),
  ADD KEY `ac_cash_books_cash_ac_id_foreign` (`cash_ac_id`),
  ADD KEY `ac_cash_books_created_by_foreign` (`created_by`),
  ADD KEY `ac_cash_books_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_fixed_assets`
--
ALTER TABLE `ac_fixed_assets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_fixed_assets_fixed_asset_type_foreign` (`fixed_asset_type`),
  ADD KEY `ac_fixed_assets_created_by_foreign` (`created_by`),
  ADD KEY `ac_fixed_assets_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_fixed_asset_lists`
--
ALTER TABLE `ac_fixed_asset_lists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_fixed_asset_lists_fixed_asset_id_foreign` (`fixed_asset_id`),
  ADD KEY `ac_fixed_asset_lists_fixed_asset_type_foreign` (`fixed_asset_type`),
  ADD KEY `ac_fixed_asset_lists_created_by_foreign` (`created_by`),
  ADD KEY `ac_fixed_asset_lists_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_fixed_asset_types`
--
ALTER TABLE `ac_fixed_asset_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_fixed_asset_types_created_by_foreign` (`created_by`),
  ADD KEY `ac_fixed_asset_types_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_heads`
--
ALTER TABLE `ac_heads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_heads_parent_head_id_foreign` (`parent_head_id`);

--
-- Indexes for table `ac_investments`
--
ALTER TABLE `ac_investments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_investments_party_id_foreign` (`party_id`),
  ADD KEY `ac_investments_note_id_foreign` (`note_id`),
  ADD KEY `ac_investments_created_by_foreign` (`created_by`),
  ADD KEY `ac_investments_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_loans`
--
ALTER TABLE `ac_loans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_loans_party_id_foreign` (`party_id`),
  ADD KEY `ac_loans_created_by_foreign` (`created_by`),
  ADD KEY `ac_loans_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_loan_details`
--
ALTER TABLE `ac_loan_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_loan_details_loan_id_foreign` (`loan_id`),
  ADD KEY `ac_loan_details_created_by_foreign` (`created_by`),
  ADD KEY `ac_loan_details_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_loan_payments`
--
ALTER TABLE `ac_loan_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_loan_payments_loan_id_foreign` (`loan_id`),
  ADD KEY `ac_loan_payments_party_id_foreign` (`party_id`),
  ADD KEY `ac_loan_payments_created_by_foreign` (`created_by`),
  ADD KEY `ac_loan_payments_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `ac_transactions`
--
ALTER TABLE `ac_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ac_transactions_branch_id_foreign` (`branch_id`),
  ADD KEY `ac_transactions_cash_book_id_foreign` (`cash_book_id`),
  ADD KEY `ac_transactions_bank_book_id_foreign` (`bank_book_id`),
  ADD KEY `ac_transactions_transaction_for_id_foreign` (`transaction_for_id`),
  ADD KEY `ac_transactions_head_id_foreign` (`head_id`),
  ADD KEY `ac_transactions_note_id_foreign` (`note_id`),
  ADD KEY `ac_transactions_created_by_foreign` (`created_by`),
  ADD KEY `ac_transactions_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `attendance_types`
--
ALTER TABLE `attendance_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attendance_types_created_by_foreign` (`created_by`),
  ADD KEY `attendance_types_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `basic_setups`
--
ALTER TABLE `basic_setups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `basic_setups_language_id_foreign` (`language_id`),
  ADD KEY `basic_setups_timezone_id_foreign` (`timezone_id`),
  ADD KEY `basic_setups_dateformat_id_foreign` (`dateformat_id`),
  ADD KEY `basic_setups_currency_id_foreign` (`currency_id`),
  ADD KEY `basic_setups_theme_color_id_foreign` (`theme_color_id`),
  ADD KEY `basic_setups_print_setup_id_foreign` (`print_setup_id`),
  ADD KEY `basic_setups_invoice_setup_id_foreign` (`invoice_setup_id`);

--
-- Indexes for table `batches`
--
ALTER TABLE `batches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `batches_shade_id_foreign` (`shade_id`);

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `branches_company_id_foreign` (`company_id`),
  ADD KEY `branches_created_by_id_foreign` (`created_by_id`),
  ADD KEY `branches_updated_by_id_foreign` (`updated_by_id`);

--
-- Indexes for table `branch_users`
--
ALTER TABLE `branch_users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `branch_users_user_id_foreign` (`user_id`),
  ADD KEY `branch_users_branch_id_foreign` (`branch_id`);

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
-- Indexes for table `company_setups`
--
ALTER TABLE `company_setups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `company_setups_created_by_id_foreign` (`created_by_id`),
  ADD KEY `company_setups_updated_by_id_foreign` (`updated_by_id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `damage_records`
--
ALTER TABLE `damage_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `damage_records_branch_id_foreign` (`branch_id`),
  ADD KEY `damage_records_shade_id_foreign` (`shade_id`),
  ADD KEY `damage_records_party_id_foreign` (`party_id`),
  ADD KEY `damage_records_created_by_foreign` (`created_by`),
  ADD KEY `damage_records_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `damage_record_items`
--
ALTER TABLE `damage_record_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `damage_record_items_damage_record_id_foreign` (`damage_record_id`),
  ADD KEY `damage_record_items_created_by_foreign` (`created_by`),
  ADD KEY `damage_record_items_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `date_formats`
--
ALTER TABLE `date_formats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `designations`
--
ALTER TABLE `designations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `designations_created_by_foreign` (`created_by`),
  ADD KEY `designations_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `districts`
--
ALTER TABLE `districts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `districts_division_id_foreign` (`division_id`);

--
-- Indexes for table `divisions`
--
ALTER TABLE `divisions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `domains`
--
ALTER TABLE `domains`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `domains_domain_unique` (`domain`),
  ADD KEY `domains_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `egg_collections`
--
ALTER TABLE `egg_collections`
  ADD PRIMARY KEY (`id`),
  ADD KEY `egg_collections_shade_id_foreign` (`shade_id`),
  ADD KEY `egg_collections_batch_id_foreign` (`batch_id`),
  ADD KEY `egg_collections_field_officer_id_foreign` (`field_officer_id`),
  ADD KEY `egg_collections_egg_collection_by_foreign` (`egg_collection_by`),
  ADD KEY `egg_collections_created_by_foreign` (`created_by`),
  ADD KEY `egg_collections_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `egg_sales`
--
ALTER TABLE `egg_sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `egg_sales_shade_id_foreign` (`shade_id`),
  ADD KEY `egg_sales_batch_id_foreign` (`batch_id`),
  ADD KEY `egg_sales_party_id_foreign` (`party_id`),
  ADD KEY `egg_sales_egg_sale_delivery_by_foreign` (`egg_sale_delivery_by`),
  ADD KEY `egg_sales_created_by_foreign` (`created_by`),
  ADD KEY `egg_sales_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `employe_daily_attendances`
--
ALTER TABLE `employe_daily_attendances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employe_daily_attendances_party_id_foreign` (`party_id`),
  ADD KEY `employe_daily_attendances_attendence_type_id_foreign` (`attendence_type_id`),
  ADD KEY `employe_daily_attendances_created_by_foreign` (`created_by`),
  ADD KEY `employe_daily_attendances_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `emp_current_infos`
--
ALTER TABLE `emp_current_infos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `emp_current_infos_employee_id_foreign` (`employee_id`),
  ADD KEY `emp_current_infos_designation_id_foreign` (`designation_id`),
  ADD KEY `emp_current_infos_created_by_foreign` (`created_by`),
  ADD KEY `emp_current_infos_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `emp_education_infos`
--
ALTER TABLE `emp_education_infos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `emp_education_infos_employee_id_foreign` (`employee_id`),
  ADD KEY `emp_education_infos_created_by_foreign` (`created_by`),
  ADD KEY `emp_education_infos_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `emp_experience_infos`
--
ALTER TABLE `emp_experience_infos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `emp_experience_infos_employee_id_foreign` (`employee_id`),
  ADD KEY `emp_experience_infos_created_by_foreign` (`created_by`),
  ADD KEY `emp_experience_infos_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `expense_vouchers`
--
ALTER TABLE `expense_vouchers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_vouchers_party_id_foreign` (`party_id`),
  ADD KEY `expense_vouchers_head_id_foreign` (`head_id`),
  ADD KEY `expense_vouchers_created_by_foreign` (`created_by`),
  ADD KEY `expense_vouchers_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `expense_voucher_payments`
--
ALTER TABLE `expense_voucher_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_voucher_payments_party_id_foreign` (`party_id`),
  ADD KEY `expense_voucher_payments_exp_vou_id_foreign` (`exp_vou_id`),
  ADD KEY `expense_voucher_payments_created_by_foreign` (`created_by`),
  ADD KEY `expense_voucher_payments_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `feed_reports`
--
ALTER TABLE `feed_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `feed_reports_batch_id_foreign` (`batch_id`),
  ADD KEY `feed_reports_field_officer_id_foreign` (`field_officer_id`),
  ADD KEY `feed_reports_created_by_foreign` (`created_by`),
  ADD KEY `feed_reports_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `feed_report_parameters`
--
ALTER TABLE `feed_report_parameters`
  ADD PRIMARY KEY (`id`),
  ADD KEY `feed_report_parameters_batch_id_foreign` (`batch_id`),
  ADD KEY `feed_report_parameters_created_by_foreign` (`created_by`),
  ADD KEY `feed_report_parameters_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `field_officers`
--
ALTER TABLE `field_officers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `field_officers_officer_id_foreign` (`officer_id`),
  ADD KEY `field_officers_shade_id_foreign` (`shade_id`),
  ADD KEY `field_officers_created_by_foreign` (`created_by`),
  ADD KEY `field_officers_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `images`
--
ALTER TABLE `images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `images_created_by_id_foreign` (`created_by_id`),
  ADD KEY `images_updated_by_id_foreign` (`updated_by_id`);

--
-- Indexes for table `image_urls`
--
ALTER TABLE `image_urls`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `income_vouchers`
--
ALTER TABLE `income_vouchers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `income_vouchers_party_id_foreign` (`party_id`),
  ADD KEY `income_vouchers_head_id_foreign` (`head_id`),
  ADD KEY `income_vouchers_created_by_foreign` (`created_by`),
  ADD KEY `income_vouchers_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `income_voucher_payments`
--
ALTER TABLE `income_voucher_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `income_voucher_payments_party_id_foreign` (`party_id`),
  ADD KEY `income_voucher_payments_inc_vou_id_foreign` (`inc_vou_id`),
  ADD KEY `income_voucher_payments_created_by_foreign` (`created_by`),
  ADD KEY `income_voucher_payments_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `invoice_setups`
--
ALTER TABLE `invoice_setups`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `manufacturers`
--
ALTER TABLE `manufacturers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `manufacturers_division_id_foreign` (`division_id`),
  ADD KEY `manufacturers_district_id_foreign` (`district_id`),
  ADD KEY `manufacturers_upazila_id_foreign` (`upazila_id`);

--
-- Indexes for table `medicine_reports`
--
ALTER TABLE `medicine_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `medicine_reports_batch_id_foreign` (`batch_id`),
  ADD KEY `medicine_reports_field_officer_id_foreign` (`field_officer_id`),
  ADD KEY `medicine_reports_created_by_foreign` (`created_by`),
  ADD KEY `medicine_reports_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `module_setups`
--
ALTER TABLE `module_setups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notes`
--
ALTER TABLE `notes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `parties`
--
ALTER TABLE `parties`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parties_user_id_foreign` (`user_id`),
  ADD KEY `parties_party_type_id_foreign` (`party_type_id`),
  ADD KEY `parties_party_img_id_foreign` (`party_img_id`),
  ADD KEY `parties_created_by_id_foreign` (`created_by_id`),
  ADD KEY `parties_updated_by_id_foreign` (`updated_by_id`);

--
-- Indexes for table `party_types`
--
ALTER TABLE `party_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `party_types_created_by_id_foreign` (`created_by_id`),
  ADD KEY `party_types_updated_by_id_foreign` (`updated_by_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`),
  ADD KEY `permissions_submodule_id_foreign` (`submodule_id`);

--
-- Indexes for table `print_setups`
--
ALTER TABLE `print_setups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_branch_id_foreign` (`branch_id`),
  ADD KEY `products_product_type_id_foreign` (`product_type_id`),
  ADD KEY `products_product_manuf_id_foreign` (`product_manuf_id`),
  ADD KEY `products_product_unit_id_foreign` (`product_unit_id`),
  ADD KEY `products_created_by_foreign` (`created_by`),
  ADD KEY `products_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchase_invoices`
--
ALTER TABLE `purchase_invoices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_invoices_branch_id_foreign` (`branch_id`),
  ADD KEY `purchase_invoices_supplier_id_foreign` (`supplier_id`),
  ADD KEY `purchase_invoices_note_id_foreign` (`note_id`),
  ADD KEY `purchase_invoices_created_by_foreign` (`created_by`),
  ADD KEY `purchase_invoices_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `purchase_invoice_items`
--
ALTER TABLE `purchase_invoice_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_invoice_items_purchase_inv_id_foreign` (`purchase_inv_id`),
  ADD KEY `purchase_invoice_items_product_id_foreign` (`product_id`),
  ADD KEY `purchase_invoice_items_created_by_foreign` (`created_by`),
  ADD KEY `purchase_invoice_items_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `purchase_invoice_payments`
--
ALTER TABLE `purchase_invoice_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_invoice_payments_branch_id_foreign` (`branch_id`),
  ADD KEY `purchase_invoice_payments_purchase_inv_id_foreign` (`purchase_inv_id`),
  ADD KEY `purchase_invoice_payments_party_id_foreign` (`party_id`),
  ADD KEY `purchase_invoice_payments_cash_book_id_foreign` (`cash_book_id`),
  ADD KEY `purchase_invoice_payments_bank_book_id_foreign` (`bank_book_id`),
  ADD KEY `purchase_invoice_payments_note_id_foreign` (`note_id`),
  ADD KEY `purchase_invoice_payments_created_by_foreign` (`created_by`),
  ADD KEY `purchase_invoice_payments_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_returns_branch_id_foreign` (`branch_id`),
  ADD KEY `purchase_returns_shade_id_foreign` (`shade_id`),
  ADD KEY `purchase_returns_purchase_inv_id_foreign` (`purchase_inv_id`),
  ADD KEY `purchase_returns_party_id_foreign` (`party_id`),
  ADD KEY `purchase_returns_note_id_foreign` (`note_id`),
  ADD KEY `purchase_returns_created_by_foreign` (`created_by`),
  ADD KEY `purchase_returns_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `purchase_return_items`
--
ALTER TABLE `purchase_return_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_return_items_purchase_return_id_foreign` (`purchase_return_id`),
  ADD KEY `purchase_return_items_product_id_foreign` (`product_id`),
  ADD KEY `purchase_return_items_created_by_foreign` (`created_by`),
  ADD KEY `purchase_return_items_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `salary_pay_advances`
--
ALTER TABLE `salary_pay_advances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salary_pay_advances_employee_id_foreign` (`employee_id`),
  ADD KEY `salary_pay_advances_created_by_foreign` (`created_by`),
  ADD KEY `salary_pay_advances_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `salary_pay_monthlies`
--
ALTER TABLE `salary_pay_monthlies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salary_pay_monthlies_employee_id_foreign` (`employee_id`),
  ADD KEY `salary_pay_monthlies_sal_setup_monthly_id_foreign` (`sal_setup_monthly_id`),
  ADD KEY `salary_pay_monthlies_created_by_foreign` (`created_by`),
  ADD KEY `salary_pay_monthlies_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `salary_setup_designation_wises`
--
ALTER TABLE `salary_setup_designation_wises`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salary_setup_designation_wises_designition_id_foreign` (`designition_id`),
  ADD KEY `salary_setup_designation_wises_created_by_foreign` (`created_by`),
  ADD KEY `salary_setup_designation_wises_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `salary_setup_employee_extra_benefits`
--
ALTER TABLE `salary_setup_employee_extra_benefits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salary_setup_employee_extra_benefits_employee_id_foreign` (`employee_id`),
  ADD KEY `salary_setup_employee_extra_benefits_created_by_foreign` (`created_by`),
  ADD KEY `salary_setup_employee_extra_benefits_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `salary_setup_monthlies`
--
ALTER TABLE `salary_setup_monthlies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salary_setup_monthlies_employee_id_foreign` (`employee_id`),
  ADD KEY `salary_setup_monthlies_created_by_foreign` (`created_by`),
  ADD KEY `salary_setup_monthlies_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `sale_invoices`
--
ALTER TABLE `sale_invoices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_invoices_branch_id_foreign` (`branch_id`),
  ADD KEY `sale_invoices_party_id_foreign` (`party_id`),
  ADD KEY `sale_invoices_shade_id_foreign` (`shade_id`),
  ADD KEY `sale_invoices_note_id_foreign` (`note_id`),
  ADD KEY `sale_invoices_created_by_foreign` (`created_by`),
  ADD KEY `sale_invoices_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `sale_invoice_items`
--
ALTER TABLE `sale_invoice_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_invoice_items_sale_inv_id_foreign` (`sale_inv_id`),
  ADD KEY `sale_invoice_items_product_id_foreign` (`product_id`),
  ADD KEY `sale_invoice_items_product_unit_foreign` (`product_unit`),
  ADD KEY `sale_invoice_items_created_by_foreign` (`created_by`),
  ADD KEY `sale_invoice_items_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `sale_invoice_payments`
--
ALTER TABLE `sale_invoice_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_invoice_payments_branch_id_foreign` (`branch_id`),
  ADD KEY `sale_invoice_payments_sale_inv_id_foreign` (`sale_inv_id`),
  ADD KEY `sale_invoice_payments_party_id_foreign` (`party_id`),
  ADD KEY `sale_invoice_payments_cash_book_id_foreign` (`cash_book_id`),
  ADD KEY `sale_invoice_payments_bank_book_id_foreign` (`bank_book_id`),
  ADD KEY `sale_invoice_payments_note_id_foreign` (`note_id`),
  ADD KEY `sale_invoice_payments_created_by_foreign` (`created_by`),
  ADD KEY `sale_invoice_payments_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `sale_returns`
--
ALTER TABLE `sale_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_returns_branch_id_foreign` (`branch_id`),
  ADD KEY `sale_returns_shade_id_foreign` (`shade_id`),
  ADD KEY `sale_returns_sale_inv_id_foreign` (`sale_inv_id`),
  ADD KEY `sale_returns_party_id_foreign` (`party_id`),
  ADD KEY `sale_returns_note_id_foreign` (`note_id`),
  ADD KEY `sale_returns_created_by_foreign` (`created_by`),
  ADD KEY `sale_returns_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `sale_return_items`
--
ALTER TABLE `sale_return_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_return_items_sale_return_id_foreign` (`sale_return_id`),
  ADD KEY `sale_return_items_product_id_foreign` (`product_id`),
  ADD KEY `sale_return_items_created_by_foreign` (`created_by`),
  ADD KEY `sale_return_items_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `shades`
--
ALTER TABLE `shades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shades_khamari_id_foreign` (`khamari_id`),
  ADD KEY `shades_shade_upazila_id_foreign` (`shade_upazila_id`),
  ADD KEY `shades_shade_district_id_foreign` (`shade_district_id`);

--
-- Indexes for table `shade_equipment`
--
ALTER TABLE `shade_equipment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shade_stores`
--
ALTER TABLE `shade_stores`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shade_stores_branch_id_foreign` (`branch_id`),
  ADD KEY `shade_stores_shade_id_foreign` (`shade_id`),
  ADD KEY `shade_stores_product_id_foreign` (`product_id`),
  ADD KEY `shade_stores_note_id_foreign` (`note_id`),
  ADD KEY `shade_stores_created_by_foreign` (`created_by`),
  ADD KEY `shade_stores_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `shade_store_logs`
--
ALTER TABLE `shade_store_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shade_store_logs_branch_id_foreign` (`branch_id`),
  ADD KEY `shade_store_logs_shade_id_foreign` (`shade_id`),
  ADD KEY `shade_store_logs_product_id_foreign` (`product_id`),
  ADD KEY `shade_store_logs_note_id_foreign` (`note_id`),
  ADD KEY `shade_store_logs_created_by_foreign` (`created_by`),
  ADD KEY `shade_store_logs_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `stores`
--
ALTER TABLE `stores`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stores_branch_id_foreign` (`branch_id`),
  ADD KEY `stores_shade_id_foreign` (`shade_id`),
  ADD KEY `stores_product_id_foreign` (`product_id`);

--
-- Indexes for table `store_logs`
--
ALTER TABLE `store_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_logs_branch_id_foreign` (`branch_id`),
  ADD KEY `store_logs_shade_id_foreign` (`shade_id`),
  ADD KEY `store_logs_product_id_foreign` (`product_id`),
  ADD KEY `store_logs_note_id_foreign` (`note_id`),
  ADD KEY `store_logs_created_by_foreign` (`created_by`),
  ADD KEY `store_logs_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `subscription_requests`
--
ALTER TABLE `subscription_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sub_module_setups`
--
ALTER TABLE `sub_module_setups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sub_module_setups_module_id_foreign` (`module_id`);

--
-- Indexes for table `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tenant_infos`
--
ALTER TABLE `tenant_infos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `theme_colors`
--
ALTER TABLE `theme_colors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `timezones`
--
ALTER TABLE `timezones`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `unions`
--
ALTER TABLE `unions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `unions_upazila_id_foreign` (`upazila_id`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `upazilas`
--
ALTER TABLE `upazilas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `upazilas_district_id_foreign` (`district_id`);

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
-- AUTO_INCREMENT for table `ac_banks`
--
ALTER TABLE `ac_banks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `ac_bank_accounts`
--
ALTER TABLE `ac_bank_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_bank_books`
--
ALTER TABLE `ac_bank_books`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_bank_branches`
--
ALTER TABLE `ac_bank_branches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_cash_accounts`
--
ALTER TABLE `ac_cash_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_cash_books`
--
ALTER TABLE `ac_cash_books`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_fixed_assets`
--
ALTER TABLE `ac_fixed_assets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_fixed_asset_lists`
--
ALTER TABLE `ac_fixed_asset_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_fixed_asset_types`
--
ALTER TABLE `ac_fixed_asset_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_heads`
--
ALTER TABLE `ac_heads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_investments`
--
ALTER TABLE `ac_investments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_loans`
--
ALTER TABLE `ac_loans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_loan_details`
--
ALTER TABLE `ac_loan_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_loan_payments`
--
ALTER TABLE `ac_loan_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_transactions`
--
ALTER TABLE `ac_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attendance_types`
--
ALTER TABLE `attendance_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `basic_setups`
--
ALTER TABLE `basic_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `batches`
--
ALTER TABLE `batches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `branch_users`
--
ALTER TABLE `branch_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_setups`
--
ALTER TABLE `company_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `damage_records`
--
ALTER TABLE `damage_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `damage_record_items`
--
ALTER TABLE `damage_record_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `date_formats`
--
ALTER TABLE `date_formats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `designations`
--
ALTER TABLE `designations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `divisions`
--
ALTER TABLE `divisions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `domains`
--
ALTER TABLE `domains`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `egg_collections`
--
ALTER TABLE `egg_collections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `egg_sales`
--
ALTER TABLE `egg_sales`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employe_daily_attendances`
--
ALTER TABLE `employe_daily_attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `emp_current_infos`
--
ALTER TABLE `emp_current_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `emp_education_infos`
--
ALTER TABLE `emp_education_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `emp_experience_infos`
--
ALTER TABLE `emp_experience_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expense_vouchers`
--
ALTER TABLE `expense_vouchers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expense_voucher_payments`
--
ALTER TABLE `expense_voucher_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feed_reports`
--
ALTER TABLE `feed_reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feed_report_parameters`
--
ALTER TABLE `feed_report_parameters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `field_officers`
--
ALTER TABLE `field_officers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `images`
--
ALTER TABLE `images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `image_urls`
--
ALTER TABLE `image_urls`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `income_vouchers`
--
ALTER TABLE `income_vouchers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `income_voucher_payments`
--
ALTER TABLE `income_voucher_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice_setups`
--
ALTER TABLE `invoice_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `manufacturers`
--
ALTER TABLE `manufacturers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `medicine_reports`
--
ALTER TABLE `medicine_reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT for table `module_setups`
--
ALTER TABLE `module_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `notes`
--
ALTER TABLE `notes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `parties`
--
ALTER TABLE `parties`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `party_types`
--
ALTER TABLE `party_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `print_setups`
--
ALTER TABLE `print_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_invoices`
--
ALTER TABLE `purchase_invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_invoice_items`
--
ALTER TABLE `purchase_invoice_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_invoice_payments`
--
ALTER TABLE `purchase_invoice_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_return_items`
--
ALTER TABLE `purchase_return_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `salary_pay_advances`
--
ALTER TABLE `salary_pay_advances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `salary_pay_monthlies`
--
ALTER TABLE `salary_pay_monthlies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `salary_setup_designation_wises`
--
ALTER TABLE `salary_setup_designation_wises`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `salary_setup_employee_extra_benefits`
--
ALTER TABLE `salary_setup_employee_extra_benefits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `salary_setup_monthlies`
--
ALTER TABLE `salary_setup_monthlies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_invoices`
--
ALTER TABLE `sale_invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_invoice_items`
--
ALTER TABLE `sale_invoice_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_invoice_payments`
--
ALTER TABLE `sale_invoice_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_returns`
--
ALTER TABLE `sale_returns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sale_return_items`
--
ALTER TABLE `sale_return_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shades`
--
ALTER TABLE `shades`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shade_equipment`
--
ALTER TABLE `shade_equipment`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shade_stores`
--
ALTER TABLE `shade_stores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shade_store_logs`
--
ALTER TABLE `shade_store_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stores`
--
ALTER TABLE `stores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `store_logs`
--
ALTER TABLE `store_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscription_requests`
--
ALTER TABLE `subscription_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `sub_module_setups`
--
ALTER TABLE `sub_module_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tenant_infos`
--
ALTER TABLE `tenant_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `theme_colors`
--
ALTER TABLE `theme_colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `timezones`
--
ALTER TABLE `timezones`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `unions`
--
ALTER TABLE `unions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `upazilas`
--
ALTER TABLE `upazilas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ac_banks`
--
ALTER TABLE `ac_banks`
  ADD CONSTRAINT `ac_banks_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_banks_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_banks_division_id_foreign` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_banks_upazila_id_foreign` FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_banks_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_bank_accounts`
--
ALTER TABLE `ac_bank_accounts`
  ADD CONSTRAINT `ac_bank_accounts_bank_id_foreign` FOREIGN KEY (`bank_id`) REFERENCES `ac_banks` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_accounts_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `ac_bank_branches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_accounts_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_accounts_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_bank_books`
--
ALTER TABLE `ac_bank_books`
  ADD CONSTRAINT `ac_bank_books_bank_ac_id_foreign` FOREIGN KEY (`bank_ac_id`) REFERENCES `ac_bank_accounts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_books_bank_transaction_for_id_foreign` FOREIGN KEY (`bank_transaction_for_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_books_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_books_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_books_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_bank_branches`
--
ALTER TABLE `ac_bank_branches`
  ADD CONSTRAINT `ac_bank_branches_bank_id_foreign` FOREIGN KEY (`bank_id`) REFERENCES `ac_banks` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_branches_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_branches_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_branches_division_id_foreign` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_branches_upazila_id_foreign` FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_bank_branches_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_cash_accounts`
--
ALTER TABLE `ac_cash_accounts`
  ADD CONSTRAINT `ac_cash_accounts_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_cash_accounts_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_cash_books`
--
ALTER TABLE `ac_cash_books`
  ADD CONSTRAINT `ac_cash_books_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_cash_books_cash_ac_id_foreign` FOREIGN KEY (`cash_ac_id`) REFERENCES `ac_cash_accounts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_cash_books_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_cash_books_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_fixed_assets`
--
ALTER TABLE `ac_fixed_assets`
  ADD CONSTRAINT `ac_fixed_assets_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_fixed_assets_fixed_asset_type_foreign` FOREIGN KEY (`fixed_asset_type`) REFERENCES `ac_fixed_asset_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_fixed_assets_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_fixed_asset_lists`
--
ALTER TABLE `ac_fixed_asset_lists`
  ADD CONSTRAINT `ac_fixed_asset_lists_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_fixed_asset_lists_fixed_asset_id_foreign` FOREIGN KEY (`fixed_asset_id`) REFERENCES `ac_fixed_assets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ac_fixed_asset_lists_fixed_asset_type_foreign` FOREIGN KEY (`fixed_asset_type`) REFERENCES `ac_fixed_asset_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_fixed_asset_lists_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_fixed_asset_types`
--
ALTER TABLE `ac_fixed_asset_types`
  ADD CONSTRAINT `ac_fixed_asset_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_fixed_asset_types_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_heads`
--
ALTER TABLE `ac_heads`
  ADD CONSTRAINT `ac_heads_parent_head_id_foreign` FOREIGN KEY (`parent_head_id`) REFERENCES `ac_heads` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_investments`
--
ALTER TABLE `ac_investments`
  ADD CONSTRAINT `ac_investments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_investments_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_investments_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ac_investments_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_loans`
--
ALTER TABLE `ac_loans`
  ADD CONSTRAINT `ac_loans_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_loans_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_loans_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_loan_details`
--
ALTER TABLE `ac_loan_details`
  ADD CONSTRAINT `ac_loan_details_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_loan_details_loan_id_foreign` FOREIGN KEY (`loan_id`) REFERENCES `ac_loans` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_loan_details_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_loan_payments`
--
ALTER TABLE `ac_loan_payments`
  ADD CONSTRAINT `ac_loan_payments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_loan_payments_loan_id_foreign` FOREIGN KEY (`loan_id`) REFERENCES `ac_loans` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_loan_payments_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_loan_payments_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ac_transactions`
--
ALTER TABLE `ac_transactions`
  ADD CONSTRAINT `ac_transactions_bank_book_id_foreign` FOREIGN KEY (`bank_book_id`) REFERENCES `ac_bank_books` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_transactions_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_transactions_cash_book_id_foreign` FOREIGN KEY (`cash_book_id`) REFERENCES `ac_cash_books` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_transactions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_transactions_head_id_foreign` FOREIGN KEY (`head_id`) REFERENCES `ac_heads` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_transactions_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_transactions_transaction_for_id_foreign` FOREIGN KEY (`transaction_for_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `ac_transactions_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `attendance_types`
--
ALTER TABLE `attendance_types`
  ADD CONSTRAINT `attendance_types_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `attendance_types_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `basic_setups`
--
ALTER TABLE `basic_setups`
  ADD CONSTRAINT `basic_setups_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `basic_setups_dateformat_id_foreign` FOREIGN KEY (`dateformat_id`) REFERENCES `date_formats` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `basic_setups_invoice_setup_id_foreign` FOREIGN KEY (`invoice_setup_id`) REFERENCES `invoice_setups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `basic_setups_language_id_foreign` FOREIGN KEY (`language_id`) REFERENCES `languages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `basic_setups_print_setup_id_foreign` FOREIGN KEY (`print_setup_id`) REFERENCES `print_setups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `basic_setups_theme_color_id_foreign` FOREIGN KEY (`theme_color_id`) REFERENCES `theme_colors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `basic_setups_timezone_id_foreign` FOREIGN KEY (`timezone_id`) REFERENCES `timezones` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `batches`
--
ALTER TABLE `batches`
  ADD CONSTRAINT `batches_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `branches`
--
ALTER TABLE `branches`
  ADD CONSTRAINT `branches_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `company_setups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `branches_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `branches_updated_by_id_foreign` FOREIGN KEY (`updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `branch_users`
--
ALTER TABLE `branch_users`
  ADD CONSTRAINT `branch_users_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `branch_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `company_setups`
--
ALTER TABLE `company_setups`
  ADD CONSTRAINT `company_setups_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `company_setups_updated_by_id_foreign` FOREIGN KEY (`updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `damage_records`
--
ALTER TABLE `damage_records`
  ADD CONSTRAINT `damage_records_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `damage_records_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `damage_records_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `damage_records_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `damage_records_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `damage_record_items`
--
ALTER TABLE `damage_record_items`
  ADD CONSTRAINT `damage_record_items_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `damage_record_items_damage_record_id_foreign` FOREIGN KEY (`damage_record_id`) REFERENCES `damage_records` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `damage_record_items_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `designations`
--
ALTER TABLE `designations`
  ADD CONSTRAINT `designations_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `designations_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `districts`
--
ALTER TABLE `districts`
  ADD CONSTRAINT `districts_division_id_foreign` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `domains`
--
ALTER TABLE `domains`
  ADD CONSTRAINT `domains_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `egg_collections`
--
ALTER TABLE `egg_collections`
  ADD CONSTRAINT `egg_collections_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_collections_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_collections_egg_collection_by_foreign` FOREIGN KEY (`egg_collection_by`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_collections_field_officer_id_foreign` FOREIGN KEY (`field_officer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_collections_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_collections_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `egg_sales`
--
ALTER TABLE `egg_sales`
  ADD CONSTRAINT `egg_sales_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_sales_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_sales_egg_sale_delivery_by_foreign` FOREIGN KEY (`egg_sale_delivery_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_sales_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_sales_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_sales_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `employe_daily_attendances`
--
ALTER TABLE `employe_daily_attendances`
  ADD CONSTRAINT `employe_daily_attendances_attendence_type_id_foreign` FOREIGN KEY (`attendence_type_id`) REFERENCES `attendance_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `employe_daily_attendances_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `employe_daily_attendances_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `employe_daily_attendances_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `emp_current_infos`
--
ALTER TABLE `emp_current_infos`
  ADD CONSTRAINT `emp_current_infos_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `emp_current_infos_designation_id_foreign` FOREIGN KEY (`designation_id`) REFERENCES `designations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `emp_current_infos_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `emp_current_infos_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `emp_education_infos`
--
ALTER TABLE `emp_education_infos`
  ADD CONSTRAINT `emp_education_infos_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `emp_education_infos_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `emp_education_infos_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `emp_experience_infos`
--
ALTER TABLE `emp_experience_infos`
  ADD CONSTRAINT `emp_experience_infos_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `emp_experience_infos_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `emp_experience_infos_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `expense_vouchers`
--
ALTER TABLE `expense_vouchers`
  ADD CONSTRAINT `expense_vouchers_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expense_vouchers_head_id_foreign` FOREIGN KEY (`head_id`) REFERENCES `ac_heads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expense_vouchers_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expense_vouchers_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `expense_voucher_payments`
--
ALTER TABLE `expense_voucher_payments`
  ADD CONSTRAINT `expense_voucher_payments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expense_voucher_payments_exp_vou_id_foreign` FOREIGN KEY (`exp_vou_id`) REFERENCES `expense_vouchers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expense_voucher_payments_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expense_voucher_payments_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `feed_reports`
--
ALTER TABLE `feed_reports`
  ADD CONSTRAINT `feed_reports_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `feed_reports_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `feed_reports_field_officer_id_foreign` FOREIGN KEY (`field_officer_id`) REFERENCES `field_officers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `feed_reports_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `feed_report_parameters`
--
ALTER TABLE `feed_report_parameters`
  ADD CONSTRAINT `feed_report_parameters_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `feed_report_parameters_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `feed_report_parameters_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `field_officers`
--
ALTER TABLE `field_officers`
  ADD CONSTRAINT `field_officers_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `field_officers_officer_id_foreign` FOREIGN KEY (`officer_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `field_officers_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `field_officers_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `images`
--
ALTER TABLE `images`
  ADD CONSTRAINT `images_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `images_updated_by_id_foreign` FOREIGN KEY (`updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `income_vouchers`
--
ALTER TABLE `income_vouchers`
  ADD CONSTRAINT `income_vouchers_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `income_vouchers_head_id_foreign` FOREIGN KEY (`head_id`) REFERENCES `ac_heads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `income_vouchers_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `income_vouchers_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `income_voucher_payments`
--
ALTER TABLE `income_voucher_payments`
  ADD CONSTRAINT `income_voucher_payments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `income_voucher_payments_inc_vou_id_foreign` FOREIGN KEY (`inc_vou_id`) REFERENCES `income_vouchers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `income_voucher_payments_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `income_voucher_payments_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `manufacturers`
--
ALTER TABLE `manufacturers`
  ADD CONSTRAINT `manufacturers_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `manufacturers_division_id_foreign` FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `manufacturers_upazila_id_foreign` FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `medicine_reports`
--
ALTER TABLE `medicine_reports`
  ADD CONSTRAINT `medicine_reports_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `medicine_reports_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `medicine_reports_field_officer_id_foreign` FOREIGN KEY (`field_officer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `medicine_reports_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `parties`
--
ALTER TABLE `parties`
  ADD CONSTRAINT `parties_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `parties_party_img_id_foreign` FOREIGN KEY (`party_img_id`) REFERENCES `images` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `parties_party_type_id_foreign` FOREIGN KEY (`party_type_id`) REFERENCES `party_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `parties_updated_by_id_foreign` FOREIGN KEY (`updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `parties_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `party_types`
--
ALTER TABLE `party_types`
  ADD CONSTRAINT `party_types_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `party_types_updated_by_id_foreign` FOREIGN KEY (`updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `permissions`
--
ALTER TABLE `permissions`
  ADD CONSTRAINT `permissions_submodule_id_foreign` FOREIGN KEY (`submodule_id`) REFERENCES `sub_module_setups` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_product_manuf_id_foreign` FOREIGN KEY (`product_manuf_id`) REFERENCES `manufacturers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_product_type_id_foreign` FOREIGN KEY (`product_type_id`) REFERENCES `product_categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_product_unit_id_foreign` FOREIGN KEY (`product_unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchase_invoices`
--
ALTER TABLE `purchase_invoices`
  ADD CONSTRAINT `purchase_invoices_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_invoices_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoices_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoices_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `parties` (`id`),
  ADD CONSTRAINT `purchase_invoices_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchase_invoice_items`
--
ALTER TABLE `purchase_invoice_items`
  ADD CONSTRAINT `purchase_invoice_items_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoice_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `purchase_invoice_items_purchase_inv_id_foreign` FOREIGN KEY (`purchase_inv_id`) REFERENCES `purchase_invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_invoice_items_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchase_invoice_payments`
--
ALTER TABLE `purchase_invoice_payments`
  ADD CONSTRAINT `purchase_invoice_payments_bank_book_id_foreign` FOREIGN KEY (`bank_book_id`) REFERENCES `ac_bank_books` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoice_payments_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_invoice_payments_cash_book_id_foreign` FOREIGN KEY (`cash_book_id`) REFERENCES `ac_cash_books` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoice_payments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoice_payments_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoice_payments_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoice_payments_purchase_inv_id_foreign` FOREIGN KEY (`purchase_inv_id`) REFERENCES `purchase_invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_invoice_payments_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD CONSTRAINT `purchase_returns_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_returns_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_returns_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_returns_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_returns_purchase_inv_id_foreign` FOREIGN KEY (`purchase_inv_id`) REFERENCES `purchase_invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_returns_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_returns_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_return_items`
--
ALTER TABLE `purchase_return_items`
  ADD CONSTRAINT `purchase_return_items_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_return_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_return_items_purchase_return_id_foreign` FOREIGN KEY (`purchase_return_id`) REFERENCES `purchase_returns` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_return_items_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `salary_pay_advances`
--
ALTER TABLE `salary_pay_advances`
  ADD CONSTRAINT `salary_pay_advances_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_pay_advances_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_pay_advances_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `salary_pay_monthlies`
--
ALTER TABLE `salary_pay_monthlies`
  ADD CONSTRAINT `salary_pay_monthlies_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_pay_monthlies_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_pay_monthlies_sal_setup_monthly_id_foreign` FOREIGN KEY (`sal_setup_monthly_id`) REFERENCES `salary_setup_monthlies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `salary_pay_monthlies_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `salary_setup_designation_wises`
--
ALTER TABLE `salary_setup_designation_wises`
  ADD CONSTRAINT `salary_setup_designation_wises_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_setup_designation_wises_designition_id_foreign` FOREIGN KEY (`designition_id`) REFERENCES `designations` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_setup_designation_wises_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `salary_setup_employee_extra_benefits`
--
ALTER TABLE `salary_setup_employee_extra_benefits`
  ADD CONSTRAINT `salary_setup_employee_extra_benefits_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_setup_employee_extra_benefits_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_setup_employee_extra_benefits_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `salary_setup_monthlies`
--
ALTER TABLE `salary_setup_monthlies`
  ADD CONSTRAINT `salary_setup_monthlies_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_setup_monthlies_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `salary_setup_monthlies_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `sale_invoices`
--
ALTER TABLE `sale_invoices`
  ADD CONSTRAINT `sale_invoices_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoices_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoices_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sale_invoices_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoices_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sale_invoices_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sale_invoice_items`
--
ALTER TABLE `sale_invoice_items`
  ADD CONSTRAINT `sale_invoice_items_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoice_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoice_items_product_unit_foreign` FOREIGN KEY (`product_unit`) REFERENCES `units` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoice_items_sale_inv_id_foreign` FOREIGN KEY (`sale_inv_id`) REFERENCES `sale_invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoice_items_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sale_invoice_payments`
--
ALTER TABLE `sale_invoice_payments`
  ADD CONSTRAINT `sale_invoice_payments_bank_book_id_foreign` FOREIGN KEY (`bank_book_id`) REFERENCES `ac_bank_books` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoice_payments_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoice_payments_cash_book_id_foreign` FOREIGN KEY (`cash_book_id`) REFERENCES `ac_cash_books` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoice_payments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoice_payments_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sale_invoice_payments_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sale_invoice_payments_sale_inv_id_foreign` FOREIGN KEY (`sale_inv_id`) REFERENCES `sale_invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_invoice_payments_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sale_returns`
--
ALTER TABLE `sale_returns`
  ADD CONSTRAINT `sale_returns_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_returns_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_returns_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_returns_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_returns_sale_inv_id_foreign` FOREIGN KEY (`sale_inv_id`) REFERENCES `sale_invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_returns_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_returns_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sale_return_items`
--
ALTER TABLE `sale_return_items`
  ADD CONSTRAINT `sale_return_items_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_return_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_return_items_sale_return_id_foreign` FOREIGN KEY (`sale_return_id`) REFERENCES `sale_returns` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_return_items_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `shades`
--
ALTER TABLE `shades`
  ADD CONSTRAINT `shades_khamari_id_foreign` FOREIGN KEY (`khamari_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shades_shade_district_id_foreign` FOREIGN KEY (`shade_district_id`) REFERENCES `districts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shades_shade_upazila_id_foreign` FOREIGN KEY (`shade_upazila_id`) REFERENCES `upazilas` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `shade_stores`
--
ALTER TABLE `shade_stores`
  ADD CONSTRAINT `shade_stores_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shade_stores_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shade_stores_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shade_stores_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shade_stores_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shade_stores_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `shade_store_logs`
--
ALTER TABLE `shade_store_logs`
  ADD CONSTRAINT `shade_store_logs_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shade_store_logs_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shade_store_logs_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shade_store_logs_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shade_store_logs_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `shade_store_logs_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `stores`
--
ALTER TABLE `stores`
  ADD CONSTRAINT `stores_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stores_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `stores_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`);

--
-- Constraints for table `store_logs`
--
ALTER TABLE `store_logs`
  ADD CONSTRAINT `store_logs_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `store_logs_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `store_logs_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `store_logs_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `store_logs_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`),
  ADD CONSTRAINT `store_logs_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `sub_module_setups`
--
ALTER TABLE `sub_module_setups`
  ADD CONSTRAINT `sub_module_setups_module_id_foreign` FOREIGN KEY (`module_id`) REFERENCES `module_setups` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `unions`
--
ALTER TABLE `unions`
  ADD CONSTRAINT `unions_upazila_id_foreign` FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `upazilas`
--
ALTER TABLE `upazilas`
  ADD CONSTRAINT `upazilas_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
