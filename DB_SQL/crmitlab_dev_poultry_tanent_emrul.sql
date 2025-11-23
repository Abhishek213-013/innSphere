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
-- Database: `crmitlab_dev_poultry_tanent_emrul`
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_banks`
--

INSERT INTO `ac_banks` (`id`, `bank_name`, `bank_head_office_address`, `division_id`, `district_id`, `upazila_id`, `bank_web_address`, `bank_swift_code`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Pubali', 'Dhaka', 6, 40, NULL, NULL, NULL, 24, NULL, 1, '2025-09-09 22:34:19', '2025-09-09 22:34:19'),
(2, 'Bkash', 'Sylhet', 5, 36, NULL, NULL, NULL, 28, NULL, 1, '2025-09-10 21:56:37', '2025-09-10 21:56:37'),
(3, 'Nagad', 'Sylhet', 5, 37, NULL, 'https://dev.poultry.crm.itlab.solutions/', 'kj5485', 28, NULL, 1, '2025-09-10 22:05:05', '2025-09-10 22:05:05'),
(4, 'Rocket', 'Sylhet', 5, 37, NULL, 'https://dev.poultry.crm.itlab.solutions/', 'sfd2365d', 28, NULL, 1, '2025-09-10 22:05:53', '2025-09-10 22:05:53'),
(5, 'Bkash', 'Dhaka', 3, 20, NULL, NULL, NULL, 28, NULL, 9, '2025-09-10 22:10:20', '2025-09-16 23:38:34');

-- --------------------------------------------------------

--
-- Table structure for table `ac_bank_accounts`
--

CREATE TABLE `ac_bank_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_account_title` varchar(127) NOT NULL,
  `bank_account_number` varchar(127) NOT NULL,
  `bank_account_type` tinyint(4) NOT NULL COMMENT '1=Personal, 2=Company, 3=Current, 4=Savings, 5=Salary, 6=MFS',
  `bank_account_opening_date` datetime NOT NULL,
  `bank_account_opening_amount` double NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_bank_accounts`
--

INSERT INTO `ac_bank_accounts` (`id`, `branch_id`, `bank_id`, `bank_account_title`, `bank_account_number`, `bank_account_type`, `bank_account_opening_date`, `bank_account_opening_amount`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Pubali bank', '90895e', 2, '2025-09-10 10:35:00', 7000, 24, NULL, 1, '2025-09-09 22:36:20', '2025-09-09 22:36:20'),
(2, 2, 2, 'Demo Bkash', '01626728671', 6, '2025-09-11 11:56:00', 100, 28, NULL, 1, '2025-09-10 21:58:01', '2025-09-10 21:58:01'),
(3, 3, 3, 'Demo Nagad', '01626728671', 6, '2025-09-11 12:06:00', 200, 28, NULL, 1, '2025-09-10 22:07:09', '2025-09-10 22:07:09'),
(4, NULL, 4, 'Demo Rocket', '01626728671', 6, '2025-09-11 12:07:00', 300, 28, NULL, 1, '2025-09-10 22:07:50', '2025-09-10 22:07:50'),
(5, 2, 2, 'Demo Bkash-2', '01626728672', 6, '2025-09-11 12:10:00', 500, 28, NULL, 1, '2025-09-10 22:11:10', '2025-09-10 22:11:10');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_bank_books`
--

INSERT INTO `ac_bank_books` (`id`, `branch_id`, `bank_ac_id`, `bank_reference`, `bank_reference_id`, `bank_transaction_for`, `bank_transaction_for_id`, `bank_transaction_event`, `bank_transaction_event_id`, `bank_transaction_date`, `bank_transaction_type`, `client_bank_account`, `client_bank_name`, `client_cheque_no`, `client_cheque_date`, `bank_cheque_action`, `bank_cheque_action_date`, `bank_transaction_number`, `bank_transaction_amount_in`, `bank_transaction_amount_out`, `note_id`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, 'internal_transfer', 1, NULL, NULL, 'internal_transfer', 1, '2025-11-19 04:28:00', 'out', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16000, 0, NULL, 24, NULL, 1, '2025-11-18 20:30:16', '2025-11-18 20:30:16'),
(2, NULL, 1, 'internal_transfer', 2, NULL, NULL, 'internal_transfer', 2, '2025-11-19 05:06:00', 'out', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2000, 0, NULL, 24, NULL, 1, '2025-11-18 21:07:36', '2025-11-18 21:07:36'),
(3, NULL, 1, 'internal_transfer', 3, NULL, NULL, 'internal_transfer', 3, '2025-11-19 05:06:00', 'out', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2000, 0, NULL, 24, NULL, 1, '2025-11-18 21:07:40', '2025-11-18 21:07:40'),
(4, NULL, 1, 'internal_transfer', 4, NULL, NULL, 'internal_transfer', 4, '2025-11-19 05:06:00', 'out', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2000, 0, NULL, 24, NULL, 1, '2025-11-18 21:07:48', '2025-11-18 21:07:48');

-- --------------------------------------------------------

--
-- Table structure for table `ac_bank_branches`
--

CREATE TABLE `ac_bank_branches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bank_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_branch_name` varchar(127) NOT NULL,
  `division_id` bigint(20) UNSIGNED DEFAULT NULL,
  `district_id` bigint(20) UNSIGNED DEFAULT NULL,
  `upazila_id` bigint(20) UNSIGNED DEFAULT NULL,
  `branch_address` varchar(127) DEFAULT NULL,
  `branch_swift_code` varchar(55) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_bank_branches`
--

INSERT INTO `ac_bank_branches` (`id`, `bank_id`, `bank_branch_name`, `division_id`, `district_id`, `upazila_id`, `branch_address`, `branch_swift_code`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Main-branch', 6, 40, NULL, NULL, NULL, 24, 24, 1, '2025-09-09 22:34:19', '2025-09-09 22:34:19'),
(2, 2, 'Main-branch', 5, 36, NULL, NULL, NULL, 28, 28, 1, '2025-09-10 21:56:37', '2025-09-10 21:56:37'),
(3, 3, 'Main-branch', 5, 37, NULL, NULL, NULL, 28, 28, 1, '2025-09-10 22:05:05', '2025-09-10 22:05:05'),
(4, 4, 'Main-branch', 5, 37, NULL, NULL, NULL, 28, 28, 1, '2025-09-10 22:05:53', '2025-09-10 22:05:53'),
(5, 5, 'Main-branch', 3, 20, NULL, NULL, NULL, 28, 28, 1, '2025-09-10 22:10:20', '2025-09-10 22:10:20');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_cash_books`
--

INSERT INTO `ac_cash_books` (`id`, `branch_id`, `cash_ac_id`, `cash_reference`, `cash_reference_id`, `cash_transaction_for`, `cash_transaction_for_id`, `cash_transaction_event`, `cash_transaction_event_id`, `cash_transaction_date`, `cash_transaction_amount_in`, `cash_transaction_amount_out`, `note_id`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, 'investment', 1, 'Investor', 499, NULL, NULL, '2025-11-17 15:59:00', 5000000, 0, NULL, 24, 24, 1, '2025-11-17 01:59:43', '2025-11-17 01:59:43'),
(2, NULL, NULL, 'purchase_invoice', 1, 'party', 1, NULL, NULL, '2025-11-17 16:00:00', 0, 45000, NULL, 24, 24, 1, '2025-11-17 02:00:52', '2025-11-17 02:00:52'),
(3, NULL, NULL, 'expense_voucher', 1, 'Party', 2, NULL, NULL, '2025-11-17 15:56:00', 0, 2000, NULL, 24, 24, 1, '2025-11-17 02:03:08', '2025-11-17 02:03:08'),
(4, NULL, NULL, 'expense_voucher', 2, 'Party', 3, NULL, NULL, '2025-11-17 16:11:00', 0, 5000, NULL, 24, 24, 1, '2025-11-17 02:11:38', '2025-11-17 02:11:38'),
(5, NULL, NULL, 'expense_voucher', 3, 'Party', 2, NULL, NULL, '2025-11-19 10:20:00', 0, 12000, NULL, 24, 24, 1, '2025-11-18 20:21:09', '2025-11-18 20:21:09'),
(6, NULL, NULL, 'expense_voucher', 4, 'Party', 2, NULL, NULL, '2025-11-19 10:22:00', 0, 20000, NULL, 24, 24, 1, '2025-11-18 20:22:26', '2025-11-18 20:22:26'),
(7, NULL, NULL, 'internal_transfer', 1, NULL, NULL, 'internal_transfer', 1, '2025-11-19 04:28:00', 0, 16000, NULL, 24, NULL, 1, '2025-11-18 20:30:16', '2025-11-18 20:30:16'),
(8, NULL, NULL, 'sale_invoice', 3, 'Party', 277, NULL, NULL, '2025-11-19 10:42:00', 2000, 0, NULL, 24, 24, 1, '2025-11-18 20:42:56', '2025-11-18 20:42:56'),
(9, NULL, NULL, 'internal_transfer', 2, NULL, NULL, 'internal_transfer', 2, '2025-11-19 05:06:00', 0, 2000, NULL, 24, NULL, 1, '2025-11-18 21:07:36', '2025-11-18 21:07:36'),
(10, NULL, NULL, 'internal_transfer', 3, NULL, NULL, 'internal_transfer', 3, '2025-11-19 05:06:00', 0, 2000, NULL, 24, NULL, 1, '2025-11-18 21:07:40', '2025-11-18 21:07:40'),
(11, NULL, NULL, 'internal_transfer', 4, NULL, NULL, 'internal_transfer', 4, '2025-11-19 05:06:00', 0, 2000, NULL, 24, NULL, 1, '2025-11-18 21:07:48', '2025-11-18 21:07:48'),
(12, NULL, NULL, 'salary_payment', 1, 'Employee', 268, NULL, NULL, '2025-11-19 05:18:38', 0, 10000, NULL, 24, 24, 1, '2025-11-18 21:18:38', '2025-11-18 21:18:38'),
(13, NULL, NULL, 'advance_salary', 1, 'Employee', 272, NULL, NULL, '2025-11-19 00:00:00', 0, 500, NULL, 24, 24, 1, '2025-11-18 21:22:07', '2025-11-18 21:22:07'),
(14, NULL, NULL, 'advance_salary', 2, 'Employee', 272, NULL, NULL, '2025-11-19 00:00:00', 0, 500, NULL, 24, 24, 1, '2025-11-18 21:24:15', '2025-11-18 21:24:15'),
(15, NULL, NULL, 'advance_salary', 3, 'Employee', 519, NULL, NULL, '2025-11-19 00:00:00', 0, 1000, NULL, 24, 24, 1, '2025-11-18 21:26:46', '2025-11-18 21:26:46'),
(16, NULL, NULL, 'purchase_invoice', 3, 'party', 1, NULL, NULL, '2025-11-20 09:36:00', 0, 10000, NULL, 24, 24, 1, '2025-11-19 19:38:25', '2025-11-19 19:38:25');

-- --------------------------------------------------------

--
-- Table structure for table `ac_fixed_assets`
--

CREATE TABLE `ac_fixed_assets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fixed_asset_source_type` int(11) DEFAULT NULL COMMENT 'Opening time asset = 1 | purchase asset = 2 | valuation = 3',
  `fixed_asset_source_id` int(11) DEFAULT NULL,
  `fixed_asset_date` datetime DEFAULT NULL,
  `fixed_asset_price` double DEFAULT NULL,
  `fixed_asset_note` varchar(256) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_fixed_assets`
--

INSERT INTO `ac_fixed_assets` (`id`, `fixed_asset_source_type`, `fixed_asset_source_id`, `fixed_asset_date`, `fixed_asset_price`, `fixed_asset_note`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 0, 499, '2025-11-17 13:36:00', 120000, NULL, 1, 24, NULL, '2025-11-16 23:37:30', '2025-11-16 23:37:30'),
(2, 0, 499, '2025-11-17 14:45:00', 200, NULL, 1, 24, NULL, '2025-11-17 00:48:29', '2025-11-17 00:48:29'),
(3, 0, 499, '2025-11-19 11:11:00', 60000, 'dell computer dui ta office ase', 1, 24, NULL, '2025-11-18 21:12:16', '2025-11-18 21:12:16');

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
  `fixed_asset_list_quantity` int(20) DEFAULT NULL,
  `fixed_asset_life_year` double DEFAULT NULL,
  `fixed_asset_yearly_depriciation_percent` double DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_fixed_asset_lists`
--

INSERT INTO `ac_fixed_asset_lists` (`id`, `fixed_asset_id`, `fixed_asset_type`, `fixed_asset_name`, `fixed_asset_list_price`, `fixed_asset_list_quantity`, `fixed_asset_life_year`, `fixed_asset_yearly_depriciation_percent`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'pc-1', 20000, NULL, 2, 2, 1, 24, NULL, '2025-11-16 23:37:30', '2025-11-16 23:37:30'),
(2, 1, 1, 'pc2', 100000, NULL, 1, 1, 1, 24, NULL, '2025-11-16 23:37:30', '2025-11-16 23:37:30'),
(3, 2, 2, 'light-1', 200, 20, NULL, NULL, 1, 24, NULL, '2025-11-17 00:48:29', '2025-11-17 00:48:29'),
(4, 3, 3, 'dell computer', 30000, 2, NULL, NULL, 1, 24, NULL, '2025-11-18 21:12:16', '2025-11-18 21:12:16');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_fixed_asset_types`
--

INSERT INTO `ac_fixed_asset_types` (`id`, `fixed_asset_type_title`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'asset', 1, 24, 24, '2025-11-16 23:36:06', '2025-11-16 23:36:06'),
(2, 'energy bulb', 1, 24, 24, '2025-11-17 00:45:31', '2025-11-17 00:45:31'),
(3, 'Computer office', 1, 24, 24, '2025-11-18 21:11:03', '2025-11-18 21:11:18');

-- --------------------------------------------------------

--
-- Table structure for table `ac_heads`
--

CREATE TABLE `ac_heads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `parent_head_id` bigint(20) UNSIGNED DEFAULT NULL,
  `accept_child` tinyint(1) NOT NULL COMMENT '1=yes | 0=no',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_heads`
--

INSERT INTO `ac_heads` (`id`, `name`, `parent_head_id`, `accept_child`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Owner-Equity', NULL, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(2, 'Investment', 1, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(3, 'Owner-Equity_Investment-Land', 2, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(4, 'Profit-Re-Investment', 1, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(5, 'Asset', NULL, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(6, 'Cash', 5, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(7, 'Main-Cash', 6, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(8, 'Cash-Return', 7, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(9, 'Petty-Cash', 6, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(10, 'Bank', 5, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(11, 'General-Account', 10, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(12, 'CD-Account', 10, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(13, 'OD-Account', 10, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(14, 'Loan-Account', 10, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(15, 'Receivable', 5, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(16, 'Customer-Receivable', 15, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(17, 'Rent-Receivable', 15, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(18, 'Loan--Receivable', 15, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(19, 'Interest-Receivable', 15, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(20, 'MFS', 5, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(21, 'Fixed-Asset', 5, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(22, 'Stock', 5, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(23, 'Stock-Purchase', 22, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(24, 'Stock-Purchase-Return', 22, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(25, 'Stock-Sale', 22, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(26, 'Stock-Sale-Return', 22, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(27, 'Stock-Damage', 22, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(28, 'Advance-Payment', 5, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(29, 'Liability', NULL, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(30, 'Payable', 29, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(31, 'Supplier-Payable', 30, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(32, 'Rent-Payable', 30, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(33, 'Loan-Payable', 30, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(34, 'Bank-Loan', 33, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(35, 'Personal-Loan', 33, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(36, 'Interest-Payable', 30, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(37, 'A/C-Payable', 30, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(38, 'Income', NULL, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(39, 'Sale', 38, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(40, 'Sale-Invoice', 39, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(41, 'Other-Sale', 39, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(42, 'Expense', NULL, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(43, 'Purchase', 42, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(44, 'Purchase-Invoice', 43, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(45, 'Purchase-Return-Expense', 42, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(46, 'Utility', 42, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(47, 'Electricity-Bill', 46, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(48, 'Gas-Bill', 46, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(49, 'Water-Bill', 46, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(50, 'Internet-Bill', 46, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(51, 'Stock-Damage-Expense', 42, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(52, 'Discount-Expense', 42, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(53, 'Salary', 42, 1, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(54, 'Salary-Advance', 53, 0, 1, 1, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(55, 'Investment-Profit', 38, 0, 24, 24, 1, '2025-09-12 02:31:16', '2025-09-12 02:31:16'),
(56, 'Batch-Closing-Profit', 55, 0, 24, 24, 1, '2025-09-12 02:31:33', '2025-09-12 02:31:33'),
(57, 'Investment-Loss', 42, 0, 24, 24, 1, '2025-09-12 02:31:47', '2025-09-12 02:31:47'),
(58, 'Batch-Closing-Loss', 57, 0, 24, 24, 1, '2025-09-12 02:32:05', '2025-09-12 02:32:05'),
(59, 'Khamari-Payable', 30, 0, 24, 24, 1, '2025-09-12 02:32:27', '2025-09-12 02:32:27'),
(60, 'Khamari-Profit-Disvas', 42, 0, 24, 24, 1, '2025-09-12 02:32:38', '2025-09-12 02:32:38'),
(61, 'Tea Bill', 46, 0, 25, 25, 1, '2025-11-10 02:38:34', '2025-11-10 02:38:34'),
(62, 'Payable-Party-Openining', 30, 0, 24, 24, 1, '2025-11-16 22:16:40', '2025-11-16 22:16:40'),
(63, 'Party-Opening-Balance', 1, 0, 24, 24, 1, '2025-11-16 22:17:55', '2025-11-16 22:17:55'),
(64, 'Party-Opening-Receivable', 15, 0, 24, 24, 1, '2025-11-16 22:19:07', '2025-11-16 22:19:07');

-- --------------------------------------------------------

--
-- Table structure for table `ac_investments`
--

CREATE TABLE `ac_investments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invest_date` datetime NOT NULL,
  `invest_amount` double NOT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_investments`
--

INSERT INTO `ac_investments` (`id`, `party_id`, `invest_date`, `invest_amount`, `note_id`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 499, '2025-11-17 15:59:00', 5000000, NULL, 1, 24, 24, '2025-11-17 01:59:43', '2025-11-17 01:59:43');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ac_transactions`
--

INSERT INTO `ac_transactions` (`id`, `branch_id`, `cash_book_id`, `bank_book_id`, `transaction_reference`, `transaction_reference_id`, `transaction_for`, `transaction_for_id`, `transaction_event`, `transaction_event_id`, `transaction_date`, `head_id`, `transaction_amount_dr`, `transaction_amount_cr`, `note_id`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 273, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 8730, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(2, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 274, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 423626, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(3, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 275, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 32868, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(4, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 276, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 3375, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(5, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 277, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 13531, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(6, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 278, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 70900, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(7, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 279, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 4500, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(8, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 280, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 650672, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(9, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 282, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 10000, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(10, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 284, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 13862, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(11, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 285, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 4270, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(12, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 286, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 30984, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(13, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 290, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 39305, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(14, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 291, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 11200, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(15, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 292, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 65415, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(16, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 293, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 6157, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(17, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 294, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 55324, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(18, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 295, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 10194, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(19, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 296, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 2144, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(20, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 297, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 25537, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(21, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 298, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 430454, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(22, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 300, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 5509, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(23, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 301, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 62535, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(24, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 304, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 11872, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(25, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 305, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 10447, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:23'),
(26, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 306, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 2513076, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(27, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 307, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 45165, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(28, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 308, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 14085, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(29, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 310, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 383221, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(30, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 312, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 599984, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(31, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 313, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 23550, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(32, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 314, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 279418, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(33, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 315, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 34422, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(34, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 316, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 37255, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(35, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 317, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 26035, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(36, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 319, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 6009, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(37, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 322, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 14922, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(38, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 323, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 90887, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(39, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 324, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 15284, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(40, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 326, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 11508, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(41, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 327, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 8827, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(42, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 329, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 24853, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(43, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 330, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 20321, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(44, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 331, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 1649, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(45, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 332, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 14152, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(46, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 333, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 15298, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(47, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 334, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 53393, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(48, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 335, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 23395, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(49, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 336, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 25198, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(50, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 344, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 15703, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(51, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 347, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 7168, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(52, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 349, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 13000, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(53, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 355, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 20136, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(54, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 357, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 562, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(55, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 363, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 1080, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(56, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 371, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 39531, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(57, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 379, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 153519, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(58, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 383, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 9830, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(59, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 384, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 25121, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(60, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 385, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 12038, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(61, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 386, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 975, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(62, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 387, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 48277, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(63, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 388, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 4037, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(64, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 391, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 5233479, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(65, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 392, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 2531827, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(66, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 393, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 4164010, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(67, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 394, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 1960, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(68, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 396, NULL, NULL, '2025-07-01 00:00:00', 63, 14700, 0, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(69, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 396, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 14700, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(70, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 425, NULL, NULL, '2025-07-01 00:00:00', 63, 37175, 0, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(71, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 425, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 37175, NULL, 24, 24, 1, '2025-11-16 22:18:08', '2025-11-16 22:19:24'),
(72, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 435, NULL, NULL, '2025-07-01 00:00:00', 63, 1655784, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(73, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 435, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 1655784, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(74, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 438, NULL, NULL, '2025-07-01 00:00:00', 63, 9000, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(75, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 438, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 9000, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(76, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 440, NULL, NULL, '2025-07-01 00:00:00', 63, 13082, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(77, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 440, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 13082, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(78, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 456, NULL, NULL, '2025-07-01 00:00:00', 63, 8162, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(79, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 456, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 8162, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(80, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 457, NULL, NULL, '2025-07-01 00:00:00', 63, 46800, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(81, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 457, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 46800, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(82, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 462, NULL, NULL, '2025-07-01 00:00:00', 63, 1656000, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(83, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 462, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 1656000, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(84, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 465, NULL, NULL, '2025-07-01 00:00:00', 63, 28440, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(85, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 465, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 28440, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(86, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 468, NULL, NULL, '2025-07-01 00:00:00', 63, 2874037, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(87, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 468, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 2874037, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(88, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 472, NULL, NULL, '2025-07-01 00:00:00', 63, 1142000, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(89, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 472, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 1142000, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(90, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 474, NULL, NULL, '2025-07-01 00:00:00', 63, 55125, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(91, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 474, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 55125, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(92, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 476, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 11610, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(93, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 477, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 30220, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(94, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 478, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 74340, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(95, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 479, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 38650, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(96, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 480, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 13776, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(97, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 481, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 3790, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(98, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 482, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 50380, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:24'),
(99, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 483, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 29655, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(100, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 484, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 16129, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(101, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 485, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 72169, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(102, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 486, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 14385, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(103, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 487, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 173400, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(104, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 488, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 14500, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(105, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 489, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 600, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(106, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 490, NULL, NULL, '2025-07-01 00:00:00', 63, 0, 2370, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(107, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 491, NULL, NULL, '2025-11-17 07:34:36', 63, 0, 24404, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 23:34:36'),
(108, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 512, NULL, NULL, '2025-07-01 00:00:00', 63, 500000, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(109, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 512, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 500000, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(110, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 513, NULL, NULL, '2025-07-01 00:00:00', 63, 200000, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(111, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 513, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 200000, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(112, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 514, NULL, NULL, '2025-07-01 00:00:00', 63, 100000, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(113, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 514, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 100000, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(114, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 515, NULL, NULL, '2025-07-01 00:00:00', 63, 150000, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(115, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 515, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 150000, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(116, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 516, NULL, NULL, '2025-07-01 00:00:00', 63, 750000, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(117, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 516, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 750000, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(118, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 517, NULL, NULL, '2025-07-01 00:00:00', 63, 200000, 0, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(119, NULL, NULL, NULL, 'initial_balance', NULL, 'Supplier & Others', 517, NULL, NULL, '2025-07-01 00:00:00', 62, 0, 200000, NULL, 24, 24, 1, '2025-11-16 22:18:09', '2025-11-16 22:19:25'),
(120, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 273, NULL, NULL, '2025-07-01 00:00:00', 64, 8730, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(121, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 274, NULL, NULL, '2025-07-01 00:00:00', 64, 423626, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(122, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 275, NULL, NULL, '2025-07-01 00:00:00', 64, 32868, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(123, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 276, NULL, NULL, '2025-07-01 00:00:00', 64, 3375, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(124, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 277, NULL, NULL, '2025-07-01 00:00:00', 64, 13531, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(125, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 278, NULL, NULL, '2025-07-01 00:00:00', 64, 70900, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(126, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 279, NULL, NULL, '2025-07-01 00:00:00', 64, 4500, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(127, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 280, NULL, NULL, '2025-07-01 00:00:00', 64, 650672, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(128, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 282, NULL, NULL, '2025-07-01 00:00:00', 64, 10000, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(129, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 284, NULL, NULL, '2025-07-01 00:00:00', 64, 13862, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(130, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 285, NULL, NULL, '2025-07-01 00:00:00', 64, 4270, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(131, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 286, NULL, NULL, '2025-07-01 00:00:00', 64, 30984, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(132, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 290, NULL, NULL, '2025-07-01 00:00:00', 64, 39305, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(133, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 291, NULL, NULL, '2025-07-01 00:00:00', 64, 11200, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(134, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 292, NULL, NULL, '2025-07-01 00:00:00', 64, 65415, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(135, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 293, NULL, NULL, '2025-07-01 00:00:00', 64, 6157, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(136, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 294, NULL, NULL, '2025-07-01 00:00:00', 64, 55324, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(137, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 295, NULL, NULL, '2025-07-01 00:00:00', 64, 10194, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(138, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 296, NULL, NULL, '2025-07-01 00:00:00', 64, 2144, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(139, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 297, NULL, NULL, '2025-07-01 00:00:00', 64, 25537, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(140, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 298, NULL, NULL, '2025-07-01 00:00:00', 64, 430454, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(141, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 300, NULL, NULL, '2025-07-01 00:00:00', 64, 5509, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(142, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 301, NULL, NULL, '2025-07-01 00:00:00', 64, 62535, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(143, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 304, NULL, NULL, '2025-07-01 00:00:00', 64, 11872, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(144, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 305, NULL, NULL, '2025-07-01 00:00:00', 64, 10447, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(145, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 306, NULL, NULL, '2025-07-01 00:00:00', 64, 2513076, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:23'),
(146, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 307, NULL, NULL, '2025-07-01 00:00:00', 64, 45165, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:24'),
(147, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 308, NULL, NULL, '2025-07-01 00:00:00', 64, 14085, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:24'),
(148, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 310, NULL, NULL, '2025-07-01 00:00:00', 64, 383221, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:24'),
(149, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 312, NULL, NULL, '2025-07-01 00:00:00', 64, 599984, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:24'),
(150, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 313, NULL, NULL, '2025-07-01 00:00:00', 64, 23550, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:24'),
(151, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 314, NULL, NULL, '2025-07-01 00:00:00', 64, 279418, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:24'),
(152, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 315, NULL, NULL, '2025-07-01 00:00:00', 64, 34422, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:24'),
(153, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 316, NULL, NULL, '2025-07-01 00:00:00', 64, 37255, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:24'),
(154, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 317, NULL, NULL, '2025-07-01 00:00:00', 64, 26035, 0, NULL, 24, 24, 1, '2025-11-16 22:19:16', '2025-11-16 22:19:24'),
(155, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 319, NULL, NULL, '2025-07-01 00:00:00', 64, 6009, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(156, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 322, NULL, NULL, '2025-07-01 00:00:00', 64, 14922, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(157, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 323, NULL, NULL, '2025-07-01 00:00:00', 64, 90887, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(158, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 324, NULL, NULL, '2025-07-01 00:00:00', 64, 15284, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(159, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 326, NULL, NULL, '2025-07-01 00:00:00', 64, 11508, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(160, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 327, NULL, NULL, '2025-07-01 00:00:00', 64, 8827, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(161, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 329, NULL, NULL, '2025-07-01 00:00:00', 64, 24853, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(162, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 330, NULL, NULL, '2025-07-01 00:00:00', 64, 20321, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(163, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 331, NULL, NULL, '2025-07-01 00:00:00', 64, 1649, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(164, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 332, NULL, NULL, '2025-07-01 00:00:00', 64, 14152, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(165, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 333, NULL, NULL, '2025-07-01 00:00:00', 64, 15298, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(166, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 334, NULL, NULL, '2025-07-01 00:00:00', 64, 53393, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(167, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 335, NULL, NULL, '2025-07-01 00:00:00', 64, 23395, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(168, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 336, NULL, NULL, '2025-07-01 00:00:00', 64, 25198, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(169, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 344, NULL, NULL, '2025-07-01 00:00:00', 64, 15703, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(170, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 347, NULL, NULL, '2025-07-01 00:00:00', 64, 7168, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(171, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 349, NULL, NULL, '2025-07-01 00:00:00', 64, 13000, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(172, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 355, NULL, NULL, '2025-07-01 00:00:00', 64, 20136, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(173, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 357, NULL, NULL, '2025-07-01 00:00:00', 64, 562, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(174, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 363, NULL, NULL, '2025-07-01 00:00:00', 64, 1080, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(175, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 371, NULL, NULL, '2025-07-01 00:00:00', 64, 39531, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(176, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 379, NULL, NULL, '2025-07-01 00:00:00', 64, 153519, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(177, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 383, NULL, NULL, '2025-07-01 00:00:00', 64, 9830, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(178, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 384, NULL, NULL, '2025-07-01 00:00:00', 64, 25121, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(179, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 385, NULL, NULL, '2025-07-01 00:00:00', 64, 12038, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(180, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 386, NULL, NULL, '2025-07-01 00:00:00', 64, 975, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(181, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 387, NULL, NULL, '2025-07-01 00:00:00', 64, 48277, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(182, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 388, NULL, NULL, '2025-07-01 00:00:00', 64, 4037, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(183, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 391, NULL, NULL, '2025-07-01 00:00:00', 64, 5233479, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(184, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 392, NULL, NULL, '2025-07-01 00:00:00', 64, 2531827, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(185, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 393, NULL, NULL, '2025-07-01 00:00:00', 64, 4164010, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(186, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 394, NULL, NULL, '2025-07-01 00:00:00', 64, 1960, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(187, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 476, NULL, NULL, '2025-07-01 00:00:00', 64, 11610, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(188, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 477, NULL, NULL, '2025-07-01 00:00:00', 64, 30220, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(189, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 478, NULL, NULL, '2025-07-01 00:00:00', 64, 74340, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(190, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 479, NULL, NULL, '2025-07-01 00:00:00', 64, 38650, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(191, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 480, NULL, NULL, '2025-07-01 00:00:00', 64, 13776, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(192, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 481, NULL, NULL, '2025-07-01 00:00:00', 64, 3790, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(193, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 482, NULL, NULL, '2025-07-01 00:00:00', 64, 50380, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:24'),
(194, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 483, NULL, NULL, '2025-07-01 00:00:00', 64, 29655, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:25'),
(195, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 484, NULL, NULL, '2025-07-01 00:00:00', 64, 16129, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:25'),
(196, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 485, NULL, NULL, '2025-07-01 00:00:00', 64, 72169, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:25'),
(197, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 486, NULL, NULL, '2025-07-01 00:00:00', 64, 14385, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:25'),
(198, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 487, NULL, NULL, '2025-07-01 00:00:00', 64, 173400, 0, NULL, 24, 24, 1, '2025-11-16 22:19:17', '2025-11-16 22:19:25'),
(199, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 488, NULL, NULL, '2025-07-01 00:00:00', 64, 14500, 0, NULL, 24, 24, 1, '2025-11-16 22:19:18', '2025-11-16 22:19:25'),
(200, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 489, NULL, NULL, '2025-07-01 00:00:00', 64, 600, 0, NULL, 24, 24, 1, '2025-11-16 22:19:18', '2025-11-16 22:19:25'),
(201, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 490, NULL, NULL, '2025-07-01 00:00:00', 64, 2370, 0, NULL, 24, 24, 1, '2025-11-16 22:19:18', '2025-11-16 22:19:25'),
(202, NULL, NULL, NULL, 'initial_balance', NULL, 'customer', 491, NULL, NULL, '2025-11-17 07:34:36', 64, 24404, 0, NULL, 24, 24, 1, '2025-11-16 22:19:18', '2025-11-16 23:34:36'),
(203, NULL, NULL, NULL, 'fixed_asset', 1, 'investor', 499, NULL, NULL, '2025-11-17 13:36:00', 21, 120000, 0, NULL, NULL, NULL, 1, '2025-11-16 23:37:30', '2025-11-16 23:37:30'),
(204, NULL, NULL, NULL, 'fixed_asset', 1, 'investor', 499, NULL, NULL, '2025-11-17 13:36:00', 1, 0, 120000, NULL, NULL, NULL, 1, '2025-11-16 23:37:30', '2025-11-16 23:37:30'),
(205, NULL, NULL, NULL, 'fixed_asset', 2, 'investor', 499, NULL, NULL, '2025-11-17 14:45:00', 21, 200, 0, NULL, NULL, NULL, 1, '2025-11-17 00:48:29', '2025-11-17 00:48:29'),
(206, NULL, NULL, NULL, 'fixed_asset', 2, 'investor', 499, NULL, NULL, '2025-11-17 14:45:00', 1, 0, 200, NULL, NULL, NULL, 1, '2025-11-17 00:48:29', '2025-11-17 00:48:29'),
(207, NULL, 1, NULL, 'investment', 1, 'Investor', 499, NULL, NULL, '2025-11-17 15:59:00', 6, 5000000, 0, NULL, 24, 24, 1, '2025-11-17 01:59:43', '2025-11-17 01:59:43'),
(208, NULL, NULL, NULL, 'investment', 1, 'investor', 499, NULL, NULL, '2025-11-17 15:59:00', 1, 0, 5000000, NULL, NULL, NULL, 1, '2025-11-17 01:59:43', '2025-11-17 01:59:43'),
(209, NULL, NULL, NULL, 'purchase_invoice', 1, 'supplier', 1, NULL, NULL, '2025-11-17 16:00:00', 22, 90000, 0, NULL, 24, 24, 1, '2025-11-17 02:00:52', '2025-11-17 02:00:52'),
(210, NULL, 2, NULL, 'purchase_invoice', 1, 'supplier', 1, NULL, NULL, '2025-11-17 16:00:00', 6, 0, 45000, NULL, 24, 24, 1, '2025-11-17 02:00:52', '2025-11-17 02:00:52'),
(211, NULL, NULL, NULL, 'purchase_invoice', 1, 'supplier', 1, NULL, NULL, '2025-11-17 16:00:00', 31, 0, 45000, NULL, 24, 24, 1, '2025-11-17 02:00:52', '2025-11-17 02:00:52'),
(212, NULL, NULL, NULL, 'sale_invoice', 1, 'tap', 2, NULL, NULL, '2025-11-17 16:01:00', 16, 12000, 0, NULL, 24, 24, 1, '2025-11-17 02:02:04', '2025-11-17 02:02:04'),
(213, NULL, NULL, NULL, 'sale_invoice', 1, 'tap', 2, NULL, NULL, '2025-11-17 16:01:00', 25, 0, 12000, NULL, 24, 24, 1, '2025-11-17 02:02:04', '2025-11-17 02:02:04'),
(214, NULL, NULL, NULL, 'expense_voucher', 1, 'party', 2, NULL, NULL, '2025-11-17 15:56:00', 47, 2000, 0, NULL, NULL, NULL, 1, '2025-11-17 02:03:08', '2025-11-17 02:03:08'),
(215, NULL, 3, NULL, 'expense_voucher', 1, 'Party', 2, NULL, NULL, '2025-11-17 15:56:00', 6, 0, 2000, NULL, 24, 24, 1, '2025-11-17 02:03:08', '2025-11-17 02:03:08'),
(216, NULL, NULL, NULL, 'expense_voucher', 2, 'party', 3, NULL, NULL, '2025-11-17 16:11:00', 46, 5000, 0, NULL, NULL, NULL, 1, '2025-11-17 02:11:38', '2025-11-17 02:11:38'),
(217, NULL, 4, NULL, 'expense_voucher', 2, 'Party', 3, NULL, NULL, '2025-11-17 16:11:00', 6, 0, 5000, NULL, 24, 24, 1, '2025-11-17 02:11:38', '2025-11-17 02:11:38'),
(218, NULL, NULL, NULL, 'purchase_invoice', 2, 'supplier', 2, NULL, NULL, '2025-11-19 10:07:00', 23, 37500, 0, NULL, NULL, NULL, 1, '2025-11-18 20:09:18', '2025-11-18 20:09:18'),
(219, NULL, NULL, NULL, 'purchase_invoice', 2, 'supplier', 2, NULL, NULL, '2025-11-19 10:07:00', 31, 0, 37500, NULL, NULL, NULL, 1, '2025-11-18 20:09:18', '2025-11-18 20:09:18'),
(220, NULL, NULL, NULL, 'sale_invoice', 2, 'customer', 298, NULL, NULL, '2025-11-19 10:07:00', 16, 35000, 0, NULL, NULL, NULL, 1, '2025-11-18 20:09:18', '2025-11-18 20:09:18'),
(221, NULL, NULL, NULL, 'sale_invoice', 2, 'customer', 298, NULL, NULL, '2025-11-19 10:07:00', 25, 0, 35000, NULL, NULL, NULL, 1, '2025-11-18 20:09:18', '2025-11-18 20:09:18'),
(222, NULL, NULL, NULL, 'batch_closing_profit', 1, 'khamari', 2, NULL, NULL, '2025-11-19 10:09:00', 16, 14150, 0, NULL, NULL, NULL, 1, '2025-11-18 20:11:53', '2025-11-18 20:11:53'),
(223, NULL, NULL, NULL, 'batch_closing_profit', 1, 'khamari', 2, NULL, NULL, '2025-11-19 10:09:00', 56, 0, 14150, NULL, NULL, NULL, 1, '2025-11-18 20:11:53', '2025-11-18 20:11:53'),
(224, NULL, NULL, NULL, 'expense_voucher', 3, 'party', 2, NULL, NULL, '2025-11-19 10:20:00', 53, 12000, 0, NULL, NULL, NULL, 1, '2025-11-18 20:21:09', '2025-11-18 20:21:09'),
(225, NULL, 5, NULL, 'expense_voucher', 3, 'Party', 2, NULL, NULL, '2025-11-19 10:20:00', 6, 0, 12000, NULL, 24, 24, 1, '2025-11-18 20:21:09', '2025-11-18 20:21:09'),
(226, NULL, NULL, NULL, 'expense_voucher', 4, 'party', 2, NULL, NULL, '2025-11-19 10:22:00', 53, 20000, 0, NULL, NULL, NULL, 1, '2025-11-18 20:22:26', '2025-11-18 20:22:26'),
(227, NULL, 6, NULL, 'expense_voucher', 4, 'Party', 2, NULL, NULL, '2025-11-19 10:22:00', 6, 0, 20000, NULL, 24, 24, 1, '2025-11-18 20:22:26', '2025-11-18 20:22:26'),
(228, NULL, NULL, NULL, 'internal_transfer', 1, NULL, NULL, 'internal_transfer', NULL, '2025-11-19 04:28:00', 6, 0, 16000, NULL, 24, 24, 1, '2025-11-18 20:30:16', '2025-11-18 20:30:16'),
(229, NULL, NULL, NULL, 'internal_transfer', 1, NULL, NULL, 'internal_transfer', NULL, '2025-11-19 04:28:00', 10, 16000, 0, NULL, 24, 24, 1, '2025-11-18 20:30:16', '2025-11-18 20:30:16'),
(230, NULL, 8, NULL, 'sale_invoice', 3, 'Party', 277, NULL, NULL, '2025-11-19 10:42:00', 6, 2000, 0, NULL, 24, 24, 1, '2025-11-18 20:42:56', '2025-11-18 20:42:56'),
(231, NULL, NULL, NULL, 'sale_invoice', 3, 'tap', 277, NULL, NULL, '2025-11-19 10:42:00', 25, 0, 2000, NULL, 24, 24, 1, '2025-11-18 20:42:56', '2025-11-18 20:42:56'),
(232, NULL, NULL, NULL, 'sale_invoice', 4, 'tap', 274, NULL, NULL, '2025-11-19 10:43:00', 16, 1200, 0, NULL, 24, 24, 1, '2025-11-18 20:43:34', '2025-11-18 20:43:34'),
(233, NULL, NULL, NULL, 'sale_invoice', 4, 'tap', 274, NULL, NULL, '2025-11-19 10:43:00', 25, 0, 1200, NULL, 24, 24, 1, '2025-11-18 20:43:34', '2025-11-18 20:43:34'),
(234, NULL, NULL, NULL, 'internal_transfer', 2, NULL, NULL, 'internal_transfer', NULL, '2025-11-19 05:06:00', 6, 0, 2000, NULL, 24, 24, 1, '2025-11-18 21:07:36', '2025-11-18 21:07:36'),
(235, NULL, NULL, NULL, 'internal_transfer', 2, NULL, NULL, 'internal_transfer', NULL, '2025-11-19 05:06:00', 10, 2000, 0, NULL, 24, 24, 1, '2025-11-18 21:07:36', '2025-11-18 21:07:36'),
(236, NULL, NULL, NULL, 'internal_transfer', 3, NULL, NULL, 'internal_transfer', NULL, '2025-11-19 05:06:00', 6, 0, 2000, NULL, 24, 24, 1, '2025-11-18 21:07:40', '2025-11-18 21:07:40'),
(237, NULL, NULL, NULL, 'internal_transfer', 3, NULL, NULL, 'internal_transfer', NULL, '2025-11-19 05:06:00', 10, 2000, 0, NULL, 24, 24, 1, '2025-11-18 21:07:40', '2025-11-18 21:07:40'),
(238, NULL, NULL, NULL, 'internal_transfer', 4, NULL, NULL, 'internal_transfer', NULL, '2025-11-19 05:06:00', 6, 0, 2000, NULL, 24, 24, 1, '2025-11-18 21:07:48', '2025-11-18 21:07:48'),
(239, NULL, NULL, NULL, 'internal_transfer', 4, NULL, NULL, 'internal_transfer', NULL, '2025-11-19 05:06:00', 10, 2000, 0, NULL, 24, 24, 1, '2025-11-18 21:07:48', '2025-11-18 21:07:48'),
(240, NULL, NULL, NULL, 'fixed_asset', 3, 'investor', 499, NULL, NULL, '2025-11-19 11:11:00', 21, 60000, 0, NULL, NULL, NULL, 1, '2025-11-18 21:12:16', '2025-11-18 21:12:16'),
(241, NULL, NULL, NULL, 'fixed_asset', 3, 'investor', 499, NULL, NULL, '2025-11-19 11:11:00', 1, 0, 60000, NULL, NULL, NULL, 1, '2025-11-18 21:12:16', '2025-11-18 21:12:16'),
(242, NULL, NULL, NULL, 'salary_payment', 1, 'Employee', 268, NULL, NULL, '2025-11-19 05:18:38', 53, 10000, 0, NULL, 24, 24, 1, '2025-11-18 21:18:38', '2025-11-18 21:18:38'),
(243, NULL, NULL, NULL, 'salary_payment', 1, 'Employee', 268, NULL, NULL, '2025-11-19 05:18:38', 6, 0, 10000, NULL, 24, 24, 1, '2025-11-18 21:18:38', '2025-11-18 21:18:38'),
(244, NULL, NULL, NULL, 'advance_salary', 1, 'Employee', 272, NULL, NULL, '2025-11-19 00:00:00', 54, 500, 0, NULL, 24, 24, 1, '2025-11-18 21:22:07', '2025-11-18 21:22:07'),
(245, NULL, NULL, NULL, 'advance_salary', 1, 'Employee', 272, NULL, NULL, '2025-11-19 00:00:00', 6, 0, 500, NULL, 24, 24, 1, '2025-11-18 21:22:07', '2025-11-18 21:22:07'),
(246, NULL, NULL, NULL, 'advance_salary', 2, 'Employee', 272, NULL, NULL, '2025-11-19 00:00:00', 54, 500, 0, NULL, 24, 24, 1, '2025-11-18 21:24:15', '2025-11-18 21:24:15'),
(247, NULL, NULL, NULL, 'advance_salary', 2, 'Employee', 272, NULL, NULL, '2025-11-19 00:00:00', 6, 0, 500, NULL, 24, 24, 1, '2025-11-18 21:24:15', '2025-11-18 21:24:15'),
(248, NULL, NULL, NULL, 'advance_salary', 3, 'Employee', 519, NULL, NULL, '2025-11-19 00:00:00', 54, 1000, 0, NULL, 24, 24, 1, '2025-11-18 21:26:46', '2025-11-18 21:26:46'),
(249, NULL, NULL, NULL, 'advance_salary', 3, 'Employee', 519, NULL, NULL, '2025-11-19 00:00:00', 6, 0, 1000, NULL, 24, 24, 1, '2025-11-18 21:26:46', '2025-11-18 21:26:46'),
(250, NULL, NULL, NULL, 'expense_voucher', 5, 'party', 2, NULL, NULL, '2025-11-19 12:05:00', 53, 30000, 0, NULL, NULL, NULL, 1, '2025-11-18 22:06:11', '2025-11-18 22:06:11'),
(251, NULL, NULL, NULL, 'expense_voucher', 5, 'party', 2, NULL, NULL, '2025-11-19 12:05:00', 37, 0, 30000, NULL, NULL, NULL, 1, '2025-11-18 22:06:11', '2025-11-18 22:06:11'),
(252, NULL, NULL, NULL, 'expense_voucher', 6, 'party', 2, NULL, NULL, '2025-11-19 12:07:00', 53, 50000, 0, NULL, NULL, NULL, 1, '2025-11-18 22:07:19', '2025-11-18 22:07:19'),
(253, NULL, NULL, NULL, 'expense_voucher', 6, 'party', 2, NULL, NULL, '2025-11-19 12:07:00', 37, 0, 50000, NULL, NULL, NULL, 1, '2025-11-18 22:07:19', '2025-11-18 22:07:19'),
(254, NULL, NULL, NULL, 'sale_invoice', 5, 'tap', 331, NULL, NULL, '2025-11-20 09:29:00', 16, 200, 0, NULL, 24, 24, 1, '2025-11-19 19:30:23', '2025-11-19 19:30:23'),
(255, NULL, NULL, NULL, 'sale_invoice', 5, 'tap', 331, NULL, NULL, '2025-11-20 09:29:00', 25, 0, 200, NULL, 24, 24, 1, '2025-11-19 19:30:23', '2025-11-19 19:30:23'),
(256, NULL, NULL, NULL, 'purchase_invoice', 3, 'supplier', 1, NULL, NULL, '2025-11-20 09:36:00', 22, 10000, 0, NULL, 24, 24, 1, '2025-11-19 19:38:25', '2025-11-19 19:38:25'),
(257, NULL, 16, NULL, 'purchase_invoice', 3, 'supplier', 1, NULL, NULL, '2025-11-20 09:36:00', 6, 0, 10000, NULL, 24, 24, 1, '2025-11-19 19:38:25', '2025-11-19 19:38:25'),
(258, NULL, NULL, NULL, 'purchase_invoice', 4, 'supplier', 1, NULL, NULL, '2025-11-20 09:38:00', 22, 0, 0, NULL, 24, 24, 1, '2025-11-19 19:39:08', '2025-11-19 19:39:08'),
(259, NULL, NULL, NULL, 'purchase_invoice', 5, 'supplier', 1, NULL, NULL, '2025-11-20 09:39:00', 22, 0, 0, NULL, 24, 24, 1, '2025-11-19 19:40:23', '2025-11-19 19:40:23'),
(260, NULL, NULL, NULL, 'sale_invoice', 6, 'tap', 2, NULL, NULL, '2025-11-23 10:09:00', 16, 4500, 0, NULL, 24, 24, 1, '2025-11-22 20:10:06', '2025-11-22 20:10:06'),
(261, NULL, NULL, NULL, 'sale_invoice', 6, 'tap', 2, NULL, NULL, '2025-11-23 10:09:00', 25, 0, 4500, NULL, 24, 24, 1, '2025-11-22 20:10:06', '2025-11-22 20:10:06');

-- --------------------------------------------------------

--
-- Table structure for table `advance_month_lists`
--

CREATE TABLE `advance_month_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `salary_pay_advance_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `month` tinyint(3) UNSIGNED NOT NULL,
  `year` smallint(5) UNSIGNED NOT NULL,
  `amount` float NOT NULL DEFAULT 0,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `advance_month_lists`
--

INSERT INTO `advance_month_lists` (`id`, `salary_pay_advance_id`, `employee_id`, `month`, `year`, `amount`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, 272, 12, 2025, 500, 1, 24, NULL, '2025-11-18 21:22:07', '2025-11-18 21:22:07'),
(2, 2, 272, 12, 2025, 500, 1, 24, NULL, '2025-11-18 21:24:15', '2025-11-18 21:24:15'),
(3, 3, 519, 11, 2025, 1000, 1, 24, NULL, '2025-11-18 21:26:46', '2025-11-18 21:26:46');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `basic_setups`
--

INSERT INTO `basic_setups` (`id`, `language_id`, `timezone_id`, `dateformat_id`, `currency_id`, `theme_color_id`, `print_setup_id`, `invoice_setup_id`, `decimal_point_length`, `working_day`, `number_of_week`, `number_of_day_of_year`, `number_of_month`, `created_at`, `updated_at`) VALUES
(1, 2, 2, 4, 1, NULL, NULL, NULL, 2, 7, 7, 255, 12, '2025-09-09 22:50:23', '2025-09-10 19:45:03');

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
  `batch_processing_fee` double NOT NULL DEFAULT 0,
  `batch_fixed_production_cost` double NOT NULL DEFAULT 0,
  `batch_fixed_cost_for_meat` double NOT NULL DEFAULT 0,
  `batch_khamari_incentive` double NOT NULL DEFAULT 0,
  `batch_khamari_profit_share` double NOT NULL DEFAULT 0,
  `batch_khamari_processing_fee_share` double NOT NULL DEFAULT 0,
  `batch_khamari_loss_share` double NOT NULL DEFAULT 0,
  `batch_start_date` datetime NOT NULL,
  `batch_end_date` datetime DEFAULT NULL,
  `batch_duration` int(11) NOT NULL DEFAULT 30 COMMENT 'Batch duration in days',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 2=ready for sale | 3=sold | 4=delivered and close batch | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `batches`
--

INSERT INTO `batches` (`id`, `shade_id`, `batch_number`, `batch_title`, `batch_note`, `production_item_type`, `batch_standard_quantity`, `batch_processing_fee`, `batch_fixed_production_cost`, `batch_fixed_cost_for_meat`, `batch_khamari_incentive`, `batch_khamari_profit_share`, `batch_khamari_processing_fee_share`, `batch_khamari_loss_share`, `batch_start_date`, `batch_end_date`, `batch_duration`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, '1', 'siana shade b-1', NULL, 'broiler', 1200, 3, 5, 150, 10, 35, 25, 0, '2025-11-17 15:58:00', '2025-12-17 15:58:00', 30, 24, NULL, 2, '2025-11-17 01:59:00', '2025-11-22 20:10:06'),
(2, 1, 'Iusto similique labo', 'Architecto praesenti', 'Quibusdam quis ad in', 'egg', 1000, 67, 38, 86, 41, 93, 13, 44, '2025-11-17 10:42:00', '2025-11-23 10:42:00', 6, 24, NULL, 1, '2025-11-17 03:42:49', '2025-11-17 03:42:49'),
(3, 1, '2', 'abc', NULL, 'broiler', 333, 3, 5, 150, 10, 35, 25, 3, '2025-11-19 12:00:00', '2025-12-19 12:00:00', 30, 24, NULL, 5, '2025-11-18 22:00:57', '2025-11-18 22:01:08');

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
  `opening_date` date DEFAULT NULL,
  `company_reg_no` varchar(255) DEFAULT NULL,
  `company_reg_date` datetime DEFAULT NULL,
  `company_last_reg_date` datetime DEFAULT NULL,
  `company_next_renewal_date` datetime DEFAULT NULL,
  `domain` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `bkash_acc` bigint(20) DEFAULT NULL,
  `nagad_acc` bigint(20) DEFAULT NULL,
  `rocket_acc` bigint(20) DEFAULT NULL,
  `tap_acc` bigint(20) DEFAULT NULL,
  `created_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `company_setups`
--

INSERT INTO `company_setups` (`id`, `company_name`, `moto`, `address`, `mobile`, `email`, `owner_name`, `opening_date`, `company_reg_no`, `company_reg_date`, `company_last_reg_date`, `company_next_renewal_date`, `domain`, `logo`, `bkash_acc`, `nagad_acc`, `rocket_acc`, `tap_acc`, `created_by_id`, `updated_by_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Demo Sumona Poulty', NULL, 'Moulvibazar,Sreemangle', '01626768672', 'abc@gmail.com', 'abc', '2025-07-01', NULL, '2025-09-11 00:00:00', '2025-09-11 00:00:00', '2026-02-11 00:00:00', 'abc', 'company-logos/FU8dTDPSxs50FtW5IKxKpExaZfVEltkmwQ2brgtU.jpg', 5, NULL, NULL, NULL, NULL, 25, 1, '2025-09-09 12:11:18', '2025-11-16 21:36:12');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `name`, `value`, `status`, `created_at`, `updated_at`) VALUES
(1, 'BDT', 'BDT', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(2, 'USD', 'USD', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(3, 'EUR', 'EUR', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(4, 'GBP', 'GBP', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(5, 'INR', 'INR', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17');

-- --------------------------------------------------------

--
-- Table structure for table `damage_records`
--

CREATE TABLE `damage_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `date_formats`
--

INSERT INTO `date_formats` (`id`, `name`, `value`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Y-m-d', 'Y-m-d', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(2, 'd/m/Y', 'd/m/Y', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(3, 'm-d-Y', 'm-d-Y', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(4, 'd-M-Y', 'd-M-Y', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `designations`
--

INSERT INTO `designations` (`id`, `designation_title`, `designation_type`, `designation_note`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'Labour', 'employee', 'Demo Labour', 1, 28, NULL, '2025-09-10 21:18:53', '2025-09-10 21:18:53'),
(2, 'Field Officer', 'employee', 'demo field officer', 1, 28, NULL, '2025-09-10 21:19:26', '2025-09-10 21:19:26');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `districts`
--

INSERT INTO `districts` (`id`, `division_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(1, 1, 'Comilla', 'কুমিল্লা', 'www.comilla.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(2, 1, 'Feni', 'ফেনী', 'www.feni.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(3, 1, 'Brahmanbaria', 'ব্রাহ্মণবাড়িয়া', 'www.brahmanbaria.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(4, 1, 'Rangamati', 'রাঙ্গামাটি', 'www.rangamati.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(5, 1, 'Noakhali', 'নোয়াখালী', 'www.noakhali.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(6, 1, 'Chandpur', 'চাঁদপুর', 'www.chandpur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(7, 1, 'Lakshmipur', 'লক্ষ্মীপুর', 'www.lakshmipur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(8, 1, 'Chattogram', 'চট্টগ্রাম', 'www.chittagong.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(9, 1, 'Coxsbazar', 'কক্সবাজার', 'www.coxsbazar.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(10, 1, 'Khagrachhari', 'খাগড়াছড়ি', 'www.khagrachhari.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(11, 1, 'Bandarban', 'বান্দরবান', 'www.bandarban.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(12, 2, 'Sirajganj', 'সিরাজগঞ্জ', 'www.sirajganj.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(13, 2, 'Pabna', 'পাবনা', 'www.pabna.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(14, 2, 'Bogura', 'বগুড়া', 'www.bogra.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(15, 2, 'Rajshahi', 'রাজশাহী', 'www.rajshahi.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(16, 2, 'Natore', 'নাটোর', 'www.natore.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(17, 2, 'Joypurhat', 'জয়পুরহাট', 'www.joypurhat.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(18, 2, 'Chapainawabganj', 'চাঁপাইনবাবগঞ্জ', 'www.chapainawabganj.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(19, 2, 'Naogaon', 'নওগাঁ', 'www.naogaon.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(20, 3, 'Jashore', 'যশোর', 'www.jessore.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(21, 3, 'Satkhira', 'সাতক্ষীরা', 'www.satkhira.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(22, 3, 'Meherpur', 'মেহেরপুর', 'www.meherpur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(23, 3, 'Narail', 'নড়াইল', 'www.narail.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(24, 3, 'Chuadanga', 'চুয়াডাঙ্গা', 'www.chuadanga.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(25, 3, 'Kushtia', 'কুষ্টিয়া', 'www.kushtia.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(26, 3, 'Magura', 'মাগুরা', 'www.magura.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(27, 3, 'Khulna', 'খুলনা', 'www.khulna.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(28, 3, 'Bagerhat', 'বাগেরহাট', 'www.bagerhat.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(29, 3, 'Jhenaidah', 'ঝিনাইদহ', 'www.jhenaidah.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(30, 4, 'Jhalakathi', 'ঝালকাঠি', 'www.jhalakathi.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(31, 4, 'Patuakhali', 'পটুয়াখালী', 'www.patuakhali.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(32, 4, 'Pirojpur', 'পিরোজপুর', 'www.pirojpur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(33, 4, 'Barisal', 'বরিশাল', 'www.barisal.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(34, 4, 'Bhola', 'ভোলা', 'www.bhola.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(35, 4, 'Barguna', 'বরগুনা', 'www.barguna.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(36, 5, 'Sylhet', 'সিলেট', 'www.sylhet.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(37, 5, 'Moulvibazar', 'মৌলভীবাজার', 'www.moulvibazar.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(38, 5, 'Habiganj', 'হবিগঞ্জ', 'www.habiganj.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(39, 5, 'Sunamganj', 'সুনামগঞ্জ', 'www.sunamganj.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(40, 6, 'Narsingdi', 'নরসিংদী', 'www.narsingdi.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(41, 6, 'Gazipur', 'গাজীপুর', 'www.gazipur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(42, 6, 'Shariatpur', 'শরীয়তপুর', 'www.shariatpur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(43, 6, 'Narayanganj', 'নারায়ণগঞ্জ', 'www.narayanganj.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(44, 6, 'Tangail', 'টাঙ্গাইল', 'www.tangail.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(45, 6, 'Kishoreganj', 'কিশোরগঞ্জ', 'www.kishoreganj.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(46, 6, 'Manikganj', 'মানিকগঞ্জ', 'www.manikganj.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(47, 6, 'Dhaka', 'ঢাকা', 'www.dhaka.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(48, 6, 'Munshiganj', 'মুন্সিগঞ্জ', 'www.munshiganj.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(49, 6, 'Rajbari', 'রাজবাড়ী', 'www.rajbari.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(50, 6, 'Madaripur', 'মাদারীপুর', 'www.madaripur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(51, 6, 'Gopalganj', 'গোপালগঞ্জ', 'www.gopalganj.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(52, 6, 'Faridpur', 'ফরিদপুর', 'www.faridpur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(53, 7, 'Panchagarh', 'পঞ্চগড়', 'www.panchagarh.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(54, 7, 'Dinajpur', 'দিনাজপুর', 'www.dinajpur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(55, 7, 'Lalmonirhat', 'লালমনিরহাট', 'www.lalmonirhat.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(56, 7, 'Nilphamari', 'নীলফামারী', 'www.nilphamari.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(57, 7, 'Gaibandha', 'গাইবান্ধা', 'www.gaibandha.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(58, 7, 'Thakurgaon', 'ঠাকুরগাঁও', 'www.thakurgaon.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(59, 7, 'Rangpur', 'রংপুর', 'www.rangpur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(60, 7, 'Kurigram', 'কুড়িগ্রাম', 'www.kurigram.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(61, 8, 'Sherpur', 'শেরপুর', 'www.sherpur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(62, 8, 'Mymensingh', 'ময়মনসিংহ', 'www.mymensingh.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(63, 8, 'Jamalpur', 'জামালপুর', 'www.jamalpur.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(64, 8, 'Netrokona', 'নেত্রকোণা', 'www.netrokona.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `divisions`
--

INSERT INTO `divisions` (`id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(1, 'Chattagram', 'চট্টগ্রাম', 'www.chittagongdiv.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(2, 'Rajshahi', 'রাজশাহী', 'www.rajshahidiv.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(3, 'Khulna', 'খুলনা', 'www.khulnadiv.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(4, 'Barisal', 'বরিশাল', 'www.barisaldiv.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(5, 'Sylhet', 'সিলেট', 'www.sylhetdiv.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(6, 'Dhaka', 'ঢাকা', 'www.dhakadiv.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(7, 'Rangpur', 'রংপুর', 'www.rangpurdiv.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(8, 'Mymensingh', 'ময়মনসিংহ', 'www.mymensinghdiv.gov.bd', '2025-09-09 12:11:17', '2025-09-09 12:11:17');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `egg_collections`
--

CREATE TABLE `egg_collections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `field_officer_id` bigint(20) DEFAULT NULL,
  `field_officer_id_e` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `egg_collection_date` datetime NOT NULL,
  `egg_category` varchar(7) DEFAULT NULL COMMENT 'A,B,C,D,E,F',
  `egg_collection_quantity` int(11) NOT NULL,
  `egg_collection_on_live_chicken` int(11) DEFAULT NULL COMMENT 'How many chicken live in this stock',
  `meat_weight` double DEFAULT NULL,
  `egg_collection_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `egg_sales`
--

CREATE TABLE `egg_sales` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `egg_sale_date` datetime NOT NULL,
  `egg_sale_category` varchar(7) DEFAULT NULL,
  `egg_sale_quantity` int(11) DEFAULT NULL,
  `meat_weight` double DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `egg_sales`
--

INSERT INTO `egg_sales` (`id`, `shade_id`, `batch_id`, `party_id`, `product_id`, `egg_sale_date`, `egg_sale_category`, `egg_sale_quantity`, `meat_weight`, `egg_sale_rate`, `egg_sale_collection_amount`, `egg_sale_by`, `egg_sale_delivery_by`, `egg_sale_delivery_quantity`, `egg_sale_delivery_date`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 298, 2, '2025-11-19 10:07:00', NULL, 200, 250, 140, 35000, 24, NULL, NULL, NULL, 1, 24, 24, '2025-11-18 20:09:18', '2025-11-18 20:09:18');

-- --------------------------------------------------------

--
-- Table structure for table `egg_sale_lists`
--

CREATE TABLE `egg_sale_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `egg_sale_inv_id` bigint(20) UNSIGNED NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `quantity` double DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `total` double DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense_vouchers`
--

CREATE TABLE `expense_vouchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED NOT NULL,
  `head_id` bigint(20) UNSIGNED NOT NULL,
  `shade_id` bigint(20) DEFAULT NULL,
  `batch_id` bigint(20) DEFAULT NULL,
  `exp_voucher_date` datetime NOT NULL,
  `exp_voucehr_note` varchar(512) NOT NULL,
  `exp_voucerh_amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `expense_vouchers`
--

INSERT INTO `expense_vouchers` (`id`, `party_id`, `head_id`, `shade_id`, `batch_id`, `exp_voucher_date`, `exp_voucehr_note`, `exp_voucerh_amount`, `created_at`, `updated_at`, `created_by`, `updated_by`, `status`) VALUES
(1, 2, 47, NULL, NULL, '2025-11-17 15:56:00', 'electric bill', 2000, '2025-11-17 02:03:08', '2025-11-17 02:03:08', 24, 24, 0),
(2, 3, 46, NULL, NULL, '2025-11-17 16:11:00', '250', 5000, '2025-11-17 02:11:38', '2025-11-17 02:11:38', 24, 24, 0),
(3, 2, 53, 1, NULL, '2025-11-19 10:20:00', 'salry', 12000, '2025-11-18 20:21:09', '2025-11-18 20:21:09', 24, 24, 0),
(4, 2, 53, 1, NULL, '2025-11-19 10:22:00', 'ss', 20000, '2025-11-18 20:22:26', '2025-11-18 20:22:26', 24, 24, 0),
(5, 2, 53, 1, NULL, '2025-11-19 12:05:00', 'sal', 30000, '2025-11-18 22:06:11', '2025-11-18 22:06:11', 24, 24, 0),
(6, 2, 53, 1, NULL, '2025-11-19 12:07:00', '`ybhy', 50000, '2025-11-18 22:07:19', '2025-11-18 22:07:19', 24, 24, 0);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `expense_voucher_payments`
--

INSERT INTO `expense_voucher_payments` (`id`, `party_id`, `exp_vou_id`, `exp_vou_pay_date`, `exp_vou_pay_amount`, `exp_vou_pay_note`, `created_at`, `updated_at`, `created_by`, `updated_by`, `status`) VALUES
(1, 2, 1, '2025-11-17 15:56:00', 2000, '', '2025-11-17 02:03:08', '2025-11-17 02:03:08', 24, 24, 1),
(2, 3, 2, '2025-11-17 16:11:00', 5000, '', '2025-11-17 02:11:38', '2025-11-17 02:11:38', 24, 24, 1),
(3, 2, 3, '2025-11-19 10:20:00', 12000, '', '2025-11-18 20:21:09', '2025-11-18 20:21:09', 24, 24, 1),
(4, 2, 4, '2025-11-19 10:22:00', 20000, '', '2025-11-18 20:22:26', '2025-11-18 20:22:26', 24, 24, 1);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feed_reports`
--

CREATE TABLE `feed_reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `feed_parameter_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feed_reports`
--

INSERT INTO `feed_reports` (`id`, `feed_parameter_id`, `batch_id`, `field_officer_id`, `feed_report_consume`, `feed_report_consume_actual`, `feed_report_weight_actual`, `feed_report_deth_count`, `feed_report_time`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 4, 19, 1, 16, 16, 50, 10, '2025-09-12 13:39:00', 1, 25, 25, '2025-09-11 23:40:09', '2025-09-11 23:40:09'),
(2, 5, 19, 1, 20, 20, 70, 5, '2025-09-13 13:44:00', 1, 25, 25, '2025-09-11 23:44:12', '2025-09-11 23:44:12'),
(3, 6, 19, 1, 21, 21, 80, 0, '2025-09-14 13:45:00', 1, 25, 25, '2025-09-11 23:46:06', '2025-09-11 23:46:06'),
(4, 7, 19, 1, 24, 25, 100, 0, '2025-09-14 13:46:00', 1, 25, 25, '2025-09-11 23:48:30', '2025-09-11 23:48:30'),
(5, 9, 19, 1, 30, 30, 152, 2, '2025-09-16 14:17:00', 1, 25, 25, '2025-09-12 00:18:00', '2025-09-12 00:18:00'),
(6, 8, 19, 1, 27, 27, 132, 5, '2025-09-15 14:18:00', 1, 25, 25, '2025-09-12 00:18:48', '2025-09-12 00:18:48'),
(7, 10, 19, 1, 35, 35, 182, 0, '2025-09-17 14:18:00', 1, 25, 25, '2025-09-12 00:19:27', '2025-09-12 00:19:27'),
(8, 11, 19, 1, 42, 42, 219, 3, '2025-09-18 14:19:00', 1, 25, 25, '2025-09-12 00:19:57', '2025-09-12 00:19:57'),
(9, 12, 19, 1, 45, 45, 255, 0, '2025-09-19 14:20:00', 1, 25, 25, '2025-09-12 00:20:25', '2025-09-12 00:20:25'),
(10, 13, 19, 1, 49, 49, 294, 2, '2025-09-20 14:20:00', 1, 25, 25, '2025-09-12 00:20:55', '2025-09-12 00:20:55'),
(11, 14, 19, 1, 50, 52, 320, 0, '2025-09-21 14:21:00', 1, 25, 25, '2025-09-12 00:21:31', '2025-09-12 00:21:31'),
(12, 15, 19, 1, 60, 60, 370, 5, '2025-09-22 14:21:00', 1, 25, 25, '2025-09-12 00:22:02', '2025-09-12 00:22:02'),
(13, 16, 19, 1, 61, 62, 410, 0, '2025-09-23 14:22:00', 1, 25, 25, '2025-09-12 00:22:46', '2025-09-12 00:22:46'),
(14, 17, 19, 1, 64, 64, 440, 3, '2025-09-24 14:22:00', 1, 25, 25, '2025-09-12 00:23:14', '2025-09-12 00:23:14'),
(15, 18, 19, 1, 70, 70, 510, 0, '2025-09-25 14:23:00', 1, 25, 25, '2025-09-12 00:23:56', '2025-09-12 00:23:56'),
(16, 19, 19, 1, 73, 73, 564, 10, '2025-09-26 14:23:00', 1, 25, 25, '2025-09-12 00:24:20', '2025-09-12 00:24:20'),
(17, 20, 19, 1, 80, 80, 620, 0, '2025-09-27 14:24:00', 1, 25, 25, '2025-09-12 00:24:52', '2025-09-12 00:24:52'),
(18, 21, 19, 1, 82, 80, 672, 5, '2025-09-28 14:26:00', 1, 25, 25, '2025-09-12 00:27:00', '2025-09-12 00:27:00'),
(19, 22, 19, 1, 89, 89, 727, 0, '2025-09-29 14:27:00', 1, 25, 25, '2025-09-12 00:28:03', '2025-09-12 00:28:03'),
(20, 23, 19, 1, 91, 91, 780, 5, '2025-09-30 14:28:00', 1, 25, 25, '2025-09-12 00:28:28', '2025-09-12 00:28:28'),
(21, 24, 19, 1, 94, 94, 837, 10, '2025-10-01 14:28:00', 1, 25, 25, '2025-09-12 00:29:01', '2025-09-12 00:29:01'),
(22, 25, 19, 1, 99, 99, 887, 0, '2025-10-02 14:29:00', 1, 25, 25, '2025-09-12 00:29:35', '2025-09-12 00:29:35'),
(23, 26, 19, 1, 107, 107, 949, 10, '2025-10-03 14:29:00', 1, 25, 25, '2025-09-12 00:30:05', '2025-09-12 00:30:05'),
(24, 27, 19, 1, 109, 110, 1012, 0, '2025-10-04 14:30:00', 1, 25, 25, '2025-09-12 00:30:42', '2025-09-12 00:30:42'),
(25, 28, 19, 1, 117, 120, 1079, 12, '2025-10-05 14:30:00', 1, 25, 25, '2025-09-12 00:31:14', '2025-09-12 00:31:14'),
(26, 29, 19, 1, 120, 120, 1146, 0, '2025-10-06 14:31:00', 1, 25, 25, '2025-09-12 00:31:51', '2025-09-12 00:31:51'),
(27, 30, 19, 1, 126, 130, 1214, 0, '2025-10-08 14:31:00', 1, 25, 25, '2025-09-12 00:32:15', '2025-09-12 00:32:15'),
(28, 31, 19, 1, 130, 130, 1235, 10, '2025-10-09 14:32:00', 1, 25, 25, '2025-09-12 00:32:39', '2025-09-12 00:32:39'),
(29, 32, 19, 1, 135, 135, 1255, 5, '2025-11-10 14:32:00', 1, 25, 25, '2025-09-12 00:33:23', '2025-09-12 00:34:16'),
(30, 33, 19, 1, 140, 140, 1270, 0, '2025-10-11 14:34:00', 1, 25, 25, '2025-09-12 00:34:43', '2025-09-12 00:34:43'),
(31, 34, 23, 2, 16, 16, 56, 5, '2025-09-14 00:12:00', 1, 25, 25, '2025-09-12 10:19:35', '2025-09-12 10:19:35'),
(32, 35, 23, 2, 18, 20, 68, 0, '2025-09-15 00:21:00', 1, 25, 25, '2025-09-12 10:22:21', '2025-09-12 10:22:21'),
(33, 36, 23, 2, 20, 20, 82, 10, '2025-09-16 00:22:00', 1, 25, 25, '2025-09-12 10:23:01', '2025-09-12 10:23:01'),
(34, 37, 23, 2, 24, 24, 101, 20, '2025-09-17 00:23:00', 1, 25, 25, '2025-09-12 10:23:44', '2025-09-12 10:23:44'),
(35, 38, 23, 2, 27, 30, 130, 0, '2025-09-18 00:23:00', 1, 25, 25, '2025-09-12 10:24:15', '2025-09-12 10:24:15');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `field_officers`
--

INSERT INTO `field_officers` (`id`, `officer_id`, `shade_id`, `assigned_date`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 22, 1, '2025-11-11 16:42:00', 1, 25, 25, '2025-11-11 02:42:53', '2025-11-11 02:42:53');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `images`
--

INSERT INTO `images` (`id`, `img_url_id`, `img_name`, `status`, `created_by_id`, `updated_by_id`, `created_at`, `updated_at`) VALUES
(1, 1, '1757567641_68c25a99c7a41.jpg', 1, NULL, NULL, '2025-09-10 21:14:01', '2025-09-10 21:14:01'),
(2, 2, '1757567738_68c25afa17475.jpg', 1, NULL, NULL, '2025-09-10 21:15:38', '2025-09-10 21:15:38'),
(3, 3, '1757567788_68c25b2cb6089.jpg', 1, NULL, NULL, '2025-09-10 21:16:28', '2025-09-10 21:16:28');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `image_urls`
--

INSERT INTO `image_urls` (`id`, `img_base_url`, `img_folder_url`, `created_at`, `updated_at`) VALUES
(1, 'https://dev.poultry.crm.itlab.solutions', 'storage/uploads/party_images', '2025-09-10 21:14:01', '2025-09-10 21:14:01'),
(2, 'https://dev.poultry.crm.itlab.solutions', 'storage/uploads/party_images', '2025-09-10 21:15:38', '2025-09-10 21:15:38'),
(3, 'https://dev.poultry.crm.itlab.solutions', 'storage/uploads/party_images', '2025-09-10 21:16:28', '2025-09-10 21:16:28');

-- --------------------------------------------------------

--
-- Table structure for table `income_vouchers`
--

CREATE TABLE `income_vouchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED NOT NULL,
  `head_id` bigint(20) UNSIGNED NOT NULL,
  `shade_id` bigint(20) DEFAULT NULL,
  `batch_id` bigint(20) DEFAULT NULL,
  `inc_voucher_date` datetime NOT NULL,
  `inc_voucehr_note` varchar(512) NOT NULL,
  `inc_voucerh_amount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=created | 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `income_vouchers`
--

INSERT INTO `income_vouchers` (`id`, `party_id`, `head_id`, `shade_id`, `batch_id`, `inc_voucher_date`, `inc_voucehr_note`, `inc_voucerh_amount`, `created_at`, `updated_at`, `created_by`, `updated_by`, `status`) VALUES
(1, 2, 56, NULL, NULL, '2025-11-19 10:09:00', '', 14150, '2025-11-18 20:11:53', '2025-11-18 20:11:53', 24, 24, 1);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `internal_transfers`
--

CREATE TABLE `internal_transfers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `manual_voucher` varchar(255) DEFAULT NULL,
  `manual_voucher_date` datetime DEFAULT NULL,
  `internal_trf_date` datetime DEFAULT NULL,
  `from_acc_id` bigint(20) UNSIGNED DEFAULT NULL,
  `from_type` varchar(255) NOT NULL,
  `to_acc_id` bigint(20) UNSIGNED DEFAULT NULL,
  `to_type` varchar(255) NOT NULL,
  `amount` double NOT NULL,
  `note` longtext DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 2=inactive | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `internal_transfers`
--

INSERT INTO `internal_transfers` (`id`, `manual_voucher`, `manual_voucher_date`, `internal_trf_date`, `from_acc_id`, `from_type`, `to_acc_id`, `to_type`, `amount`, `note`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, NULL, '2025-11-19 04:28:00', '2025-11-19 04:28:00', NULL, 'cash', 1, 'bank', 16000, 'cash er 4916000 theke 16000 taka pubali bank e transfer kora holo', 1, 24, NULL, '2025-11-18 20:30:16', '2025-11-18 20:30:16'),
(2, NULL, '2025-11-19 05:06:00', '2025-11-19 05:06:00', NULL, 'cash', 1, 'bank', 2000, 'cash theke 2000 pubali bank e patano holo', 1, 24, NULL, '2025-11-18 21:07:36', '2025-11-18 21:07:36'),
(3, NULL, '2025-11-19 05:06:00', '2025-11-19 05:06:00', NULL, 'cash', 1, 'bank', 2000, 'cash theke 2000 pubali bank e patano holo', 1, 24, NULL, '2025-11-18 21:07:40', '2025-11-18 21:07:40'),
(4, NULL, '2025-11-19 05:06:00', '2025-11-19 05:06:00', NULL, 'cash', 1, 'bank', 2000, 'cash theke 2000 pubali bank e patano holo', 1, 24, NULL, '2025-11-18 21:07:48', '2025-11-18 21:07:48');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Bangla', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(2, 'English', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(3, 'Hindi', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(4, 'Arabic', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
  `medicine_report_fided_by` bigint(20) UNSIGNED DEFAULT NULL,
  `medicine_report_time` datetime NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=created, 1=approved, 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
(69, '2025_07_31_052458_create_ac_investments_table', 1),
(70, '2025_07_31_052521_create_ac_fixed_asset_types_table', 1),
(71, '2025_07_31_052526_create_ac_fixed_assets_table', 1),
(72, '2025_07_31_052540_create_ac_loans_table', 1),
(73, '2025_07_31_052552_create_ac_loan_details_table', 1),
(74, '2025_07_31_052600_create_ac_loan_payments_table', 1),
(75, '2025_08_06_112321_create_designations_table', 1),
(76, '2025_08_06_112333_create_attendance_types_table', 1),
(77, '2025_08_06_112413_create_employe_daily_attendances_table', 1),
(78, '2025_08_07_040853_create_salary_setup_designation_wises_table', 1),
(79, '2025_08_07_040921_create_salary_setup_employee_extra_benefits_table', 1),
(80, '2025_08_07_041004_create_salary_pay_advances_table', 1),
(81, '2025_08_07_041052_create_salary_setup_monthlies_table', 1),
(82, '2025_08_07_041138_create_salary_pay_monthlies_table', 1),
(83, '2025_08_10_072359_create_field_officers_table', 1),
(84, '2025_08_10_103706_create_feed_report_parameters_table', 1),
(85, '2025_08_10_103714_create_feed_reports_table', 1),
(86, '2025_08_28_111418_create_ac_fixed_asset_lists_table', 1),
(87, '2025_08_29_175521_create_emp_education_infos_table', 1),
(88, '2025_08_29_175613_create_emp_experience_infos_table', 1),
(89, '2025_08_29_175631_create_emp_current_infos_table', 1),
(90, '2025_08_30_165232_create_advance_month_lists_table', 1),
(91, '2025_09_01_100032_create_egg_sale_lists_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 24),
(1, 'App\\Models\\User', 25);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `module_setups`
--

INSERT INTO `module_setups` (`id`, `title`, `description`, `status`, `created_by_id`, `updated_by_id`, `created_at`, `updated_at`) VALUES
(1, 'purchase', NULL, 1, NULL, NULL, '2025-09-10 01:27:15', '2025-09-10 01:27:15'),
(2, 'basic setup', 'basic setup module', 1, NULL, NULL, '2025-09-10 04:39:15', '2025-09-10 04:39:15'),
(3, 'party', 'party module', 1, NULL, NULL, '2025-09-10 04:39:15', '2025-09-10 04:39:15'),
(4, 'purchase', 'purchase module', 1, NULL, NULL, '2025-09-10 04:39:15', '2025-09-10 04:39:15'),
(5, 'sale', 'sale module', 1, NULL, NULL, '2025-09-10 04:39:15', '2025-09-10 04:39:15'),
(6, 'income', 'income module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(7, 'expense', 'expense module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(8, 'damage', 'damage module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(9, 'user', 'user module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(10, 'account', 'account module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(11, 'shade', 'shade module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(12, 'batch', 'batch module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(13, 'hr', 'hr module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(14, 'attendance', 'attendance module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(15, 'store', 'store module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(16, 'investment', 'investment module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(17, 'fixed-asset', 'fixed-asset module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(18, 'loan', 'loan module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(19, 'daily-report', 'daily-report module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(20, 'report', 'report module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16'),
(21, 'harvest', 'harvest module', 1, NULL, NULL, '2025-09-10 04:39:16', '2025-09-10 04:39:16');

-- --------------------------------------------------------

--
-- Table structure for table `notes`
--

CREATE TABLE `notes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `parties`
--

CREATE TABLE `parties` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `designation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_img_id` bigint(20) UNSIGNED DEFAULT NULL,
  `initial_balance` double DEFAULT NULL,
  `party_name` varchar(255) NOT NULL,
  `party_mobile` varchar(255) DEFAULT NULL,
  `party_email` varchar(255) DEFAULT NULL,
  `party_present_address` text DEFAULT NULL,
  `party_present_ps` varchar(255) DEFAULT NULL,
  `party_present_district` varchar(255) DEFAULT NULL,
  `present_division` bigint(20) DEFAULT NULL,
  `present_union` bigint(20) DEFAULT NULL,
  `party_parmanent_address` text DEFAULT NULL,
  `party_parmanent_ps` varchar(255) DEFAULT NULL,
  `party_parmanent_district` varchar(255) DEFAULT NULL,
  `permanent_division` bigint(20) DEFAULT NULL,
  `permanent_union` bigint(20) DEFAULT NULL,
  `created_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parties`
--

INSERT INTO `parties` (`id`, `user_id`, `party_type_id`, `designation_id`, `party_img_id`, `initial_balance`, `party_name`, `party_mobile`, `party_email`, `party_present_address`, `party_present_ps`, `party_present_district`, `present_division`, `present_union`, `party_parmanent_address`, `party_parmanent_ps`, `party_parmanent_district`, `permanent_division`, `permanent_union`, `created_by_id`, `updated_by_id`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 2, NULL, NULL, 0, 'Demo Supplier - 1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-05 22:34:35', '2025-11-05 22:34:35'),
(2, NULL, 3, NULL, NULL, 0, 'Siana Poultry CBF', '+8801716144436', NULL, 'Moulvibazar  (Off)', NULL, 'Moulvibazar  ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(3, NULL, 3, NULL, NULL, 0, 'Saif Uddin CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(4, NULL, 3, NULL, NULL, 0, 'Abdul Hamid CBF', '+8801672201629', NULL, 'Imam Bazar (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(5, NULL, 3, NULL, NULL, 0, 'Wahid Miah CT', NULL, NULL, NULL, NULL, 'NALL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(6, NULL, 3, NULL, NULL, 0, 'Sumon Ahmed  CT', NULL, NULL, NULL, NULL, 'NALL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(7, NULL, 3, NULL, NULL, 0, 'Bijoy Das CT', NULL, NULL, NULL, NULL, 'NALL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(8, NULL, 3, NULL, NULL, 0, 'Ajijul Islam CBF', '+8801326315671', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(9, NULL, 3, NULL, NULL, 0, 'Litone 1 (Hugliya) CBF', NULL, NULL, 'Hugliya (Cancel)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(10, NULL, 3, NULL, NULL, 0, 'Mamun (Hugliya) CBF', NULL, NULL, 'Hugliya (Cancel)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(11, NULL, 3, NULL, NULL, 0, 'Liton 2 (Hugliya)', NULL, NULL, 'Hugliya (Cancel)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(12, NULL, 3, NULL, NULL, 0, 'Harun Miha Normal', NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(13, NULL, 3, NULL, NULL, 0, 'Mohit Poultry CBF-2', '+8801870549477', NULL, 'Somsernogor ', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(14, NULL, 3, NULL, NULL, 0, 'Mujamell CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(15, NULL, 3, NULL, NULL, 0, 'Dilu poultry CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(16, NULL, 3, NULL, NULL, 0, 'Sojol Poultry CBF', '+8801616384415', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(17, NULL, 3, NULL, NULL, 0, 'Abdul Motin CBF', '+880172440651', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(18, NULL, 3, NULL, NULL, 0, 'Suruk Miah CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(19, NULL, 3, NULL, NULL, 0, 'Abdul Hannan CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(20, NULL, 3, NULL, NULL, 0, 'Abdul Kalam CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(21, NULL, 3, NULL, NULL, 0, 'Fatema Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(22, NULL, 3, NULL, NULL, 0, 'Saleh Uddin CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(23, NULL, 3, NULL, NULL, 0, 'Lutfur Rohman CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(24, NULL, 3, NULL, NULL, 0, 'Mujibur Rohman CBF', '+8801757508996', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(25, NULL, 3, NULL, NULL, 0, 'Shahin Box CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(26, NULL, 3, NULL, NULL, 0, 'Rubel Deb CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(27, NULL, 3, NULL, NULL, 0, 'Sorol Deb CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(28, NULL, 3, NULL, NULL, 0, 'Mohit Poultry CBF 1', '+8801870549477', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(29, NULL, 3, NULL, NULL, 0, 'Abdur Rohim CBF-1', '+8801767083345', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(30, NULL, 3, NULL, NULL, 0, 'Naeem CBF', '+8801778518745', NULL, 'Hugliya', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(31, NULL, 3, NULL, NULL, 0, 'Ahad Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(32, NULL, 3, NULL, NULL, 0, 'Rubel Poultry CBF', '+8801759946015', NULL, 'Somsernogor (Active)', NULL, 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(33, NULL, 3, NULL, NULL, 0, 'Koyes Miah CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(34, NULL, 3, NULL, NULL, 0, 'Badana Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(35, NULL, 3, NULL, NULL, 0, 'Jubayer (Normal Sumona)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(36, NULL, 3, NULL, NULL, 0, 'Amol Da(Varaura) Normal', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(37, NULL, 3, NULL, NULL, 0, 'Kawsar Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(38, NULL, 3, NULL, NULL, 0, 'Amol Da SB Normal', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(39, NULL, 3, NULL, NULL, 0, 'Raja Miha CBF', '+8801616218077', NULL, 'Imam Bazar (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(40, NULL, 3, NULL, NULL, 0, 'Washim CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(41, NULL, 3, NULL, NULL, 0, 'Anamul Miha CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(42, NULL, 3, NULL, NULL, 0, 'Bappi Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(43, NULL, 3, NULL, NULL, 0, 'Delip Paul CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(44, NULL, 3, NULL, NULL, 0, 'Sanjoy Sarkar CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(45, NULL, 3, NULL, NULL, 0, 'Amol Da(Shajirbazar) CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(46, NULL, 3, NULL, NULL, 0, 'Shipu Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(47, NULL, 3, NULL, NULL, 0, 'Parul Begom CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(48, NULL, 3, NULL, NULL, 0, 'Roma Deb CBF', '+8801743526874', NULL, 'Patrikul (Contract)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(49, NULL, 3, NULL, NULL, 0, 'Alkasur CBF', '+8801618426765', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(50, NULL, 3, NULL, NULL, 0, 'Tarqe Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(51, NULL, 3, NULL, NULL, 0, 'Sumon Battcharjo CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(52, NULL, 3, NULL, NULL, 0, 'Lal Miha CBF', '+8801759085623', NULL, 'Elam Para (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(53, NULL, 3, NULL, NULL, 0, 'Charag Miha CBF', '+8801712717734', NULL, 'Jaganatpur MB (Active)', 'Moulvibazar', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(54, NULL, 3, NULL, NULL, 0, 'Mojjamell CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(55, NULL, 3, NULL, NULL, 0, 'Ataur Poultry CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(56, NULL, 3, NULL, NULL, 0, 'Anower Poultry CT', '+8801759502411', NULL, 'Losna (New)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(57, NULL, 3, NULL, NULL, 0, 'Mokoi Poultry CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(58, NULL, 3, NULL, NULL, 0, 'Nihar Das CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(59, NULL, 3, NULL, NULL, 0, 'Azman Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(60, NULL, 3, NULL, NULL, 0, 'Salek Poultry CBF', '+8801721059719', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(61, NULL, 3, NULL, NULL, 0, 'Sumona Poultry', NULL, NULL, 'Sreemangal', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(62, NULL, 3, NULL, NULL, 0, 'Alauddin CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(63, NULL, 3, NULL, NULL, 0, 'Masum CBF', '+8801331768653', NULL, 'Somsernogor', NULL, 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(64, NULL, 3, NULL, NULL, 0, 'Abdul Kalam CBF-2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(65, NULL, 3, NULL, NULL, 0, 'Sufiya Bagom CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(66, NULL, 3, NULL, NULL, 0, 'Washim CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(67, NULL, 3, NULL, NULL, 0, 'Abdur Rohim CBF-2', NULL, NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(68, NULL, 3, NULL, NULL, 0, 'Zashim CBF', '+8801308026565', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(69, NULL, 3, NULL, NULL, 0, 'Hannan Miha CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(70, NULL, 3, NULL, NULL, 0, 'Sumon Miha Normal', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(71, NULL, 3, NULL, NULL, 0, 'Pratab Babu Normal', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(72, NULL, 3, NULL, NULL, 0, 'Halim Poutry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(73, NULL, 3, NULL, NULL, 0, 'Abdul Zabbar CBF', '+8801983442050', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(74, NULL, 3, NULL, NULL, 0, 'Malak Miha FR', '+8801647853144', NULL, 'Hugliya', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(75, NULL, 3, NULL, NULL, 0, 'Musharof CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(76, NULL, 3, NULL, NULL, 0, 'Koyrunnesa CBF', '+8801767083345', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(77, NULL, 3, NULL, NULL, 0, 'Suma Poultry CBF', '+8801706446614', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(78, NULL, 3, NULL, NULL, 0, 'Koyes Miah CT', '+8801609374497', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(79, NULL, 3, NULL, NULL, 0, 'Abdur Rahim CBF', NULL, NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(80, NULL, 3, NULL, NULL, 0, 'Marjaan Poultry CBF', '+8801326315671', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(81, NULL, 3, NULL, NULL, 0, 'Tajul Islam CBF', '+8801760864911', NULL, 'Imam Bazar (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(82, NULL, 3, NULL, NULL, 0, 'Lukman Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(83, NULL, 3, NULL, NULL, 0, 'Rabaya Poultry CBF', '+8801714629742', NULL, 'Somsernogor ', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(84, NULL, 3, NULL, NULL, 0, 'Rono Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(85, NULL, 3, NULL, NULL, 0, 'Tamim Poultry CBF', '+8801714360529', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(86, NULL, 3, NULL, NULL, 0, 'Rumon Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(87, NULL, 3, NULL, NULL, 0, 'Riyaz Ahmed CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(88, NULL, 3, NULL, NULL, 0, 'Joly Poultry CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(89, NULL, 3, NULL, NULL, 0, 'Malak Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(90, NULL, 3, NULL, NULL, 0, 'Sabbir Hossain CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(91, NULL, 3, NULL, NULL, 0, 'Ajit Debnath CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(92, NULL, 3, NULL, NULL, 0, 'Kanti Debnath CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(93, NULL, 3, NULL, NULL, 0, 'Raziya Sultana PF CBF', '+8801316070475', NULL, 'Khilgao (Active) (New)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(94, NULL, 3, NULL, NULL, 0, 'Halal Poultry CBF', '+8801609372903', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(95, NULL, 3, NULL, NULL, 0, 'Deluar Poultry CBF', '+8801737303333', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(96, NULL, 3, NULL, NULL, 0, 'Muhibur Poultry CBF', '+8801732865628', NULL, 'Bilasher Par (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(97, NULL, 3, NULL, NULL, 0, 'Lukman Poultry CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(98, NULL, 3, NULL, NULL, 0, 'Mubashir Poultry CBF', '+8801730677297', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(99, NULL, 3, NULL, NULL, 0, 'Mojol Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(100, NULL, 3, NULL, NULL, 0, 'Rashel Poultry CBF', '+8801759502411', NULL, 'Losna (Active) New', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(101, NULL, 3, NULL, NULL, 0, 'Moshiur Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(102, NULL, 3, NULL, NULL, 0, 'Abdul Motin CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(103, NULL, 3, NULL, NULL, 0, 'Rajon Poultry CBF', '+8801761953721', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(104, NULL, 3, NULL, NULL, 0, 'Rumel Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(105, NULL, 3, NULL, NULL, 0, 'Rifath Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(106, NULL, 3, NULL, NULL, 0, 'Washim Miha Normol', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(107, NULL, 3, NULL, NULL, 0, 'Shakib Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(108, NULL, 3, NULL, NULL, 0, 'Sofiq Miha CBF', '+8801734882045', NULL, 'Alisharkul (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(109, NULL, 3, NULL, NULL, 0, 'Maharum Nessa CBF', '+8801720629467', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(110, NULL, 3, NULL, NULL, 0, 'Abdul Kaium CBF', '+8801826722033', NULL, 'Alisharkul (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(111, NULL, 3, NULL, NULL, 0, 'Jahangir Poultry CBF', '+8801315602561', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(112, NULL, 3, NULL, NULL, 0, 'Mina Bagom CBF', '+8801333267275', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(113, NULL, 3, NULL, NULL, 0, 'Mukim Poultry CBF', '+8801776457076', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(114, NULL, 3, NULL, NULL, 0, 'Yeasin Poultry CBF', '+8801905422155', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(115, NULL, 3, NULL, NULL, 0, 'Hakim Poultry CBF', '+8801613100828', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(116, NULL, 3, NULL, NULL, 0, 'Sabbir Poultry CT', NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(117, NULL, 3, NULL, NULL, 0, 'Mohit Poultry CBF', '+8801745134021', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(118, NULL, 3, NULL, NULL, 0, 'Tomij Poultry CBF', '+8801720562963', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(119, NULL, 3, NULL, NULL, 0, 'Abdul Kalam CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(120, NULL, 3, NULL, NULL, 0, 'Abdul Salam CBF', '+8801320763716', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(121, NULL, 3, NULL, NULL, 0, 'Abdul Kalak CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(122, NULL, 3, NULL, NULL, 0, 'Nur Miha Normal', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(123, NULL, 3, NULL, NULL, 0, 'Tammi Poultry CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(124, NULL, 3, NULL, NULL, 0, 'Rayhan Poultry CBF', '+8801734099745', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(125, NULL, 3, NULL, NULL, 0, 'Faruq Poultry CBF', '+8801747647816', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(126, NULL, 3, NULL, NULL, 0, 'Amol SB CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(127, NULL, 3, NULL, NULL, 0, 'Salek Poultry CBF-2', '+8801721059719', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(128, NULL, 3, NULL, NULL, 0, 'Saiduzamman PF CBF', '+8801736647015', NULL, 'Satgao (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(129, NULL, 3, NULL, NULL, 0, 'Lukesh Deb CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(130, NULL, 3, NULL, NULL, 0, 'Atik Poultry CBF', '+8801782080187', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(131, NULL, 3, NULL, NULL, 0, 'Shahin Poultry CBF', NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(132, NULL, 3, NULL, NULL, 0, 'Uzzal Poultry CBF', '+8801755891878', NULL, 'Losna (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(133, NULL, 3, NULL, NULL, 0, 'Nur Miha CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(134, NULL, 3, NULL, NULL, 0, 'Foyjul Poultry CBF', '+8801754911550', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(135, NULL, 3, NULL, NULL, 0, 'Jakariya Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(136, NULL, 3, NULL, NULL, 0, 'Amol PF Sashan CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(137, NULL, 3, NULL, NULL, 0, 'A Gofur PF CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(138, NULL, 3, NULL, NULL, 0, 'Saiful Poultry CBF', '+8801602191799', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(139, NULL, 3, NULL, NULL, 0, 'Johirunessa PF CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(140, NULL, 3, NULL, NULL, 0, 'Amol Normal Bongao', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(141, NULL, 3, NULL, NULL, 0, 'Yeahiya PF CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(142, NULL, 3, NULL, NULL, 0, 'Jayada Bagom CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(143, NULL, 3, NULL, NULL, 0, 'Amil Poultry CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(144, NULL, 3, NULL, NULL, 0, 'Samad Poultry CBF', '+8801762076793', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(145, NULL, 3, NULL, NULL, 0, 'Hriday PoultryCBF', '+8801758392466', NULL, 'Losna (New)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(146, NULL, 3, NULL, NULL, 0, 'MS Rahim CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(147, NULL, 3, NULL, NULL, 0, 'Mizan PF CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(148, NULL, 3, NULL, NULL, 0, 'Amol Shorma Normal SB', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(149, NULL, 3, NULL, NULL, 0, 'Anowera Bagom CBF', '+8801759502411', NULL, 'Losna (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(150, NULL, 3, NULL, NULL, 0, 'Koyes Miha Normal', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(151, NULL, 3, NULL, NULL, 0, 'Ajijul PF-2 CBF', '+8801326315671', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(152, NULL, 3, NULL, NULL, 0, 'Amol CB-2 SB', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(153, NULL, 3, NULL, NULL, 0, 'Fahim PF CBF', '+8801778518745', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(154, NULL, 3, NULL, NULL, 0, 'Al-Amin PF CBF', '+8801768320452', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(155, NULL, 3, NULL, NULL, 0, 'Sima PF CBF', '+8801340002610', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(156, NULL, 3, NULL, NULL, 0, 'Koyrunnesa-2 CBF', '+8801861419856', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(157, NULL, 3, NULL, NULL, 0, 'Masum Billa PF CBF', '+8801316405588', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(158, NULL, 3, NULL, NULL, 0, 'Liton PF CBF', '+8801307971383', NULL, 'Losna (New)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(159, NULL, 3, NULL, NULL, 0, 'Amol CB-1 SB', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(160, NULL, 3, NULL, NULL, 0, 'MD Abbas CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(161, NULL, 3, NULL, NULL, 0, 'Full Miha CBF', '+8801617081746', NULL, 'Losna (Active) (New)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(162, NULL, 3, NULL, NULL, 0, 'Kamrul PF CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(163, NULL, 3, NULL, NULL, 0, 'Dorud Miha CBF', '+8801745339532', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(164, NULL, 3, NULL, NULL, 0, 'Hakim-2 PF CBF', '+8801613100828', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(165, NULL, 3, NULL, NULL, 0, 'Shamim Poultry CBF', '+8801731590123', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(166, NULL, 3, NULL, NULL, 0, 'Safiya Poultry CBF', '+8801729390414', NULL, 'Alisharkul (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(167, NULL, 3, NULL, NULL, 0, 'Mahadi PF CBF', '+8801706130779', NULL, 'Somsernogor (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(168, NULL, 3, NULL, NULL, 0, 'Ruyel Khan PF CBF', NULL, NULL, 'Satgao Off', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(169, NULL, 3, NULL, NULL, 0, 'Shajahan PF CBF', '+8801318001989', NULL, 'Losna (Active) New', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(170, NULL, 3, NULL, NULL, 0, 'Puspita Poultry CBF', NULL, NULL, '(Active) Off', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(171, NULL, 3, NULL, NULL, 0, 'Amol(Forid Miha) Normal', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(172, NULL, 3, NULL, NULL, 0, 'S.B Layer Farm Normal', '+8801722355111', NULL, 'Shivbari ', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(173, NULL, 3, NULL, NULL, 0, 'AB Salam PF Losna CBF', '+8801782701370', NULL, 'Losna (Active) New', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(174, NULL, 3, NULL, NULL, 0, 'Motin PF CBF', '+8801720440651', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(175, NULL, 3, NULL, NULL, 0, 'Zashim-2 CBF', NULL, NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(176, NULL, 3, NULL, NULL, 0, 'Mohi-Uddin PF CBF', '+8801753621078', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(177, NULL, 3, NULL, NULL, 0, 'Abdus Salam PF CBF', NULL, NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(178, NULL, 3, NULL, NULL, 0, 'Foyjul Haq CBF ', NULL, NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(179, NULL, 3, NULL, NULL, 0, 'Giyas-Uddin PF CBF', '+8801331727304', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(180, NULL, 3, NULL, NULL, 0, 'Moinul Poultry CBF', NULL, NULL, 'Somsernogor (Cancel)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(181, NULL, 3, NULL, NULL, 0, 'Pomki Poultry CBF', '+8801322183125', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(182, NULL, 3, NULL, NULL, 0, 'Hassan PF CBF', NULL, NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(183, NULL, 3, NULL, NULL, 0, 'Alkash PF CBF', NULL, NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(184, NULL, 3, NULL, NULL, 0, 'Shilpe PF CBF', '+8801340002626', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(185, NULL, 3, NULL, NULL, 0, 'Arju Miha CBF', '+8801307505493', NULL, 'Losna (Active) New', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(186, NULL, 3, NULL, NULL, 0, 'A. Zobbar-2 PF CBF', NULL, NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(187, NULL, 3, NULL, NULL, 0, 'Sajeda PF CBF', '+8801974325245', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(188, NULL, 3, NULL, NULL, 0, 'Rahim-2 PF CBF', NULL, NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(189, NULL, 3, NULL, NULL, 0, 'Abdul Haque CBF', '+8801307659114', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(190, NULL, 3, NULL, NULL, 0, 'Sumaya PF CBF', '+8801761953721', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(191, NULL, 3, NULL, NULL, 0, 'Helal Miha PF CBF', NULL, NULL, 'Lamua (Active) Off', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(192, NULL, 3, NULL, NULL, 0, 'Hayder Miah CBF', '+8801764477315', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(193, NULL, 3, NULL, NULL, 0, 'Nasrin Akter PF CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(194, NULL, 3, NULL, NULL, 0, 'Jamal Miha PF CBF', '+881706117705', NULL, 'Jamshi Tower (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(195, NULL, 3, NULL, NULL, 0, 'Kuddus Miha PF CBF', '+8801786938517', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(196, NULL, 3, NULL, NULL, 0, 'Sumon PF CBF', '+8801317720207', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(197, NULL, 3, NULL, NULL, 0, 'Roma PF CT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(198, NULL, 3, NULL, NULL, 0, 'Moinul PF-2 CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(199, NULL, 3, NULL, NULL, 0, 'Nizam Poultry CBF', '+8801722169943', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(200, NULL, 3, NULL, NULL, 0, 'Hujaifa PF CBF', '+8801326315671', NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(201, NULL, 3, NULL, NULL, 0, 'Nilama PF CBF', NULL, NULL, 'Dighir Par Satgaon (Active) Off', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(202, NULL, 3, NULL, NULL, 0, 'Azizun Nahar PF CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(203, NULL, 3, NULL, NULL, 0, 'Muntaha PF CBF', '+8801870459477', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(204, NULL, 3, NULL, NULL, 0, 'Amol Sharma CT SB', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(205, NULL, 3, NULL, NULL, 0, 'Fahomida PF CBF', '+8801779908368', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(206, NULL, 3, NULL, NULL, 0, 'Taslima PF CBF', '+8801983442050', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(207, NULL, 3, NULL, NULL, 0, 'Abdullaha PF CBF', '+8801318470967', NULL, 'Imam Bazar (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(208, NULL, 3, NULL, NULL, 0, 'Koyes Ali PF CBF', '+8801778597590', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(209, NULL, 3, NULL, NULL, 0, 'Rafi Poultry CBF', '+8801714360529', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(210, NULL, 3, NULL, NULL, 0, 'Salauddin PF CBF', '+8801933356454', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(211, NULL, 3, NULL, NULL, 0, 'Masuk Miha PF CBF', '+8801719214952', NULL, 'Dubagao (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(212, NULL, 3, NULL, NULL, 0, 'Sadikur PF CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL),
(213, NULL, 3, NULL, NULL, 0, 'Sani Poultry CBF', '+8801320318657', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(214, NULL, 3, NULL, NULL, 0, 'Noyan PF CBF', '+8801756374525', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(215, NULL, 3, NULL, NULL, 0, 'Salim Poultry CBF', '+8801316235159', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(216, NULL, 3, NULL, NULL, 0, 'Johir Uddin PF', '+8801723508996', NULL, 'Sikka (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(217, NULL, 3, NULL, NULL, 0, 'Mazed Poultry', '+8801754682088', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(218, NULL, 3, NULL, NULL, 0, 'Rimon Poultry CBF', '+8801616470612', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(219, NULL, 3, NULL, NULL, 0, 'Ruhul Amin PF CBF', '+8801790861761', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(220, NULL, 3, NULL, NULL, 0, 'Abdul PF CBF', '+8801759704742', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(221, NULL, 3, NULL, NULL, 0, 'Imran PF CBF', '+8801766646969', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(222, NULL, 3, NULL, NULL, 0, 'Tajel PF CBF', '+8801870549713', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(223, NULL, 3, NULL, NULL, 0, 'Sadik PF CBF', '+8801720629467', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(224, NULL, 3, NULL, NULL, 0, 'Russel PF CBF', '+8801759502411', NULL, 'Losna (Active) (New)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(225, NULL, 3, NULL, NULL, 0, 'Alal PF CBF', '+8801768320452', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(226, NULL, 3, NULL, NULL, 0, 'Shakil Poultry CBF', '+8801618536673', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(227, NULL, 3, NULL, NULL, 0, 'Joba Bagom PF CBF', '+8801331517695', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(228, NULL, 3, NULL, NULL, 0, 'Sohag PF CBF', '+8801301530954', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(229, NULL, 3, NULL, NULL, 0, 'Jasim PF CBF', NULL, NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(230, NULL, 3, NULL, NULL, 0, 'Sumaiya PF CBF', NULL, NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(231, NULL, 3, NULL, NULL, 0, 'Sitara PF CBF', '+8801730206884', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(232, NULL, 3, NULL, NULL, 0, 'Mokim PF CBF', NULL, NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(233, NULL, 3, NULL, NULL, 0, 'Abdul Ahad PF CBF', '+8801796271800', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(234, NULL, 3, NULL, NULL, 0, 'Ruyel PF CBF(Sham)', '+8801790861761', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(235, NULL, 3, NULL, NULL, 0, 'Shahab-Uddin PF CBF', '+8801762076793', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(236, NULL, 3, NULL, NULL, 0, 'Mushahid PF CBF', '+8801708108720', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(237, NULL, 3, NULL, NULL, 0, 'Nahid PF CBF', '+8801815755890', NULL, 'Alisharkul (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(238, NULL, 3, NULL, NULL, 0, 'Shahim PF CBF', '+8801333510893', NULL, 'Kalapur (New)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(239, NULL, 3, NULL, NULL, 0, 'Rakib PF CBF', '+8801751707527', NULL, 'Asirdhun', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(240, NULL, 3, NULL, NULL, 0, 'Nazma Poultry CBF', '+8801795400352', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(241, NULL, 3, NULL, NULL, 0, 'Ozud Poultry CBF', '+8801737053162', NULL, 'Kalapur (New)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(242, NULL, 3, NULL, NULL, 0, 'Azom Poultry CBF', '+8801973589622', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(243, NULL, 3, NULL, NULL, 0, 'Salauddin(Hugliya) PF CBF', '+8801767107094', NULL, 'Hugliya (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(244, NULL, 3, NULL, NULL, 0, 'Alamin PF Saragoj ', '+8801721907474', NULL, 'Saragoj', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(245, NULL, 3, NULL, NULL, 0, 'Joynal PF CBF', '+8801728521076', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(246, NULL, 3, NULL, NULL, 0, 'Mihadul Poultry CBF', '+8801716994893', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(247, NULL, 3, NULL, NULL, 0, 'Toibur Rahaman PF', '+8801713809552', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(248, NULL, 3, NULL, NULL, 0, 'Tuhin PF CBF', '+8801746084833', NULL, 'Jamshi (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(249, NULL, 3, NULL, NULL, 0, 'Yeasin Asidrun PF', '+8801721109610', NULL, 'Ashirdhun (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(250, NULL, 3, NULL, NULL, 0, 'Rahat PF CBF', '+8801752523729', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(251, NULL, 3, NULL, NULL, 0, 'Rahel Poultry CBF', '+880722169943', NULL, 'Durganagar (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(252, NULL, 3, NULL, NULL, 0, 'Swaon PF CBF', '+8801890595252', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(253, NULL, 3, NULL, NULL, 0, 'Mutahar Poultry CBF', '+8801726749119', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(254, NULL, 3, NULL, NULL, 0, 'Pervaz Poultry CBF', '+8801733940561', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(255, NULL, 3, NULL, NULL, 0, 'Ruhin Poultry CBF', '+8801311323851', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(256, NULL, 3, NULL, NULL, 0, 'Billal Poultry CBF', '+8801311323851', NULL, 'Somsernogor (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(257, NULL, 3, NULL, NULL, 0, 'Saimul Poultry CBF', '+8801342795010', NULL, 'Kalapur (Active)', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(258, NULL, 3, NULL, NULL, 0, 'Ibrahim PF CBF', '+8801795400352', NULL, 'Cikka (Active)', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(259, NULL, 6, 0, NULL, 0, 'Shamim', '8801752-293135', NULL, 'Gondrogram', 'Shahjahanpur,Betgari', 'Bogura', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(260, NULL, 6, 0, NULL, 0, 'Rukon', '8801751-274043', NULL, 'Chandmuha, Horipur', 'Bogura Sadar', 'Bogura', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(261, NULL, 6, 0, NULL, 0, 'Shajahan', '8801738-63639', NULL, 'Araji, Jhargaon, Bhelajan', 'Thakurgaon Sadar', 'Thakurgaon', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(262, NULL, 6, 0, NULL, 0, 'Satyajit', '8801749-011224', NULL, 'Sobujbag R/A', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(263, NULL, 6, 0, NULL, 0, 'Sanjoy', '8801643-504673', NULL, 'Sondhani R/A', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(264, NULL, 6, 0, NULL, 0, 'Sushanta', '8801729-658134', NULL, 'Ruposhpur R/A', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(265, NULL, 6, 0, NULL, 0, 'Sreekanta', '8801868-619535', NULL, 'Paguliya R/A', 'Moulvibazar', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(266, NULL, 6, 0, NULL, 0, 'Linkon', '8801821-447936', NULL, 'Uttarshur ', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(267, NULL, 6, 0, NULL, 0, 'Saiful', '8801750-699962', NULL, 'Barlekha', 'Barlekha', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(268, NULL, 6, 0, NULL, 0, 'Ashraf', '8801712-496775', NULL, 'West Baraura', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(269, NULL, 6, 0, NULL, 0, 'Sripada', '8801716-42127', NULL, 'Lal Bag R/A', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(270, NULL, 6, 0, NULL, 0, 'Ziaur', '8801712-30879', NULL, 'Somserganj, Mirzapur', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(271, NULL, 6, 0, NULL, 0, 'Sajib', '8801714-768729', NULL, 'Nowagaon', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(272, NULL, 6, 0, NULL, 0, 'Bishwajit Malakar', '8801930-98612', NULL, 'Sobujbag R/A', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(273, NULL, 1, NULL, NULL, 8730, 'Foysal Poultry (Hen)', NULL, NULL, 'Losna', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(274, NULL, 1, NULL, NULL, 423626, 'Amol Sharma Normal', NULL, NULL, 'Sreemangal', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(275, NULL, 1, NULL, NULL, 32868, 'Bhai Bhai Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(276, NULL, 1, NULL, NULL, 3375, 'Samad Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(277, NULL, 1, NULL, NULL, 13531, 'Ma Poultrty (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(278, NULL, 1, NULL, NULL, 70900, 'Nowakhali Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(279, NULL, 1, NULL, NULL, 4500, 'Hakim (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(280, NULL, 1, NULL, NULL, 650672, 'Kowshik Da', NULL, NULL, 'Sagordighi Road', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(281, NULL, 1, NULL, NULL, 0, 'Belal Bhai(M)', NULL, NULL, 'Satgaon', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(282, NULL, 1, NULL, NULL, 10000, 'Choyon Deb(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(283, NULL, 1, NULL, NULL, 0, 'Sujit Babu (Egg)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(284, NULL, 1, NULL, NULL, 13862, 'Satata Traders', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(285, NULL, 1, NULL, NULL, 4270, 'Shakil Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(286, NULL, 1, NULL, NULL, 30984, 'Saiful Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL);
INSERT INTO `parties` (`id`, `user_id`, `party_type_id`, `designation_id`, `party_img_id`, `initial_balance`, `party_name`, `party_mobile`, `party_email`, `party_present_address`, `party_present_ps`, `party_present_district`, `present_division`, `present_union`, `party_parmanent_address`, `party_parmanent_ps`, `party_parmanent_district`, `permanent_division`, `permanent_union`, `created_by_id`, `updated_by_id`, `status`, `created_at`, `updated_at`) VALUES
(287, NULL, 1, NULL, NULL, 0, 'Kholil Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(288, NULL, 1, NULL, NULL, 0, 'Babu Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(289, NULL, 1, NULL, NULL, 0, 'Rahim Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(290, NULL, 1, NULL, NULL, 39305, 'Raju Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(291, NULL, 1, NULL, NULL, 11200, 'Nizam Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(292, NULL, 1, NULL, NULL, 65415, 'Jannat Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(293, NULL, 1, NULL, NULL, 6157, 'Samiya Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(294, NULL, 1, NULL, NULL, 55324, 'Selim/Munshi', NULL, NULL, 'Munshibazar', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(295, NULL, 1, NULL, NULL, 10194, 'Sayel Poultry (Hen)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(296, NULL, 1, NULL, NULL, 2144, 'Taj Uddin Hen', NULL, NULL, 'Notun Bazar', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(297, NULL, 1, NULL, NULL, 25537, 'Modhu Miah HEN', '+8801712919345', NULL, 'Sindhurkhan', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(298, NULL, 1, NULL, NULL, 430454, 'Hamza Poultry Hen', '+8801727015222', NULL, 'Moulvibazar', 'Moulvibazar', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(299, NULL, 1, NULL, NULL, 0, 'Abdullah HEN ', NULL, NULL, 'Satgaon', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(300, NULL, 1, NULL, NULL, 5509, 'Salim Poultry HEN', '+8801711985301', NULL, 'Moulvibazar', 'Moulvibazar', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(301, NULL, 1, NULL, NULL, 62535, 'Masum Miah HEN', '+8801713810483', NULL, 'Notun Bazar', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(302, NULL, 1, NULL, NULL, 0, 'Zamir (HEN)', '+8801715745821', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(303, NULL, 1, NULL, NULL, 0, 'Sajib Poultry', '+8801328289314', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(304, NULL, 1, NULL, NULL, 11872, 'Kamran (HEN)', '+8801915920643', NULL, 'Kamalganj', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(305, NULL, 1, NULL, NULL, 10447, 'Eti Poultry', '+8801740070866', NULL, ' NULL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(306, NULL, 1, NULL, NULL, 2513076, 'Meat Zone', '+8801674367392', NULL, 'Notunbazar', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(307, NULL, 1, NULL, NULL, 45165, 'Ataur Poultry(FR)', '+8801706526285', NULL, ' NULL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(308, NULL, 1, NULL, NULL, 14085, 'Mokoi (FR+Hen)', '+8801712485373', NULL, 'Adampur', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(309, NULL, 1, NULL, NULL, -10144, 'Rezaul (HEN) MB', '+8801711914732', NULL, 'Moulvibazar', 'Moulvibazar', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(310, NULL, 1, NULL, NULL, 383221, 'Sumon Miha Sathgoan (FR)', '+8801735397518', NULL, 'Satgaon', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(311, NULL, 1, NULL, NULL, 0, 'S.N Layer Farm Normal', '+8801719772094', NULL, 'Shivbari', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(312, NULL, 1, NULL, NULL, 599984, 'Sujit Babu Normal', '+8801868479067', NULL, 'Devbari', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(313, NULL, 1, NULL, NULL, 23550, 'Naeem CBF', '+8801778518745', NULL, 'Hugliya', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(314, NULL, 1, NULL, NULL, 279418, 'Anower Hossain HEN', '+8801318867127', NULL, 'Motiganj', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(315, NULL, 1, NULL, NULL, 34422, 'Sonaton Deb(M)', NULL, NULL, 'Bhunobi', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(316, NULL, 1, NULL, NULL, 37255, 'Rishi Poultry(M)', NULL, NULL, 'Bhunobi', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(317, NULL, 1, NULL, NULL, 26035, 'Shipon Sylhet HEN', '+8801741755212', NULL, 'Sylhet', 'Sylhet', 'Sylhet', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(318, NULL, 1, NULL, NULL, 0, 'BKS Tradres HEN', '+8801735548859', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(319, NULL, 1, NULL, NULL, 6009, 'Sayem Sumaya HEN', '+8801712376151', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(320, NULL, 1, NULL, NULL, 0, 'Ainul HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(321, NULL, 1, NULL, NULL, 0, 'Babul HEN', '+8801724873895', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(322, NULL, 1, NULL, NULL, 14922, 'Ranojit Deb Normal(M)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(323, NULL, 1, NULL, NULL, 90887, 'Forkis Miha HEN', '+8801921126962', NULL, 'Sindhurkhan', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(324, NULL, 1, NULL, NULL, 15284, 'Mujjmell (Dairy P)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(325, NULL, 1, NULL, NULL, 0, 'Salim Agro FR', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(326, NULL, 1, NULL, NULL, 11508, 'Sudam Chanda(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(327, NULL, 1, NULL, NULL, 8827, 'Nirmol Deb(M)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(328, NULL, 1, NULL, NULL, 0, 'Rubel Deb HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(329, NULL, 1, NULL, NULL, 24853, 'Janani Poultry (Sanjoy)M', '+8801738589641', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(330, NULL, 1, NULL, NULL, 20321, 'Arjun Shutrodhar(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(331, NULL, 1, NULL, NULL, 1649, 'Rony Deb(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(332, NULL, 1, NULL, NULL, 14152, 'Mukid Miha(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(333, NULL, 1, NULL, NULL, 15298, 'Sujit Shutrodhar(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(334, NULL, 1, NULL, NULL, 53393, 'Noyan Deb(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(335, NULL, 1, NULL, NULL, 23395, 'Ruhit Deb(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(336, NULL, 1, NULL, NULL, 25198, 'Noyan Deb-2(M)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(337, NULL, 1, NULL, NULL, 0, 'Jibon Tradres HEN', '+8801916945408', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(338, NULL, 1, NULL, NULL, 0, 'Sumon Kligaht HEN', '+8801712303337', NULL, 'Kalighat', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(339, NULL, 1, NULL, NULL, 0, 'Mudhok Poultry ', '+8801718316175', NULL, 'Habiganj', 'Habiganj', 'Habiganj', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(340, NULL, 1, NULL, NULL, 0, 'Sohel Poultry HEN', '+8801856494525', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(341, NULL, 1, NULL, NULL, 0, 'Joyanto Poultry HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(342, NULL, 1, NULL, NULL, 0, 'Hafiz Poultry Hen', '+8801712353821', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(343, NULL, 1, NULL, NULL, 0, 'Raja Miha CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(344, NULL, 1, NULL, NULL, 15703, 'Yousuf HEN', NULL, NULL, 'Somsernogor', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(345, NULL, 1, NULL, NULL, 0, 'Alauddin Tradres Hen', '+8801714362267', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(346, NULL, 1, NULL, NULL, 0, 'Mizan Traders Hen', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(347, NULL, 1, NULL, NULL, 7168, 'Karim Poultry', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(348, NULL, 1, NULL, NULL, 0, 'Anamul HEN CBF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(349, NULL, 1, NULL, NULL, 13000, 'Munna Poultry Hen', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(350, NULL, 1, NULL, NULL, 0, 'Tanzim HEN', '+8801317372185', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(351, NULL, 1, NULL, NULL, 0, 'Salauddin HEN', '+8801767107094', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(352, NULL, 1, NULL, NULL, 0, 'Juyel Poultry', '+8801711147568', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(353, NULL, 1, NULL, NULL, 0, 'Ripon Tradres Hen', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(354, NULL, 1, NULL, NULL, 0, 'Rahim Tradres HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(355, NULL, 1, NULL, NULL, 20136, 'Shamim Poultry HEN', '+8801731590123', NULL, 'Somsernogor ', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(356, NULL, 1, NULL, NULL, 0, 'Robin Tradres HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(357, NULL, 1, NULL, NULL, 562, 'Al-Amin HEN', '+8801768320452', NULL, 'Somsernogor ', 'Kamalganj', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(358, NULL, 1, NULL, NULL, 0, 'Rabbi Tradres HEN', NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(359, NULL, 1, NULL, NULL, 0, 'Abdul Kalam-2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(360, NULL, 1, NULL, NULL, 0, 'Azad Tradres ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(361, NULL, 1, NULL, NULL, 0, 'Halim Tradres HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(362, NULL, 1, NULL, NULL, 0, 'Salim HEN Norshingdi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(363, NULL, 1, NULL, NULL, 1080, 'Jillani Hen', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(364, NULL, 1, NULL, NULL, 0, 'Sanjoy Tradres Hen', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(365, NULL, 1, NULL, NULL, 0, 'Issahak HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(366, NULL, 1, NULL, NULL, 0, 'Helal HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(367, NULL, 1, NULL, NULL, 0, 'Emon HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(368, NULL, 1, NULL, NULL, 0, 'Salak HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(369, NULL, 1, NULL, NULL, 0, 'Muhib HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(370, NULL, 1, NULL, NULL, 0, 'Fahim HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(371, NULL, 1, NULL, NULL, 39531, 'Modina Poultry HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(372, NULL, 1, NULL, NULL, 0, 'Moinul HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(373, NULL, 1, NULL, NULL, 0, 'Abdul Hamid', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(374, NULL, 1, NULL, NULL, 0, 'Jony Bayda', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(375, NULL, 1, NULL, NULL, 0, 'Shajahan HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(376, NULL, 1, NULL, NULL, 0, 'Jony Poultry', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(377, NULL, 1, NULL, NULL, 0, 'Koyes Miha', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(378, NULL, 1, NULL, NULL, 0, 'Taj Ali Poultry', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(379, NULL, 1, NULL, NULL, 153519, 'Protab Babu', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(380, NULL, 1, NULL, NULL, 0, 'Rajib Tradres', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(381, NULL, 1, NULL, NULL, 0, 'Tapos Deb(M)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(382, NULL, 1, NULL, NULL, 0, 'Arif Tradres(Hen)', '+8801712882940', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(383, NULL, 1, NULL, NULL, 9830, 'Nogen Cacha', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(384, NULL, 1, NULL, NULL, 25121, 'Rubel Miha(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(385, NULL, 1, NULL, NULL, 12038, 'Tufayel Miha(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(386, NULL, 1, NULL, NULL, 975, 'Ashraf Miha', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(387, NULL, 1, NULL, NULL, 48277, 'Rakibul HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(388, NULL, 1, NULL, NULL, 4037, 'Kawsar Miha(M)', NULL, NULL, 'Bhunobir', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(389, NULL, 1, NULL, NULL, 0, 'Abdul Rob Hen', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(390, NULL, 1, NULL, NULL, 0, 'Sumon Miha HEN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(391, NULL, 1, NULL, NULL, 5233479, 'S B Layer Farm ', '+8801712953610', NULL, 'Sreemangal', 'Moulvibazar', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(392, NULL, 1, NULL, NULL, 2531827, 'Sumona Layer Farm', '+8801712953610', NULL, 'Sreemangal', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 1, NULL, '2025-11-07 03:18:36'),
(393, NULL, 1, NULL, NULL, 4164010, 'Shurity Poultry', '+8801712953610', NULL, 'Sreemangal', 'Moulvibazar', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(394, NULL, 1, NULL, NULL, 1960, 'Oli Paul', NULL, NULL, 'Notun Bazar', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(395, NULL, 1, NULL, NULL, 0, 'Shurity Poultry(Lemon Garden)', '+8801712953610', NULL, 'Sreemangal', 'Moulvibazar', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(396, NULL, 2, NULL, NULL, 14700, 'ACI LTD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(397, NULL, 2, NULL, NULL, 0, 'Incepta Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(398, NULL, 2, NULL, NULL, 0, 'Pharma & Firm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(399, NULL, 2, NULL, NULL, 0, 'Reneta Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(400, NULL, 2, NULL, NULL, 0, 'SKF Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(401, NULL, 2, NULL, NULL, 0, 'FNF Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(402, NULL, 2, NULL, NULL, 0, 'Elanco Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(403, NULL, 2, NULL, NULL, 0, 'others', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(404, NULL, 2, NULL, NULL, 0, 'CP Bangladesh Com. Ltd (Chicks)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(405, NULL, 2, NULL, NULL, 0, 'CP Bangladesh Com. Ltd (Feed)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(406, NULL, 2, NULL, NULL, 0, 'Provita feed ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(407, NULL, 2, NULL, NULL, 0, 'Agro Pharma Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(408, NULL, 2, NULL, NULL, 0, 'Novivo Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(409, NULL, 2, NULL, NULL, 0, 'AG agro in: ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(410, NULL, 2, NULL, NULL, 0, 'Erikson', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(411, NULL, 2, NULL, NULL, 0, 'Opsonin Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(412, NULL, 2, NULL, NULL, 0, 'RNR POULTRY LTD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(413, NULL, 2, NULL, NULL, 0, 'Superstar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(414, NULL, 2, NULL, NULL, 0, 'Paragon (FEED)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(415, NULL, 2, NULL, NULL, 0, 'Paragon (CHICKS)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(416, NULL, 2, NULL, NULL, 0, 'Acme Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(417, NULL, 2, NULL, NULL, 0, 'DG', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(418, NULL, 2, NULL, NULL, 0, 'Gentry Pharma', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(419, NULL, 2, NULL, NULL, 0, 'Eon Group', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(420, NULL, 2, NULL, NULL, 0, 'Navana Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(421, NULL, 2, NULL, NULL, 0, 'Cebac Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(422, NULL, 2, NULL, NULL, 0, 'Peertop Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(423, NULL, 2, NULL, NULL, 0, 'Glove Pharma', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(424, NULL, 2, NULL, NULL, 0, 'Super Power', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(425, NULL, 2, NULL, NULL, 37175, 'Rifat Palstic', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(426, NULL, 2, NULL, NULL, 0, 'RMR', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(427, NULL, 2, NULL, NULL, 0, 'Pharma & Farm', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(428, NULL, 2, NULL, NULL, 0, 'Transcom Dis: com.Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(429, NULL, 2, NULL, NULL, 0, 'Renata Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(430, NULL, 2, NULL, NULL, 0, 'Techno Drugs Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(431, NULL, 2, NULL, NULL, 0, 'Navana Pharma Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(432, NULL, 2, NULL, NULL, 0, 'Popular Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(433, NULL, 2, NULL, NULL, 0, 'Paragon', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(434, NULL, 2, NULL, NULL, 0, 'Navana Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(435, NULL, 2, NULL, NULL, 1655784, 'Astha Co. Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(436, NULL, 2, NULL, NULL, 0, 'Kazi Farms ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(437, NULL, 2, NULL, NULL, 0, 'Aman Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(438, NULL, 2, NULL, NULL, 9000, 'Medilab Agropharma', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(439, NULL, 2, NULL, NULL, 0, 'CP Bangladesh Ltd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(440, NULL, 2, NULL, NULL, 13082, 'Bio Vet Solution ( Sobuj Bhai)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(441, NULL, 2, NULL, NULL, 0, 'Recon Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(442, NULL, 2, NULL, NULL, 0, 'Cashi Co. Ltd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(443, NULL, 2, NULL, NULL, 0, 'Shinil Pharma Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(444, NULL, 2, NULL, NULL, 0, 'Recon Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(445, NULL, 2, NULL, NULL, 0, 'Genet International LTD.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(446, NULL, 2, NULL, NULL, 0, 'Paragon Feed Ltd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(447, NULL, 2, NULL, NULL, 0, 'Paragon (Chicks)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(448, NULL, 2, NULL, NULL, 0, 'Genet International LTD.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(449, NULL, 2, NULL, NULL, 0, 'A-One Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(450, NULL, 2, NULL, NULL, 0, 'DG Feed Ltd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(451, NULL, 2, NULL, NULL, 0, 'Genet International LTD.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(452, NULL, 2, NULL, NULL, 0, 'Popular Pharmceuticals ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(453, NULL, 2, NULL, NULL, 0, 'Walton Ltd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(454, NULL, 2, NULL, NULL, 0, 'DG Group Ltd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(455, NULL, 2, NULL, NULL, 0, 'Paramik Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(456, NULL, 2, NULL, NULL, 8162, 'Netter Group Ltd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(457, NULL, 2, NULL, NULL, 46800, 'Munna Medicine', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(458, NULL, 2, NULL, NULL, 0, 'PDF Agro BD Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(459, NULL, 2, NULL, NULL, 0, 'Arena Agro Ltd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(460, NULL, 2, NULL, NULL, 0, 'Nabil Agro Pharma', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(461, NULL, 2, NULL, NULL, 0, 'Bio Vet Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(462, NULL, 2, NULL, NULL, 1656000, 'Alal Co. Feed Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(463, NULL, 2, NULL, NULL, 0, 'J.B Agro Healthcare', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(464, NULL, 2, NULL, NULL, 0, 'A-One Ltd', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(465, NULL, 2, NULL, NULL, 28440, 'Peoples Group Ltd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(466, NULL, 2, NULL, NULL, 0, 'Eon Animal Health Ltd.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(467, NULL, 2, NULL, NULL, 0, 'Nabil Agro Pharma', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(468, NULL, 2, NULL, NULL, 2874037, 'RRP Agro Farms', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(469, NULL, 2, NULL, NULL, 0, 'Animl Health', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(470, NULL, 2, NULL, NULL, 0, 'Rafique Medicine', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(471, NULL, 2, NULL, NULL, 0, 'Popular Pharmceuticals ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(472, NULL, 2, NULL, NULL, 1142000, 'New Hope Group', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(473, NULL, 2, NULL, NULL, -53927, 'Washim Meet', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(474, NULL, 2, NULL, NULL, 55125, 'Asif Dairy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(475, NULL, 2, NULL, NULL, -15970, 'Ukil Gura', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(476, NULL, 1, NULL, NULL, 11610, 'Economic', NULL, NULL, 'Station Road', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(477, NULL, 1, NULL, NULL, 30220, 'Ranojit Mudhok', NULL, NULL, 'Ruposhpur', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(478, NULL, 1, NULL, NULL, 74340, 'Motin Miah', NULL, NULL, 'Surma Balley', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(479, NULL, 1, NULL, NULL, 38650, 'Rokib Miah', NULL, NULL, 'Sreemangal', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(480, NULL, 1, NULL, NULL, 13776, 'Kolil Poultry Hen', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(481, NULL, 1, NULL, NULL, 3790, 'Rana Poultry Hen ', NULL, NULL, NULL, NULL, 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(482, NULL, 1, NULL, NULL, 50380, 'Shakil Miah FR ', NULL, NULL, 'Surma Balley', 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(483, NULL, 1, NULL, NULL, 29655, 'Sufiyan Miah ', NULL, NULL, NULL, 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(484, NULL, 1, NULL, NULL, 16129, 'Kaium Tradres (Mizan)', NULL, NULL, NULL, 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(485, NULL, 1, NULL, NULL, 72169, 'Nur Miah FR', NULL, NULL, NULL, 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(486, NULL, 1, NULL, NULL, 14385, 'Shahanur Miah', NULL, NULL, NULL, 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(487, NULL, 1, NULL, NULL, 173400, 'Asif Dairy (Customer)', NULL, NULL, NULL, 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(488, NULL, 1, NULL, NULL, 14500, 'Alam Miah ', NULL, NULL, NULL, 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(489, NULL, 1, NULL, NULL, 600, 'Ripon Babu ', NULL, NULL, NULL, 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(490, NULL, 1, NULL, NULL, 2370, 'Sujon Miah', NULL, NULL, NULL, 'Sreemangal', 'Moulvibazar', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL),
(491, NULL, 1, NULL, NULL, 24404, 'Shahid Miah (M)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24, 1, NULL, '2025-11-16 23:34:36'),
(492, NULL, 2, NULL, NULL, NULL, 'Test Supplier', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-06 23:43:12', '2025-11-06 23:43:12'),
(493, NULL, 3, NULL, NULL, NULL, 'Test Khamari', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-06 23:43:50', '2025-11-06 23:43:50'),
(494, NULL, 1, NULL, NULL, NULL, 'Test Customer', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-06 23:44:38', '2025-11-06 23:44:38'),
(495, NULL, 3, NULL, NULL, NULL, 'test', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-08 00:47:09', '2025-11-08 00:47:09'),
(496, NULL, 5, NULL, NULL, NULL, 'Sagor Baiday', '1712953610', NULL, 'Sagordighi Road, Sreemangal', '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-08 01:44:39', '2025-11-08 01:44:39'),
(497, NULL, 5, NULL, NULL, NULL, 'Sagor Robidash', NULL, NULL, 'Sreemangal', '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-08 01:45:43', '2025-11-08 01:45:43'),
(498, NULL, 5, NULL, NULL, NULL, 'Bashir Ahmed', '1799930002', NULL, 'Shamoyli R/A, Sreemangal', '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-08 01:47:48', '2025-11-08 01:47:48'),
(499, NULL, 4, NULL, NULL, NULL, 'Sagor Baiday', '1722355111', NULL, 'Shaplabag R/A, Sreemangal', '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-08 01:52:00', '2025-11-08 01:52:00'),
(500, NULL, 5, NULL, NULL, NULL, 'Suranjit Barma', '1684202371', NULL, 'Shaplabag R/A, Sreemangal', '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-08 03:10:25', '2025-11-08 03:10:25'),
(501, NULL, 2, NULL, NULL, NULL, 'Chicks Supplier', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-08 03:32:46', '2025-11-08 03:32:46'),
(502, NULL, 1, NULL, NULL, 0, 'Feed WC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-08 03:40:39', '2025-11-08 03:40:39'),
(503, NULL, 1, NULL, NULL, 0, 'Medicine WC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-08 03:40:57', '2025-11-08 03:40:57'),
(504, NULL, 1, NULL, NULL, 0, 'Others WC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-08 03:41:22', '2025-11-08 03:41:22'),
(505, NULL, 3, NULL, NULL, NULL, 'Rubi Poultry CBF', NULL, NULL, NULL, '290', '37', 5, 2598, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-09 03:34:04', '2025-11-09 03:34:04'),
(506, NULL, 3, NULL, NULL, NULL, 'Mahin Poultry CBF', NULL, NULL, NULL, '286', '37', 5, 2555, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-09 03:49:51', '2025-11-09 03:49:51'),
(507, NULL, 3, NULL, NULL, NULL, 'Shohid Miha PF CBF', NULL, NULL, NULL, '290', '37', 5, 2598, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-09 04:17:38', '2025-11-09 04:17:38'),
(508, NULL, 3, NULL, NULL, NULL, 'Pabal PF CBF', NULL, NULL, NULL, '286', '37', 5, 2555, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-09 04:21:24', '2025-11-09 04:21:24'),
(509, NULL, 3, NULL, NULL, NULL, 'Awayal Poultry CBF', NULL, NULL, NULL, '286', '37', 5, 2555, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-09 04:52:23', '2025-11-09 04:52:23'),
(510, NULL, 3, NULL, NULL, NULL, 'Jakir Miha PF CBF', NULL, NULL, NULL, '286', '37', 5, 2555, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-09 04:55:51', '2025-11-09 04:55:51'),
(511, NULL, 3, NULL, NULL, NULL, 'S B Layer Farm Khamari', NULL, NULL, NULL, NULL, NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-10 07:10:04', '2025-11-15 02:52:05'),
(512, NULL, 2, NULL, NULL, 500000, 'Sumona Shop', NULL, NULL, NULL, '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-10 09:01:26', '2025-11-10 09:01:26'),
(513, NULL, 2, NULL, NULL, 200000, 'Sumona Office', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-10 09:03:31', '2025-11-10 09:03:31'),
(514, NULL, 2, NULL, NULL, 100000, 'Sumona Godown-1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-10 09:04:08', '2025-11-10 09:05:02'),
(515, NULL, 2, NULL, NULL, 150000, 'Sumona Godown-2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-10 09:04:49', '2025-11-10 09:04:49'),
(516, NULL, 2, NULL, NULL, 750000, 'Meat Zone', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-10 09:07:30', '2025-11-10 09:07:30'),
(517, NULL, 2, NULL, NULL, 200000, 'S B Layer Farm Security', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-10 09:08:39', '2025-11-15 02:49:02'),
(518, NULL, 6, NULL, NULL, NULL, 'Nurul', '1735655988', NULL, 'Sumona Layer Farm, Jamshi', NULL, NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-11 00:28:12', '2025-11-11 04:24:39'),
(519, NULL, 6, NULL, NULL, NULL, 'Faruq', '1759025679', NULL, 'Sumona Poultry, Shivbari', NULL, NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-11 00:29:37', '2025-11-11 04:25:15'),
(520, NULL, 6, NULL, NULL, NULL, 'Sayed Miha', '1338516698', NULL, 'S.B Layer Farm, Dorjikul', NULL, NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-11 00:31:04', '2025-11-11 04:17:01'),
(521, NULL, 6, NULL, NULL, NULL, 'Latif Miha', '1758548723', NULL, 'S.B Layer Farm, Dorjikul', NULL, NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-11 00:32:03', '2025-11-11 04:16:29'),
(522, NULL, 2, NULL, NULL, NULL, 'Malak Miha', NULL, NULL, NULL, '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-11 23:35:45', '2025-11-11 23:35:45'),
(523, NULL, 2, NULL, NULL, NULL, 'Asian Hardwear', NULL, NULL, NULL, '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-12 00:51:20', '2025-11-12 00:51:20'),
(524, NULL, 1, NULL, NULL, 0, 'Abdul Hauque Z', NULL, NULL, 'Zamburacora', '290', '37', 5, 2598, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-12 03:40:13', '2025-11-12 03:40:13'),
(525, NULL, 3, NULL, NULL, NULL, 'Habib Poultry CBF', NULL, NULL, NULL, '286', '37', 5, 2555, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-14 06:34:41', '2025-11-14 06:34:41'),
(526, NULL, 1, NULL, NULL, NULL, 'Koushik Da Customar', NULL, NULL, NULL, '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-15 23:55:03', '2025-11-15 23:55:03'),
(527, NULL, 2, NULL, NULL, NULL, 'Koushik Da Supplir', NULL, NULL, NULL, '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-15 23:56:29', '2025-11-15 23:56:29'),
(528, NULL, 1, NULL, NULL, NULL, 'Mohammodi PF Customar', NULL, NULL, NULL, '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-15 23:57:26', '2025-11-15 23:57:26'),
(529, NULL, 2, NULL, NULL, NULL, 'Mohammodi PF Supplir', NULL, NULL, NULL, '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-15 23:58:49', '2025-11-15 23:58:49'),
(530, NULL, 2, NULL, NULL, NULL, 'S M Bushi', NULL, NULL, NULL, '290', '37', 5, 2595, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-16 00:08:20', '2025-11-16 00:08:20'),
(531, NULL, 1, NULL, NULL, NULL, 'Pervaz PF C', NULL, NULL, NULL, '286', '37', 5, 2555, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-16 05:33:43', '2025-11-16 05:36:33'),
(532, NULL, 3, NULL, NULL, NULL, 'Ranu PF CBF', NULL, NULL, NULL, '286', '37', 5, 2555, NULL, NULL, NULL, NULL, NULL, 2, 2, 1, '2025-11-16 06:10:33', '2025-11-16 06:10:33');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `party_types`
--

INSERT INTO `party_types` (`id`, `party_type_title`, `created_by_id`, `updated_by_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Customer', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(2, 'Supplier', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(3, 'Khamari', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(4, 'Investor', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(5, 'Lender', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(6, 'Employe', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `submodule_id`, `created_at`, `updated_at`) VALUES
(5, 'purchase_add', 'web', 1, '2025-09-10 01:29:05', '2025-09-10 01:29:05'),
(6, 'purchase_edit', 'web', 1, '2025-09-10 01:29:18', '2025-09-10 01:29:18'),
(7, 'purchase_delete', 'web', 1, '2025-09-10 01:29:25', '2025-09-10 01:29:25'),
(8, 'purchase_view', 'web', 1, '2025-09-10 01:29:33', '2025-09-10 01:29:33'),
(9, 'purchase_inv-add', 'web', 1, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(10, 'purchase_inv-edit', 'web', 1, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(11, 'purchase_inv-delete', 'web', 1, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(12, 'purchase_inv-view', 'web', 1, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(13, 'basic-setup-add', 'web', 2, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(14, 'basic-setup-edit', 'web', 2, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(15, 'basic-setup-delete', 'web', 2, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(16, 'basic-setup-view', 'web', 2, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(17, 'currency-add', 'web', 3, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(18, 'currency-edit', 'web', 3, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(19, 'currency-delete', 'web', 3, '2025-09-10 04:47:47', '2025-09-10 04:47:47'),
(20, 'currency-view', 'web', 3, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(21, 'date-add', 'web', 4, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(22, 'date-edit', 'web', 4, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(23, 'date-delete', 'web', 4, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(24, 'date-view', 'web', 4, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(25, 'language-add', 'web', 5, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(26, 'language-edit', 'web', 5, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(27, 'language-delete', 'web', 5, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(28, 'language-view', 'web', 5, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(29, 'manufacture-add', 'web', 6, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(30, 'manufacture-edit', 'web', 6, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(31, 'manufacture-delete', 'web', 6, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(32, 'manufacture-view', 'web', 6, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(33, 'unit-add', 'web', 7, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(34, 'unit-edit', 'web', 7, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(35, 'unit-delete', 'web', 7, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(36, 'unit-view', 'web', 7, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(37, 'product-add', 'web', 8, '2025-09-10 04:47:48', '2025-09-10 04:47:48'),
(38, 'product-edit', 'web', 8, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(39, 'product-delete', 'web', 8, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(40, 'product-view', 'web', 8, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(41, 'product-type-add', 'web', 9, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(42, 'product-type-edit', 'web', 9, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(43, 'product-type-delete', 'web', 9, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(44, 'product-type-view', 'web', 9, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(45, 'party-type-add', 'web', 10, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(46, 'party-type-edit', 'web', 10, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(47, 'party-type-delete', 'web', 10, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(48, 'party-type-view', 'web', 10, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(49, 'party-add', 'web', 11, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(50, 'party-edit', 'web', 11, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(51, 'party-delete', 'web', 11, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(52, 'party-view', 'web', 11, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(53, 'purchase-invoice-add', 'web', 12, '2025-09-10 04:47:49', '2025-09-10 04:47:49'),
(54, 'purchase-invoice-edit', 'web', 12, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(55, 'purchase-invoice-delete', 'web', 12, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(56, 'purchase-invoice-view', 'web', 12, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(57, 'purchase-return-add', 'web', 13, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(58, 'purchase-return-edit', 'web', 13, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(59, 'purchase-return-delete', 'web', 13, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(60, 'purchase-return-view', 'web', 13, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(61, 'due-payment-add', 'web', 14, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(62, 'due-payment-edit', 'web', 14, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(63, 'due-payment-delete', 'web', 14, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(64, 'due-payment-view', 'web', 14, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(65, 'sale-invoice-add', 'web', 15, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(66, 'sale-invoice-edit', 'web', 15, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(67, 'sale-invoice-delete', 'web', 15, '2025-09-10 04:47:50', '2025-09-10 04:47:50'),
(68, 'sale-invoice-view', 'web', 15, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(69, 'sale-return-add', 'web', 16, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(70, 'sale-return-edit', 'web', 16, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(71, 'sale-return-delete', 'web', 16, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(72, 'sale-return-view', 'web', 16, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(73, 'due-collection-add', 'web', 17, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(74, 'due-collection-edit', 'web', 17, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(75, 'due-collection-delete', 'web', 17, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(76, 'due-collection-view', 'web', 17, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(77, 'income-add', 'web', 18, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(78, 'income-edit', 'web', 18, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(79, 'income-delete', 'web', 18, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(80, 'income-view', 'web', 18, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(81, 'income-payment-add', 'web', 19, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(82, 'income-payment-edit', 'web', 19, '2025-09-10 04:47:51', '2025-09-10 04:47:51'),
(83, 'income-payment-delete', 'web', 19, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(84, 'income-payment-view', 'web', 19, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(85, 'expense-add', 'web', 20, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(86, 'expense-edit', 'web', 20, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(87, 'expense-delete', 'web', 20, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(88, 'expense-view', 'web', 20, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(89, 'expense-payment-add', 'web', 21, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(90, 'expense-payment-edit', 'web', 21, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(91, 'expense-payment-delete', 'web', 21, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(92, 'expense-payment-view', 'web', 21, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(93, 'damage-add', 'web', 22, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(94, 'damage-edit', 'web', 22, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(95, 'damage-delete', 'web', 22, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(96, 'damage-view', 'web', 22, '2025-09-10 04:47:52', '2025-09-10 04:47:52'),
(97, 'user-add', 'web', 23, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(98, 'user-edit', 'web', 23, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(99, 'user-delete', 'web', 23, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(100, 'user-view', 'web', 23, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(101, 'head-add', 'web', 24, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(102, 'head-edit', 'web', 24, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(103, 'head-delete', 'web', 24, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(104, 'head-view', 'web', 24, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(105, 'cash-account-add', 'web', 25, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(106, 'cash-account-edit', 'web', 25, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(107, 'cash-account-delete', 'web', 25, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(108, 'cash-account-view', 'web', 25, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(109, 'cash-book-add', 'web', 26, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(110, 'cash-book-edit', 'web', 26, '2025-09-10 04:47:53', '2025-09-10 04:47:53'),
(111, 'cash-book-delete', 'web', 26, '2025-09-10 04:47:54', '2025-09-10 04:47:54'),
(112, 'cash-book-view', 'web', 26, '2025-09-10 04:47:54', '2025-09-10 04:47:54'),
(113, 'bank-add', 'web', 27, '2025-09-10 04:47:54', '2025-09-10 04:47:54'),
(114, 'bank-edit', 'web', 27, '2025-09-10 04:47:54', '2025-09-10 04:47:54'),
(115, 'bank-delete', 'web', 27, '2025-09-10 04:47:54', '2025-09-10 04:47:54'),
(116, 'bank-view', 'web', 27, '2025-09-10 04:47:54', '2025-09-10 04:47:54'),
(117, 'bank-account-add', 'web', 28, '2025-09-10 04:47:54', '2025-09-10 04:47:54'),
(118, 'bank-account-edit', 'web', 28, '2025-09-10 04:47:54', '2025-09-10 04:47:54'),
(119, 'bank-account-delete', 'web', 28, '2025-09-10 04:47:54', '2025-09-10 04:47:54'),
(120, 'bank-account-view', 'web', 28, '2025-09-10 04:47:54', '2025-09-10 04:47:54'),
(121, 'bank-book-add', 'web', 29, '2025-09-10 04:47:55', '2025-09-10 04:47:55'),
(122, 'bank-book-edit', 'web', 29, '2025-09-10 04:47:55', '2025-09-10 04:47:55'),
(123, 'bank-book-delete', 'web', 29, '2025-09-10 04:47:55', '2025-09-10 04:47:55'),
(124, 'bank-book-view', 'web', 29, '2025-09-10 04:47:55', '2025-09-10 04:47:55'),
(125, 'journal-add', 'web', 30, '2025-09-10 04:47:55', '2025-09-10 04:47:55'),
(126, 'journal-edit', 'web', 30, '2025-09-10 04:47:55', '2025-09-10 04:47:55'),
(127, 'journal-delete', 'web', 30, '2025-09-10 04:47:55', '2025-09-10 04:47:55'),
(128, 'journal-view', 'web', 30, '2025-09-10 04:47:55', '2025-09-10 04:47:55'),
(129, 'trial-balance-add', 'web', 31, '2025-09-10 04:47:55', '2025-09-10 04:47:55'),
(130, 'trial-balance-edit', 'web', 31, '2025-09-10 04:47:55', '2025-09-10 04:47:55'),
(131, 'trial-balance-delete', 'web', 31, '2025-09-10 04:47:56', '2025-09-10 04:47:56'),
(132, 'trial-balance-view', 'web', 31, '2025-09-10 04:47:56', '2025-09-10 04:47:56'),
(133, 'cash-flow-add', 'web', 32, '2025-09-10 04:47:56', '2025-09-10 04:47:56'),
(134, 'cash-flow-edit', 'web', 32, '2025-09-10 04:47:56', '2025-09-10 04:47:56'),
(135, 'cash-flow-delete', 'web', 32, '2025-09-10 04:47:56', '2025-09-10 04:47:56'),
(136, 'cash-flow-view', 'web', 32, '2025-09-10 04:47:56', '2025-09-10 04:47:56'),
(137, 'profit-loss-statement-add', 'web', 33, '2025-09-10 04:47:56', '2025-09-10 04:47:56'),
(138, 'profit-loss-statement-edit', 'web', 33, '2025-09-10 04:47:56', '2025-09-10 04:47:56'),
(139, 'profit-loss-statement-delete', 'web', 33, '2025-09-10 04:47:57', '2025-09-10 04:47:57'),
(140, 'profit-loss-statement-view', 'web', 33, '2025-09-10 04:47:57', '2025-09-10 04:47:57'),
(141, 'balance-sheet-add', 'web', 34, '2025-09-10 04:47:57', '2025-09-10 04:47:57'),
(142, 'balance-sheet-edit', 'web', 34, '2025-09-10 04:47:57', '2025-09-10 04:47:57'),
(143, 'balance-sheet-delete', 'web', 34, '2025-09-10 04:47:57', '2025-09-10 04:47:57'),
(144, 'balance-sheet-view', 'web', 34, '2025-09-10 04:47:58', '2025-09-10 04:47:58'),
(145, 'shade-add', 'web', 35, '2025-09-10 04:47:58', '2025-09-10 04:47:58'),
(146, 'shade-edit', 'web', 35, '2025-09-10 04:47:58', '2025-09-10 04:47:58'),
(147, 'shade-delete', 'web', 35, '2025-09-10 04:47:58', '2025-09-10 04:47:58'),
(148, 'shade-view', 'web', 35, '2025-09-10 04:47:58', '2025-09-10 04:47:58'),
(149, 'shade-equipment-add', 'web', 36, '2025-09-10 04:47:59', '2025-09-10 04:47:59'),
(150, 'shade-equipment-edit', 'web', 36, '2025-09-10 04:47:59', '2025-09-10 04:47:59'),
(151, 'shade-equipment-delete', 'web', 36, '2025-09-10 04:47:59', '2025-09-10 04:47:59'),
(152, 'shade-equipment-view', 'web', 36, '2025-09-10 04:47:59', '2025-09-10 04:47:59'),
(153, 'field-officer-add', 'web', 37, '2025-09-10 04:48:00', '2025-09-10 04:48:00'),
(154, 'field-officer-edit', 'web', 37, '2025-09-10 04:48:00', '2025-09-10 04:48:00'),
(155, 'field-officer-delete', 'web', 37, '2025-09-10 04:48:00', '2025-09-10 04:48:00'),
(156, 'field-officer-view', 'web', 37, '2025-09-10 04:48:00', '2025-09-10 04:48:00'),
(157, 'batch-add', 'web', 38, '2025-09-10 04:48:00', '2025-09-10 04:48:00'),
(158, 'batch-edit', 'web', 38, '2025-09-10 04:48:00', '2025-09-10 04:48:00'),
(159, 'batch-delete', 'web', 38, '2025-09-10 04:48:01', '2025-09-10 04:48:01'),
(160, 'batch-view', 'web', 38, '2025-09-10 04:48:01', '2025-09-10 04:48:01'),
(161, 'employee-add', 'web', 39, '2025-09-10 04:48:01', '2025-09-10 04:48:01'),
(162, 'employee-edit', 'web', 39, '2025-09-10 04:48:01', '2025-09-10 04:48:01'),
(163, 'employee-delete', 'web', 39, '2025-09-10 04:48:01', '2025-09-10 04:48:01'),
(164, 'employee-view', 'web', 39, '2025-09-10 04:48:01', '2025-09-10 04:48:01'),
(165, 'designation-add', 'web', 40, '2025-09-10 04:48:01', '2025-09-10 04:48:01'),
(166, 'designation-edit', 'web', 40, '2025-09-10 04:48:02', '2025-09-10 04:48:02'),
(167, 'designation-delete', 'web', 40, '2025-09-10 04:48:02', '2025-09-10 04:48:02'),
(168, 'designation-view', 'web', 40, '2025-09-10 04:48:02', '2025-09-10 04:48:02'),
(169, 'salary-advance-add', 'web', 41, '2025-09-10 04:48:02', '2025-09-10 04:48:02'),
(170, 'salary-advance-edit', 'web', 41, '2025-09-10 04:48:02', '2025-09-10 04:48:02'),
(171, 'salary-advance-delete', 'web', 41, '2025-09-10 04:48:03', '2025-09-10 04:48:03'),
(172, 'salary-advance-view', 'web', 41, '2025-09-10 04:48:03', '2025-09-10 04:48:03'),
(173, 'salary-monthly-add', 'web', 42, '2025-09-10 04:48:03', '2025-09-10 04:48:03'),
(174, 'salary-monthly-edit', 'web', 42, '2025-09-10 04:48:03', '2025-09-10 04:48:03'),
(175, 'salary-monthly-delete', 'web', 42, '2025-09-10 04:48:04', '2025-09-10 04:48:04'),
(176, 'salary-monthly-view', 'web', 42, '2025-09-10 04:48:04', '2025-09-10 04:48:04'),
(177, 'attendance-type-add', 'web', 43, '2025-09-10 04:48:04', '2025-09-10 04:48:04'),
(178, 'attendance-type-edit', 'web', 43, '2025-09-10 04:48:04', '2025-09-10 04:48:04'),
(179, 'attendance-type-delete', 'web', 43, '2025-09-10 04:48:04', '2025-09-10 04:48:04'),
(180, 'attendance-type-view', 'web', 43, '2025-09-10 04:48:04', '2025-09-10 04:48:04'),
(181, 'daily-attendance-add', 'web', 44, '2025-09-10 04:48:04', '2025-09-10 04:48:04'),
(182, 'daily-attendance-edit', 'web', 44, '2025-09-10 04:48:05', '2025-09-10 04:48:05'),
(183, 'daily-attendance-delete', 'web', 44, '2025-09-10 04:48:05', '2025-09-10 04:48:05'),
(184, 'daily-attendance-view', 'web', 44, '2025-09-10 04:48:05', '2025-09-10 04:48:05'),
(185, 'store-add', 'web', 45, '2025-09-10 04:48:05', '2025-09-10 04:48:05'),
(186, 'store-edit', 'web', 45, '2025-09-10 04:48:05', '2025-09-10 04:48:05'),
(187, 'store-delete', 'web', 45, '2025-09-10 04:48:05', '2025-09-10 04:48:05'),
(188, 'store-view', 'web', 45, '2025-09-10 04:48:06', '2025-09-10 04:48:06'),
(189, 'store-log-add', 'web', 46, '2025-09-10 04:48:06', '2025-09-10 04:48:06'),
(190, 'store-log-edit', 'web', 46, '2025-09-10 04:48:06', '2025-09-10 04:48:06'),
(191, 'store-log-delete', 'web', 46, '2025-09-10 04:48:06', '2025-09-10 04:48:06'),
(192, 'store-log-view', 'web', 46, '2025-09-10 04:48:06', '2025-09-10 04:48:06'),
(193, 'shade-store-add', 'web', 47, '2025-09-10 04:48:06', '2025-09-10 04:48:06'),
(194, 'shade-store-edit', 'web', 47, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(195, 'shade-store-delete', 'web', 47, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(196, 'shade-store-view', 'web', 47, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(197, 'shade-store-log-add', 'web', 48, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(198, 'shade-store-log-edit', 'web', 48, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(199, 'shade-store-log-delete', 'web', 48, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(200, 'shade-store-log-view', 'web', 48, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(201, 'investment-add', 'web', 49, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(202, 'investment-edit', 'web', 49, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(203, 'investment-delete', 'web', 49, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(204, 'investment-view', 'web', 49, '2025-09-10 04:48:07', '2025-09-10 04:48:07'),
(205, 'fixed-asset-type-add', 'web', 50, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(206, 'fixed-asset-type-edit', 'web', 50, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(207, 'fixed-asset-type-delete', 'web', 50, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(208, 'fixed-asset-type-view', 'web', 50, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(209, 'fixed-asset-invoice-add', 'web', 51, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(210, 'fixed-asset-invoice-edit', 'web', 51, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(211, 'fixed-asset-invoice-delete', 'web', 51, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(212, 'fixed-asset-invoice-view', 'web', 51, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(213, 'fixed-asset-list-add', 'web', 52, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(214, 'fixed-asset-list-edit', 'web', 52, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(215, 'fixed-asset-list-delete', 'web', 52, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(216, 'fixed-asset-list-view', 'web', 52, '2025-09-10 04:48:08', '2025-09-10 04:48:08'),
(217, 'loan-add', 'web', 53, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(218, 'loan-edit', 'web', 53, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(219, 'loan-delete', 'web', 53, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(220, 'loan-view', 'web', 53, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(221, 'loan-payment-add', 'web', 54, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(222, 'loan-payment-edit', 'web', 54, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(223, 'loan-payment-delete', 'web', 54, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(224, 'loan-payment-view', 'web', 54, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(225, 'medicine-report-add', 'web', 55, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(226, 'medicine-report-edit', 'web', 55, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(227, 'medicine-report-delete', 'web', 55, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(228, 'medicine-report-view', 'web', 55, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(229, 'feed-report-parameter-add', 'web', 56, '2025-09-10 04:48:09', '2025-09-10 04:48:09'),
(230, 'feed-report-parameter-edit', 'web', 56, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(231, 'feed-report-parameter-delete', 'web', 56, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(232, 'feed-report-parameter-view', 'web', 56, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(233, 'feed-report-collection-add', 'web', 57, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(234, 'feed-report-collection-edit', 'web', 57, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(235, 'feed-report-collection-delete', 'web', 57, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(236, 'feed-report-collection-view', 'web', 57, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(237, 'feed-report-add', 'web', 58, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(238, 'feed-report-edit', 'web', 58, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(239, 'feed-report-delete', 'web', 58, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(240, 'feed-report-view', 'web', 58, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(241, 'stock-report-add', 'web', 59, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(242, 'stock-report-edit', 'web', 59, '2025-09-10 04:48:10', '2025-09-10 04:48:10'),
(243, 'stock-report-delete', 'web', 59, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(244, 'stock-report-view', 'web', 59, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(245, 'batch-costing-sheet-add', 'web', 60, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(246, 'batch-costing-sheet-edit', 'web', 60, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(247, 'batch-costing-sheet-delete', 'web', 60, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(248, 'batch-costing-sheet-view', 'web', 60, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(249, 'gross-profit-add', 'web', 61, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(250, 'gross-profit-edit', 'web', 61, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(251, 'gross-profit-delete', 'web', 61, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(252, 'gross-profit-view', 'web', 61, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(253, 'day-book-add', 'web', 62, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(254, 'day-book-edit', 'web', 62, '2025-09-10 04:48:11', '2025-09-10 04:48:11'),
(255, 'day-book-delete', 'web', 62, '2025-09-10 04:48:12', '2025-09-10 04:48:12'),
(256, 'day-book-view', 'web', 62, '2025-09-10 04:48:12', '2025-09-10 04:48:12'),
(257, 'harvest-add', 'web', 63, '2025-09-10 04:48:12', '2025-09-10 04:48:12'),
(258, 'egg-collection-edit', 'web', 63, '2025-09-10 04:48:12', '2025-09-10 04:48:12'),
(259, 'egg-collection-delete', 'web', 63, '2025-09-10 04:48:12', '2025-09-10 04:48:12'),
(260, 'egg-collection-view', 'web', 63, '2025-09-10 04:48:12', '2025-09-10 04:48:12'),
(261, 'harvest-product-sale-add', 'web', 64, '2025-09-10 04:48:12', '2025-09-10 04:48:12'),
(262, 'harvest-product-sale-edit', 'web', 64, '2025-09-10 04:48:12', '2025-09-10 04:48:12'),
(263, 'harvest-product-sale-delete', 'web', 64, '2025-09-10 04:48:12', '2025-09-10 04:48:12'),
(264, 'harvest-product-sale-view', 'web', 64, '2025-09-10 04:48:12', '2025-09-10 04:48:12'),
(265, 'cc', 'web', 64, '2025-09-10 05:30:45', '2025-09-10 05:30:45');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `print_setups`
--

INSERT INTO `print_setups` (`id`, `header_type`, `title`, `subtitle`, `brief`, `logo`, `header_banner`, `footer_type`, `show_date`, `show_time`, `show_page_number`, `show_printed_by`, `org_mail`, `org_phone`, `org_website`, `org_address`, `footer_banner`, `watermark_type`, `watermark_text`, `watermark_image`, `white_print`, `created_at`, `updated_at`) VALUES
(1, 'Image', 'demo title', 'demo subtitle', 'demo brief', 'print-assets/m95UzQp9rfpJ9HZhFBBsi2qGCANPJ7wAF18BcVYg.jpg', 'print-assets/cjrgDXOGZC9T5H7hOCqH4EdJ3rpPWDaVMQG2rktR.jpg', 'Image', 0, 0, 0, 0, 'demos@gmail.com', '01755720974', 'https://dev.poultry.crm.itlab.solutions', 'sreemangal', 'print-assets/S4bLPeAiEFXS1PBi20hvVAPELwIhapoj4IB6ASaT.jpg', NULL, NULL, 'print-assets/5gy3sskRL9GvSM8z8UmlxAR7F611npiI39TXKPay.jpg', 0, '2025-09-13 22:03:59', '2025-09-13 22:06:49');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_manuf_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `branch_id`, `product_type_id`, `product_manuf_id`, `brand_id`, `product_unit_id`, `product_name`, `product_detail`, `product_weight`, `product_color`, `product_warranty`, `product_warranty_duration`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 2, NULL, NULL, 3, 'Medicine', NULL, NULL, NULL, 0, NULL, 25, NULL, 1, '2025-11-11 00:19:36', '2025-11-11 00:19:36'),
(2, NULL, 5, NULL, NULL, 1, 'Chicks', NULL, NULL, NULL, 0, NULL, 25, 25, 1, '2025-11-11 01:42:49', '2025-11-11 01:43:30'),
(3, NULL, 5, NULL, NULL, 1, 'egg chicks', NULL, NULL, NULL, 0, NULL, 25, 25, 1, '2025-11-11 01:43:16', '2025-11-11 03:07:52'),
(4, NULL, 5, NULL, NULL, NULL, 'Egg', NULL, NULL, NULL, 0, NULL, 25, NULL, 1, '2025-11-11 02:59:24', '2025-11-11 02:59:24'),
(6, NULL, 1, NULL, NULL, 3, 'Demo RRP Feed', NULL, NULL, NULL, 0, NULL, 25, NULL, 1, '2025-11-11 04:25:17', '2025-11-11 04:25:17'),
(7, NULL, 2, NULL, NULL, 1, 'cipromax 100gm', NULL, NULL, NULL, 0, NULL, 25, NULL, 1, '2025-11-12 02:46:03', '2025-11-12 02:46:03');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`id`, `product_category_name`, `product_category_note`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Feed', 'Feed', NULL, NULL, 1, '2025-09-09 12:11:18', '2025-09-09 12:11:18'),
(2, 'Medicine', 'Medicine', NULL, NULL, 1, '2025-09-09 12:11:18', '2025-09-09 12:11:18'),
(3, 'Vaccine', 'Vaccine', NULL, NULL, 1, '2025-09-09 12:11:18', '2025-09-09 12:11:18'),
(4, 'General', 'General', NULL, NULL, 1, '2025-09-09 12:11:18', '2025-09-09 12:11:18'),
(5, 'Harvest', 'Harvest', NULL, NULL, 1, '2025-09-09 12:11:18', '2025-09-09 12:11:18'),
(6, 'Reed Chicks', NULL, 25, NULL, 1, '2025-09-11 02:24:31', '2025-09-11 02:24:31'),
(7, 'boyler chicks', NULL, 25, NULL, 1, '2025-09-12 09:11:01', '2025-09-12 09:11:01'),
(8, 'layer chicks', NULL, 25, 25, 9, '2025-09-12 09:11:22', '2025-09-14 06:39:42'),
(9, 'Feed9', NULL, 25, NULL, 1, '2025-09-15 23:10:48', '2025-09-15 23:10:48'),
(10, 'Chicks', NULL, 25, NULL, 1, '2025-11-07 05:20:12', '2025-11-07 05:20:12');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_invoices`
--

CREATE TABLE `purchase_invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_invoices`
--

INSERT INTO `purchase_invoices` (`id`, `branch_id`, `supplier_id`, `shade_id`, `batch_id`, `purchase_chalan_number`, `purhcase_chalan_date`, `purchase_inv_date`, `purchase_inv_gross_amount`, `purchase_inv_vat_amount`, `purchase_inv_tax_amount`, `purchase_inv_gst_amount`, `purchase_inv_adjustment_up_amount`, `purchase_inv_adjustment_down_amount`, `purchase_inv_discount_percent`, `purchase_inv_discount_amount`, `purchase_inv_neet_amount`, `purchase_inv_paid_amount`, `purchase_inv_due_amount`, `purchase_inv_return_amount`, `note_id`, `created_at`, `updated_at`, `created_by`, `updated_by`, `status`) VALUES
(1, NULL, 1, NULL, NULL, NULL, NULL, '2025-11-17 16:00:00', 90000, 0, 0, 0, 0, 0, 0, 0, 90000, 45000, 45000, 0, NULL, '2025-11-17 02:00:52', '2025-11-17 02:00:52', 24, 24, 1),
(2, NULL, 2, 1, 1, NULL, '2025-11-19 10:07:00', '2025-11-19 10:07:00', 37500, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 37500, NULL, NULL, NULL, NULL, '2025-11-18 20:09:18', '2025-11-18 20:09:18', NULL, NULL, 1),
(3, NULL, 1, NULL, NULL, NULL, NULL, '2025-11-20 09:36:00', 10000, 0, 0, 0, 0, 0, 0, 0, 10000, 10000, 0, 0, NULL, '2025-11-19 19:38:25', '2025-11-19 19:38:25', 24, 24, 1),
(4, NULL, 1, NULL, NULL, NULL, NULL, '2025-11-20 09:38:00', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '2025-11-19 19:39:08', '2025-11-19 19:39:08', 24, 24, 1),
(5, NULL, 1, NULL, NULL, NULL, NULL, '2025-11-20 09:39:00', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '2025-11-19 19:40:23', '2025-11-19 19:40:23', 24, 24, 1);

-- --------------------------------------------------------

--
-- Table structure for table `purchase_invoice_items`
--

CREATE TABLE `purchase_invoice_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_inv_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `purchase_prduct_quantity` int(10) UNSIGNED DEFAULT NULL,
  `meat_weight` float DEFAULT NULL,
  `purchase_price` double DEFAULT NULL,
  `product_mrp` double DEFAULT NULL,
  `product_sale_price` double DEFAULT NULL,
  `product_whole_sale_price` double DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 1 COMMENT '0=inactive | [default]1=active | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_invoice_items`
--

INSERT INTO `purchase_invoice_items` (`id`, `purchase_inv_id`, `product_id`, `purchase_prduct_quantity`, `meat_weight`, `purchase_price`, `product_mrp`, `product_sale_price`, `product_whole_sale_price`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 2000, NULL, 45, 0, 0, 0, 24, 24, 1, '2025-11-17 02:00:52', '2025-11-17 02:00:52'),
(2, 2, 2, 200, 250, 150, 0, 0, 0, 24, 24, 1, '2025-11-18 20:09:18', '2025-11-18 20:09:18'),
(3, 3, 7, 100, NULL, 100, 0, 0, 0, 24, 24, 1, '2025-11-19 19:38:25', '2025-11-19 19:38:25'),
(4, 4, 7, 10, NULL, 0, 0, 0, 0, 24, 24, 1, '2025-11-19 19:39:08', '2025-11-19 19:39:08'),
(5, 5, 7, 5, NULL, 0, 0, 0, 0, 24, 24, 1, '2025-11-19 19:40:23', '2025-11-19 19:40:23');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_invoice_payments`
--

INSERT INTO `purchase_invoice_payments` (`id`, `branch_id`, `purchase_inv_id`, `purchase_inv_payment_date`, `purchase_inv_payment_amount`, `party_id`, `cash_book_id`, `bank_book_id`, `collection_method`, `note_id`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, '2025-11-17 16:00:00', 45000, 1, NULL, NULL, 0, NULL, 24, 24, 1, '2025-11-17 02:00:52', '2025-11-17 02:00:52'),
(2, NULL, 3, '2025-11-20 09:36:00', 10000, 1, NULL, NULL, 0, NULL, 24, 24, 1, '2025-11-19 19:38:25', '2025-11-19 19:38:25');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_returns`
--

CREATE TABLE `purchase_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2025-09-10 00:53:04', '2025-09-17 22:44:31'),
(3, 'Manager', 'web', '2025-09-10 01:02:07', '2025-09-10 01:02:07'),
(4, 'Field officer', 'web', '2025-09-10 05:20:50', '2025-09-10 05:20:50');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(5, 1),
(5, 4),
(6, 1),
(6, 4),
(7, 1),
(7, 4),
(8, 1),
(8, 4),
(9, 1),
(9, 4),
(10, 1),
(10, 4),
(11, 1),
(11, 4),
(12, 1),
(12, 4),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(46, 1),
(47, 1),
(48, 1),
(49, 1),
(50, 1),
(51, 1),
(52, 1),
(53, 1),
(54, 1),
(55, 1),
(56, 1),
(57, 1),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(64, 1),
(65, 1),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(70, 1),
(71, 1),
(72, 1),
(73, 1),
(74, 1),
(75, 1),
(76, 1),
(77, 1),
(78, 1),
(79, 1),
(80, 1),
(81, 1),
(82, 1),
(83, 1),
(84, 1),
(85, 1),
(86, 1),
(87, 1),
(88, 1),
(89, 1),
(90, 1),
(91, 1),
(92, 1),
(93, 1),
(94, 1),
(95, 1),
(96, 1),
(97, 1),
(98, 1),
(99, 1),
(100, 1),
(101, 1),
(102, 1),
(103, 1),
(104, 1),
(105, 1),
(106, 1),
(107, 1),
(108, 1),
(109, 1),
(110, 1),
(111, 1),
(112, 1),
(113, 1),
(114, 1),
(115, 1),
(116, 1),
(117, 1),
(118, 1),
(119, 1),
(120, 1),
(121, 1),
(122, 1),
(123, 1),
(124, 1),
(125, 1),
(126, 1),
(127, 1),
(128, 1),
(129, 1),
(130, 1),
(131, 1),
(132, 1),
(133, 1),
(134, 1),
(135, 1),
(136, 1),
(137, 1),
(138, 1),
(139, 1),
(140, 1),
(141, 1),
(142, 1),
(143, 1),
(144, 1),
(145, 1),
(146, 1),
(147, 1),
(148, 1),
(149, 1),
(150, 1),
(151, 1),
(152, 1),
(153, 1),
(154, 1),
(155, 1),
(156, 1),
(157, 1),
(158, 1),
(159, 1),
(160, 1),
(161, 1),
(162, 1),
(163, 1),
(164, 1),
(165, 1),
(166, 1),
(167, 1),
(168, 1),
(169, 1),
(170, 1),
(171, 1),
(172, 1),
(173, 1),
(174, 1),
(175, 1),
(176, 1),
(177, 1),
(178, 1),
(179, 1),
(180, 1),
(181, 1),
(182, 1),
(183, 1),
(184, 1),
(185, 1),
(186, 1),
(187, 1),
(188, 1),
(189, 1),
(190, 1),
(191, 1),
(192, 1),
(193, 1),
(194, 1),
(195, 1),
(196, 1),
(197, 1),
(198, 1),
(199, 1),
(200, 1),
(201, 1),
(202, 1),
(203, 1),
(204, 1),
(205, 1),
(206, 1),
(207, 1),
(208, 1),
(209, 1),
(210, 1),
(211, 1),
(212, 1),
(213, 1),
(214, 1),
(215, 1),
(216, 1),
(217, 1),
(218, 1),
(219, 1),
(220, 1),
(221, 1),
(222, 1),
(223, 1),
(224, 1),
(225, 1),
(226, 1),
(227, 1),
(228, 1),
(229, 1),
(230, 1),
(231, 1),
(232, 1),
(233, 1),
(234, 1),
(235, 1),
(236, 1),
(237, 1),
(238, 1),
(239, 1),
(240, 1),
(241, 1),
(242, 1),
(243, 1),
(244, 1),
(245, 1),
(246, 1),
(247, 1),
(248, 1),
(249, 1),
(250, 1),
(251, 1),
(252, 1),
(253, 1),
(254, 1),
(255, 1),
(256, 1),
(257, 1),
(258, 1),
(259, 1),
(260, 1),
(261, 1),
(262, 1),
(263, 1),
(264, 1),
(265, 1);

-- --------------------------------------------------------

--
-- Table structure for table `salary_pay_advances`
--

CREATE TABLE `salary_pay_advances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `sal_pay_advance_amount` double NOT NULL DEFAULT 0,
  `number_of_month_payment` double NOT NULL,
  `sal_pay_advance_note` varchar(256) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `salary_pay_advances`
--

INSERT INTO `salary_pay_advances` (`id`, `employee_id`, `date`, `sal_pay_advance_amount`, `number_of_month_payment`, `sal_pay_advance_note`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 272, '2025-11-19 00:00:00', 500, 0, NULL, 1, 24, NULL, '2025-11-18 21:22:07', '2025-11-18 21:22:07'),
(2, 272, '2025-11-19 00:00:00', 500, 0, NULL, 1, 24, NULL, '2025-11-18 21:24:15', '2025-11-18 21:24:15'),
(3, 519, '2025-11-19 00:00:00', 1000, 0, NULL, 1, 24, NULL, '2025-11-18 21:26:46', '2025-11-18 21:26:46');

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
  `salary_pay_note` varchar(256) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_setup_monthlies`
--

CREATE TABLE `salary_setup_monthlies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sal_setup_monthly_for_month` tinyint(4) DEFAULT NULL,
  `sal_setup_monthly_for_year` smallint(6) DEFAULT NULL,
  `sal_setup_monthly_basic` double DEFAULT 0,
  `sal_setup_monthly_medical` double DEFAULT 0,
  `sal_setup_monthly_house_rent` double DEFAULT 0,
  `sal_setup_monthly_transport_allowence` double DEFAULT 0,
  `sal_setup_monthly_dining_allowance` double DEFAULT 0,
  `sal_setup_monthly_attendence_bonus` double DEFAULT 0,
  `sal_setup_monthly_other_pay` double DEFAULT 0,
  `sal_setup_monthly_absent_deduction` double DEFAULT 0,
  `sal_setup_monthly_other_deduction` double DEFAULT 0,
  `sal_setup_monthly_advance_deduction` double DEFAULT 0,
  `salary_pay_pf_deduction` double DEFAULT 0,
  `salary_pay_gratuity_deduction` double DEFAULT 0,
  `sal_setup_monthly_note` varchar(256) DEFAULT NULL,
  `sal_setup_date` datetime NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `salary_setup_monthlies`
--

INSERT INTO `salary_setup_monthlies` (`id`, `employee_id`, `sal_setup_monthly_for_month`, `sal_setup_monthly_for_year`, `sal_setup_monthly_basic`, `sal_setup_monthly_medical`, `sal_setup_monthly_house_rent`, `sal_setup_monthly_transport_allowence`, `sal_setup_monthly_dining_allowance`, `sal_setup_monthly_attendence_bonus`, `sal_setup_monthly_other_pay`, `sal_setup_monthly_absent_deduction`, `sal_setup_monthly_other_deduction`, `sal_setup_monthly_advance_deduction`, `salary_pay_pf_deduction`, `salary_pay_gratuity_deduction`, `sal_setup_monthly_note`, `sal_setup_date`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 268, 11, 2025, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '2025-11-19 05:18:00', 3, 24, 24, '2025-11-18 21:18:29', '2025-11-18 21:18:38'),
(2, 272, 11, 2025, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, '2025-11-19 05:21:00', 1, 24, 24, '2025-11-18 21:21:02', '2025-11-18 21:21:02');

-- --------------------------------------------------------

--
-- Table structure for table `sale_invoices`
--

CREATE TABLE `sale_invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sale_invoices`
--

INSERT INTO `sale_invoices` (`id`, `branch_id`, `party_id`, `shade_id`, `batch_id`, `sale_inv_memo_no`, `sale_inv_quantity`, `sale_inv_date`, `sale_inv_gross_amount`, `sale_inv_discount_percent`, `sale_inv_discount_amount`, `slae_inv_vat_amount`, `slae_inv_gst_amount`, `sale_inv_adjustment_up_amount`, `sale_inv_adjustment_down_amount`, `sale_inv_neet_amount`, `sale_inv_paid_amount`, `sale_inv_due_amount`, `sale_inv_return_amount`, `note_id`, `created_at`, `updated_at`, `created_by`, `updated_by`, `status`) VALUES
(1, NULL, 2, 1, 1, NULL, 0, '2025-11-17 16:01:00', 12000, 0, 0, 0, 0, 0, 0, 12000, 0, 12000, 0, NULL, '2025-11-17 02:02:04', '2025-11-17 02:02:04', 24, 24, 1),
(2, NULL, 298, NULL, NULL, NULL, 0, '2025-11-19 10:07:00', 35000, NULL, NULL, NULL, NULL, NULL, NULL, 35000, 0, NULL, NULL, NULL, '2025-11-18 20:09:18', '2025-11-18 20:09:18', 24, 24, 1),
(3, NULL, 277, NULL, NULL, NULL, 0, '2025-11-19 10:42:00', 2000, 0, 0, 0, 0, 0, 0, 2000, 2000, 0, 0, NULL, '2025-11-18 20:42:56', '2025-11-18 20:42:56', 24, 24, 1),
(4, NULL, 274, NULL, NULL, NULL, 0, '2025-11-19 10:43:00', 1200, 0, 0, 0, 0, 0, 0, 1200, 0, 1200, 0, NULL, '2025-11-18 20:43:34', '2025-11-18 20:43:34', 24, 24, 1),
(5, NULL, 331, NULL, NULL, NULL, 0, '2025-11-20 09:29:00', 200, 0, 0, 0, 0, 0, 0, 200, 0, 200, 0, NULL, '2025-11-19 19:30:23', '2025-11-19 19:30:23', 24, 24, 1),
(6, NULL, 2, 1, 1, NULL, 0, '2025-11-23 10:09:00', 4500, 0, 0, 0, 0, 0, 0, 4500, 0, 4500, 0, NULL, '2025-11-22 20:10:06', '2025-11-22 20:10:06', 24, 24, 1);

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
  `meat_weight` float DEFAULT NULL,
  `sale_inv_item_price` double NOT NULL,
  `sale_inv_item_setup_discount` double NOT NULL,
  `sale_inv_item_sale_discount` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1 COMMENT '0=created | [default] 1=delivered | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sale_invoice_items`
--

INSERT INTO `sale_invoice_items` (`id`, `sale_inv_id`, `product_id`, `product_unit`, `product_quantity`, `meat_weight`, `sale_inv_item_price`, `sale_inv_item_setup_discount`, `sale_inv_item_sale_discount`, `created_at`, `updated_at`, `created_by`, `updated_by`, `status`) VALUES
(1, 1, 2, NULL, 200, NULL, 60, 0, 0, '2025-11-17 02:02:04', '2025-11-17 02:02:04', 24, 24, 1),
(2, 2, 2, 1, 200, 250, 140, 0, 0, '2025-11-18 20:09:18', '2025-11-18 20:09:18', 24, 24, 1),
(3, 3, 2, NULL, 10, NULL, 200, 0, 0, '2025-11-18 20:42:56', '2025-11-18 20:42:56', 24, 24, 1),
(4, 4, 2, NULL, 12, NULL, 100, 0, 0, '2025-11-18 20:43:34', '2025-11-18 20:43:34', 24, 24, 1),
(5, 5, 2, NULL, 2, NULL, 100, 0, 0, '2025-11-19 19:30:23', '2025-11-19 19:30:23', 24, 24, 1),
(6, 6, 2, NULL, 100, NULL, 45, 0, 0, '2025-11-22 20:10:06', '2025-11-22 20:10:06', 24, 24, 1);

-- --------------------------------------------------------

--
-- Table structure for table `sale_invoice_payments`
--

CREATE TABLE `sale_invoice_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sale_inv_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sale_payment_date` datetime NOT NULL,
  `sale_payment_amount` double NOT NULL,
  `sale_discount_amount` float DEFAULT NULL,
  `collection_method` varchar(255) DEFAULT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_book_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bank_book_id` bigint(20) UNSIGNED DEFAULT NULL,
  `note_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED NOT NULL,
  `status` int(11) NOT NULL DEFAULT 1 COMMENT '0=created | [default] 1=approved | 9=deleted'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sale_invoice_payments`
--

INSERT INTO `sale_invoice_payments` (`id`, `branch_id`, `sale_inv_id`, `sale_payment_date`, `sale_payment_amount`, `sale_discount_amount`, `collection_method`, `party_id`, `cash_book_id`, `bank_book_id`, `note_id`, `created_at`, `updated_at`, `created_by`, `updated_by`, `status`) VALUES
(1, NULL, 3, '2025-11-19 10:42:00', 2000, NULL, NULL, 277, NULL, NULL, NULL, '2025-11-18 20:42:56', '2025-11-18 20:42:56', 24, 24, 1);

-- --------------------------------------------------------

--
-- Table structure for table `sale_returns`
--

CREATE TABLE `sale_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sale_inv_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shades`
--

CREATE TABLE `shades` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `khamari_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_name` varchar(155) NOT NULL,
  `shade_address` varchar(227) DEFAULT NULL,
  `active_batch_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shades`
--

INSERT INTO `shades` (`id`, `khamari_id`, `shade_name`, `shade_address`, `active_batch_id`, `shade_upazila_id`, `shade_district_id`, `shade_width`, `shade_length`, `shade_height`, `shade_capacity`, `shade_condition`, `created_at`, `updated_at`, `created_by`, `updated_by`, `status`) VALUES
(1, 2, 'siana shade', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-11-17 01:58:30', '2025-11-17 01:58:30', 24, 24, 1);

-- --------------------------------------------------------

--
-- Table structure for table `shade_equipment`
--

CREATE TABLE `shade_equipment` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shade_equipment_number` varchar(7) NOT NULL,
  `shade_equipment_name` varchar(127) NOT NULL,
  `shade_equipment_add_date` datetime NOT NULL,
  `shade_equipment_warenty` tinyint(4) DEFAULT NULL,
  `shade_equipment_gauranty` tinyint(4) DEFAULT NULL,
  `shade_equipment_expirity_date` datetime DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 2=expire | 9=deleted',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shade_stores`
--

CREATE TABLE `shade_stores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shade_stores`
--

INSERT INTO `shade_stores` (`id`, `branch_id`, `shade_id`, `batch_id`, `product_id`, `note_id`, `shade_minimum_stock_quantity`, `shade_average_buy_price`, `shade_average_sale_price`, `shade_average_mrp`, `shade_average_whole_sale_price`, `shade_last_buy_price`, `shade_last_mrp`, `shade_last_sale_price`, `shade_last_whole_sale_price`, `shade_stock_quantity`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, 1, 2, NULL, 5, 45, 0, 0, 0, 45, 0, 0, 0, 100, 1, NULL, 24, '2025-11-17 02:02:04', '2025-11-22 20:10:06');

-- --------------------------------------------------------

--
-- Table structure for table `shade_store_logs`
--

CREATE TABLE `shade_store_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_type` varchar(55) DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shade_store_logs`
--

INSERT INTO `shade_store_logs` (`id`, `branch_id`, `shade_id`, `batch_id`, `product_id`, `product_type`, `note_id`, `shade_store_log_event_id`, `store_log_reference_id`, `shade_store_log_reference`, `shade_store_log_event`, `shade_average_buy_price`, `shade_product_mrp`, `shade_sale_inv_item_price`, `shade_whole_sale_price`, `shade_store_log_in_quantity`, `shade_store_log_out_quantity`, `status`, `created_at`, `updated_at`, `created_by`, `updated_by`) VALUES
(1, NULL, 1, 1, 2, NULL, NULL, NULL, 1, 'sale_invoice', NULL, 60, 60, 60, 0, 200, 0, 1, '2025-11-17 02:02:04', '2025-11-17 02:02:04', 24, 24),
(2, NULL, 1, 1, 2, NULL, NULL, NULL, 1, 'harvest_sale', NULL, NULL, 140, 140, NULL, 0, 200, 2, '2025-11-18 20:09:18', '2025-11-18 20:09:18', 24, 24),
(3, NULL, 1, 1, 2, NULL, NULL, NULL, 6, 'sale_invoice', NULL, 45, 0, 0, 0, 100, 0, 1, '2025-11-22 20:10:06', '2025-11-22 20:10:06', 24, 24);

-- --------------------------------------------------------

--
-- Table structure for table `stores`
--

CREATE TABLE `stores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stores`
--

INSERT INTO `stores` (`id`, `branch_id`, `shade_id`, `batch_id`, `product_id`, `minimum_stock_quantity`, `average_buy_price`, `average_sale_price`, `average_mrp`, `average_whole_sale_price`, `last_buy_price`, `last_mrp`, `last_sale_price`, `last_whole_sale_price`, `stock_quantity`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, 2, 0, 55.5, 0, 0, 0, 150, 0, 45, 0, 1676, 1, '2025-11-17 02:00:52', '2025-11-22 20:10:06'),
(2, NULL, NULL, NULL, 7, 0, 86.956521739131, 0, 0, 0, 0, 0, 0, 0, 115, 1, '2025-11-19 19:38:25', '2025-11-19 19:40:23');

-- --------------------------------------------------------

--
-- Table structure for table `store_logs`
--

CREATE TABLE `store_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shade_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `store_logs`
--

INSERT INTO `store_logs` (`id`, `branch_id`, `shade_id`, `batch_id`, `product_id`, `store_log_reference`, `store_log_reference_id`, `store_log_event`, `store_log_event_id`, `store_log_in_quantity`, `store_log_out_quantity`, `average_buy_price`, `product_mrp`, `sale_inv_item_price`, `whole_sale_price`, `shade_log_in_quantity`, `shade_log_out_quantity`, `note_id`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, NULL, NULL, 2, 'purchase_invoice', 1, 'create', 1, 2000, 0, 45, 45, 0, 0, NULL, NULL, NULL, 24, 24, 2, '2025-11-17 02:00:52', '2025-11-17 02:00:52'),
(2, NULL, NULL, NULL, 2, 'sale_invoice', 1, 'sale', 1, 0, 200, 45, 45, 60, 0, NULL, NULL, NULL, NULL, NULL, 1, '2025-11-17 02:02:04', '2025-11-17 02:02:04'),
(3, NULL, NULL, NULL, 2, 'purchase_invoice', 2, 'update', 1, 200, 0, 55.5, 150, NULL, NULL, NULL, NULL, NULL, 24, 24, 2, '2025-11-18 20:09:18', '2025-11-18 20:09:18'),
(4, NULL, NULL, NULL, 2, 'sale_invoice', 2, 'sale', 1, 0, 200, 140, 150, 140, NULL, NULL, NULL, NULL, 24, 24, 2, '2025-11-18 20:09:18', '2025-11-18 20:09:18'),
(5, NULL, NULL, NULL, 2, 'sale_invoice', 3, 'sale', 1, 0, 10, 55.5, 150, 200, 0, NULL, NULL, NULL, NULL, NULL, 1, '2025-11-18 20:42:56', '2025-11-18 20:42:56'),
(6, NULL, NULL, NULL, 2, 'sale_invoice', 4, 'sale', 1, 0, 12, 55.5, 150, 100, 0, NULL, NULL, NULL, NULL, NULL, 1, '2025-11-18 20:43:34', '2025-11-18 20:43:34'),
(7, NULL, NULL, NULL, 2, 'sale_invoice', 5, 'sale', 1, 0, 2, 55.5, 150, 100, 0, NULL, NULL, NULL, NULL, NULL, 1, '2025-11-19 19:30:23', '2025-11-19 19:30:23'),
(8, NULL, NULL, NULL, 7, 'purchase_invoice', 3, 'create', 2, 100, 0, 100, 100, 0, 0, NULL, NULL, NULL, 24, 24, 2, '2025-11-19 19:38:25', '2025-11-19 19:38:25'),
(9, NULL, NULL, NULL, 7, 'purchase_invoice', 4, 'update', 2, 10, 0, 90.909090909091, 0, 0, 0, NULL, NULL, NULL, 24, 24, 2, '2025-11-19 19:39:08', '2025-11-19 19:39:08'),
(10, NULL, NULL, NULL, 7, 'purchase_invoice', 5, 'update', 2, 5, 0, 86.956521739131, 0, 0, 0, NULL, NULL, NULL, 24, 24, 2, '2025-11-19 19:40:23', '2025-11-19 19:40:23'),
(11, NULL, NULL, NULL, 2, 'sale_invoice', 6, 'sale', 1, 0, 100, 55.5, 150, 45, 0, NULL, NULL, NULL, NULL, NULL, 1, '2025-11-22 20:10:06', '2025-11-22 20:10:06');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tenants`
--

CREATE TABLE `tenants` (
  `id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `timezones`
--

INSERT INTO `timezones` (`id`, `name`, `value`, `status`, `created_at`, `updated_at`) VALUES
(1, 'UTC', 'UTC', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(2, 'Asia/Dhaka', 'Asia/Dhaka', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(3, 'America/New_York', 'America/New_York', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(4, 'Europe/London', 'Europe/London', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(5, 'Asia/Tokyo', 'Asia/Tokyo', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(6, 'Australia/Sydney', 'Australia/Sydney', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(7, 'America/Los_Angeles', 'America/Los_Angeles', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(8, 'Asia/Dubai', 'Asia/Dubai', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(9, 'Europe/Paris', 'Europe/Paris', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(10, 'Asia/Kolkata', 'Asia/Kolkata', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(11, 'Africa/Nairobi', 'Africa/Nairobi', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(12, 'America/Sao_Paulo', 'America/Sao_Paulo', 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17');

-- --------------------------------------------------------

--
-- Table structure for table `transportation_cost_setups`
--

CREATE TABLE `transportation_cost_setups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `vehicle_type` varchar(255) NOT NULL,
  `rate` decimal(12,2) NOT NULL DEFAULT 0.00,
  `milage` decimal(12,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `billing_date` date DEFAULT NULL,
  `note` text DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `unions`
--

INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(1, 1, 'Subil', 'সুবিল', 'subilup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(2, 1, 'North Gunaighor', 'উত্তর গুনাইঘর', 'gunaighornorthup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(3, 1, 'South Gunaighor', 'দক্ষিণ গুনাইঘর', 'gunaighorsouth.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(4, 1, 'Boroshalghor', 'বড়শালঘর', 'boroshalghorup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(5, 1, 'Rajameher', 'রাজামেহার', 'rajameherup.comila.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(6, 1, 'Yousufpur', 'ইউসুফপুর', 'yousufpurup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(7, 1, 'Rasulpur', 'রসুলপুর', 'rasulpurup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(8, 1, 'Fatehabad', 'ফতেহাবাদ', 'fatehabadup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(9, 1, 'Elahabad', 'এলাহাবাদ', 'elahabadup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(10, 1, 'Jafargonj', 'জাফরগঞ্জ', 'jafargonjup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(11, 1, 'Dhampti', 'ধামতী', 'dhamptiup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(12, 1, 'Mohanpur', 'মোহনপুর', 'mohanpurup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(13, 1, 'Vani', 'ভানী', 'vaniup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(14, 1, 'Barkamta', 'বরকামতা', 'barkamtaup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(15, 1, 'Sultanpur', 'সুলতানপুর', 'sultanpurup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(16, 2, 'Aganagar', 'আগানগর', 'aganagarup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(17, 2, 'Bhabanipur', 'ভবানীপুর', 'bhabanipurup.comilla.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(18, 2, 'North Khoshbas', 'উত্তর খোশবাস', 'khoshbasnorthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(19, 2, 'South Khoshbas', 'দক্ষিন খোশবাস', 'khoshbassouthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(20, 2, 'Jhalam', 'ঝলম', 'jhalamup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(21, 2, 'Chitodda', 'চিতড্ডা', 'chitoddaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(22, 2, 'North Shilmuri', 'উত্তর শিলমুড়ি', 'shilmurinorthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(23, 2, 'South Shilmuri', 'দক্ষিন শিলমুড়ি', 'shilmurisouthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(24, 2, 'Galimpur', 'গালিমপুর', 'galimpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(25, 2, 'Shakpur', 'শাকপুর', 'shakpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(26, 2, 'Bhaukshar', 'ভাউকসার', 'bhauksharup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(27, 2, 'Adda', 'আড্ডা', 'addaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(28, 2, 'Adra', 'আদ্রা', 'adraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(29, 2, 'Payalgacha', 'পয়ালগাছা', 'payalgachaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(30, 2, 'Laxmipur', 'লক্ষীপুর', 'laxmipurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(31, 3, 'Shidli', 'শিদলাই', 'shidliup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(32, 3, 'Chandla', 'চান্দলা', 'chandlaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(33, 3, 'Shashidal', 'শশীদল', 'shashidalup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(34, 3, 'Dulalpur', 'দুলালপুর', 'dulalpurup2.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(35, 3, 'Brahmanpara Sadar', 'ব্রাহ্মনপাড়া সদর', 'brahmanparasadarup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(36, 3, 'Shahebabad', 'সাহেবাবাদ', 'shahebabadup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(37, 3, 'Malapara', 'মালাপাড়া', 'malaparaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(38, 3, 'Madhabpur', 'মাধবপুর', 'madhabpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(39, 4, 'Shuhilpur', 'সুহিলপুর', 'shuhilpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(40, 4, 'Bataghashi', 'বাতাঘাসি', 'bataghashiup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(41, 4, 'Joag', 'জোয়াগ', 'joagup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(42, 4, 'Borcarai', 'বরকরই', 'borcaraiup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(43, 4, 'Madhaiya', 'মাধাইয়া', 'madhaiyaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(44, 4, 'Dollai Nowabpur', 'দোল্লাই নবাবপুর', 'dollainowabpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(45, 4, 'Mohichial', 'মহিচাইল', 'mohichialup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(46, 4, 'Gollai', 'গল্লাই', 'gollaiup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(47, 4, 'Keronkhal', 'কেরণখাল', 'keronkhalup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(48, 4, 'Maijkhar', 'মাইজখার', 'maijkharup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(49, 4, 'Etberpur', 'এতবারপুর', 'etberpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(50, 4, 'Barera', 'বাড়েরা', 'bareraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(51, 4, 'Borcoit', 'বরকইট', 'borcoitup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(52, 5, 'Sreepur', 'শ্রীপুর', 'sreepurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(53, 5, 'Kashinagar', 'কাশিনগর', 'kashinagarup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(54, 5, 'Kalikapur', 'কালিকাপুর', 'kalikapurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(55, 5, 'Shuvapur', 'শুভপুর', 'shuvapurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(56, 5, 'Ghulpasha', 'ঘোলপাশা', 'ghulpashaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(57, 5, 'Moonshirhat', 'মুন্সীরহাট', 'moonshirhatup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(58, 5, 'Batisha', 'বাতিসা', 'batishaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(59, 5, 'Kankapait', 'কনকাপৈত', 'kankapaitup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(60, 5, 'Cheora', 'চিওড়া', 'cheoraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(61, 5, 'Jagannatdighi', 'জগন্নাথদিঘী', 'jagannatdighiup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(62, 5, 'Goonabati', 'গুনবতী', 'goonabatiup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(63, 5, 'Alkara', 'আলকরা', 'alkaraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(64, 6, 'Doulotpur', 'দৌলতপুর', 'doulotpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(65, 6, 'Daudkandi', 'দাউদকান্দি', 'daudkandinorthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(66, 6, 'North Eliotgonj', 'উত্তর ইলিয়টগঞ্জ', 'eliotgonjnorthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(67, 6, 'South Eliotgonj', 'দক্ষিন ইলিয়টগঞ্জ', 'eliotgonjsouthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(68, 6, 'Zinglatoli', 'জিংলাতলী', 'zinglatoliup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(69, 6, 'Sundolpur', 'সুন্দলপুর', 'sundolpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(70, 6, 'Gouripur', 'গৌরীপুর', 'gouripurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(71, 6, 'East Mohammadpur', 'পুর্ব মোহাম্মদপুর', 'mohammadpureastup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(72, 6, 'West Mohammadpur', 'পশ্চিম মোহাম্মদপুর', 'mohammadpurwestup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(73, 6, 'Goalmari', 'গোয়ালমারী', 'goalmariup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(74, 6, 'Maruka', 'মারুকা', 'marukaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(75, 6, 'Betessor', 'বিটেশ্বর', 'betessorup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(76, 6, 'Podua', 'পদুয়া', 'poduaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(77, 6, 'West Passgacia', 'পশ্চিম পাচঁগাছিয়া', 'passgaciawestup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(78, 6, 'Baropara', 'বারপাড়া', 'baroparaup2.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(79, 7, 'Mathabanga', 'মাথাভাঙ্গা', 'mathabangaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(80, 7, 'Gagutiea', 'ঘাগুটিয়া', 'gagutieaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(81, 7, 'Asadpur', 'আছাদপুর', 'asadpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(82, 7, 'Chanderchor', 'চান্দেরচর', 'chanderchorup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(83, 7, 'Vashania', 'ভাষানিয়া', 'vashaniaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(84, 7, 'Nilokhi', 'নিলখী', 'nilokhiup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(85, 7, 'Garmora', 'ঘারমোড়া', 'garmoraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(86, 7, 'Joypur', 'জয়পুর', 'joypurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(87, 7, 'Dulalpur', 'দুলালপুর', 'dulalpurup1.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(88, 8, 'Bakoi', 'বাকই', 'bakoiup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(89, 8, 'Mudafargonj', 'মুদাফফর গঞ্জ', 'mudafargonjup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(90, 8, 'Kandirpar', 'কান্দিরপাড়', 'kandirparup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(91, 8, 'Gobindapur', 'গোবিন্দপুর', 'gobindapurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(92, 8, 'Uttarda', 'উত্তরদা', 'uttardaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(93, 8, 'Laksam Purba', 'লাকসাম পুর্ব', 'laksampurbaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(94, 8, 'Azgora', 'আজগরা', 'azgoraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(95, 9, 'Sreekil', 'শ্রীকাইল', 'sreekilup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(96, 9, 'Akubpur', 'আকুবপুর', 'akubpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(97, 9, 'Andicot', 'আন্দিকোট', 'andicotup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(98, 9, 'Purbadair (East)', 'পুর্বধৈইর (পুর্ব)', 'purbadaireastup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(99, 9, 'Purbadair (West)', 'পুর্বধৈইর (পশ্চিম)', 'purbadairwestup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(100, 9, 'Bangara (East)', 'বাঙ্গরা (পূর্ব)', 'bangaraeastup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(101, 9, 'Bangara (West)', 'বাঙ্গরা (পশ্চিম)', 'bangarawestup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(102, 9, 'Chapitala', 'চাপিতলা', 'chapitalaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(103, 9, 'Camalla', 'কামাল্লা', 'camallaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(104, 9, 'Jatrapur', 'যাত্রাপুর', 'jatrapurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(105, 9, 'Ramachandrapur (North)', 'রামচন্দ্রপুর (উত্তর)', 'ramachandrapurnorthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(106, 9, 'Ramachandrapur (South)', 'রামচন্দ্রপুর (দক্ষিন)', 'ramachandrapursouthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(107, 9, 'Muradnagar Sadar', 'মুরাদনগর সদর', 'muradnagarsadarup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(108, 9, 'Nobipur (East)', 'নবীপুর (পুর্ব)', 'nobipureastup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(109, 9, 'Nobipur (West)', 'নবীপুর (পশ্চিম)', 'nobipurwestup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(110, 9, 'Damgar', 'ধামঘর', 'damgarup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(111, 9, 'Jahapur', 'জাহাপুর', 'jahapurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(112, 9, 'Salikandi', 'ছালিয়াকান্দি', 'salikandiup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(113, 9, 'Darura', 'দারোরা', 'daruraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(114, 9, 'Paharpur', 'পাহাড়পুর', 'paharpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(115, 9, 'Babutipara', 'বাবুটিপাড়া', 'babutiparaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(116, 9, 'Tanki', 'টনকী', 'tankiup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(117, 10, 'Bangadda', 'বাঙ্গড্ডা', 'bangadda.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(118, 10, 'Paria', 'পেরিয়া', 'pariaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(119, 10, 'Raykot', 'রায়কোট', 'raykotup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(120, 10, 'Mokara', 'মোকরা', 'mokaraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(121, 10, 'Makrabpur', 'মক্রবপুর', 'makrabpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(122, 10, 'Heshakhal', 'হেসাখাল', 'heshakhalup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(123, 10, 'Adra', 'আদ্রা', 'adraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(124, 10, 'Judda', 'জোড্ডা', 'juddaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(125, 10, 'Dhalua', 'ঢালুয়া', 'dhaluaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(126, 10, 'Doulkha', 'দৌলখাঁড়', 'doulkhaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(127, 10, 'Boxgonj', 'বক্সগঞ্জ', 'boxgonjup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(128, 10, 'Satbaria', 'সাতবাড়ীয়া', 'satbariaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(129, 11, 'Kalirbazer', 'কালীর বাজার', 'kalirbazerup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(130, 11, 'North Durgapur', 'উত্তর দুর্গাপুর', 'durgapurnorthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(131, 11, 'South Durgapur', 'দক্ষিন দুর্গাপুর', 'durgapursouthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(132, 11, 'Amratoli', 'আমড়াতলী', 'amratoliup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(133, 11, 'Panchthubi', 'পাঁচথুবী', 'panchthubiup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(134, 11, 'Jagannatpur', 'জগন্নাথপুর', 'jagannatpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(135, 12, 'Chandanpur', 'চন্দনপুর', 'chandanpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(136, 12, 'Chalibanga', 'চালিভাঙ্গা', 'chalibangaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(137, 12, 'Radanagar', 'রাধানগর', 'radanagarup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(138, 12, 'Manikarchar', 'মানিকারচর', 'manikarcharup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(139, 12, 'Barakanda', 'বড়কান্দা', 'barakandaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(140, 12, 'Govindapur', 'গোবিন্দপুর', 'govindapurup1.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(141, 12, 'Luterchar', 'লুটেরচর', 'lutercharup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(142, 12, 'Vaorkhola', 'ভাওরখোলা', 'vaorkholaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(143, 13, 'Baishgaon', 'বাইশগাঁও', 'baishgaonup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(144, 13, 'Shoroshpur', 'সরসপুর', 'shoroshpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(145, 13, 'Hasnabad', 'হাসনাবাদ', 'hasnabadup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(146, 13, 'Jholam (North)', 'ঝলম (উত্তর)', 'jholamnorthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(147, 13, 'Jholam (South)', 'ঝলম (দক্ষিন)', 'jholamsouthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(148, 13, 'Moishatua', 'মৈশাতুয়া', 'moishatuaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(149, 13, 'Lokkhanpur', 'লক্ষনপুর', 'lokkhanpurup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(150, 13, 'Khela', 'খিলা', 'khelaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(151, 13, 'Uttarhowla', 'উত্তর হাওলা', 'uttarhowlaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(152, 13, 'Natherpetua', 'নাথেরপেটুয়া', 'natherpetuaup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(153, 13, 'Bipulashar', 'বিপুলাসার', 'bipulasharup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(154, 14, 'Chuwara', 'চৌয়ারা', 'chuwaraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(155, 14, 'Baropara', 'বারপাড়া', 'baroparaup1.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(156, 14, 'Jorkanoneast', 'জোড়কানন (পুর্ব)', 'jorkanoneastup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(157, 14, 'Goliara', 'গলিয়ারা', 'goliaraup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(158, 14, 'Jorkanonwest', 'জোড়কানন (পশ্চিম)', 'jorkanonwestup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(159, 14, 'Bagmara (North)', 'বাগমারা (উত্তর)', 'bagmaranorthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(160, 14, 'Bagmara (South)', 'বাগমারা (দক্ষিন)', 'bagmarasouthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(161, 14, 'Bhuloin (North)', 'ভূলইন (উত্তর)', 'bhuloinnorthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(162, 14, 'Bhuloin (South)', 'ভূলইন (দক্ষিন)', 'bhuloinsouthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(163, 14, 'Belgor (North)', 'বেলঘর (উত্তর)', 'belgornorthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(164, 14, 'Belgor (South)', 'বেলঘর (দক্ষিন)', 'belgorsouthup.comilla.gov.bd', '2025-09-15 02:52:29', '2025-09-15 02:52:29'),
(165, 14, 'Perul (North)', 'পেরুল (উত্তর)', 'perulnorthup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(166, 14, 'Perul (South)', 'পেরুল (দক্ষিন)', 'perulsouthup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(167, 14, 'Bijoypur', 'বিজয়পুর', 'bijoypurup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(168, 15, 'Satani', 'সাতানী', 'sataniup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(169, 15, 'Jagatpur', 'জগতপুর', 'jagatpurup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(170, 15, 'Balorampur', 'বলরামপুর', 'balorampurup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(171, 15, 'Karikandi', 'কড়িকান্দি', 'karikandiup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(172, 15, 'Kalakandi', 'কলাকান্দি', 'kalakandiup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(173, 15, 'Vitikandi', 'ভিটিকান্দি', 'vitikandiup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(174, 15, 'Narayandia', 'নারান্দিয়া', 'narayandiaup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(175, 15, 'Zearkandi', 'জিয়ারকান্দি', 'zearkandiup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(176, 15, 'Majidpur', 'মজিদপুর', 'majidpurup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(177, 16, 'Moynamoti', 'ময়নামতি', 'moynamotiup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(178, 16, 'Varella', 'ভারেল্লা', 'varellaup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(179, 16, 'Mokam', 'মোকাম', 'mokamup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(180, 16, 'Burichang Sadar', 'বুড়িচং সদর', 'burichangsadarup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(181, 16, 'Bakshimul', 'বাকশীমূল', 'bakshimulup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(182, 16, 'Pirjatrapur', 'পীরযাত্রাপুর', 'pirjatrapurup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(183, 16, 'Sholonal', 'ষোলনল', 'sholonalup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(184, 16, 'Rajapur', 'রাজাপুর', 'rajapurup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(185, 17, 'Bagmara (North)', 'বাগমারা (উত্তর)', 'bagmaranorthup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(186, 17, 'Bagmara (South)', 'বাগমারা (দক্ষিন)', 'bagmarasouthup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(187, 17, 'Bhuloin (North)', 'ভূলইন (উত্তর)', 'bhuloinnorthup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(188, 17, 'Bhuloin (South)', 'ভূলইন (দক্ষিন)', 'bhuloinsouthup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(189, 17, 'Belgor (North)', 'বেলঘর (উত্তর)', 'belgornorthup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(190, 17, 'Belgor (South)', 'বেলঘর (দক্ষিন)', 'belgorsouthup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(191, 17, 'Perul (North)', 'পেরুল (উত্তর)', 'perulnorthup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(192, 17, 'Perul (South)', 'পেরুল (দক্ষিন)', 'perulsouthup.comilla.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(193, 18, 'Mohamaya', 'মহামায়া', 'mohamayaup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(194, 18, 'Pathannagar', 'পাঠাননগর', 'pathannagarup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(195, 18, 'Subhapur', 'শুভপুর', 'subhapurup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(196, 18, 'Radhanagar', 'রাধানগর', 'radhanagarup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(197, 18, 'Gopal', 'ঘোপাল', 'gopalup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(198, 19, 'Sarishadi', 'শর্শদি', 'sarishadiup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(199, 19, 'Panchgachia', 'পাঁচগাছিয়া', 'panchgachiaup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(200, 19, 'Dhormapur', 'ধর্মপুর', 'dhormapurup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(201, 19, 'Kazirbag', 'কাজিরবাগ', 'kazirbagup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(202, 19, 'Kalidah', 'কালিদহ', 'kalidahup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(203, 19, 'Baligaon', 'বালিগাঁও', 'baligaonup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(204, 19, 'Dholia', 'ধলিয়া', 'dholiaup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(205, 19, 'Lemua', 'লেমুয়া', 'lemuaup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(206, 19, 'Chonua', 'ছনুয়া', 'chonuaup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(207, 19, 'Motobi', 'মোটবী', 'motobiup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(208, 19, 'Fazilpur', 'ফাজিলপুর', 'fazilpurup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(209, 19, 'Forhadnogor', 'ফরহাদনগর', 'forhadnogorup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(210, 20, 'Charmozlishpur', 'চরমজলিশপুর', 'charmozlishpurup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(211, 20, 'Bogadana', 'বগাদানা', 'bogadanaup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(212, 20, 'Motigonj', 'মতিগঞ্জ', 'motigonjup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(213, 20, 'Mongolkandi', 'মঙ্গলকান্দি', 'mongolkandiup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(214, 20, 'Chardorbesh', 'চরদরবেশ', 'chardorbeshup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(215, 20, 'Chorchandia', 'চরচান্দিয়া', 'chorchandiaup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(216, 20, 'Sonagazi', 'সোনাগাজী', 'sonagaziup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(217, 20, 'Amirabad', 'আমিরাবাদ', 'amirabadup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(218, 20, 'Nababpur', 'নবাবপুর', 'nababpurup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(219, 21, 'Fulgazi', 'ফুলগাজী', 'fulgaziup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(220, 21, 'Munshirhat', 'মুন্সিরহাট', 'munshirhatup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(221, 21, 'Dorbarpur', 'দরবারপুর', 'dorbarpurup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(222, 21, 'Anandopur', 'আনন্দপুর', 'anandopurup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(223, 21, 'Amzadhat', 'আমজাদহাট', 'amzadhatup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(224, 21, 'Gmhat', 'জি,এম, হাট', 'gmhatup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(225, 22, 'Mizanagar', 'মির্জানগর', 'mizanagarup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(226, 22, 'Ctholia', 'চিথলিয়া', 'ctholiaup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(227, 22, 'Boxmahmmud', 'বক্সমাহমুদ', 'boxmahmmudup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(228, 23, 'Sindurpur', 'সিন্দুরপুর', 'sindurpurup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(229, 23, 'Rajapur', 'রাজাপুর', 'rajapurup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(230, 23, 'Purbachandrapur', 'পূর্বচন্দ্রপুর', 'purbachandrapurup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(231, 23, 'Ramnagar', 'রামনগর', 'ramnagarup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(232, 23, 'Yeakubpur', 'ইয়াকুবপুর', 'yeakubpur.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(233, 23, 'Daganbhuiyan', 'দাগনভূঞা', 'daganbhuiyanup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(234, 23, 'Matubhuiyan', 'মাতুভূঞা', 'matubhuiyanup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(235, 23, 'Jayloskor', 'জায়লস্কর', 'jayloskorup.feni.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(236, 24, 'Basudeb', 'বাসুদেব', 'basudeb.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(237, 24, 'Machihata', 'মাছিহাতা', 'machihata.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(238, 24, 'Sultanpur', 'সুলতানপুর', 'sultanpur.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(239, 24, 'Ramrail', 'রামরাইল', 'ramrail.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(240, 24, 'Sadekpur', 'সাদেকপুর', 'sadekpur.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(241, 24, 'Talsahar', 'তালশহর', 'talsahar.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(242, 24, 'Natai', 'নাটাই (দক্ষিন)', 'natais.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(243, 24, 'Natai', 'নাটাই (উত্তর)', 'natain.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(244, 24, 'Shuhilpur', 'সুহিলপুর', 'shuhilpur.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(245, 24, 'Bodhal', 'বুধল', 'bodhal.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(246, 24, 'Majlishpur', 'মজলিশপুর', 'majlishpur.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(247, 25, 'Mulagram', 'মূলগ্রাম', 'mulagramup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(248, 25, 'Mehari', 'মেহারী', 'mehariup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(249, 25, 'Badair', 'বাদৈর', 'badairup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(250, 25, 'Kharera', 'খাড়েরা', 'khareraup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(251, 25, 'Benauty', 'বিনাউটি', 'benautyup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(252, 25, 'Gopinathpur', 'গোপীনাথপুর', 'gopinathpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(253, 25, 'Kasbaw', 'কসবা', 'kasbawup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(254, 25, 'Kuti', 'কুটি', 'kutiup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(255, 25, 'Kayempur', 'কাইমপুর', 'kayempurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(256, 25, 'Bayek', 'বায়েক', 'bayekup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(257, 26, 'Chatalpar', 'চাতলপাড়', 'chatalparup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(258, 26, 'Bhalakut', 'ভলাকুট', 'bhalakutup.brahmanbaria.gov.bd ', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(259, 26, 'Kunda', 'কুন্ডা', 'kundaup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(260, 26, 'Goalnagar', 'গোয়ালনগর', 'goalnagarup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(261, 26, 'Nasirnagar', 'নাসিরনগর', 'nasirnagarup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(262, 26, 'Burishwar', 'বুড়িশ্বর', 'burishwarup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(263, 26, 'Fandauk', 'ফান্দাউক', 'fandaukup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(264, 26, 'Goniauk', 'গুনিয়াউক', 'goniaukup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(265, 26, 'Chapartala', 'চাপৈরতলা', 'chapartalaup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(266, 26, 'Dharnondol', 'ধরমন্ডল', 'dharnondolup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(267, 26, 'Haripur', 'হরিপুর', 'haripurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(268, 26, 'Purbabhag', 'পূর্বভাগ', 'purbabhagup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(269, 26, 'Gokarna', 'গোকর্ণ', 'gokarnaup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(270, 27, 'Auraol', 'অরুয়াইল', 'auraolup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(271, 27, 'Pakshimuul', 'পাকশিমুল', 'pakshimuulup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(272, 27, 'Chunta', 'চুন্টা', 'chuntaup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(273, 27, 'Kalikaccha', 'কালীকচ্ছ', 'kalikacchaup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(274, 27, 'Panishor', 'পানিশ্বর', 'panishorup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(275, 27, 'Sarail', 'সরাইল সদর', 'sarailup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(276, 27, 'Noagoun', 'নোয়াগাঁও', 'noagounup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(277, 27, 'Shahajadapur', 'শাহজাদাপুর', 'shahajadapurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(278, 27, 'Shahbazpur', 'শাহবাজপুর', 'shahbazpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(279, 28, 'Ashuganj', 'আশুগঞ্জ সদর', 'ashuganjup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(280, 28, 'Charchartala', 'চরচারতলা', 'charchartalaup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(281, 28, 'Durgapur', 'দুর্গাপুর', 'durgapurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(282, 28, 'Araishidha', 'আড়াইসিধা', 'araishidhaup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(283, 28, 'Talshaharw', 'তালশহর(পঃ)', 'talshaharwup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(284, 28, 'Sarifpur', 'শরীফপুর', 'sarifpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(285, 28, 'Lalpur', 'লালপুর', 'lalpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(286, 28, 'Tarua', 'তারুয়া', 'taruaup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(287, 29, 'Monionda', 'মনিয়ন্দ', 'moniondaup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(288, 29, 'Dharkhar', 'ধরখার', 'dharkharup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(289, 29, 'Mogra', 'মোগড়া', 'mograup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(290, 29, 'Akhauran', 'আখাউড়া (উঃ)', 'akhauranup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(291, 29, 'Akhauras', 'আখাউড়া (দঃ)', 'akhaurasup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(292, 30, 'Barail', 'বড়াইল', 'barailup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(293, 30, 'Birgaon', 'বীরগাঁও', 'birgaonup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(294, 30, 'Krishnanagar', 'কৃষ্ণনগর', 'krishnanagarup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(295, 30, 'Nathghar', 'নাটঘর', 'nathgharup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(296, 30, 'Biddayakut', 'বিদ্যাকুট', 'biddayakutup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(297, 30, 'Nabinagare', 'নবীনগর (পূর্ব)', 'nabinagareup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(298, 30, 'Nabinagarw', 'নবীনগর(পশ্চিম)', 'nabinagarwup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(299, 30, 'Bitghar', 'বিটঘর', 'bitgharup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(300, 30, 'Shibpur', 'শিবপুর', 'shibpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(301, 30, 'Sreerampur', 'শ্রীরামপুর', 'sreerampurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(302, 30, 'Jinudpur', 'জিনোদপুর', 'jinudpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(303, 30, 'Laurfatehpur', 'লাউরফতেপুর', 'laurfatehpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(304, 30, 'Ibrahimpur', 'ইব্রাহিমপুর', 'ibrahimpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(305, 30, 'Satmura', 'সাতমোড়া', 'satmuraup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(306, 30, 'Shamogram', 'শ্যামগ্রাম', 'shamogramup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(307, 30, 'Rasullabad', 'রসুল্লাবাদ', 'rasullabadup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(308, 30, 'Barikandi', 'বড়িকান্দি', 'barikandiup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(309, 30, 'Salimganj', 'ছলিমগঞ্জ', 'salimganjup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(310, 30, 'Ratanpur', 'রতনপুর', 'ratanpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(311, 30, 'Kaitala (North)', 'কাইতলা (উত্তর)', 'kaitalanup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(312, 30, 'Kaitala (South)', 'কাইতলা (দক্ষিন)', 'kaitalasup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(313, 31, 'Tazkhali', 'তেজখালী', 'tazkhaliup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(314, 31, 'Pahariya Kandi', 'পাহাড়িয়া কান্দি', 'pahariyakandiup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(315, 31, 'Dariadulat', 'দরিয়াদৌলত', 'dariadulatup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(316, 31, 'Sonarampur', 'সোনারামপুর', 'sonarampurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(317, 31, 'Darikandi', 'দড়িকান্দি', 'darikandiup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(318, 31, 'Saifullyakandi', 'ছয়ফুল্লাকান্দি', 'saifullyakandiup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(319, 31, 'Bancharampur', 'বাঞ্ছারামপুর', 'bancharampurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(320, 31, 'Ayabpur', 'আইয়ুবপুর', 'ayabpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(321, 31, 'Fardabad', 'ফরদাবাদ', 'fardabadup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(322, 31, 'Rupushdi', 'রুপসদী পশ্চিম', 'rupushdiup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(323, 31, 'Salimabad', 'ছলিমাবাদ', 'salimabadup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(324, 31, 'Ujanchar', 'উজানচর পূর্ব', 'ujancharup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(325, 31, 'Manikpur', 'মানিকপুর', 'manikpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:30', '2025-09-15 02:52:30'),
(326, 32, 'Bhudanty', 'বুধন্তি', 'bhudantyup.brahmanbaria.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(327, 32, 'Chandura', 'চান্দুরা', 'chanduraup.brahmanbaria.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(328, 32, 'Ichapura', 'ইছাপুরা', 'ichapuraup.brahmanbaria.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(329, 32, 'Champaknagar', 'চম্পকনগর', 'champaknagarup.brahmanbaria.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(330, 32, 'Harashpur', 'হরষপুর', 'harashpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(331, 32, 'Pattan', 'পত্তন', 'pattanup.brahmanbaria.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(332, 32, 'Singerbil', 'সিংগারবিল', 'singerbilup.brahmanbaria.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(333, 32, 'Bishupor', 'বিষ্ণুপুর', 'bishuporup.brahmanbaria.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(334, 32, 'Charislampur', 'চর-ইসলামপুর', 'charislampurup.brahmanbaria.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(335, 32, 'Paharpur', 'পাহাড়পুর', 'paharpurup.brahmanbaria.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(336, 33, 'Jibtali', 'জীবতলি', 'jibtaliup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(337, 33, 'Sapchari', 'সাপছড়ি', 'sapchariup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(338, 33, 'Kutukchari', 'কুতুকছড়ি', 'kutukchariup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(339, 33, 'Bandukbhanga', 'বন্দুকভাঙ্গা', 'bandukbhangaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(340, 33, 'Balukhali', 'বালুখালী', 'balukhaliup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(341, 33, 'Mogban', 'মগবান', 'mogbanup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(342, 34, 'Raikhali', 'রাইখালী', 'raikhaliup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(343, 34, 'Kaptai', 'কাপ্তাই', 'kaptaiup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(344, 34, 'Wagga', 'ওয়াজ্ঞা', 'waggaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(345, 34, 'Chandraghona', 'চন্দ্রঘোনা', 'chandraghonaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(346, 34, 'Chitmorom', 'চিৎমরম', 'chitmoromup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(347, 35, 'Ghagra', 'ঘাগড়া', 'ghagraup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(348, 35, 'Fatikchari', 'ফটিকছড়ি', 'fatikchariup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(349, 35, 'Betbunia', 'বেতবুনিয়া', 'betbuniaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(350, 35, 'Kalampati', 'কলমপতি', 'kalampatiup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(351, 36, 'Sajek', 'সাজেক', 'sajekup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(352, 36, 'Amtali', 'আমতলী', 'amtaliup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(353, 36, 'Bongoltali', 'বঙ্গলতলী', 'bongoltaliup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(354, 36, 'Rupokari', 'রুপকারী', 'rupokariup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(355, 36, 'Marisha', 'মারিশ্যা', 'marishaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(356, 36, 'Khedarmara', 'খেদারমারা', 'khedarmaraup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(357, 36, 'Sharoyatali', 'সারোয়াতলী', 'sharoyataliup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(358, 36, 'Baghaichari', 'বাঘাইছড়ি', 'baghaichariup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(359, 37, 'Subalong', 'সুবলং', 'subalongup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(360, 37, 'Barkal', 'বরকল', 'barkalup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(361, 37, 'Bushanchara', 'ভূষনছড়া', 'bushancharaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(362, 37, 'Aimachara', 'আইমাছড়া', 'aimacharaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(363, 37, 'Borohorina', 'বড় হরিণা', 'borohorinaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(364, 38, 'Langad', 'লংগদু', 'langaduup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(365, 38, 'Maeinimukh', 'মাইনীমুখ', 'maeinimukhup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(366, 38, 'Vasannadam', 'ভাসান্যাদম', 'vasannadamup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(367, 38, 'Bogachattar', 'বগাচতর', 'bogachattarup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(368, 38, 'Gulshakhali', 'গুলশাখালী', 'gulshakhaliup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(369, 38, 'Kalapakujja', 'কালাপাকুজ্যা', 'kalapakujjaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(370, 38, 'Atarakchara', 'আটারকছড়া', 'atarakcharaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(371, 39, 'Ghilachari', 'ঘিলাছড়ি', 'ghilachariup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(372, 39, 'Gaindya', 'গাইন্দ্যা', 'gaindyaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(373, 39, 'Bangalhalia', 'বাঙ্গালহালিয়া', 'bangalhaliaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(374, 40, 'Kengrachari', 'কেংড়াছড়ি', 'kengrachariup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(375, 40, 'Belaichari', 'বিলাইছড়ি', 'belaichariup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(376, 40, 'Farua', 'ফারুয়া', 'faruaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(377, 41, 'Juraichari', 'জুরাছড়ি', 'juraichariup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(378, 41, 'Banajogichara', 'বনযোগীছড়া', 'banajogicharaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(379, 41, 'Moidong', 'মৈদং', 'moidongup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(380, 41, 'Dumdumya', 'দুমদুম্যা', 'dumdumyaup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(381, 42, 'Sabekkhong', 'সাবেক্ষ্যং', 'sabekkhongup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(382, 42, 'Naniarchar', 'নানিয়ারচর', 'naniarcharup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(383, 42, 'Burighat', 'বুড়িঘাট', 'burighatup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(384, 42, 'Ghilachhari', 'ঘিলাছড়ি', 'ghilachhariup.rangamati.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(385, 43, 'Charmatua', 'চরমটুয়া', 'charmatuaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(386, 43, 'Dadpur', 'দাদপুর', 'dadpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(387, 43, 'Noannoi', 'নোয়ান্নই', 'noannoiup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(388, 43, 'Kadirhanif', 'কাদির হানিফ', 'kadirhanifup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(389, 43, 'Binodpur', 'বিনোদপুর', 'binodpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(390, 43, 'Dharmapur', 'ধর্মপুর', 'dharmapurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(391, 43, 'Aujbalia', 'এওজবালিয়া', 'aujbaliaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(392, 43, 'Kaladara', 'কালাদরপ', 'kaladarapup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(393, 43, 'Ashwadia', 'অশ্বদিয়া', 'ashwadiaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(394, 43, 'Newajpur', 'নিয়াজপুর', 'newajpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(395, 43, 'East Charmatua', 'পূর্ব চরমটুয়া', 'eastcharmatuap.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(396, 43, 'Andarchar', 'আন্ডারচর', 'andarcharup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(397, 43, 'Noakhali', 'নোয়াখালী', 'noakhaliup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(398, 44, 'Sirajpur', 'সিরাজপুর', 'sirajpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(399, 44, 'Charparboti', 'চরপার্বতী', 'charparbotiup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(400, 44, 'Charhazari', 'চরহাজারী', 'charhazariup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(401, 44, 'Charkakra', 'চরকাঁকড়া', 'charkakraup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(402, 44, 'Charfakira', 'চরফকিরা', 'charfakiraup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(403, 44, 'Musapur', 'মুসাপুর', 'musapurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(404, 44, 'Charelahi', 'চরএলাহী', 'charelahiup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(405, 44, 'Rampur', 'রামপুর', 'rampurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(406, 45, 'Amanullapur', 'আমানউল্ল্যাপুর', 'amanullapurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(407, 45, 'Gopalpur', 'গোপালপুর', 'gopalpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(408, 45, 'Jirtali', 'জিরতলী', 'jirtaliup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(409, 45, 'Kutubpur', 'কুতবপুর', 'kutubpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(410, 45, 'Alyearpur', 'আলাইয়ারপুর', 'alyearpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(411, 45, 'Chayani', 'ছয়ানী', 'chayaniup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(412, 45, 'Rajganj', 'রাজগঞ্জ', 'rajganjup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(413, 45, 'Eklashpur', 'একলাশপুর', 'eklashpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(414, 45, 'Begumganj', 'বেগমগঞ্জ', 'begumganjup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(415, 45, 'Mirwarishpur', 'মিরওয়ারিশপুর', 'mirwarishpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(416, 45, 'Narottampur', 'নরোত্তমপুর', 'narottampurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(417, 45, 'Durgapur', 'দূর্গাপুর', 'durgapurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(418, 45, 'Rasulpur', 'রসুলপুর', 'rasulpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(419, 45, 'Hajipur', 'হাজীপুর', 'hajipurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(420, 45, 'Sharifpur', 'শরীফপুর', 'sharifpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(421, 45, 'Kadirpur', 'কাদিরপুর', 'kadirpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(422, 46, 'Sukhchar', 'সুখচর', 'sukhcharup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(423, 46, 'Nolchira', 'নলচিরা', 'nolchiraup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(424, 46, 'Charishwar', 'চরঈশ্বর', 'charishwarup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(425, 46, 'Charking', 'চরকিং', 'charkingup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(426, 46, 'Tomoroddi', 'তমরদ্দি', 'tomoroddiup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(427, 46, 'Sonadiya', 'সোনাদিয়া', 'sonadiyaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(428, 46, 'Burirchar', 'বুড়িরচর', 'burircharup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(429, 46, 'Jahajmara', 'জাহাজমারা', 'jahajmaraup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(430, 46, 'Nijhumdwi', 'নিঝুমদ্বীপ', 'nijhumdwipup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(431, 47, 'Charjabbar', 'চরজাব্বার', 'charjabbarup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(432, 47, 'Charbata', 'চরবাটা', 'charbataup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(433, 47, 'Charclerk', 'চরক্লার্ক', 'charclerkup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(434, 47, 'Charwapda', 'চরওয়াপদা', 'charwapdaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(435, 47, 'Charjubilee', 'চরজুবলী', 'charjubileeup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(436, 47, 'Charaman Ullah', 'চরআমান উল্যা', 'charamanullahup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(437, 47, 'East Charbata', 'পূর্ব চরবাটা', 'eastcharbataup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(438, 47, 'Mohammadpur', 'মোহাম্মদপুর', 'mohammadpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(439, 48, 'Narottampur', 'নরোত্তমপুর', 'narottampurup1.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(440, 48, 'Dhanshiri', 'ধানসিঁড়ি', 'dhanshiriup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(441, 48, 'Sundalpur', 'সুন্দলপুর', 'sundalpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(442, 48, 'Ghoshbag', 'ঘোষবাগ', 'ghoshbagup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(443, 48, 'Chaprashirhat', 'চাপরাশিরহাট', 'chaprashirhatup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(444, 48, 'Dhanshalik', 'ধানশালিক', 'dhanshalikup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(445, 48, 'Batoiya', 'বাটইয়া', 'batoiyaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(446, 49, 'Chhatarpaia', 'ছাতারপাইয়া', 'chhatarpaiaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(447, 49, 'Kesharpar', 'কেশরপাড়া', 'kesharparup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(448, 49, 'Dumurua', 'ডুমুরুয়া', 'dumuruaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31');
INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(449, 49, 'Kadra', 'কাদরা', 'kadraup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(450, 49, 'Arjuntala', 'অর্জুনতলা', 'arjuntalaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(451, 49, 'Kabilpur', 'কাবিলপুর', 'kabilpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(452, 49, 'Mohammadpur', 'মোহাম্মদপুর', 'mohammadpurup7.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(453, 49, 'Nabipur', 'নবীপুর', 'nabipurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(454, 49, 'Bejbagh', 'বিজবাগ', 'bejbaghup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(455, 50, 'Sahapur', 'সাহাপুর', 'sahapurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(456, 50, 'Ramnarayanpur', 'রামনারায়নপুর', 'ramnarayanpurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(457, 50, 'Porokote', 'পরকোট', 'porokoteup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(458, 50, 'Badalkot', 'বাদলকোট', 'badalkotup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(459, 50, 'Panchgaon', 'পাঁচগাঁও', 'panchgaonup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(460, 50, 'Hat-Pukuria Ghatlabag', 'হাট-পুকুরিয়া ঘাটলাবাগ', 'hatpukuriaghatlabagup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(461, 50, 'Noakhala', 'নোয়াখলা', 'noakhalaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(462, 50, 'Khilpara', 'খিলপাড়া', 'khilparaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(463, 50, 'Mohammadpur', 'মোহাম্মদপুর', 'mohammadpuru5p.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(464, 51, 'Joyag', 'জয়াগ', 'joyagup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(465, 51, 'Nodona', 'নদনা', 'nodonaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(466, 51, 'Chashirhat', 'চাষীরহাট', 'chashirhatup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(467, 51, 'Barogaon', 'বারগাঁও', 'barogaonup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(468, 51, 'Ambarnagor', 'অম্বরনগর', 'ambarnagorup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(469, 51, 'Nateshwar', 'নাটেশ্বর', 'nateshwarup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(470, 51, 'Bajra', 'বজরা', 'bajraup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(471, 51, 'Sonapur', 'সোনাপুর', 'sonapurup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(472, 51, 'Deoti', 'দেওটি', 'deotiup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(473, 51, 'Amishapara', 'আমিশাপাড়া', 'amishaparaup.noakhali.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(474, 52, 'Gazipur', 'গাজীপুর', 'gazipurup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(475, 52, 'Algidurgapur (North)', 'আলগী দুর্গাপুর (উত্তর)', 'algidurgapurnorthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(476, 52, 'Algidurgapur (South)', 'আলগী দুর্গাপুর (দক্ষিণ)', 'algidurgapursouth.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(477, 52, 'Nilkamal', 'নীলকমল', 'nilkamalup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(478, 52, 'Haimchar', 'হাইমচর', 'haimcharup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(479, 52, 'Charbhairabi', 'চরভৈরবী', 'charbhairabiup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(480, 53, 'Pathair', 'পাথৈর', 'pathairup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(481, 53, 'Bitara', 'বিতারা', 'bitaraup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(482, 53, 'Shohodebpur (East)', 'সহদেবপুর (পূর্ব)', 'shohodebpureastup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(483, 53, 'Shohodebpur (West)', 'সহদেবপুর (পশ্চিম)', 'shohodebpurwestup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(484, 53, 'Kachua (North)', 'কচুয়া (উত্তর)', 'kachuanorthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(485, 53, 'Kachua (South)', 'কচুয়া (দক্ষিণ)', 'kachuasouthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(486, 53, 'Gohat (North)', 'গোহাট (উত্তর)', 'gohatnorthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(487, 53, 'Kadla', 'কাদলা', 'kadlaup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(488, 53, 'Ashrafpur', 'আসরাফপুর', 'ashrafpurup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(489, 53, 'Gohat (South)', 'গোহাট (দক্ষিণ)', 'gohatsouthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(490, 53, 'Sachar', 'সাচার', 'sacharup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(491, 53, 'Koroia', 'কড়ইয়া', 'koroiaup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(492, 54, 'Tamta (South)', 'টামটা (দক্ষিণ)', 'tamtasouthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(493, 54, 'Tamta (North)', 'টামটা (উত্তর)', 'tamtanorthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(494, 54, 'Meher (North)', 'মেহের (উত্তর)', 'mehernorthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(495, 54, 'Meher (South)', 'মেহের (দক্ষিণ)', 'mehersouthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(496, 54, 'Suchipara (North)', 'সুচিপাড়া (উত্তর)', 'suchiparanorthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(497, 54, 'Suchipara (South)', 'সুচিপাড়া (দক্ষিণ)', 'suchiparasouthup.chandpur.gov.bd', '2025-09-15 02:52:31', '2025-09-15 02:52:31'),
(498, 54, 'Chitoshi (East)', 'চিতষী (পূর্ব)', 'chitoshieastup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(499, 54, 'Raysree (South)', 'রায়শ্রী (দক্ষিন)', 'raysreesouthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(500, 54, 'Raysree (North)', 'রায়শ্রী (উত্তর)', 'raysreenorthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(501, 54, 'Chitoshiwest', 'চিতষী (পশ্চিম)', 'chitoshiwestup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(502, 55, 'Bishnapur', 'বিষ্ণপুর', 'bishnapurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(503, 55, 'Ashikati', 'আশিকাটি', 'ashikatiup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(504, 55, 'Shahmahmudpur', 'শাহ্‌ মাহমুদপুর', 'shahmahmudpurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(505, 55, 'Kalyanpur', 'কল্যাণপুর', 'kalyanpurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(506, 55, 'Rampur', 'রামপুর', 'rampurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(507, 55, 'Maishadi', 'মৈশাদী', 'maishadiup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(508, 55, 'Tarpurchandi', 'তরপুচন্ডী', 'tarpurchandiup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(509, 55, 'Baghadi', 'বাগাদী', 'baghadiup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(510, 55, 'Laxmipur Model', 'লক্ষীপুর মডেল', 'laxmipurmodelup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(511, 55, 'Hanarchar', 'হানারচর', 'hanarcharup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(512, 55, 'Chandra', 'চান্দ্রা', 'chandraup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(513, 55, 'Rajrajeshwar', 'রাজরাজেশ্বর', 'rajrajeshwarup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(514, 55, 'Ibrahimpur', 'ইব্রাহীমপুর', 'ibrahimpurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(515, 55, 'Balia', 'বালিয়া', 'baliaup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(516, 56, 'Nayergaon (North)', 'নায়েরগাঁও (উত্তর)', 'nayergaonnorthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(517, 56, 'Nayergaon (South)', 'নায়েরগাঁও (দক্ষিন)', 'nayergaonsouthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(518, 56, 'Khadergaon', 'খাদেরগাঁও', 'khadergaonup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(519, 56, 'Narayanpur', 'নারায়নপুর', 'narayanpurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(520, 56, 'Upadi (South)', 'উপাদী (দক্ষিণ)', 'upadisouthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(521, 56, 'Upadi (North)', 'উপাদী (উত্তর)', 'upadinorthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(522, 57, 'Rajargaon (North)', 'রাজারগাঁও (উত্তর)', 'rajargaonnorthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(523, 57, 'Bakila', 'বাকিলা', 'bakilaup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(524, 57, 'Kalocho (North)', 'কালচোঁ (উত্তর)', 'kalochonorthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(525, 57, 'Hajiganj Sadar', 'হাজীগঞ্জ সদর', 'hajiganjsadarup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(526, 57, 'Kalocho (South)', 'কালচোঁ (দক্ষিণ)', 'kalochosouthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(527, 57, 'Barkul (East)', 'বড়কুল (পূর্ব)', 'barkuleastup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(528, 57, 'Barkul (West)', 'বড়কুল (পশ্চিম)', 'barkulwestup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(529, 57, 'Hatila (East)', 'হাটিলা (পূর্ব)', 'hatilaeastup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(530, 57, 'Hatila (West)', 'হাটিলা (পশ্চিম)', 'hatilawestup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(531, 57, 'Gandharbapur (North)', 'গন্ধর্ব্যপুর (উত্তর)', 'gandharbapurnorthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(532, 57, 'Gandharbapur (South)', 'গন্ধর্ব্যপুর (দক্ষিণ)', 'gandharbapursouthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(533, 58, 'Satnal', 'ষাটনল', 'satnalup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(534, 58, 'Banganbari', 'বাগানবাড়ী', 'banganbariup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(535, 58, 'Sadullapur', 'সাদুল্ল্যাপুর', 'sadullapurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(536, 58, 'Durgapur', 'দূর্গাপুর', 'durgapurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(537, 58, 'Kalakanda', 'কালাকান্দা', 'kalakandaup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(538, 58, 'Mohanpur', 'মোহনপুর', 'mohanpurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(539, 58, 'Eklaspur', 'এখলাছপুর', 'eklaspurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(540, 58, 'Jahirabad', 'জহিরাবাদ', 'jahirabadup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(541, 58, 'Fatehpur (East)', 'ফতেহপুর (পূর্ব)', 'eastfatehpur.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(542, 58, 'Fatehpur (West)', 'ফতেহপুর (পশ্চিম)', 'westfatehpurup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(543, 58, 'Farajikandi', 'ফরাজীকান্দি', 'farajikandiup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(544, 58, 'Islamabad', 'ইসলামাবাদ', 'islamabadup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(545, 58, 'Sultanabad', 'সুলতানাবাদ', 'sultanabadup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(546, 58, 'Gazra', 'গজরা', 'gazraup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(547, 59, 'Balithuba (West)', 'বালিথুবা (পশ্চিম)', 'balithubawestup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(548, 59, 'Balithuba (East)', 'বালিথুবা (পূর্ব)', 'balithubaeastup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(549, 59, 'Subidpur (East)', 'সুবিদপুর (পূর্ব)', 'subidpureastup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(550, 59, 'Subidpur (West)', 'সুবিদপুর (পশ্চিম)', 'subidpurwestup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(551, 59, 'Gupti (West)', 'গুপ্তি (পশ্চিম)', 'guptiwestup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(552, 59, 'Gupti (East)', 'গুপ্তি (পূর্ব)', 'guptieastup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(553, 59, 'Paikpara (North)', 'পাইকপাড়া (উত্তর)', 'paikparanorthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(554, 59, 'Paikpara (South)', 'পাইকপাড়া (দক্ষিণ)', 'paikparasouthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(555, 59, 'Gobindapur (North)', 'গবিন্দপুর (উত্তর)', 'gobindapurnorthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(556, 59, 'Gobindapur (South)', 'গবিন্দপুর (দক্ষিণ)', 'gobindapursouthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(557, 59, 'Chardukhia (East)', 'চরদুখিয়া (পূর্ব)', 'chardukhiaeastup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(558, 59, 'Chardukhia (West)', 'চরদুঃখিয়া (পশ্চিম)', 'chardukhiawestup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(559, 59, 'Faridgonj (South)', 'ফরিদ্গঞ্জ (দক্ষিণ)', 'faridgonjsouthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(560, 59, 'Rupsha (South)', 'রুপসা (দক্ষিণ)', 'rupshasouthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(561, 59, 'Rupsha (North)', 'রুপসা (উত্তর)', 'rupshanorthup.chandpur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(562, 60, 'Hamsadi (North)', 'হামছাদী (উত্তর)', 'northhamsadiup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(563, 60, 'Hamsadi (South)', 'হামছাদী (দক্ষিন)', 'southhamsadiup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(564, 60, 'Dalalbazar', 'দালাল বাজার', 'dalalbazarup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(565, 60, 'Charruhita', 'চররুহিতা', 'charruhitaup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(566, 60, 'Parbotinagar', 'পার্বতীনগর', 'parbotinagarup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(567, 60, 'Bangakha', 'বাঙ্গাখাঁ', 'bangakhaup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(568, 60, 'Dattapara', 'দত্তপাড়া', 'dattaparaup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(569, 60, 'Basikpur', 'বশিকপুর', 'basikpurup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(570, 60, 'Chandrogonj', 'চন্দ্রগঞ্জ', 'chandrogonjup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(571, 60, 'Nourthjoypur', 'উত্তর জয়পুর', 'nourthjoypurup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(572, 60, 'Hazirpara', 'হাজিরপাড়া', 'hazirparaup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(573, 60, 'Charshahi', 'চরশাহী', 'charshahiup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(574, 60, 'Digli', 'দিঘলী', 'digliup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(575, 60, 'Laharkandi', 'লাহারকান্দি', 'laharkandiup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(576, 60, 'Vobanigonj', 'ভবানীগঞ্জ', 'vobanigonjup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(577, 60, 'Kusakhali', 'কুশাখালী', 'kusakhaliup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(578, 60, 'Sakchor', 'শাকচর', 'sakchorup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(579, 60, 'Tearigonj', 'তেয়ারীগঞ্জ', 'tearigonjup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(580, 60, 'Tumchor', 'টুমচর', 'tumchorup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(581, 60, 'Charramoni Mohon', 'চররমনী মোহন', 'charramonimohonup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(582, 61, 'Charkalkini', 'চর কালকিনি', 'charkalkiniup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(583, 61, 'Shaheberhat', 'সাহেবেরহাট', 'shaheberhatup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(584, 61, 'Char Martin', 'চর মার্টিন', 'charmartinup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(585, 61, 'Char Folcon', 'চর ফলকন', 'charfolconup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(586, 61, 'Patarirhat', 'পাটারীরহাট', 'patarirhatup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(587, 61, 'Hajirhat', 'হাজিরহাট', 'hajirhatup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(588, 61, 'Char Kadira', 'চর কাদিরা', 'charkadiraup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(589, 61, 'Torabgonj', 'তোরাবগঞ্জ', 'torabgonjup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(590, 61, 'Charlorench', 'চর লরেঞ্চ', 'charlorenchup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(591, 62, 'North Char Ababil', 'উত্তর চর আবাবিল', 'northcharababilup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(592, 62, 'North Char Bangshi', 'উত্তর চর বংশী', 'northcharbangshiup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(593, 62, 'Char Mohana', 'চর মোহনা', 'charmohanaup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(594, 62, 'Sonapur', 'সোনাপুর', 'sonapurup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(595, 62, 'Charpata', 'চর পাতা', 'charpataup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(596, 62, 'Bamni', 'বামনী', 'bamniup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(597, 62, 'South Char Bangshi', 'দক্ষিন চর বংশী', 'southcharbangshiup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(598, 62, 'South Char Ababil', 'দক্ষিন চর আবাবিল', 'southcharababilup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(599, 62, 'Raipur', 'রায়পুর', 'raipurup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(600, 62, 'Keora', 'কেরোয়া', 'keoraup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(601, 63, 'Char Poragacha', 'চর পোড়াগাছা', 'charporagachaup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(602, 63, 'Charbadam', 'চর বাদাম', 'charbadamup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(603, 63, 'Char Abdullah', 'চর আবদুল্যাহ', 'charabdullahup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(604, 63, 'Alxendar', 'আলেকজান্ডার', 'alxendarup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(605, 63, 'Char Algi', 'চর আলগী', 'charalgiup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(606, 63, 'Char Ramiz', 'চর রমিজ', 'charramizup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(607, 63, 'Borokheri', 'বড়খেড়ী', 'borokheriup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(608, 63, 'Chargazi', 'চরগাজী', 'chargaziup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(609, 64, 'Kanchanpur', 'কাঞ্চনপুর', 'kanchanpurup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(610, 64, 'Noagaon', 'নোয়াগাঁও', 'noagaonup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(611, 64, 'Bhadur', 'ভাদুর', 'bhadurup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(612, 64, 'Ichhapur', 'ইছাপুর', 'ichhapurup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(613, 64, 'Chandipur', 'চন্ডিপুর', 'chandipurup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(614, 64, 'Lamchar', 'লামচর', 'lamcharup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(615, 64, 'Darbeshpur', 'দরবেশপুর', 'darbeshpurup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(616, 64, 'Karpara', 'করপাড়া', 'karparaup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(617, 64, 'Bholakot', 'ভোলাকোট', 'bholakotup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(618, 64, 'Bhatra', 'ভাটরা', 'bhatraup.lakshmipur.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(619, 65, 'Rajanagar', 'রাজানগর', 'rajanagarup.chittagong.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(620, 65, 'Hosnabad', 'হোছনাবাদ', 'hosnabadup.chittagong.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(621, 65, 'Swanirbor Rangunia', 'স্বনির্ভর রাঙ্গুনিয়া', 'swanirborranguniaup.chittagong.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(622, 65, 'Mariumnagar', 'মরিয়মনগর', 'mariumnagarup.chittagong.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(623, 65, 'Parua', 'পারুয়া', 'paruaup.chittagong.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(624, 65, 'Pomra', 'পোমরা', 'pomraup.chittagong.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(625, 65, 'Betagi', 'বেতাগী', 'betagiup.chittagong.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(626, 65, 'Sharafbhata', 'সরফভাটা', 'sharafbhataup.chittagong.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(627, 65, 'Shilok', 'শিলক', 'shilokup.chittagong.gov.bd', '2025-09-15 02:52:32', '2025-09-15 02:52:32'),
(628, 65, 'Chandraghona', 'চন্দ্রঘোনা', 'chandraghonaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(629, 65, 'Kodala', 'কোদালা', 'kodalaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(630, 65, 'Islampur', 'ইসলামপুর', 'islampurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(631, 65, 'South Rajanagar', 'দক্ষিণ রাজানগর', 'southrajanagarup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(632, 65, 'Lalanagar', 'লালানগর', 'lalanagarup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(633, 66, 'Kumira', 'কুমিরা', 'kumiraup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(634, 66, 'Banshbaria', 'বাঁশবারীয়া', 'banshbariaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(635, 66, 'Barabkunda', 'বারবকুন্ড', 'barabkundaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(636, 66, 'Bariadyala', 'বাড়িয়াডিয়ালা', 'bariadyalaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(637, 66, 'Muradpur', 'মুরাদপুর', 'muradpurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(638, 66, 'Saidpur', 'সাঈদপুর', 'saidpurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(639, 66, 'Salimpur', 'সালিমপুর', 'salimpurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(640, 66, 'Sonaichhari', 'সোনাইছড়ি', 'sonaichhariup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(641, 66, 'Bhatiari', 'ভাটিয়ারী', 'bhatiariup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(642, 67, 'Korerhat', 'করেরহাট', 'korerhatup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(643, 67, 'Hinguli', 'হিংগুলি', 'hinguliup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(644, 67, 'Jorarganj', 'জোরারগঞ্জ', 'jorarganjup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(645, 67, 'Dhoom', 'ধুম', 'dhoomup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(646, 67, 'Osmanpur', 'ওসমানপুর', 'osmanpurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(647, 67, 'Ichakhali', 'ইছাখালী', 'ichakhaliup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(648, 67, 'Katachhara', 'কাটাছরা', 'katachharaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(649, 67, 'Durgapur', 'দূর্গাপুর', 'durgapurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(650, 67, 'Mirsharai', 'মীরসরাই', 'mirsharaiup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(651, 67, 'Mithanala', 'মিঠানালা', 'mithanalaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(652, 67, 'Maghadia', 'মঘাদিয়া', 'maghadiaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(653, 67, 'Khaiyachhara', 'খৈয়াছরা', 'khaiyachharaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(654, 67, 'Mayani', 'মায়ানী', 'mayaniup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(655, 67, 'Haitkandi', 'হাইতকান্দি', 'haitkandiup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(656, 67, 'Wahedpur', 'ওয়াহেদপুর', 'wahedpurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(657, 67, 'Saherkhali', 'সাহেরখালী', 'saherkhaliup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(658, 68, 'Asia', 'আশিয়া', 'asiaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(659, 68, 'Kachuai', 'কাচুয়াই', 'kachuaiup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(660, 68, 'Kasiais', 'কাশিয়াইশ', 'kasiaisup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(661, 68, 'Kusumpura', 'কুসুমপুরা', 'kusumpuraup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(662, 68, 'Kelishahar', 'কেলিশহর', 'kelishaharup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(663, 68, 'Kolagaon', 'কোলাগাঁও', 'kolagaonup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(664, 68, 'Kharana', 'খরনা', 'kharanaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(665, 68, 'Char Patharghata', 'চর পাথরঘাটা', 'charpatharghataup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(666, 68, 'Char Lakshya', 'চর লক্ষ্যা', 'charlakshyaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(667, 68, 'Chanhara', 'ছনহরা', 'chanharaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(668, 68, 'Janglukhain', 'জঙ্গলখাইন', 'janglukhainup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(669, 68, 'Jiri', 'জিরি', 'jiriup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(670, 68, 'Juldha', 'জুলধা', 'juldhaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(671, 68, 'Dakkhin Bhurshi', 'দক্ষিণ ভূর্ষি', 'dakhinbhurshiup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(672, 68, 'Dhalghat', 'ধলঘাট', 'dhalghatup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(673, 68, 'Bara Uthan', 'বড় উঠান', 'barauthanup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(674, 68, 'Baralia', 'বরলিয়া', 'baraliaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(675, 68, 'Bhatikhain', 'ভাটিখাইন', 'bhatikhainup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(676, 68, 'Sikalbaha', 'শিকলবাহা', 'sikalbahaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(677, 68, 'Sobhandandi', 'শোভনদন্ডী', 'sobhandandiup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(678, 68, 'Habilasdwi', 'হাবিলাসদ্বীপ', 'habilasdwipup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(679, 68, 'Haidgaon', 'হাইদগাঁও', 'haidgaonup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(680, 69, 'Rahmatpur', 'রহমতপুর', 'rahmatpurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(681, 69, 'Harispur', 'হরিশপুর', 'harispurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(682, 69, 'Kalapania', 'কালাপানিয়া', 'kalapaniaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(683, 69, 'Amanullah', 'আমানউল্যা', 'amanullahup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(684, 69, 'Santoshpur', 'সন্তোষপুর', 'santoshpurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(685, 69, 'Gachhua', 'গাছুয়া', 'gachhuaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(686, 69, 'Bauria', 'বাউরিয়া', 'bauriaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(687, 69, 'Haramia', 'হারামিয়া', 'haramiaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(688, 69, 'Magdhara', 'মগধরা', 'magdharaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(689, 69, 'Maitbhanga', 'মাইটভাঙ্গা', 'maitbhangaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(690, 69, 'Sarikait', 'সারিকাইত', 'sarikaitup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(691, 69, 'Musapur', 'মুছাপুর', 'musapurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(692, 69, 'Azimpur', 'আজিমপুর', 'azimpurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(693, 69, 'Urirchar', 'উড়িরচর', 'urircharup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(694, 70, 'Pukuria', 'পুকুরিয়া', 'pukuriaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(695, 70, 'Sadhanpur', 'সাধনপুর', 'sadhanpurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(696, 70, 'Khankhanabad', 'খানখানাবাদ', 'khankhanabadup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(697, 70, 'Baharchhara', 'বাহারছড়া', 'baharchharaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(698, 70, 'Kalipur', 'কালীপুর', 'kalipurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(699, 70, 'Bailchhari', 'বৈলছড়ি', 'bailchhariup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(700, 70, 'Katharia', 'কাথরিয়া', 'kathariaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(701, 70, 'Saral', 'সরল', 'saralup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(702, 70, 'Silk', 'শীলকুপ', 'silkupup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(703, 70, 'Chambal', 'চাম্বল', 'chambalup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(704, 70, 'Gandamara', 'গন্ডামারা', 'gandamaraup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(705, 70, 'Sekherkhil', 'শেখেরখীল', 'sekherkhilup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(706, 70, 'Puichhari', 'পুঁইছড়ি', 'puichhariup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(707, 70, 'Chhanua', 'ছনুয়া', 'chhanuaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(708, 71, 'Kandhurkhil', 'কধুরখীল', 'kandhurkhilup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(709, 71, 'Pashchim Gamdandi', 'পশ্চিম গোমদন্ডী', 'pashchimgamdandiup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(710, 71, 'Purba Gomdandi', 'পুর্ব গোমদন্ডী', 'purbagomdandiup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(711, 71, 'Sakpura', 'শাকপুরা', 'sakpuraup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(712, 71, 'Saroatali', 'সারোয়াতলী', 'saroataliup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(713, 71, 'Popadia', 'পোপাদিয়া', 'popadiaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(714, 71, 'Charandwi', 'চরনদ্বীপ', 'charandwipup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(715, 71, 'Sreepur-Kharandwi', 'শ্রীপুর-খরন্দীপ', 'sreepurkharandwipup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(716, 71, 'Amuchia', 'আমুচিয়া', 'amuchiaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(717, 71, 'Ahla Karaldenga', 'আহল্লা করলডেঙ্গা', 'ahlakaraldengaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(718, 72, 'Boirag', 'বৈরাগ', 'boiragup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(719, 72, 'Barasat', 'বারশত', 'barasatup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(720, 72, 'Raipur', 'রায়পুর', 'raipurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(721, 72, 'Battali', 'বটতলী', 'battaliup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(722, 72, 'Barumchara', 'বরম্নমচড়া', 'barumcharaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(723, 72, 'Baroakhan', 'বারখাইন', 'baroakhanup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(724, 72, 'Anwara', 'আনোয়ারা', 'anwaraup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(725, 72, 'Chatari', 'চাতরী', 'chatariup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(726, 72, 'Paraikora', 'পরৈকোড়া', 'paraikoraup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(727, 72, 'Haildhar', 'হাইলধর', 'haildharup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(728, 72, 'Juidandi', 'জুঁইদন্ডী', 'juidandiup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(729, 73, 'Kanchanabad', 'কাঞ্চনাবাদ', 'kanchanabadup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(730, 73, 'Joara', 'জোয়ারা', 'joaraup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(731, 73, 'Barkal', 'বরকল', 'barkalup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(732, 73, 'Barama', 'বরমা', 'baramaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(733, 73, 'Bailtali', 'বৈলতলী', 'bailtaliup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(734, 73, 'Satbaria', 'সাতবাড়িয়া', 'satbariaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(735, 73, 'Hashimpur', 'হাশিমপুর', 'hashimpurup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(736, 73, 'Dohazari', 'দোহাজারী', 'dohazariup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(737, 73, 'Dhopachhari', 'ধোপাছড়ী', 'dhopachhariup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(738, 74, 'Charati', 'চরতী', 'charatiup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(739, 74, 'Khagaria', 'খাগরিয়া', 'khagariaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(740, 74, 'Nalua', 'নলুয়া', 'naluaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(741, 74, 'Kanchana', 'কাঞ্চনা', 'kanchanaup.chittagong.gov.bd', '2025-09-15 02:52:33', '2025-09-15 02:52:33'),
(742, 74, 'Amilaisi', 'আমিলাইশ', 'amilaisiup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(743, 74, 'Eochiai', 'এওচিয়া', 'eochiaiup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(744, 74, 'Madarsa', 'মাদার্শা', 'madarsaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(745, 74, 'Dhemsa', 'ঢেমশা', 'dhemsaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(746, 74, 'Paschim Dhemsa', 'পশ্চিম ঢেমশা', 'paschimdhemsaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(747, 74, 'Keochia', 'কেঁওচিয়া', 'keochiaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(748, 74, 'Kaliais', 'কালিয়াইশ', 'kaliaisup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(749, 74, 'Bazalia', 'বাজালিয়া', 'bazaliaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(750, 74, 'Puranagar', 'পুরানগড়', 'puranagarup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(751, 74, 'Sadaha', 'ছদাহা', 'sadahaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(752, 74, 'Satkania', 'সাতকানিয়া', 'satkaniaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(753, 74, 'Sonakania', 'সোনাকানিয়া', 'sonakaniaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(754, 75, 'Padua', 'পদুয়া', 'paduaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(755, 75, 'Barahatia', 'বড়হাতিয়া', 'barahatiaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(756, 75, 'Amirabad', 'আমিরাবাদ', 'amirabadup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(757, 75, 'Charamba', 'চরম্বা', 'charambaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(758, 75, 'Kalauzan', 'কলাউজান', 'kalauzanup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(759, 75, 'Lohagara', 'লোহাগাড়া', 'lohagaraup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(760, 75, 'Putibila', 'পুটিবিলা', 'putibilaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(761, 75, 'Chunati', 'চুনতি', 'chunatiup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(762, 75, 'Adhunagar', 'আধুনগর', 'adhunagarup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(763, 76, 'Farhadabad', 'ফরহাদাবাদ', 'farhadabadup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(764, 76, 'Dhalai', 'ধলই', 'dhalaiup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(765, 76, 'Mirjapur', 'মির্জাপুর', 'mirjapurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(766, 76, 'Nangolmora', 'নাঙ্গলমোরা', 'nangolmoraup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(767, 76, 'Gomanmordan', 'গুমানমর্দ্দন', 'gomanmordanup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(768, 76, 'Chipatali', 'ছিপাতলী', 'chipataliup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(769, 76, 'Mekhal', 'মেখল', 'mekhalup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(770, 76, 'Garduara', 'গড়দুয়ারা', 'garduaraup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(771, 76, 'Fathepur', 'ফতেপুর', 'fathepurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(772, 76, 'Chikondandi', 'চিকনদন্ডী', 'chikondandiup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(773, 76, 'Uttar Madrasha', 'উত্তর মাদার্শা', 'uttarmadrashaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(774, 76, 'Dakkin Madrasha', 'দক্ষিন মাদার্শা', 'dakkinmadrashaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(775, 76, 'Sikarpur', 'শিকারপুর', 'sikarpurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(776, 76, 'Budirchar', 'বুডিরশ্চর', 'budircharup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(777, 76, 'Hathazari', 'হাটহাজারী', 'hathazariup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(778, 77, 'Dharmapur', 'ধর্মপুর', 'dharmapurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(779, 77, 'Baganbazar', 'বাগান বাজার', 'baganbazarup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(780, 77, 'Dantmara', 'দাঁতমারা', 'dantmaraup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(781, 77, 'Narayanhat', 'নারায়নহাট', 'narayanhatup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(782, 77, 'Bhujpur', 'ভূজপুর', 'bhujpurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(783, 77, 'Harualchari', 'হারুয়ালছড়ি', 'harualchariup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(784, 77, 'Paindong', 'পাইনদং', 'paindongup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(785, 77, 'Kanchannagor', 'কাঞ্চনগর', 'kanchannagorup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(786, 77, 'Sunderpur', 'সুনদরপুর', 'sunderpurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(787, 77, 'Suabil', 'সুয়াবিল', 'Suabilup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(788, 77, 'Abdullapur', 'আবদুল্লাপুর', 'abdullapurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(789, 77, 'Samitirhat', 'সমিতির হাট', 'samitirhatup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(790, 77, 'Jafathagar', 'জাফতনগর', 'jafathagarup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(791, 77, 'Bokhtapur', 'বক্তপুর', 'bokhtapurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(792, 77, 'Roshangiri', 'রোসাংগিরী', 'roshangiriup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(793, 77, 'Nanupur', 'নানুপুর', 'nanupurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(794, 77, 'Lelang', 'লেলাং', 'lelangup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(795, 77, 'Daulatpur', 'দৌলতপুর', 'daulatpurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(796, 78, 'Raozan', 'রাউজান', 'raozanup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(797, 78, 'Bagoan', 'বাগোয়ান', 'bagoanup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(798, 78, 'Binajuri', 'বিনাজুরী', 'binajuriup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(799, 78, 'Chikdair', 'চিকদাইর', 'chikdairup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(800, 78, 'Dabua', 'ডাবুয়া', 'dabuaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(801, 78, 'Purbagujra', 'পূর্ব গুজরা', 'purbagujraup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(802, 78, 'Paschim Gujra', 'পশ্চিম গুজরা', 'paschimgujraup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(803, 78, 'Gohira', 'গহিরা', 'gohiraup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(804, 78, 'Holdia', 'হলদিয়া', 'holdiaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(805, 78, 'Kodolpur', 'কদলপূর', 'kodolpurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(806, 78, 'Noapara', 'নোয়াপাড়া', 'noaparaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(807, 78, 'Pahartali', 'পাহাড়তলী', 'pahartaliup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(808, 78, 'Urkirchar', 'উড়কিরচর', 'urkircharup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(809, 78, 'Nowajushpur', 'নওয়াজিশপুর', 'nowajushpurup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(810, 79, 'Char Patharghata', 'চর পাথরঘাটা', 'charpatharghataup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(811, 79, 'Char Lakshya', 'চর লক্ষ্যা', 'charlakshyaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(812, 79, 'Juldha', 'জুলধা', 'juldhaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(813, 79, 'Barauthan', 'বড় উঠান', 'barauthanup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(814, 79, 'Sikalbaha', 'শিকলবাহা', 'sikalbahaup.chittagong.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(815, 80, 'Islamabad', 'ইসলামাবাদ', 'islamabadup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(816, 80, 'Islampur', 'ইসলামপুর', 'islampurup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(817, 80, 'Pokkhali', 'পোকখালী', 'pokkhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(818, 80, 'Eidgaon', 'ঈদগাঁও', 'eidgaonup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(819, 80, 'Jalalabad', 'জালালাবাদ', 'jalalabadup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(820, 80, 'Chowfaldandi', 'চৌফলদন্ডী', 'chowfaldandi.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(821, 80, 'Varuakhali', 'ভারুয়াখালী', 'varuakhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(822, 80, 'Pmkhali', 'পিএমখালী', 'pmkhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(823, 80, 'Khurushkhul', 'খুরুশকুল', 'khurushkhulup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(824, 80, 'Jhilongjha', 'ঝিলংঝা', 'jhilongjhaup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(825, 81, 'Kakhara', 'কাকারা', 'Kakharaup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(826, 81, 'Kaiar Bil', 'কাইয়ার বিল', 'kaiarbilup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(827, 81, 'Konakhali', 'কোনাখালী', 'konakhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(828, 81, 'Khuntakhali', 'খুটাখালী', 'khuntakhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(829, 81, 'Chiringa', 'চিরিঙ্গা', 'chiringaup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(830, 81, 'Demusia', 'ঢেমুশিয়া', 'demusiaup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(831, 81, 'Dulahazara', 'ডুলাহাজারা', 'dulahazaraup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(832, 81, 'Paschim Bara Bheola', 'পশ্চিম বড় ভেওলা', 'paschimbarabheolaup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(833, 81, 'Badarkhali', 'বদরখালী', 'badarkhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(834, 81, 'Bamobil Chari', 'বামু বিলছড়ি', 'bamobilchariup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(835, 81, 'Baraitali', 'বড়ইতলী', 'baraitaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(836, 81, 'Bheola Manik Char', 'ভেওলা মানিক চর', 'bheolamanikcharup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(837, 81, 'Saharbil', 'শাহারবিল', 'saharbilup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(838, 81, 'Surajpur Manikpur', 'সুরজপুর মানিকপুর', 'surajpurmanikpurup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(839, 81, 'Harbang', 'হারবাঙ্গ', 'harbangup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(840, 81, 'Fashiakhali', 'ফাঁসিয়াখালী', 'fashiakhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(841, 82, 'Ali Akbar Deil', 'আলি আকবর ডেইল', 'aliakbardeilup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(842, 82, 'Uttar Dhurung', 'উত্তর ধুরুং', 'uttardhurungup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(843, 82, 'Kaiyarbil', 'কৈয়ারবিল', 'kaiyarbilup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(844, 82, 'Dakshi Dhurung', 'দক্ষিণ ধুরুং', 'dakshidhurungup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(845, 82, 'Baragho', 'বড়ঘোপ', 'baraghopup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(846, 82, 'Lemsikhali', 'লেমসিখালী', 'lemsikhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(847, 83, 'Rajapalong', 'রাজাপালং', 'rajapalongup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(848, 83, 'Jaliapalong', 'জালিয়াপালং', 'jaliapalongup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(849, 83, 'Holdiapalong', 'হলদিয়াপালং', 'holdiapalongup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(850, 83, 'Ratnapalong', 'রত্নাপালং', 'ratnapalongup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(851, 83, 'Palongkhali', 'পালংখালী', 'palongkhali.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(852, 84, 'Boro Moheshkhali', 'বড় মহেশখালী', 'boramoheshkhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(853, 84, 'Choto Moheshkhali', 'ছোট মহেশখালী', 'chotamoheshkhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(854, 84, 'Shaplapur', 'শাপলাপুর', 'shaplapurup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(855, 84, 'Kutubjum', 'কুতুবজোম', 'kutubjumup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(856, 84, 'Hoanak', 'হোয়ানক', 'hoanakup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(857, 84, 'Kalarmarchhara', 'কালারমারছড়া', 'kalarmarchharaup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(858, 84, 'Matarbari', 'মাতারবাড়ী', 'matarbariup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(859, 84, 'Dhalghata', 'ধলঘাটা', 'dhalghataup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(860, 85, 'Ujantia', 'উজানটিয়া', 'ujantiaup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(861, 85, 'Taitong', 'টাইটং', 'taitongup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(862, 85, 'Pekua', 'পেকুয়া', 'pekuaup.coxsbazar.gov.bd', '2025-09-15 02:52:34', '2025-09-15 02:52:34'),
(863, 85, 'Barabakia', 'বড় বাকিয়া', 'barabakiaup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(864, 85, 'Magnama', 'মগনামা', 'magnamaup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(865, 85, 'Rajakhali', 'রাজাখালী', 'rajakhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(866, 85, 'Shilkhali', 'শীলখালী', 'shilkhaliup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(867, 86, 'Fotekharkul', 'ফতেখাঁরকুল', 'fotekharkulup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(868, 86, 'Rajarkul', 'রাজারকুল', 'rajarkulup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(869, 86, 'Rashidnagar', 'রশীদনগর', 'rashidnagarup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(870, 86, 'Khuniapalong', 'খুনিয়াপালং', 'khuniapalongup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(871, 86, 'Eidghar', 'ঈদগড়', 'eidgharup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(872, 86, 'Chakmarkul', 'চাকমারকুল', 'chakmarkulup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(873, 86, 'Kacchapia', 'কচ্ছপিয়া', 'kacchapiaup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(874, 86, 'Kauwarkho', 'কাউয়ারখোপ', 'kauwarkhopup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(875, 86, 'Dakkhin Mithachhari', 'দক্ষিণ মিঠাছড়ি', 'dakkhinmithachhariup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(876, 86, 'Jouarianala', 'জোয়ারিয়া নালা', 'jouarianalaup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(877, 86, 'Garjoniya', 'গর্জনিয়া', 'garjoniyaup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(878, 87, 'Subrang', 'সাবরাং', 'subrangup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(879, 87, 'Baharchara', 'বাহারছড়া', 'baharcharaup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(880, 87, 'Hnila', 'হ্নীলা', 'hnilaup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(881, 87, 'Whykong', 'হোয়াইক্যং', 'whykongup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(882, 87, 'Saintmartin', 'সেন্ট মার্টিন', 'saintmartinup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(883, 87, 'Teknaf Sadar', 'টেকনাফ সদর', 'teknafsadarup.coxsbazar.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35');
INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(884, 88, 'Khagrachhari Sadar', 'খাগরাছড়ি সদর', 'sadarup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(885, 88, 'Golabari', 'গোলাবাড়ী', 'golabariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(886, 88, 'Parachara', 'পেরাছড়া', 'paracharaup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(887, 88, 'Kamalchari', 'কমলছড়ি', 'kamalchariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(888, 89, 'Merung', 'মেরুং', 'merungup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(889, 89, 'Boalkhali', 'বোয়ালখালী', 'boalkhaliup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(890, 89, 'Kabakhali', 'কবাখালী', 'kabakhaliup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(891, 89, 'Dighinala', 'দিঘীনালা', 'dighinalaup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(892, 89, 'Babuchara', 'বাবুছড়া', 'babucharaup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(893, 90, 'Logang', 'লোগাং', 'logangup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(894, 90, 'Changi', 'চেংগী', 'changiup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(895, 90, 'Panchari', 'পানছড়ি', 'panchariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(896, 90, 'Latiban', 'লতিবান', 'latibanup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(897, 91, 'Dullyatali', 'দুল্যাতলী', 'dullyataliup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(898, 91, 'Barmachari', 'বর্মাছড়ি', 'barmachariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(899, 91, 'Laxmichhari', 'লক্ষীছড়ি', 'laxmichhariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(900, 92, 'Bhaibonchara', 'ভাইবোনছড়া', 'bhaiboncharaup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(901, 92, 'Mahalchari', 'মহালছড়ি', 'mahalchariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(902, 92, 'Mobachari', 'মুবাছড়ি', 'mobachariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(903, 92, 'Kayanghat', 'ক্যায়াংঘাট', 'kayanghatup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(904, 92, 'Maischari', 'মাইসছড়ি', 'maischariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(905, 93, 'Manikchari', 'মানিকছড়ি', 'manikchariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(906, 93, 'Batnatali', 'বাটনাতলী', 'batnataliup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(907, 93, 'Jogyachola', 'যোগ্যছোলা', 'jogyacholaup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(908, 93, 'Tintahari', 'তিনটহরী', 'tintahariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(909, 94, 'Ramgarh', 'রামগড়', 'ramgarhup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(910, 94, 'Patachara', 'পাতাছড়া', 'patacharaup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(911, 94, 'Hafchari', 'হাফছড়ি', 'hafchariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(912, 95, 'Taindong', 'তাইন্দং', 'taindongup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(913, 95, 'Tabalchari', 'তবলছড়ি', 'tabalchariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(914, 95, 'Barnal', 'বর্ণাল', 'barnalup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(915, 95, 'Gomti', 'গোমতি', 'gomtiup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(916, 95, 'Balchari', 'বেলছড়ি', 'balchariup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(917, 95, 'Matiranga', 'মাটিরাঙ্গা', 'matirangaup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(918, 95, 'Guimara', 'গুইমারা', 'guimaraup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(919, 95, 'Amtali', 'আমতলি', 'amtaliup.khagrachhari.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(920, 97, 'Rajbila', 'রাজবিলা', 'rajbilaup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(921, 97, 'Tongkaboty', 'টংকাবতী', 'tongkabotyup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(922, 97, 'Suwalok', 'সুয়ালক', 'suwalokup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(923, 97, 'Bandarban Sadar', 'বান্দরবান সদর', 'bandarbansadarup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(924, 97, 'Kuhalong', 'কুহালং', 'kuhalongup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(925, 98, 'Alikadam Sadar', 'আলীকদম সদর', 'alikadamsadarup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(926, 98, 'Chwekhyong', 'চৈক্ষ্যং', 'chwekhyongup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(927, 99, 'Naikhyongchari Sadar', 'নাইক্ষ্যংছড়ি সদর', 'naikhyongcharisadarup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(928, 99, 'Gumdhum', 'ঘুমধুম', 'gumdhumup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(929, 99, 'Baishari', 'বাইশারী', 'baishariup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(930, 99, 'Sonaychari', 'সোনাইছড়ি', 'sonaychariup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(931, 99, 'Duwchari', 'দোছড়ি', 'duwchariup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(932, 100, 'Rowangchari Sadar', 'রোয়াংছড়ি সদর', 'rowangcharisadarup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(933, 100, 'Taracha', 'তারাছা', 'tarachaup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(934, 100, 'Alekyong', 'আলেক্ষ্যং', 'alekyongup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(935, 100, 'Nawapotong', 'নোয়াপতং', 'nawapotongup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(936, 101, 'Gajalia', 'গজালিয়া', 'gajaliaup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(937, 101, 'Lama Sadar', 'লামা সদর', 'lamasadarup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(938, 101, 'Fasiakhali', 'ফাসিয়াখালী', 'fasiakhaliup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(939, 101, 'Fythong', 'ফাইতং', 'fythongup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(940, 101, 'Rupushipara', 'রূপসীপাড়া', 'rupushiparaup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(941, 101, 'Sarai', 'সরই', 'saraiup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(942, 101, 'Aziznagar', 'আজিজনগর', 'aziznagarup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(943, 102, 'Paind', 'পাইন্দু', 'painduup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(944, 102, 'Ruma Sadar', 'রুমা সদর', 'rumasadarup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(945, 102, 'Ramakreprangsa', 'রেমাক্রীপ্রাংসা', 'ramakreprangsaup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(946, 102, 'Galanggya', 'গ্যালেংগ্যা', 'galanggyaup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(947, 103, 'Remakre', 'রেমাক্রী', 'remakreup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(948, 103, 'Tind', 'তিন্দু', 'tinduup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(949, 103, 'Thanchi Sadar', 'থানচি সদর', 'thanchisadarup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(950, 103, 'Balipara', 'বলিপাড়া', 'baliparaup.bandarban.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(951, 104, 'Rajapur', 'রাজাপুর', 'rajapurup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(952, 104, 'Baradhul', 'বড়ধুল', 'baradhulup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(953, 104, 'Belkuchi Sadar', 'বেলকুচি সদর', 'belkuchisadarup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(954, 104, 'Dhukuriabera', 'ধুকুরিয়া বেড়া', 'dhukuriaberaup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(955, 104, 'Doulatpur', 'দৌলতপুর', 'doulatpurup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(956, 104, 'Bhangabari', 'ভাঙ্গাবাড়ী', 'bhangabariup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(957, 105, 'Baghutia', 'বাঘুটিয়া', 'baghutiaup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(958, 105, 'Gharjan', 'ঘোরজান', 'gharjanup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(959, 105, 'Khaskaulia', 'খাসকাউলিয়া', 'khaskauliaup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(960, 105, 'Khaspukuria', 'খাসপুকুরিয়া', 'khaspukuriaup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(961, 105, 'Omarpur', 'উমারপুর', 'omarpurup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(962, 105, 'Sadia Chandpur', 'সদিয়া চাঁদপুর', 'sadiachandpurup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(963, 105, 'Sthal', 'স্থল', 'sthalup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(964, 106, 'Bhadraghat', 'ভদ্রঘাট', 'bhadraghatup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(965, 106, 'Jamtail', 'জামতৈল', 'jamtailup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(966, 106, 'Jhawail', 'ঝাঐল', 'jhawailup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(967, 106, 'Roydaulatpur', 'রায়দৌলতপুর', 'roydaulatpurup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(968, 107, 'Chalitadangha', 'চালিতাডাঙ্গা', 'chalitadanghaup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(969, 107, 'Chargirish', 'চরগিরিশ', 'chargirishup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(970, 107, 'Gandail', 'গান্ধাইল', 'gandailup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(971, 107, 'Kazipur Sadar', 'কাজিপুর সদর', 'kazipursadarup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(972, 107, 'Khasrajbari', 'খাসরাজবাড়ী', 'khasrajbariup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(973, 107, 'Maijbari', 'মাইজবাড়ী', 'maijbariup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(974, 107, 'Monsur Nagar', 'মনসুর নগর', 'monsurnagarup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(975, 107, 'Natuarpara', 'নাটুয়ারপাড়া', 'natuarparaup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(976, 107, 'Nishchintapur', 'নিশ্চিন্তপুর', 'nishchintapurup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(977, 107, 'Sonamukhi', 'সোনামুখী', 'sonamukhiup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(978, 107, 'Subhagacha', 'শুভগাছা', 'subhagachaup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(979, 107, 'Tekani', 'তেকানী', 'tekaniup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(980, 108, 'Brommogacha', 'ব্রহ্মগাছা', 'brommogachaup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(981, 108, 'Chandaikona', 'চান্দাইকোনা', 'chandaikonaup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(982, 108, 'Dhamainagar', 'ধামাইনগর', 'dhamainagarup.sirajganj.gov.bd', '2025-09-15 02:52:35', '2025-09-15 02:52:35'),
(983, 108, 'Dhangora', 'ধানগড়া', 'dhangoraup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(984, 108, 'Dhubil', 'ধুবিল', 'dhubilup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(985, 108, 'Ghurka', 'ঘুড়কা', 'ghurkaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(986, 108, 'Nalka', 'নলকা', 'nalkaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(987, 108, 'Pangashi', 'পাঙ্গাসী', 'pangashiup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(988, 108, 'Sonakhara', 'সোনাখাড়া', 'sonakharaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(989, 109, 'Beltail', 'বেলতৈল', 'beltailup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(990, 109, 'Jalalpur', 'জালালপুর', 'jalalpurup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(991, 109, 'Kayempure', 'কায়েমপুর', 'kayempureup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(992, 109, 'Garadah', 'গাড়াদহ', 'garadahup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(993, 109, 'Potazia', 'পোতাজিয়া', 'potaziaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(994, 109, 'Rupbati', 'রূপবাটি', 'rupbatiup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(995, 109, 'Gala', 'গালা', 'galaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(996, 109, 'Porzona', 'পোরজনা', 'porzonaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(997, 109, 'Habibullah Nagar', 'হাবিবুল্লাহ নগর', 'habibullahnagarup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(998, 109, 'Khukni', 'খুকনী', 'khukniup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(999, 109, 'Koizuri', 'কৈজুরী', 'koizuriup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1000, 109, 'Sonatoni', 'সোনাতনী', 'sonatoniup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1001, 109, 'Narina', 'নরিনা', 'narinaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1002, 110, 'Bagbati', 'বাগবাটি', 'bagbatiup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1003, 110, 'Ratankandi', 'রতনকান্দি', 'ratankandiup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1004, 110, 'Bohuli', 'বহুলী', 'bohuliup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1005, 110, 'Sheyalkol', 'শিয়ালকোল', 'sheyalkolup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1006, 110, 'Khokshabari', 'খোকশাবাড়ী', 'khokshabariup.nilphamari.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1007, 110, 'Songacha', 'ছোনগাছা', 'songachaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1008, 110, 'Mesra', 'মেছড়া', 'mesraup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1009, 110, 'Kowakhola', 'কাওয়াখোলা', 'kowakholaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1010, 110, 'Kaliahoripur', 'কালিয়াহরিপুর', 'kaliahoripurup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1011, 110, 'Soydabad', 'সয়দাবাদ', 'soydabadup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1012, 111, 'Baruhas', 'বারুহাস', 'baruhasup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1013, 111, 'Talam', 'তালম', 'talamup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1014, 111, 'Soguna', 'সগুনা', 'sogunaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1015, 111, 'Magura Binod', 'মাগুড়া বিনোদ', 'magurabinodup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1016, 111, 'Naogaon', 'নওগাঁ', 'naogaonup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1017, 111, 'Tarash Sadar', 'তাড়াশ সদর', 'tarashsadarup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1018, 111, 'Madhainagar', 'মাধাইনগর', 'madhainagarup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1019, 111, 'Deshigram', 'দেশীগ্রাম', 'deshigramup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1020, 112, 'Ullapara Sadar', 'উল্লাপাড়া সদর', 'ullaparasadarup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1021, 112, 'Ramkrisnopur', 'রামকৃষ্ণপুর', 'ramkrisnopurup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1022, 112, 'Bangala', 'বাঙ্গালা', 'bangalaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1023, 112, 'Udhunia', 'উধুনিয়া', 'udhuniaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1024, 112, 'Boropangashi', 'বড়পাঙ্গাসী', 'boropangashiup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1025, 112, 'Durga Nagar', 'দুর্গা নগর', 'durganagarup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1026, 112, 'Purnimagati', 'পূর্ণিমাগাতী', 'purnimagatiup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1027, 112, 'Salanga', 'সলঙ্গা', 'salangaup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1028, 112, 'Hatikumrul', 'হটিকুমরুল', 'hatikumrulup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1029, 112, 'Borohor', 'বড়হর', 'borohorup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1030, 112, 'Ponchocroshi', 'পঞ্চক্রোশী', 'ponchocroshiup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1031, 112, 'Salo', 'সলপ', 'salopup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1032, 112, 'Mohonpur', 'মোহনপুর', 'mohonpurup.sirajganj.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1033, 113, 'Vaina', 'ভায়না', 'vainaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1034, 113, 'Tantibonda', 'তাঁতিবন্দ', 'tantibondaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1035, 113, 'Manikhat', 'মানিকহাট', 'manikhatup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1036, 113, 'Dulai', 'দুলাই', 'dulaiup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1037, 113, 'Ahammadpur', 'আহম্মদপুর', 'ahammadpurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1038, 113, 'Raninagar', 'রাণীনগর', 'raninagarup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1039, 113, 'Satbaria', 'সাতবাড়ীয়া', 'satbariaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1040, 113, 'Hatkhali', 'হাটখালী', 'hatkhaliup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1041, 113, 'Nazirganj', 'নাজিরগঞ্জ', 'nazirganjup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1042, 113, 'Sagorkandi', 'সাগরকান্দি', 'sagorkandiup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1043, 114, 'Sara', 'সাঁড়া', 'saraup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1044, 114, 'Pakshi', 'পাকশী', 'pakshiup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1045, 114, 'Muladuli', 'মুলাডুলি', 'muladuliup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1046, 114, 'Dashuria', 'দাশুরিয়া', 'dashuriaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1047, 114, 'Silimpur', 'ছলিমপুর', 'silimpurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1048, 114, 'Sahapur', 'সাহাপুর', 'sahapurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1049, 114, 'Luxmikunda', 'লক্ষীকুন্ডা', 'luxmikundaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1050, 115, 'Bhangura', 'ভাঙ্গুড়া', 'bhanguraup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1051, 115, 'Khanmarich', 'খানমরিচ', 'khanmarichup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1052, 115, 'Ashtamanisha', 'অষ্টমণিষা', 'ashtamanishaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1053, 115, 'Dilpasar', 'দিলপাশার', 'dilpasarup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1054, 115, 'Parbhangura', 'পারভাঙ্গুড়া', 'parbhanguraup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1055, 116, 'Maligachha', 'মালিগাছা', 'maligachhaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1056, 116, 'Malanchi', 'মালঞ্চি', 'malanchiup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1057, 116, 'Gayeshpur', 'গয়েশপুর', 'gayeshpurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1058, 116, 'Ataikula', 'আতাইকুলা', 'ataikulaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1059, 116, 'Chartarapur', 'চরতারাপুর', 'chartarapurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1060, 116, 'Sadullahpur', 'সাদুল্লাপুর', 'sadullahpurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1061, 116, 'Bharara', 'ভাঁড়ারা', 'bhararaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1062, 116, 'Dogachi', 'দোগাছী', 'dogachiup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1063, 116, 'Hemayetpur', 'হেমায়েতপুর', 'hemayetpurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1064, 116, 'Dapunia', 'দাপুনিয়া', 'dapuniaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1065, 117, 'Haturia Nakalia', 'হাটুরিয়া নাকালিয়া', 'haturianakaliaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1066, 117, 'Notun Varenga', 'নতুন ভারেঙ্গা', 'notunvarengaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1067, 117, 'Koitola', 'কৈটোলা', 'koitolaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1068, 117, 'Chakla', 'চাকলা', 'chaklaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1069, 117, 'Jatsakhini', 'জাতসাখিনি', 'jatsakhiniup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1070, 117, 'Puran Varenga', 'পুরান ভারেঙ্গা', 'puranvarengaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1071, 117, 'Ruppur', 'রূপপুর', 'ruppurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1072, 117, 'Masumdia', 'মাসুমদিয়া', 'masumdiaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1073, 117, 'Dhalar Char', 'ঢালার চর', 'dhalarcharup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1074, 118, 'Majhpara', 'মাজপাড়া', 'majhparaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1075, 118, 'Chandba', 'চাঁদভা', 'chandbaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1076, 118, 'Debottar', 'দেবোত্তর', 'debottarup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1077, 118, 'Ekdanta', 'একদন্ত', 'ekdantaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1078, 118, 'Laxshmipur', 'লক্ষীপুর', 'laxshmipurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1079, 119, 'Handial', 'হান্ডিয়াল', 'handialup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1080, 119, 'Chhaikola', 'ছাইকোলা', 'chhaikolaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1081, 119, 'Nimaichara', 'নিমাইচড়া', 'nimaicharaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1082, 119, 'Gunaigachha', 'গুনাইগাছা', 'gunaigachhaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1083, 119, 'Parshadanga', 'পার্শ্বডাঙ্গা', 'parshadangaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1084, 119, 'Failjana', 'ফৈলজানা', 'failjanaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1085, 119, 'Mulgram', 'মুলগ্রাম', 'mulgramup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1086, 119, 'Haripur', 'হরিপুর', 'haripurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1087, 119, 'Mothurapur', 'মথুরাপুর', 'mothurapurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1088, 119, 'Bilchalan', 'বিলচলন', 'bilchalanup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1089, 119, 'Danthia Bamangram', 'দাতিয়া বামনগ্রাম', 'danthiabamangramup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1090, 120, 'Nagdemra', 'নাগডেমড়া', 'nagdemraup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1091, 120, 'Dhulauri', 'ধুলাউড়ি', 'dhulauriup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1092, 120, 'Bhulbaria', 'ভুলবাড়ীয়া', 'bhulbariaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1093, 120, 'Dhopadaha', 'ধোপাদহ', 'dhopadahaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1094, 120, 'Karamja', 'করমজা', 'karamjaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1095, 120, 'Kashinathpur', 'কাশিনাথপুর', 'kashinathpurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1096, 120, 'Gaurigram', 'গৌরীগ্রাম', 'gaurigramup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1097, 120, 'Nandanpur', 'নন্দনপুর', 'nandanpurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1098, 120, 'Khetupara', 'ক্ষেতুপাড়া', 'khetuparaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1099, 120, 'Ar-Ataikula', 'আর-আতাইকুলা', 'rataiqulaup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1100, 121, 'Brilahiribari', 'বৃলাহিড়ীবাড়ী', 'brilahiribariup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1101, 121, 'Pungali', 'পুঙ্গুলি', 'pungaliup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1102, 121, 'Faridpur', 'ফরিদপুর', 'faridpurup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1103, 121, 'Hadal', 'হাদল', 'hadalup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1104, 121, 'Banwarinagar', 'বনওয়ারীনগর', 'banwarinagarup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1105, 121, 'Demra', 'ডেমড়া', 'demraup.pabna.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1106, 122, 'Birkedar', 'বীরকেদার', 'birkedarup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1107, 122, 'Kalai', 'কালাই', 'kalaiup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1108, 122, 'Paikar', 'পাইকড়', 'paikarup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1109, 122, 'Narhatta', 'নারহট্ট', 'narhattaup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1110, 122, 'Murail', 'মুরইল', 'murailup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1111, 122, 'Kahaloo', 'কাহালু', 'kahalooup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1112, 122, 'Durgapur', 'দূর্গাপুর', 'durgapurup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1113, 122, 'Jamgaon', 'জামগ্রাম', 'jamgaonup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1114, 122, 'Malancha', 'মালঞ্চা', 'malanchaup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1115, 123, 'Fapore', 'ফাঁপোর', 'faporeup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1116, 123, 'Shabgram', 'সাবগ্রাম', 'shabgramup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1117, 123, 'Nishindara', 'নিশিন্দারা', 'nishindaraup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1118, 123, 'Erulia', 'এরুলিয়া', 'eruliaup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1119, 123, 'Rajapur', 'রাজাপুর', 'rajapurup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1120, 123, 'Shakharia', 'শাখারিয়া', 'shakhariaup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1121, 123, 'Sekherkola', 'শেখেরকোলা', 'sekherkolaup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1122, 123, 'Gokul', 'গোকুল', 'gokulup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1123, 123, 'Noongola', 'নুনগোলা', 'noongolaup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1124, 123, 'Lahiripara', 'লাহিড়ীপাড়া', 'lahiriparaup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1125, 123, 'Namuja', 'নামুজা', 'namujaup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1126, 124, 'Sariakandi Sadar', 'সারিয়াকান্দি সদর', 'sariakandisadarup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1127, 124, 'Narchi', 'নারচী', 'narchiup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1128, 124, 'Bohail', 'বোহাইল', 'bohailup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1129, 124, 'Chaluabari', 'চালুয়াবাড়ী', 'chaluabariup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1130, 124, 'Chandanbaisha', 'চন্দনবাইশা', 'chandanbaishaup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1131, 124, 'Hatfulbari', 'হাটফুলবাড়ী', 'hatfulbariup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1132, 124, 'Hatsherpur', 'হাটশেরপুর', 'hatsherpurup.bogra.gov.bd', '2025-09-15 02:52:36', '2025-09-15 02:52:36'),
(1133, 124, 'Karnibari', 'কর্ণিবাড়ী', 'karnibariup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1134, 124, 'Kazla', 'কাজলা', 'kazlaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1135, 124, 'Kutubpur', 'কুতুবপুর', 'kutubpurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1136, 124, 'Kamalpur', 'কামালপুর', 'kamalpur.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1137, 124, 'Bhelabari', 'ভেলাবাড়ী', 'bhelabari.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1138, 125, 'Asekpur', 'আশেকপুর', 'asekpurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1139, 125, 'Madla', 'মাদলা', 'madlaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1140, 125, 'Majhira', 'মাঝিড়া', 'majhiraup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1141, 125, 'Aria', 'আড়িয়া', 'ariaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1142, 125, 'Kharna', 'খরনা', 'kharnaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1143, 125, 'Khottapara', 'খোট্টাপাড়া', 'Khottaparaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1144, 125, 'Chopinagar', 'চোপিনগর', 'chopinagarup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1145, 125, 'Amrul', 'আমরুল', 'amrulup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1146, 125, 'Gohail', 'গোহাইল', 'gohailup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1147, 126, 'Zianagar', 'জিয়ানগর', 'zianagarup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1148, 126, 'Chamrul', 'চামরুল', 'chamrulup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1149, 126, 'Dupchanchia', 'দুপচাঁচিয়া', 'dupchanchiaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1150, 126, 'Gunahar', 'গুনাহার', 'gunaharup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1151, 126, 'Gobindapur', 'গোবিন্দপুর', 'gobindapurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1152, 126, 'Talora', 'তালোড়া', 'taloraup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1153, 127, 'Chhatiangram', 'ছাতিয়ানগ্রাম', 'chhatiangramup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1154, 127, 'Nasaratpur', 'নশরতপুর', 'nasaratpurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1155, 127, 'Adamdighi', 'আদমদিঘি', 'adamdighiup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1156, 127, 'Kundagram', 'কুন্দগ্রাম', 'kundagramup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1157, 127, 'Chapapur', 'চাঁপাপুর', 'chapapurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1158, 127, 'Shantahar', 'সান্তাহার', 'shantaharup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1159, 128, 'Burail', 'বুড়ইল', 'burailup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1160, 128, 'Nandigram', 'নন্দিগ্রাম', 'nandigramup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1161, 128, 'Bhatra', 'ভাটরা', 'bhatraup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1162, 128, 'Thalta Majhgram', 'থালতা মাঝগ্রাম', 'thaltamajhgramup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1163, 128, 'Bhatgram', 'ভাটগ্রাম', 'bhatgramup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1164, 129, 'Sonatala', 'সোনাতলা', 'sonatalaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1165, 129, 'Balua', 'বালুয়া', 'baluaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1166, 129, 'Zorgacha', 'জোড়গাছা', 'zorgachaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1167, 129, 'Digdair', 'দিগদাইড়', 'digdairup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1168, 129, 'Madhupur', 'মধুপুর', 'madhupurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1169, 129, 'Pakulla', 'পাকুল্ল্যা', 'pakullaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1170, 129, 'Tekani Chukinagar', 'তেকানী চুকাইনগর', 'tekanichukinagarup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1171, 130, 'Nimgachi', 'নিমগাছি', 'nimgachiup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1172, 130, 'Kalerpara', 'কালেরপাড়া', 'kalerparaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1173, 130, 'Chikashi', 'চিকাশী', 'chikashiup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1174, 130, 'Gossainbari', 'গোসাইবাড়ী', 'gossainbariup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1175, 130, 'Bhandarbari', 'ভান্ডারবাড়ী', 'bhandarbariup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1176, 130, 'Gopalnagar', '১গোপালনগর', 'gopalnagarup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1177, 130, 'Mothurapur', 'মথুরাপুর', 'mothurapurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1178, 130, 'Chowkibari', 'চৌকিবাড়ী', 'chowkibariup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1179, 130, 'Elangi', 'এলাঙ্গী', 'elangiup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1180, 130, 'Dhunat Sadar', 'ধুনট সদর', 'dhunatsadarup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1181, 131, 'Baliadighi', 'বালিয়া দিঘী', 'baliadighiup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1182, 131, 'Dakshinpara', 'দক্ষিণপাড়া', 'dakshinparaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1183, 131, 'Durgahata', 'দুর্গাহাটা', 'durgahataup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1184, 131, 'Kagail', 'কাগইল', 'kagailup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1185, 131, 'Sonarai', 'সোনারায়', 'sonaraiup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1186, 131, 'Rameshwarpur', 'রামেশ্বরপুর', 'rameshwarpurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1187, 131, 'Naruamala', 'নাড়ুয়ামালা', 'naruamalaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1188, 131, 'Nepaltali', 'নেপালতলী', 'nepaltaliup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1189, 131, 'Gabtali', 'গাবতলি', 'gabtaliup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1190, 131, 'Mahishaban', 'মহিষাবান', 'mahishabanup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1191, 131, 'Nasipur', 'নশিপুর', 'nasipurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1192, 132, 'Mirzapur', 'মির্জাপুর', 'mirzapurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1193, 132, 'Khamarkandi', 'খামারকান্দি', 'khamarkandiup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1194, 132, 'Garidaha', 'গাড়িদহ', 'garidahaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1195, 132, 'Kusumbi', 'কুসুম্বী', 'kusumbiup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1196, 132, 'Bishalpur', 'বিশালপুর', 'bishalpurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1197, 132, 'Shimabari', 'সীমাবাড়ি', 'shimabariup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1198, 132, 'Shahbondegi', 'শাহবন্দেগী', 'shahbondegiup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1199, 132, 'Sughat', 'সুঘাট', 'sughatup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1200, 132, 'Khanpur', 'খানপুর', 'khanpurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1201, 132, 'Bhabanipur', 'ভবানীপুর', 'bhabanipurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1202, 133, 'Moidanhatta', 'ময়দানহাট্টা', 'moidanhattaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1203, 133, 'Kichok', 'কিচক', 'kichokup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1204, 133, 'Atmul', 'আটমূল', 'atmulup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1205, 133, 'Pirob', 'পিরব', 'pirobup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1206, 133, 'Majhihatta', 'মাঝিহট্ট', 'majhihattaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1207, 133, 'Buriganj', 'বুড়িগঞ্জ', 'buriganjup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1208, 133, 'Bihar', 'বিহার', 'biharup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1209, 133, 'Shibganj', 'শিবগঞ্জ', 'shibganjup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1210, 133, 'Deuly', 'দেউলি', 'deulyup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1211, 133, 'Sayedpur', 'সৈয়দপুর', 'sayedpurup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1212, 133, 'Mokamtala', 'মোকামতলা', 'mokamtalaup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1213, 133, 'Raynagar', 'রায়নগর', 'raynagarup.bogra.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1214, 134, 'Darsanpara', 'দর্শনপাড়া', 'darsanparaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1215, 134, 'Hujuripara', 'হুজুরী পাড়া', 'hujuriparaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1216, 134, 'Damkura', 'দামকুড়া', 'damkuraup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1217, 134, 'Horipur', 'হরিপুর', 'horipurup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1218, 134, 'Horogram', 'হড়গ্রাম', 'horogramup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1219, 134, 'Harian', 'হরিয়ান', 'harianup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1220, 134, 'Borgachi', 'বড়্গাছি', 'borgachiup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1221, 134, 'Parila', 'পারিলা', 'parilaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1222, 135, 'Naopara', 'নওপাড়া', 'naoparaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1223, 135, 'Kismatgankoir', 'কিসমতগণকৈড়', 'kismatgankoirup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1224, 135, 'Pananagar', 'পানানগর', 'pananagarup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1225, 135, 'Deluabari', 'দেলুয়াবাড়ী', 'deluabariup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1226, 135, 'Jhaluka', 'ঝালুকা', 'jhalukaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1227, 135, 'Maria', 'মাড়িয়া', 'mariaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1228, 135, 'Joynogor', 'জয়নগর', 'joynogorup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1229, 136, 'Dhuroil', 'ধুরইল', 'dhuroilup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1230, 136, 'Ghasigram', 'ঘষিগ্রাম', 'ghasigramup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1231, 136, 'Raighati', 'রায়ঘাটি', 'raighatiup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1232, 136, 'Mougachi', 'মৌগাছি', 'mougachiup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1233, 136, 'Baksimoil', 'বাকশিমইল', 'baksimoilup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1234, 136, 'Jahanabad', 'জাহানাবাদ', 'jahanabadup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1235, 137, 'Yousufpur', 'ইউসুফপুর', 'yousufpurup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1236, 137, 'Solua', 'শলুয়া', 'soluaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1237, 137, 'Sardah', 'সরদহ', 'sardahup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1238, 137, 'Nimpara', 'নিমপাড়া', 'nimparaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1239, 137, 'Charghat', 'চারঘাট', 'charghatup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1240, 137, 'Vialuxmipur', 'ভায়ালক্ষ্মীপুর', 'vialuxmipurup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1241, 138, 'Puthia', 'পুঠিয়া', 'puthiaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1242, 138, 'Belpukuria', 'বেলপুকুরিয়া', 'belpukuriaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1243, 138, 'Baneswar', 'বানেশ্বর', 'baneswarup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1244, 138, 'Valukgachi', 'ভালুক গাছি', 'valukgachiup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1245, 138, 'Shilmaria', 'শিলমাড়িয়া', 'shilmariaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1246, 138, 'Jewpara', 'জিউপাড়া', 'jewparaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1247, 139, 'Bajubagha', 'বাজুবাঘা', 'bajubaghaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1248, 139, 'Gorgori', 'গড়গড়ি', 'gorgoriup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1249, 139, 'Pakuria', 'পাকুড়িয়া', 'pakuriaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1250, 139, 'Monigram', 'মনিগ্রাম', 'monigramup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1251, 139, 'Bausa', 'বাউসা', 'bausaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1252, 139, 'Arani', 'আড়ানী', 'araniup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1253, 140, 'Godagari', 'গোদাগাড়ী', 'godagariup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1254, 140, 'Mohonpur', 'মোহনপুর', 'mohonpurup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1255, 140, 'Pakri', 'পাকড়ী', 'pakriup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1256, 140, 'Risikul', 'রিশিকুল', 'risikulup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1257, 140, 'Gogram', 'গোগ্রাম', 'gogramup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1258, 140, 'Matikata', 'মাটিকাটা', 'matikataup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1259, 140, 'Dewpara', 'দেওপাড়া', 'dewparaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1260, 140, 'Basudebpur', 'বাসুদেবপুর', 'basudebpurup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1261, 140, 'Asariadaha', 'আষাড়িয়াদহ', 'asariadahaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1262, 141, 'Kalma', 'কলমা', 'kalmaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1263, 141, 'Badhair', 'বাধাইড়', 'badhairup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1264, 141, 'Panchandar', 'পাঁচন্দর', 'panchandarup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1265, 141, 'Saranjai', 'সরঞ্জাই', 'saranjaiup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1266, 141, 'Talondo', 'তালন্দ', 'talondoup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1267, 141, 'Kamargaon', 'কামারগাঁ', 'kamargaonup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1268, 141, 'Chanduria', 'চান্দুড়িয়া', 'chanduriaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1269, 142, 'Gobindopara', 'গোবিন্দপাড়া', 'gobindoparaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1270, 142, 'Nordas', 'নরদাস', 'nordasup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1271, 142, 'Dippur', 'দ্বীপপুর', 'dippurup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1272, 142, 'Borobihanoli', 'বড়বিহানলী', 'borobihanoliup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1273, 142, 'Auchpara', 'আউচপাড়া', 'auchparaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1274, 142, 'Sreepur', 'শ্রীপুর', 'sreepurup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1275, 142, 'Basupara', 'বাসুপাড়া', 'basuparaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1276, 142, 'Kacharikoalipara', 'কাচাড়ী কোয়লিপাড়া', 'kacharikoaliparaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1277, 142, 'Suvodanga', 'শুভডাঙ্গা', 'suvodangaup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1278, 142, 'Mariaup', 'মাড়িয়া', 'mariaup10.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1279, 142, 'Ganipur', 'গণিপুর', 'ganipurup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1280, 142, 'Zhikara', 'ঝিকড়া', 'zhikaraup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1281, 142, 'Gualkandi', 'গোয়ালকান্দি', 'gualkandiup.rajshahi.gov.bd', '2025-09-15 02:52:37', '2025-09-15 02:52:37'),
(1282, 142, 'Hamirkutsa', 'হামিরকুৎসা', 'hamirkutsaup.rajshahi.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1283, 142, 'Jogipara', 'যোগিপাড়া', 'jogiparaup.rajshahi.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1284, 142, 'Sonadanga', 'সোনাডাঙ্গা', 'sonadangaup.rajshahi.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1285, 143, 'Brahmapur', 'ব্রহ্মপুর', 'brahmapurup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1286, 143, 'Madhnagar', 'মাধনগর', 'madhnagar.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1287, 143, 'Khajura', 'খাজুরা', 'khajura.bdgovportal.com', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1288, 143, 'Piprul', 'পিপরুল', 'piprulup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1289, 143, 'Biprobelghoria', 'বিপ্রবেলঘড়িয়া', 'biprobelghoria.bdgovportal.com', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1290, 143, 'Chhatni', 'ছাতনী', 'chhatni.bdgovportal.com', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1291, 143, 'Tebaria', 'তেবাড়িয়া', 'tebariaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1292, 143, 'Dighapatia', 'দিঘাপতিয়া', 'dighapatiaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1293, 143, 'Luxmipurkholabaria', 'লক্ষীপুর খোলাবাড়িয়া', 'luxmipurkholabariaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1294, 143, 'Barahorispur', 'বড়হরিশপুর', 'barahorispur.bdgovportal.com', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1295, 143, 'Kaphuria', 'কাফুরিয়া', 'kaphuria.bdgovportal.com', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1296, 143, 'Halsa', 'হালসা', 'halsa.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1297, 144, 'Sukash', 'শুকাশ', 'sukashup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1298, 144, 'Dahia', 'ডাহিয়া', 'dahiaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1299, 144, 'Italy', 'ইটালী', 'italyup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1300, 144, 'Kalam', 'কলম', 'kalamup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1301, 144, 'Chamari', 'চামারী', 'chamariup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1302, 144, 'Hatiandaha', 'হাতিয়ানদহ', 'hatiandahaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1303, 144, 'Lalore', 'লালোর', 'laloreup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1304, 144, 'Sherkole', 'শেরকোল', 'sherkoleup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1305, 144, 'Tajpur', 'তাজপুর', 'tajpurup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1306, 144, 'Chaugram', 'চৌগ্রাম', 'chaugramup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1307, 144, 'Chhatardighi', 'ছাতারদিঘী', 'chhatardighiup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1308, 144, 'Ramanandakhajura', 'রামান্দখাজুরা', 'ramanandakhajuraup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1309, 145, 'Joari', 'জোয়াড়ী', 'joariup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1310, 145, 'Baraigram', 'বড়াইগ্রাম', 'baraigramup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1311, 145, 'Zonail', 'জোনাইল', 'zonailup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1312, 145, 'Nagor', 'নগর', 'nagorup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1313, 145, 'Majgoan', 'মাঝগাও', 'majgoanup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1314, 145, 'Gopalpur', 'গোপালপুর', 'gopalpurup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1315, 145, 'Chandai', 'চান্দাই', 'chandai.bdgovportal.com', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1316, 146, 'Panka', 'পাঁকা', 'pankaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1317, 146, 'Jamnagor', 'জামনগর', 'jamnagorup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1318, 146, 'Bagatipara', 'বাগাতিপাড়া', 'bagatiparaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1319, 146, 'Dayarampur', 'দয়ারামপুর', 'dayarampurup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1320, 146, 'Faguardiar', 'ফাগুয়ারদিয়াড়', 'faguardiarup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1321, 147, 'Lalpur', 'লালপুর', 'lalpurup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1322, 147, 'Iswardi', 'ঈশ্বরদী', 'iswardiup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1323, 147, 'Chongdhupoil', 'চংধুপইল', 'chongdhupoilup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1324, 147, 'Arbab', 'আড়বাব', 'arbabup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1325, 147, 'Bilmaria', 'বিলমাড়িয়া', 'bilmariaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1326, 147, 'Duaria', 'দুয়ারিয়া', 'duariaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1327, 147, 'Oalia', 'ওয়ালিয়া', 'oaliaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1328, 147, 'Durduria', 'দুড়দুরিয়া', 'durduriaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1329, 147, 'Arjunpur', 'অর্জুনপুর বরমহাটী', 'arjunpurup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1330, 147, 'Kadimchilan', 'কদিমচিলান', 'kadimchilanup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1331, 148, 'Nazirpur', 'নাজিরপুর', 'nazirpurup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1332, 148, 'Biaghat', 'বিয়াঘাট', 'biaghatup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1333, 148, 'Khubjipur', 'খুবজীপুর', 'khubjipurup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38');
INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(1334, 148, 'Dharabarisha', 'ধারাবারিষা', 'dharabarishaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1335, 148, 'Moshindha', 'মসিন্দা', 'moshindhaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1336, 148, 'Chapila', 'চাপিলা', 'chapilaup.natore.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1337, 150, 'Rukindipur', 'রুকিন্দীপুর', 'rukindipurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1338, 150, 'Sonamukhi', 'সোনামূখী', 'sonamukhiup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1339, 150, 'Tilakpur', 'তিলকপুর', 'tilakpurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1340, 150, 'Raikali', 'রায়কালী', 'raikaliup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1341, 150, 'Gopinathpur', 'গোপীনাথপুর', 'gopinathpurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1342, 151, 'Matrai', 'মাত্রাই', 'matraiup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1343, 151, 'Ahammedabad', 'আহম্মেদাবাদ', 'ahammedabadup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1344, 151, 'Punot', 'পুনট', 'punotup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1345, 151, 'Zindarpur', 'জিন্দারপুর', 'zindarpurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1346, 151, 'Udaipur', 'উদয়পুর', 'udaipurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1347, 152, 'Alampur', 'আলমপুর', 'alampurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1348, 152, 'Borail', 'বড়াইল', 'borailup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1349, 152, 'Tulshiganga', ' তুলশীগংগা', 'tulshigangaup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1350, 152, 'Mamudpur', 'মামুদপুর', 'mamudpurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1351, 152, 'Boratara', 'বড়তারা', 'borataraup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1352, 153, 'Bagjana', 'বাগজানা', 'bagjanaup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1353, 153, 'Dharanji', 'ধরঞ্জি', 'dharanjiup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1354, 153, 'Aymarasulpur', 'আয়মারসুলপুর', 'aymarasulpurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1355, 153, 'Balighata', 'বালিঘাটা', 'balighataup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1356, 153, 'Atapur', 'আটাপুর', 'atapurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1357, 153, 'Mohammadpur', 'মোহাম্মদপুর', 'mohammadpurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1358, 153, 'Aolai', 'আওলাই', 'aolaiup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1359, 153, 'Kusumba', 'কুসুম্বা', 'kusumbaup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1360, 154, 'Amdai', 'আমদই', 'amdaiup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1361, 154, 'Bamb', 'বম্বু', 'bambuup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1362, 154, 'Dogachi', 'দোগাছি', 'dogachiup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1363, 154, 'Puranapail', 'পুরানাপৈল', 'puranapailup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1364, 154, 'Jamalpur', 'জামালপুর', 'jamalpurup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1365, 154, 'Chakborkat', 'চকবরকত', 'chakborkatup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1366, 154, 'Mohammadabad', 'মোহাম্মদাবাদ', 'mohammadabadup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1367, 154, 'Dhalahar', 'ধলাহার', 'dhalaharup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1368, 154, 'Bhadsha', 'ভাদসা', 'bhadshaup.joypurhat.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1369, 155, 'Alatuli', 'আলাতুলী', 'alatuliup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1370, 155, 'Baroghoria', 'বারঘরিয়া', 'baroghoriaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1371, 155, 'Moharajpur', 'মহারাজপুর', 'moharajpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1372, 155, 'Ranihati', 'রানীহাটি', 'ranihatiup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1373, 155, 'Baliadanga', 'বালিয়াডাঙ্গা', 'baliadangaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1374, 155, 'Gobratola', 'গোবরাতলা', 'gobratolaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1375, 155, 'Jhilim', 'ঝিলিম', 'jhilimup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1376, 155, 'Char Anupnagar', 'চর অনুপনগর', 'charaunupnagarup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1377, 155, 'Debinagar', 'দেবীনগর', 'debinagarup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1378, 155, 'Shahjahanpur', 'শাহজাহানপুর', 'shahjahanpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1379, 155, 'Islampur', 'ইসলামপুর', 'islampurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1380, 155, 'Charbagdanga', 'চরবাগডাঙ্গা', 'charbagdangaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1381, 155, 'Narayanpur', 'নারায়নপুর', 'narayanpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1382, 155, 'Sundarpur', 'সুন্দরপুর', 'sundarpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1383, 156, 'Radhanagar', 'রাধানগর', 'radhanagarup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1384, 156, 'Rahanpur', 'রহনপুর', 'rahanpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1385, 156, 'Boalia', 'বোয়ালিয়া', 'boaliaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1386, 156, 'Bangabari', 'বাঙ্গাবাড়ী', 'bangabariup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1387, 156, 'Parbotipur', 'পার্বতীপুর', 'parbotipurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1388, 156, 'Chowdala', 'চৌডালা', 'chowdalaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1389, 156, 'Gomostapur', 'গোমস্তাপুর', 'gomostapurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1390, 156, 'Alinagar', 'আলীনগর', 'alinagarup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1391, 157, 'Fhotepur', 'ফতেপুর', 'fhotepurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1392, 157, 'Kosba', 'কসবা', 'kosbaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1393, 157, 'Nezampur', 'নেজামপুর', 'nezampurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1394, 157, 'Nachol', 'নাচোল', 'nacholup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1395, 158, 'Bholahat', 'ভোলাহাট', 'bholahatup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1396, 158, 'Jambaria', 'জামবাড়িয়া', 'jambariaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1397, 158, 'Gohalbari', 'গোহালবাড়ী', 'gohalbariup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1398, 158, 'Daldoli', 'দলদলী', 'daldoliup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1399, 159, 'Binodpur', 'বিনোদপুর', 'binodpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1400, 159, 'Chakkirti', 'চককির্তী', 'chakkirtiup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1401, 159, 'Daipukuria', 'দাইপুকুরিয়া', 'daipukuriaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1402, 159, 'Dhainagar', 'ধাইনগর', 'dhainagarup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1403, 159, 'Durlovpur', 'দুর্লভপুর', 'durlovpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1404, 159, 'Ghorapakhia', 'ঘোড়াপাখিয়া', 'ghorapakhiaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1405, 159, 'Mobarakpur', 'মোবারকপুর', 'mobarakpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1406, 159, 'Monakasha', 'মনাকষা', 'monakashaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1407, 159, 'Noyalavanga', 'নয়ালাভাঙ্গা', 'noyalavangaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1408, 159, 'Panka', 'পাঁকা', 'pankaup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1409, 159, 'Chatrajitpur', 'ছত্রাজিতপুর', 'chhatrajitpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1410, 159, 'Shahabajpur', 'শাহাবাজপুর', 'shahabajpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1411, 159, 'Shyampur', 'শ্যামপুর', 'shyampurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1412, 159, 'Kansat', 'কানসাট', 'kansatup.bdgovportal.com', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1413, 159, 'Ujirpur', 'উজিরপুর', 'ujirpurup.chapainawabganj.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1414, 160, '1nomohadevpur', 'মহাদেবপুর', '1nomohadevpurup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1415, 160, 'Hatur', 'হাতুড়', '2nohaturup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1416, 160, 'Khajur', 'খাজুর', '3nokhajurup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1417, 160, 'Chandas', 'চাঁন্দাশ', '4nochandasup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1418, 160, 'Enayetpur', 'এনায়েতপুর', '6noenayetpurup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1419, 160, 'Sofapur', 'সফাপুর', '7nosofapurup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1420, 160, 'Uttargram', 'উত্তরগ্রাম', '8nouttargramup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1421, 160, 'Cheragpur', 'চেরাগপুর', '9nocheragpurup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1422, 160, 'Vimpur', 'ভীমপুর', '10novimpurup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1423, 160, 'Roygon', 'রাইগাঁ', 'roygonup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1424, 161, 'Badalgachi', 'বদলগাছী', '1nobadalgachiup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1425, 161, 'Mothurapur', 'মথুরাপুর', '2nomothurapurup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1426, 161, 'Paharpur', 'পাহারপুর', '3nopaharpurup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1427, 161, 'Mithapur', 'মিঠাপুর', '4nomithapurup.naogaon.gov.bd', '2025-09-15 02:52:38', '2025-09-15 02:52:38'),
(1428, 161, 'Kola', 'কোলা', '5nokolaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1429, 161, 'Bilashbari', 'বিলাশবাড়ী', '6nobilashbariup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1430, 161, 'Adhaipur', 'আধাইপুর', '7noadhaipurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1431, 161, 'Balubhara', 'বালুভরা', '8nobalubharaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1432, 162, 'Patnitala', 'পত্নীতলা', '1nopatnitalaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1433, 162, 'Nirmail', 'নিমইল', '2nonirmailup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1434, 162, 'Dibar', 'দিবর', '3nodibarup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1435, 162, 'Akbarpur', 'আকবরপুর', '4noakbarpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1436, 162, 'Matindar', 'মাটিন্দর', '5nomatindarup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1437, 162, 'Krishnapur', 'কৃষ্ণপুর', '6nokrishnapurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1438, 162, 'Patichrara', 'পাটিচড়া', '7nopatichraraup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1439, 162, 'Nazipur', 'নজিপুর', '8nonazipurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1440, 162, 'Ghasnagar', 'ঘষনগর', '9noghasnagarup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1441, 162, 'Amair', 'আমাইড়', '10noamairup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1442, 162, 'Shihara', 'শিহারা', '11noahiharaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1443, 163, 'Dhamoirhat', 'ধামইরহাট', '1nodhamoirhatup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1444, 163, 'Alampur', 'আলমপুর', '3noalampurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1445, 163, 'Umar', 'উমার', '4noumarup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1446, 163, 'Aranagar', 'আড়ানগর', '5noaranagarup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1447, 163, 'Jahanpur', 'জাহানপুর', '6nojahanpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1448, 163, 'Isabpur', 'ইসবপুর', '7noisabpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1449, 163, 'Khelna', 'খেলনা', '8nokhelnaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1450, 163, 'Agradigun', 'আগ্রাদ্বিগুন', '2noagradigunup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1451, 164, 'Hajinagar', 'হাজীনগর', '1nohajinagarup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1452, 164, 'Chandannagar', 'চন্দননগর', '2nochandannagarup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1453, 164, 'Bhabicha', 'ভাবিচা', '3nobhabichaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1454, 164, 'Niamatpur', 'নিয়ামতপুর', '4noniamatpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1455, 164, 'Rasulpur', 'রসুলপুর', '5norasulpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1456, 164, 'Paroil', 'পাড়ইল', '6noparoilup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1457, 164, 'Sremantapur', 'শ্রীমন্তপুর', '7nosremantapurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1458, 164, 'Bahadurpur', 'বাহাদুরপুর', '8nobahadurpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1459, 165, 'Varsho', 'ভারশো', '1novarshoup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1460, 165, 'Valain', 'ভালাইন', '2novalainup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1461, 165, 'Paranpur', 'পরানপুর', '3noparanpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1462, 165, 'Manda', 'মান্দা', '4nomandaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1463, 165, 'Goneshpur', 'গনেশপুর', '5nogoneshpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1464, 165, 'Moinom', 'মৈনম', '6nomoinomup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1465, 165, 'Proshadpur', 'প্রসাদপুর', '7noproshadpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1466, 165, 'Kosomba', 'কুসুম্বা', '8nokosombaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1467, 165, 'Tetulia', 'তেঁতুলিয়া', '9notetuliaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1468, 165, 'Nurullabad', 'নূরুল্যাবাদ', '10nonurullabadup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1469, 165, 'Kalikapur', 'কালিকাপুর', '11nokalikapurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1470, 165, 'Kashopara', 'কাঁশোকাপুর', '12nokashoparaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1471, 165, 'Koshob', 'কশব', '13nokoshobup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1472, 165, 'Bisnopur', 'বিষ্ণপুর', '14nobisnopurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1473, 166, 'Shahagola', 'শাহাগোলা', '1noshahagolaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1474, 166, 'Bhonpara', 'ভোঁপড়া', '2nobhonparaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1475, 166, 'Ahsanganj', 'আহসানগঞ্জ', '3noahsanganjup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1476, 166, 'Panchupur', 'পাঁচুপুর', '4nopanchupurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1477, 166, 'Bisha', 'বিশা', '5nobishaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1478, 166, 'Maniary', 'মনিয়ারী', '6nomaniaryup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1479, 166, 'Kalikapur', 'কালিকাপুর', '7nokalikapurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1480, 166, 'Hatkalupara', 'হাটকালুপাড়া', '8nohatkaluparaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1481, 167, 'Khatteshawr', 'খট্টেশ্বর রাণীনগর', '1nokhatteshawrup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1482, 167, 'Kashimpur', 'কাশিমপুর', '2nokashimpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1483, 167, 'Gona', 'গোনা', '3nogonaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1484, 167, 'Paroil', 'পারইল', '4noparoilup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1485, 167, 'Borgoca', 'বরগাছা', '5noborgocaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1486, 167, 'Kaligram', 'কালিগ্রাম', '6nokaligramup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1487, 167, 'Ekdala', 'একডালা', '7noekdalaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1488, 167, 'Mirat', 'মিরাট', '8nomiratup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1489, 168, 'Barshail', 'বর্ষাইল', '1nobarshailup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1490, 168, 'Kritipur', 'কির্ত্তিপুর', '2nokritipurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1491, 168, 'Baktiarpur', 'বক্তারপুর', '3nobaktiarpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1492, 168, 'Tilakpur', 'তিলোকপুর', '4notilakpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1493, 168, 'Hapaniya', 'হাপানিয়া', '5nohapaniyaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1494, 168, 'Dubalhati', 'দুবলহাটী', '6nodubalhatiup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1495, 168, 'Boalia', 'বোয়ালিয়া', '7noboaliaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1496, 168, 'Hashaigari', 'হাঁসাইগাড়ী', '8nohashaigariup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1497, 168, 'Chandipur', 'চন্ডিপুর', '9nochandipurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1498, 168, 'Bolihar', 'বলিহার', '10noboliharup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1499, 168, 'Shekerpur', 'শিকারপুর', '11noshekerpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1500, 168, 'Shailgachhi', 'শৈলগাছী', '12noshailgachhiup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1501, 169, 'Nitpur', 'নিতপুর', 'nitpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1502, 169, 'Tetulia', 'তেঁতুলিয়া', '2notetuliaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1503, 169, 'Chhaor', 'ছাওড়', '3nochhaorup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1504, 169, 'Ganguria', 'গাঙ্গুরিয়া', '4noganguriaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1505, 169, 'Ghatnagar', 'ঘাটনগর', '5noghatnagarup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1506, 169, 'Moshidpur', 'মশিদপুর', '6nomoshidpurup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1507, 170, 'Sapahar', 'সাপাহার', '1nosapaharup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1508, 170, 'Tilna', 'তিলনা', '3notilnaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1509, 170, 'Aihai', 'আইহাই', '4noaihaiup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1510, 170, 'Shironti', 'শিরন্টী', '6noshirontiup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1511, 170, 'Goala', 'গোয়ালা', 'goalaup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1512, 170, 'Patari', 'পাতাড়ী', 'patariup.naogaon.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1513, 171, 'Nehalpur', 'নেহালপুর', 'nehalpurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1514, 171, 'Hariharnagar', 'হরিহরনগর', 'hariharnagarup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1515, 171, 'Haridaskati', 'হরিদাসকাটি', 'haridaskatiup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1516, 171, 'Shyamkur', 'শ্যামকুড়', 'shyamkurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1517, 171, 'Rohita', 'রোহিতা', 'rohitaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1518, 171, 'Maswimnagar', 'মশ্মিমনগর', 'maswimnagarup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1519, 171, 'Manoharpur', 'মনোহরপুর', 'manoharpurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1520, 171, 'Manirampur', 'মনিরামপুর', 'manirampurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1521, 171, 'Bhojgati', 'ভোজগাতি', 'bhojgatiup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1522, 171, 'Durbadanga', 'দুর্বাডাংগা', 'durbadangaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1523, 171, 'Dhakuria', 'ঢাকুরিয়া', 'dhakuriaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1524, 171, 'Jhanpa', 'ঝাঁপা', 'jhanpaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1525, 171, 'Chaluahati', 'চালুয়াহাটি', 'chaluahatiup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1526, 171, 'Khedapara', 'খেদাপাড়া', 'khedaparaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1527, 171, 'Khanpur', 'খানপুর', 'khanpurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1528, 171, 'Kultia', 'কুলটিয়া', 'kultiaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1529, 171, 'Kashimnagar', 'কাশিমনগর', 'kashimnagarup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1530, 172, 'Baghutia', 'বাঘুটিয়া', 'baghutia.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1531, 172, 'Chalishia', 'চলিশিয়া', 'chalishiaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1532, 172, 'Sundoli', 'সুন্দলী', 'sundoliup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1533, 172, 'Siddhipasha', 'সিদ্দিপাশা', 'siddhipashaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1534, 172, 'Sreedharpur', 'শ্রীধরপুর', 'sreedharpurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1535, 172, 'Subharara', 'শুভরাড়া', 'subhararaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1536, 172, 'Prambag', 'প্রেমবাগ', 'prambagup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1537, 172, 'Payra', 'পায়রা', 'payraup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1538, 173, 'Jaharpur', 'জহুরপুর', 'jaharpurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1539, 173, 'Jamdia', 'জামদিয়া', 'jamdiaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1540, 173, 'Darajhat', 'দরাজহাট', 'darajhatup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1541, 173, 'Dhalgram', 'ধলগ্রাম', 'dhalgramup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1542, 173, 'Narikelbaria', 'নারিকেলবাড়ীয়া', 'narikelbariaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1543, 173, 'Bandabilla', 'বন্দবিলা', 'bandabillaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1544, 173, 'Basuari', 'বাসুয়াড়ী', 'basuariup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1545, 173, 'Roypur', 'রায়পুর', 'roypurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1546, 173, 'Dohakula', 'দোহাকুলা', 'dohakulaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1547, 174, 'Chougachha', 'চৌগাছা', 'chougachhaup5.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1548, 174, 'Jagadishpur', 'জগদীশপুর', 'jagadishpurup6.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1549, 174, 'Dhuliani', 'ধুলিয়ানী', 'dhulianiup4.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1550, 174, 'Narayanpur', 'নারায়নপুর', 'narayanpurup10.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1551, 174, 'Patibila', 'পাতিবিলা', 'patibilaup7.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1552, 174, 'Pashapole', 'পাশাপোল', 'pashapoleup2.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1553, 174, 'Fulsara', 'ফুলসারা', 'fulsaraup1.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1554, 174, 'Singhajhuli', 'সিংহঝুলি', 'singhajhuliup3.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1555, 174, 'Sukpukhuria', 'সুখপুকুরিয়া', 'sukpukhuriaup11.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1556, 174, 'Swarupdaha', 'সরুপদাহ', 'swarupdahaup9.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1557, 174, 'Hakimpur', 'হাকিমপুর', 'hakimpurup8.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1558, 175, 'Gangananda', 'গংগানন্দপুর', 'ganganandapurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1559, 175, 'Gadkhali', 'গদখালী', 'gadkhaliup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1560, 175, 'Jhikargachha', 'ঝিকরগাছা', 'jhikargachhaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1561, 175, 'Nabharan', 'নাভারন', 'nabharanup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1562, 175, 'Nibaskhola', 'নির্বাসখোলা', 'nibaskholaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1563, 175, 'Panisara', 'পানিসারা', 'panisaraup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1564, 175, 'Bankra', 'বাঁকড়া', 'bankraup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1565, 175, 'Shankarpur', 'শংকরপুর', 'shankarpurup10.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1566, 175, 'Shimulia', 'শিমুলিয়া', 'shimuliaup3.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1567, 175, 'Hajirbagh', 'হাজিরবাগ', 'hajirbaghup9.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1568, 175, 'Magura', 'মাগুরা', 'maguraup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1569, 176, 'Sufalakati', 'সুফলাকাটি', 'sufalakatiup8.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1570, 176, 'Sagardari', 'সাগরদাড়ী', 'sagardariup2.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1571, 176, 'Majidpur', 'মজিদপুর', 'majidpurup3.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1572, 176, 'Mongolkot', 'মঙ্গলকোর্ট', 'mongolkotup5.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1573, 176, 'Bidyanandakati', 'বিদ্যানন্দকাটি', 'bidyanandakatiup4.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1574, 176, 'Panjia', 'পাজিয়া', 'panjiaup7.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1575, 176, 'Trimohini', 'ত্রিমোহিনী', 'trimohiniup1.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1576, 176, 'Gaurighona', 'গৌরিঘোনা', 'gaurighonaup9.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1577, 176, 'Keshabpur', 'কেশবপুর', 'keshabpurup6.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1578, 177, 'Lebutala', 'লেবুতলা', 'lebutalaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1579, 177, 'Ichhali', 'ইছালী', 'ichhaliup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1580, 177, 'Arabpur', 'আরবপুর', 'arabpurup9.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1581, 177, 'Upasahar', 'উপশহর', 'upasaharup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1582, 177, 'Kachua', 'কচুয়া', 'kachuaup13.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1583, 177, 'Kashimpur', 'কাশিমপুর', 'kashimpurup6.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1584, 177, 'Chanchra', 'চাঁচড়া', 'chanchraup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1585, 177, 'Churamankati', 'চূড়ামনকাটি', 'churamankatiup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1586, 177, 'Narendrapur', 'নরেন্দ্রপুর', 'narendrapurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1587, 177, 'Noapara', 'নওয়াপাড়া', 'noaparaup4.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1588, 177, 'Fathehpur', 'ফতেপুর', 'fathehpurup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1589, 177, 'Basundia', 'বসুন্দিয়া', 'basundiaup.jessore.gov.bd', '2025-09-15 02:52:39', '2025-09-15 02:52:39'),
(1590, 177, 'Ramnagar', 'রামনগর', 'ramnagarup.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1591, 177, 'Haibatpur', 'হৈবতপুর', 'haibatpurup.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1592, 177, 'Dearamodel', 'দেয়ারা মডেল', 'dearamodelup.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1593, 178, 'Ulshi', 'উলশী', 'ulshiup9.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1594, 178, 'Sharsha', 'শার্শা', 'sharshaup10.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1595, 178, 'Lakshmanpur', 'লক্ষণপুর', 'lakshmanpurup2.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1596, 178, 'Benapole', 'বেনাপোল', 'benapoleup4.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1597, 178, 'Bahadurpur', 'বাহাদুরপুর', 'bahadurpurup3.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1598, 178, 'Bagachra', 'বাগআচড়া', 'bagachraup8.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1599, 178, 'Putkhali', 'পুটখালী', 'putkhaliup5.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1600, 178, 'Nizampur', 'নিজামপুর', 'nizampurup11.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1601, 178, 'Dihi', 'ডিহি', 'dihiup1.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1602, 178, 'Goga', 'গোগা', 'gogaup6.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1603, 178, 'Kayba', 'কায়বা', 'kaybaup7.jessore.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1604, 179, 'Anulia', 'আনুলিয়া', 'anuliaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1605, 179, 'Assasuni', 'আশাশুনি', 'assasuniup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1606, 179, 'Kadakati', 'কাদাকাটি', 'kadakatiup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1607, 179, 'Kulla', 'কুল্যা', 'kullaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1608, 179, 'Khajra', 'খাজরা', 'khajraup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1609, 179, 'Durgapur', 'দরগাহপুর', 'durgapurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1610, 179, 'Pratapnagar', 'প্রতাপনগর', 'pratapnagarup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1611, 179, 'Budhhata', 'বুধহাটা', 'budhhataup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1612, 179, 'Baradal', 'বড়দল', 'baradalup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1613, 179, 'Sreeula', 'শ্রীউলা', 'sreeulaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1614, 179, 'Sobhnali', 'শোভনালী', 'sobhnaliup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1615, 180, 'Kulia', 'কুলিয়া', 'kuliaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1616, 180, 'Debhata', 'দেবহাটা', 'debhataup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1617, 180, 'Noapara', 'নওয়াপাড়া', 'noaparaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1618, 180, 'Parulia', 'পারুলিয়া', 'paruliaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1619, 180, 'Sakhipur', 'সখিপুর', 'sakhipurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1620, 181, 'Kushadanga', 'কুশোডাংগা', 'kushadangaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1621, 181, 'Keralkata', 'কেরালকাতা', 'keralkataup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1622, 181, 'Keragachhi', 'কেঁড়াগাছি', 'keragachhiup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1623, 181, 'Kaila', 'কয়লা', 'kailaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1624, 181, 'Jallabad', 'জালালাবাদ', 'jallabadup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1625, 181, 'Jogikhali', 'যুগিখালী', 'jogikhaliup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1626, 181, 'Langaljhara', 'লাঙ্গলঝাড়া', 'langaljharaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1627, 181, 'Sonabaria', 'সোনাবাড়িয়া', 'sonabariaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1628, 181, 'Helatala', 'হেলাতলা', 'helatalaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1629, 181, 'Chandanpur', 'চন্দনপুর', 'chandanpurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1630, 181, 'Deara', 'দেয়ারা', 'dearaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1631, 181, 'Joynagar', 'জয়নগর', 'joynagarup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1632, 182, 'Shibpur', 'শিবপুর', 'shibpurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1633, 182, 'Labsa', 'লাবসা', 'labsaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1634, 182, 'Bhomra', 'ভোমরা', 'bhomraup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1635, 182, 'Brahmarajpur', 'ব্রক্ষ্মরাজপুর', 'brahmarajpurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1636, 182, 'Balli', 'বল্লী', 'balliup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1637, 182, 'Banshdaha', 'বাঁশদহ', 'banshdahaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1638, 182, 'Baikari', 'বৈকারী', 'baikariup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1639, 182, 'Fingri', 'ফিংড়ি', 'fingriup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1640, 182, 'Dhulihar', 'ধুলিহর', 'dhuliharup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1641, 182, 'Jhaudanga', 'ঝাউডাঙ্গা', 'jhaudangaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1642, 182, 'Ghona', 'ঘোনা', 'ghonaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1643, 182, 'Kuskhali', 'কুশখালী', 'kuskhaliup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1644, 182, 'Alipur', 'আলিপুর', 'alipurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1645, 182, 'Agardari', 'আগরদাড়ী', 'agardariup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1646, 183, 'Atulia', 'আটুলিয়া', 'atuliaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1647, 183, 'Ishwaripur', 'ঈশ্বরীপুর', 'ishwaripurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1648, 183, 'Kaikhali', 'কৈখালী', 'kaikhaliup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1649, 183, 'Kashimari', 'কাশিমাড়ী', 'kashimariup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1650, 183, 'Nurnagar', 'নুরনগর', 'nurnagarup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1651, 183, 'Padmapukur', 'পদ্মপুকুর', 'padmapukurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1652, 183, 'Burigoalini', 'বুড়িগোয়ালিনী', 'burigoaliniup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1653, 183, 'Bhurulia', 'ভুরুলিয়া', 'bhuruliaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1654, 183, 'Munshiganj', 'মুন্সীগজ্ঞ', 'munshiganjup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1655, 183, 'Ramjannagar', 'রমজাননগর', 'ramjannagarup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1656, 183, 'Shyamnagar', 'শ্যামনগর', 'shyamnagarup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1657, 183, 'Gabura', 'গাবুরা', 'gaburaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1658, 184, 'Sarulia', 'সরুলিয়া', 'saruliaup3.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1659, 184, 'Magura', 'মাগুরা', 'maguraup8.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1660, 184, 'Nagarghata', 'নগরঘাটা', 'nagarghataup1.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1661, 184, 'Dhandia', 'ধানদিয়া', 'dhandiaup1.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1662, 184, 'Tentulia', 'তেতুলিয়া', 'tentuliaup5.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1663, 184, 'Tala', 'তালা', 'talaup6.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1664, 184, 'Jalalpur', 'জালালপুর', 'jalalpurup11.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1665, 184, 'Khesra', 'খেশরা', 'khesraup10.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1666, 184, 'Khalishkhali', 'খলিশখালী', 'khalishkhaliup9.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1667, 184, 'Khalilnagar', 'খলিলনগর', 'khalilnagarup12.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1668, 184, 'Kumira', 'কুমিরা', 'kumiraup4.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1669, 184, 'Islamkati', 'ইসলামকাটি', 'islamkatiup7.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1670, 185, 'Kushlia', 'কুশুলিয়া', 'kushliaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1671, 185, 'Champaphul', 'চাম্পাফুল', 'champaphulup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1672, 185, 'Tarali', 'তারালী', 'taraliup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1673, 185, 'Dakshin Sreepur', 'দক্ষিণ শ্রীপুর', 'dakshinsreepurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1674, 185, 'Dhalbaria', 'ধলবাড়িয়া', 'dhalbariaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1675, 185, 'Nalta', 'নলতা', 'naltaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1676, 185, 'Bishnupur', 'বিষ্ণুপুর', 'bishnupurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1677, 185, 'Bharasimla', 'ভাড়াশিমলা', 'bharasimlaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1678, 185, 'Mathureshpur', 'মথুরেশপুর', 'mathureshpurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1679, 185, 'Ratanpur', 'রতনপুর', 'ratanpurup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1680, 185, 'Mautala', 'মৌতলা', 'mautalaup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1681, 185, 'Krishnanagar', 'কৃষ্ণনগর', 'krishnanagarup.satkhira.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1682, 186, 'Dariapur', 'দারিয়াপুর', 'dariapurup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1683, 186, 'Monakhali', 'মোনাখালী', 'monakhali.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1684, 186, 'Bagowan', 'বাগোয়ান', 'bagowanup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1685, 186, 'Mohajanpur', 'মহাজনপুর', 'mohajanpurup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1686, 187, 'Amjhupi', 'আমঝুপি', 'amjhupi.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1687, 187, 'Pirojpur', 'পিরোজপুর', 'pirojpurup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1688, 187, 'Kutubpur', 'কতুবপুর', 'kutubpurup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1689, 187, 'Amdah', 'আমদহ', 'amdahup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1690, 187, 'Buripota', 'বুড়িপোতা', 'buripotaup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1691, 188, 'Tentulbaria', 'তেঁতুলবাড়ীয়া', 'tentulbaria.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1692, 188, 'Kazipur', 'কাজিপুর', 'kazipurup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1693, 188, 'Bamondi', 'বামন্দী', 'bamondiup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1694, 188, 'Motmura', 'মটমুড়া', 'motmuraup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1695, 188, 'Sholotaka', 'ষোলটাকা', 'sholotakaup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1696, 188, 'Shaharbati', 'সাহারবাটী', 'shaharbatiup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1697, 188, 'Dhankolla', 'ধানখোলা', 'dhankollaup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1698, 188, 'Raipur', 'রায়পুর', 'raipurup.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1699, 188, 'Kathuli', 'কাথুলী', 'kathuli.meherpur.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1700, 189, 'Sheikhati', 'সেখহাটী', 'sheikhatiup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1701, 189, 'Tularampur', 'তুলারামপুর', 'tularampurup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1702, 189, 'Kalora', 'কলোড়া', 'kaloraup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1703, 189, 'Shahabad', 'শাহাবাদ', 'shahabadup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1704, 189, 'Bashgram', 'বাশগ্রাম', 'bashgramup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1705, 189, 'Habokhali', 'হবখালী', 'habokhaliup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1706, 189, 'Maijpara', 'মাইজপাড়া', 'maijparaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1707, 189, 'Bisali', 'বিছালী', 'bisaliup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1708, 189, 'Chandiborpur', 'চন্ডিবরপুর', 'chandiborpurup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1709, 189, 'Bhadrabila', 'ভদ্রবিলা', 'bhadrabilaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1710, 189, 'Auria', 'আউড়িয়া', 'auriaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1711, 189, 'Singasholpur', 'সিঙ্গাশোলপুর', 'singasholpurup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1712, 189, 'Mulia', 'মুলিয়া', 'muliaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1713, 190, 'Lohagora', 'লোহাগড়া', 'lohagoraup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1714, 190, 'Kashipur', 'কাশিপুর', 'kashipurup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1715, 190, 'Naldi', 'নলদী', 'naldiup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1716, 190, 'Noagram', 'নোয়াগ্রাম', 'noagramup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1717, 190, 'Lahuria', 'লাহুড়িয়া', 'lahuriaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1718, 190, 'Mallikpur', 'মল্লিকপুর', 'mallikpurup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1719, 190, 'Salnagar', 'শালনগর', 'salnagarup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1720, 190, 'Lakshmipasha', 'লক্ষীপাশা', 'lakshmipashaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1721, 190, 'Joypur', 'জয়পুর', 'joypurup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1722, 190, 'Kotakol', 'কোটাকোল', 'kotakolup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1723, 190, 'Digholia', 'দিঘলিয়া', 'digholiaup1.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1724, 190, 'Itna', 'ইতনা', 'itnaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1725, 191, 'Jaynagor', 'জয়নগর', 'jaynagorup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1726, 191, 'Pahordanga', 'পহরডাঙ্গা', 'pahordangaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1727, 191, 'Babrahasla', 'বাবরা-হাচলা', 'babrahaslaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1728, 191, 'Salamabad', 'সালামাবাদ', 'salamabadup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1729, 191, 'Baioshona', 'বাঐসোনা', 'baioshonaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1730, 191, 'Chacuri', 'চাচুড়ী', 'chacuriup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1731, 191, 'Hamidpur', 'হামিদপুর', 'hamidpurup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1732, 191, 'Peroli', 'পেড়লী', 'peroliup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1733, 191, 'Khashial', 'খাসিয়াল', 'khashialup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1734, 191, 'Purulia', 'পুরুলিয়া', 'puruliaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1735, 191, 'Kalabaria', 'কলাবাড়ীয়া', 'kalabariaup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1736, 191, 'Mauli', 'মাউলী', 'mauliup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1737, 191, 'Boronaleliasabad', 'বড়নাল-ইলিয়াছাবাদ', 'boronaleliasabadup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1738, 191, 'Panchgram', 'পাঁচগ্রাম', 'panchgramup.narail.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1739, 192, 'Alukdia', 'আলুকদিয়া', 'alukdia.chuadanga.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1740, 192, 'Mominpur', 'মোমিনপুর', 'mominpur.chuadanga.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1741, 192, 'Titudah', 'তিতুদাহ', 'titudah.chuadanga.gov.bd', '2025-09-15 02:52:40', '2025-09-15 02:52:40'),
(1742, 192, 'Shankarchandra', 'শংকরচন্দ্র', 'shankarchandra.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1743, 192, 'Begumpur', 'বেগমপুর', 'begumpur.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1744, 192, 'Kutubpur', 'কুতুবপুর', 'kutubpur.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1745, 192, 'Padmabila', 'পদ্মবিলা', 'padmabila.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1746, 193, 'Bhangbaria', 'ভাংবাড়ীয়া', 'bhangbaria.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1747, 193, 'Baradi', 'বাড়াদী', 'baradiup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1748, 193, 'Gangni', 'গাংনী', 'gangniup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1749, 193, 'Khadimpur', 'খাদিমপুর', 'khadimpurup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1750, 193, 'Jehala', 'জেহালা', 'jehalaup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1751, 193, 'Belgachi', 'বেলগাছি', 'belgachiup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1752, 193, 'Dauki', 'ডাউকী', 'daukiup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1753, 193, 'Jamjami', 'জামজামি', 'jamjamiup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1754, 193, 'Nagdah', 'নাগদাহ', 'nagdahup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1755, 193, 'Kashkorara', 'খাসকররা', 'kashkoraraup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1756, 193, 'Chitla', 'চিৎলা', 'chitlaup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1757, 193, 'Kalidashpur', 'কালিদাসপুর', 'kalidashpurup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1758, 193, 'Kumari', 'কুমারী', 'kumariup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1759, 193, 'Hardi', 'হারদী', 'hardiup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1760, 193, 'Ailhash', 'আইলহাঁস', 'ailhashup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1761, 194, 'Damurhuda', 'দামুড়হুদা', 'damurhudaup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1762, 194, 'Karpashdanga', 'কার্পাসডাঙ্গা', 'karpashdanga.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1763, 194, 'Natipota', 'নতিপোতা', 'natipota.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1764, 194, 'Hawli', 'হাওলী', 'hawli.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1765, 194, 'Kurulgachhi', 'কুড়ালগাছী', 'kurulgachhi.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1766, 194, 'Perkrishnopur Madna', 'পারকৃষ্ণপুর মদনা', 'perkrishnopurmadna.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1767, 194, 'Juranpur', 'জুড়ানপুর', 'juranpurup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1768, 195, 'Uthali', 'উথলী', 'uthaliup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1769, 195, 'Andulbaria', 'আন্দুলবাড়ীয়া', 'andulbaria.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1770, 195, 'Banka', 'বাঁকা', 'bankaup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1771, 195, 'Shimanto', 'সীমান্ত', 'shimanto.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1772, 195, 'Raypur', 'রায়পুর', 'raypurup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1773, 195, 'Hasadah', 'হাসাদাহ', 'hasadahup.chuadanga.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1774, 196, 'Hatash Haripur', 'হাটশ হরিপুর', '1nohatashharipurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1775, 196, 'Barkhada', 'বারখাদা', '2nobarkhadaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1776, 196, 'Mazampur', 'মজমপুর', '3nomazampurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1777, 196, 'Bottail', 'বটতৈল', '4nobottailup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1778, 196, 'Alampur', 'আলামপুর', '5noalampurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41');
INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(1779, 196, 'Ziaraakhi', 'জিয়ারাখী', '6noziaraakhiup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1780, 196, 'Ailchara', 'আইলচারা', '7noailcharaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1781, 196, 'Patikabari', 'পাটিকাবাড়ী', '8nopatikabariup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1782, 196, 'Jhaudia', 'ঝাউদিয়া', '9nojhaudiaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1783, 196, 'Ujangram', 'উজানগ্রাম', '10noujangramup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1784, 196, 'Abdulpur', 'আব্দালপুর', '11noabdulpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1785, 196, 'Harinarayanpur', 'হরিনারায়নপুর', '12noharinarayanpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1786, 196, 'Monohardia', 'মনোহরদিয়া', '13nomonohardiaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1787, 196, 'Goswami Durgapur', 'গোস্বামী দুর্গাপুর', '14nogoswamidurgapurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1788, 197, 'Kaya', 'কয়া', '1nokayaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1789, 197, 'Jagonnathpur', 'জগন্নাথপুর', '3nojagonnathpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1790, 197, 'Sadki', 'সদকী', '4nosadkiup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1791, 197, 'Shelaidah', 'শিলাইদহ', '2noshelaidahup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1792, 197, 'Nandolalpur', 'নন্দলালপুর', '5nonandolalpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1793, 197, 'Chapra', 'চাপড়া', '6nochapraup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1794, 197, 'Bagulat', 'বাগুলাট', '7nobagulatup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1795, 197, 'Jaduboyra', 'যদুবয়রা', '8nojaduboyraup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1796, 197, 'Chadpur', 'চাঁদপুর', '9nochadpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1797, 197, 'Panti', 'পান্টি', '10nopantiup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1798, 197, 'Charsadipur', 'চরসাদীপুর', '11nocharsadipurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1799, 198, 'Khoksa', 'খোকসা', '1nokhoksaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1800, 198, 'Osmanpur', 'ওসমানপুর', '2noosmanpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1801, 198, 'Janipur', 'জানিপুর', '4nojanipurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1802, 198, 'Shimulia', 'শিমুলিয়া', '5noshimuliaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1803, 198, 'Joyntihazra', 'জয়ন্তীহাজরা', '8nojoyntihazraup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1804, 198, 'Ambaria', 'আমবাড়ীয়া', '9noambariaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1805, 198, 'Bethbaria', 'বেতবাড়ীয়া', '3nobethbariaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1806, 198, 'Shomospur', 'শোমসপুর', '6noshomospurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1807, 198, 'Gopgram', 'গোপগ্রাম', 'gopgram7up.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1808, 199, 'Chithalia', 'চিথলিয়া', 'chithaliaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1809, 199, 'Bahalbaria', 'বহলবাড়ীয়া', 'bahalbariaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1810, 199, 'Talbaria', 'তালবাড়ীয়া', 'talbariaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1811, 199, 'Baruipara', 'বারুইপাড়া', 'baruiparaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1812, 199, 'Fulbaria', 'ফুলবাড়ীয়া', 'fulbariaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1813, 199, 'Amla', 'আমলা', 'amlaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1814, 199, 'Sadarpur', 'সদরপুর', 'sadarpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1815, 199, 'Chhatian', 'ছাতিয়ান', 'chhatianup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1816, 199, 'Poradaha', 'পোড়াদহ', 'poradahaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1817, 199, 'Kursha', 'কুর্শা', 'kurshaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1818, 199, 'Ambaria', 'আমবাড়ীয়া', 'ambariaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1819, 199, 'Dhubail', 'ধূবইল', 'dhubailup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1820, 199, 'Malihad', 'মালিহাদ', '11nomalihadup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1821, 200, 'Daulatpur', 'দৌলতপুর', 'daulatpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1822, 200, 'Adabaria', 'ড়ীয়া', 'adabariaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1823, 200, 'Hogolbaria', 'হোগলবাড়ীয়া', 'hogolbariaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1824, 200, 'Boalia', 'বোয়ালি', 'boaliaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1825, 200, 'Philipnagor', 'ফিলিপনগর', 'philipnagorup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1826, 200, 'Aria', 'আড়িয়া', 'ariaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1827, 200, 'Khalishakundi', 'খলিশাকুন্ডি', 'khalishakundiup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1828, 200, 'Chilmary', 'চিলমারী', 'chilmaryup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1829, 200, 'Mothurapur', 'মথুরাপুর', 'mothurapurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1830, 200, 'Pragpur', 'প্রাগপুর', 'pragpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1831, 200, 'Piarpur', 'পিয়ারপুর', 'piarpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1832, 200, 'Moricha', 'মরিচা', 'morichaup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1833, 200, 'Refaitpur', 'রিফাইতপুর', '9norefaitpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1834, 200, 'Ramkrishnopur', 'রামকৃষ্ণপুর', '5noramkrishnopurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1835, 201, 'Dharampur', 'ধরমপুর', '5nodharampurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1836, 201, 'Bahirchar', 'বাহিরচর', '3nobahircharup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1837, 201, 'Mukarimpur', 'মোকারিমপুর', '2nomukarimpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1838, 201, 'Juniadah', 'জুনিয়াদহ', '6nojuniadahup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1839, 201, 'Chandgram', 'চাঁদগ্রাম', '4nochandgramup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1840, 201, 'Bahadurpur', 'বাহাদুরপুর', '1nobahadurpurup.kushtia.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1841, 202, 'Dhaneshwargati', 'ধনেশ্বরগাতী', 'dhaneshwargatiup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1842, 202, 'Talkhari', 'তালখড়ি', 'talkhariup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1843, 202, 'Arpara', 'আড়পাড়া', 'arparaup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1844, 202, 'Shatakhali', 'শতখালী', 'shatakhaliup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1845, 202, 'Shalikha', 'শালিখা', 'shalikhaup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1846, 202, 'Bunagati', 'বুনাগাতী', 'bunagatiup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1847, 202, 'Gongarampur', 'গঙ্গারামপুর', 'gongarampurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1848, 203, 'Goyespur', 'গয়েশপুর', 'goyespurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1849, 203, 'Sreekol', 'শ্রীকোল', 'sreekolup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1850, 203, 'Dariapur', 'দ্বারিয়াপুর', 'dariapurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1851, 203, 'Kadirpara', 'কাদিরপাড়া', 'kadirparaup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1852, 203, 'Shobdalpur', 'সব্দালপুর', 'shobdalpurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1853, 203, 'Sreepur', 'শ্রীপুর', 'sreepurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1854, 203, 'Nakol', 'নাকোল', 'nakolup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1855, 203, 'Amalshar', 'আমলসার', 'amalsharup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1856, 204, 'Hazipur', 'হাজীপুর', 'hazipurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1857, 204, 'Atharokhada', 'আঠারখাদা', 'atharokhadaup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1858, 204, 'Kosundi', 'কছুন্দী', 'kosundiup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1859, 204, 'Bogia', 'বগিয়া', 'bogiaup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1860, 204, 'Hazrapur', 'হাজরাপুর', 'hazrapurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1861, 204, 'Raghobdair', 'রাঘবদাইড়', 'raghobdairup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1862, 204, 'Jagdal', 'জগদল', 'jagdalup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1863, 204, 'Chawlia', 'চাউলিয়া', 'chawliaup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1864, 204, 'Satrijitpur', 'শত্রুজিৎপুর', 'satrijitpurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1865, 204, 'Baroilpolita', 'বেরইল পলিতা', 'baroilpolitaup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1866, 204, 'Kuchiamora', 'কুচিয়ামো', 'kuchiamoraup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1867, 204, 'Gopalgram', 'গোপালগ্রাম', 'gopalgramup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1868, 204, 'Moghi', 'মঘী', 'moghiup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1869, 205, 'Digha', 'দীঘা', 'dighaup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1870, 205, 'Nohata', 'নহাটা', 'nohataup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1871, 205, 'Palashbaria', 'পলাশবাড়ীয়া', 'palashbariaup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1872, 205, 'Babukhali', 'বাবুখালী', 'babukhaliup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1873, 205, 'Balidia', 'বালিদিয়া', 'balidiaup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1874, 205, 'Binodpur', 'বিনোদপুর', 'binodpurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1875, 205, 'Mohammadpur', 'মহম্মদপুর', 'mohammadpurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1876, 205, 'Rajapur', 'রাজাপুর', 'rajapurup.magura.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1877, 206, 'Horidhali', 'হরিঢালী', 'horidhaliup.khulna.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1878, 206, 'Goroikhali', 'গড়ইখালী', 'goroikhaliup.khulna.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1879, 206, 'Kopilmuni', 'কপিলমুনি', 'kopilmuniup.khulna.gov.bd', '2025-09-15 02:52:41', '2025-09-15 02:52:41'),
(1880, 206, 'Lota', 'লতা', 'lotaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1881, 206, 'Deluti', 'দেলুটি', 'delutiup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1882, 206, 'Loskor', 'লস্কর', 'loskorup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1883, 206, 'Godaipur', 'গদাইপুর', 'godaipurup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1884, 206, 'Raruli', 'রাড়ুলী', 'www.raruliup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1885, 206, 'Chandkhali', 'চাঁদখালী', 'chandkhaliup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1886, 206, 'Soladana', 'সোলাদানা', 'soladanaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1887, 207, 'Fultola', 'ফুলতলা', 'www.fultolaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1888, 207, 'Damodar', 'দামোদর', 'www.damodarup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1889, 207, 'Atra Gilatola', 'আটরা গিলাতলা', 'www.atragilatolaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1890, 207, 'Jamira', 'জামিরা', 'www.jamiraup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1891, 208, 'Senhati', 'সেনহাটি', 'www.senhatiup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1892, 208, 'Gajirhat', 'গাজীরহাট', 'www.gajirhatup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1893, 208, 'Barakpur', 'বারাকপুর', 'www.barakpurup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1894, 208, 'Aronghata', 'আড়ংঘাটা', 'www.aronghataup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1895, 208, 'Jogipol', 'যোগীপোল', 'www.jogipolup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1896, 208, 'Digholia', 'দিঘলিয়া', 'www.digholiaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1897, 209, 'Aichgati', 'আইচগাতী', 'aichgatiup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1898, 209, 'Srifoltola', 'শ্রীফলতলা', 'srifoltolaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1899, 209, 'Noihati', 'নৈহাটি', 'noihatiup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1900, 209, 'Tsb', 'টিএসবি', 'tsbup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1901, 209, 'Ghatvog', 'ঘাটভোগ', 'ghatvogup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1902, 210, 'Terokhada', 'তেরখাদা', 'terokhadaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1903, 210, 'Chagladoho', 'ছাগলাদহ', 'chagladohoup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1904, 210, 'Barasat', 'বারাসাত', 'www.barasatup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1905, 210, 'Sochiadaho', 'সাচিয়াদাহ', 'www.sochiadahoup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1906, 210, 'Modhupur', 'মধুপুর', 'www.modhupurup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1907, 210, 'Ajgora', 'আজগড়া', 'www.ajgoraup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1908, 211, 'Dumuria', 'ডুমুরিয়া', 'dumuriaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1909, 211, 'Magurghona', 'মাগুরাঘোনা', 'magurghonaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1910, 211, 'Vandarpara', 'ভান্ডারপাড়া', 'vandarparaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1911, 211, 'Sahos', 'সাহস', 'sahosup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1912, 211, 'Rudaghora', 'রুদাঘরা', 'rudaghoraup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1913, 211, 'Ghutudia', 'গুটুদিয়া', 'ghutudiaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1914, 211, 'Shovna', 'শোভনা', 'shovnaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1915, 211, 'Khornia', 'খর্ণিয়া', 'khorniaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1916, 211, 'Atlia', 'আটলিয়া', 'atliaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1917, 211, 'Dhamalia', 'ধামালিয়া', 'dhamaliaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1918, 211, 'Raghunathpur', 'রঘুনাথপুর', 'raghunathpurup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1919, 211, 'Rongpur', 'রংপুর', 'rongpurup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1920, 211, 'Shorafpur', 'শরাফপুর', 'shorafpurup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1921, 211, 'Magurkhali', 'মাগুরখালি', 'magurkhaliup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1922, 212, 'Botiaghata', 'বটিয়াঘাটা', 'www.botiaghataup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1923, 212, 'Amirpur', 'আমিরপুর', 'www.amirpurup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1924, 212, 'Gongarampur', 'গঙ্গারামপুর', 'www.gongarampurup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1925, 212, 'Surkhali', 'সুরখালী', 'www.surkhaliup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1926, 212, 'Vandarkot', 'ভান্ডারকোট', 'www.vandarkotup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1927, 212, 'Baliadanga', 'বালিয়াডাঙ্গা', 'www.baliadangaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1928, 212, 'Jolma', 'জলমা', 'www.jolmaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1929, 213, 'Dakop', 'দাকোপ', 'www.dakopup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1930, 213, 'Bajua', 'বাজুয়া', 'bajuaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1931, 213, 'Kamarkhola', 'কামারখোলা', 'www.kamarkholaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1932, 213, 'Tildanga', 'তিলডাঙ্গা', 'www.tildangaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1933, 213, 'Sutarkhali', 'সুতারখালী', 'www.sutarkhaliup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1934, 213, 'Laudoba', 'লাউডোব', 'laudobaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1935, 213, 'Pankhali', 'পানখালী', 'pankhaliup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1936, 213, 'Banishanta', 'বানিশান্তা', 'banishantaup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1937, 213, 'Koilashgonj', 'কৈলাশগঞ্জ', 'koilashgonjup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1938, 214, 'Koyra', 'কয়রা', 'koyraup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1939, 214, 'Moharajpur', 'মহারাজপুর', 'moharajpurup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1940, 214, 'Moheswaripur', 'মহেশ্বরীপুর', 'moheswaripurup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1941, 214, 'North Bedkashi', 'উত্তর বেদকাশী', 'northbedkashiup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1942, 214, 'South Bedkashi', 'দক্ষিণ বেদকাশী', 'southbedkashiup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1943, 214, 'Amadi', 'আমাদি', 'amadiup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1944, 214, 'Bagali', 'বাগালী', 'bagaliup.khulna.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1945, 215, 'Betaga', 'বেতাগা', 'betagaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1946, 215, 'Lakhpur', 'লখপুর', 'lakhpurup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1947, 215, 'Fakirhat', 'ফকিরহাট', 'fakirhatup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1948, 215, 'Bahirdia-Mansa', 'বাহিরদিয়া-মানসা', 'bahirdiamansaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1949, 215, 'Piljanga', 'পিলজংগ', 'piljangaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1950, 215, 'Naldha-Mouvhog', 'নলধা-মৌভোগ', 'naldhamauvhogup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1951, 215, 'Mulghar', 'মূলঘর', 'mulgharup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1952, 215, 'Suvhadia', 'শুভদিয়া', 'suvhadiaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1953, 216, 'Karapara', 'কাড়াপাড়া', 'karaparaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1954, 216, 'Bamorta', 'বেমরতা', 'bamortaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1955, 216, 'Gotapara', 'গোটাপাড়া', 'gotaparaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1956, 216, 'Bishnapur', 'বিষ্ণুপুর', 'bishnapurup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1957, 216, 'Baruipara', 'বারুইপাড়া', 'baruiparaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1958, 216, 'Jatharapur', 'যাত্রাপুর', 'jatharapurup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1959, 216, 'Shaitgomboj', 'ষাটগুম্বজ', 'shaitgombojup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1960, 216, 'Khanpur', 'খানপুর', 'khanpurup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1961, 216, 'Rakhalgachi', 'রাখালগাছি', 'rakhalgachiup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1962, 216, 'Dema', 'ডেমা', 'demaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1963, 217, 'Udoypur', 'উদয়পুর', 'udoypurup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1964, 217, 'Chunkhola', 'চুনখোলা', 'chunkholaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1965, 217, 'Gangni', 'গাংনী', 'gangniup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1966, 217, 'Kulia', 'কুলিয়া', 'kuliaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1967, 217, 'Gaola', 'গাওলা', 'gaolaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1968, 217, 'Kodalia', 'কোদালিয়া', 'kodaliaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1969, 217, 'Atjuri', 'আটজুড়ী', 'atjuriup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1970, 218, 'Dhanshagor', 'ধানসাগর', 'dhanshagorup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1971, 218, 'Khontakata', 'খোন্তাকাটা', 'khontakataup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1972, 218, 'Rayenda', 'রায়েন্দা', 'rayendaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1973, 218, 'Southkhali', 'সাউথখালী', 'southkhaliup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1974, 219, 'Gouramva', 'গৌরম্ভা', 'gouramvaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1975, 219, 'Uzzalkur', 'উজলকুড়', 'uzzalkurup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1976, 219, 'Baintala', 'বাইনতলা', 'baintalaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1977, 219, 'Rampal', 'রামপাল', 'rampalup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1978, 219, 'Rajnagar', 'রাজনগর', 'rajnagarup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1979, 219, 'Hurka', 'হুড়কা', 'hurkaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1980, 219, 'Perikhali', 'পেড়িখালী', 'perikhaliup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1981, 219, 'Vospatia', 'ভোজপাতিয়া', 'vospatiaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1982, 219, 'Mollikerbar', 'মল্লিকেরবেড়', 'mollikerbarup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1983, 219, 'Bastoli', 'বাঁশতলী', 'bastoliup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1984, 220, 'Teligati', 'তেলিগাতী', 'teligatiup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1985, 220, 'Panchakaran', 'পঞ্চকরণ', 'panchakaranup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1986, 220, 'Putikhali', 'পুটিখালী', 'putikhaliup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1987, 220, 'Daibagnyahati', 'দৈবজ্ঞহাটি', 'daibagnyahatiup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1988, 220, 'Ramchandrapur', 'রামচন্দ্রপুর', 'ramchandrapurup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1989, 220, 'Chingrakhali', 'চিংড়াখালী', 'chingrakhaliup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1990, 220, 'Jiudhara', 'জিউধরা', 'jiudharaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1991, 220, 'Hoglapasha', 'হোগলাপাশা', 'hoglapashaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1992, 220, 'Banagram', 'বনগ্রাম', 'banagramup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1993, 220, 'Balaibunia', 'বলইবুনিয়া', 'balaibuniaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1994, 220, 'Hoglabunia', 'হোগলাবুনিয়া', 'hoglabuniaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1995, 220, 'Baharbunia', 'বহরবুনিয়া', 'baharbuniaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1996, 220, 'Morrelganj', 'মোড়েলগঞ্জ', 'morrelganjup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1997, 220, 'Khaulia', 'খাউলিয়া', 'khauliaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1998, 220, 'Nishanbaria', 'নিশানবাড়িয়া', 'nishanbariaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(1999, 220, 'Baraikhali', 'বারইখালী', 'baraikhaliup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2000, 221, 'Gojalia', 'গজালিয়া', 'gojaliaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2001, 221, 'Dhopakhali', 'ধোপাখালী', 'dhopakhaliup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2002, 221, 'Moghia', 'মঘিয়া', 'moghiaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2003, 221, 'Kachua', 'কচুয়া', 'kachuaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2004, 221, 'Gopalpur', 'গোপালপুর', 'gopalpurup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2005, 221, 'Raripara', 'রাড়ীপাড়া', 'rariparaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2006, 221, 'Badhal', 'বাধাল', 'badhalup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2007, 222, 'Burrirdangga', 'বুড়িরডাঙ্গা', 'burrirdanggaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2008, 222, 'Mithakhali', 'মিঠাখালী', 'mithakhaliup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2009, 222, 'Sonailtala', 'সোনাইলতলা', 'sonailtalaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2010, 222, 'Chadpai', 'চাঁদপাই', 'chadpaiup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2011, 222, 'Chila', 'চিলা', 'chilaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2012, 222, 'Sundarban', 'সুন্দরবন', 'sundarbanup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2013, 223, 'Barobaria', 'বড়বাড়িয়া', 'barobariaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2014, 223, 'Kalatala', 'কলাতলা', 'kalatalaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2015, 223, 'Hizla', 'হিজলা', 'hizlaup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2016, 223, 'Shibpur', 'শিবপুর', 'shibpurup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2017, 223, 'Chitalmari', 'চিতলমারী', 'chitalmariup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2018, 223, 'Charbaniri', 'চরবানিয়ারী', 'charbaniriup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2019, 223, 'Shantoshpur', 'সন্তোষপুর', 'shantoshpurup.bagerhat.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2020, 224, 'Sadhuhati', 'সাধুহাটী', 'sadhuhatiup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2021, 224, 'Modhuhati', 'মধুহাটী', 'modhuhatiup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2022, 224, 'Saganna', 'সাগান্না', 'sagannaup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2023, 224, 'Halidhani', 'হলিধানী', 'halidhaniup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2024, 224, 'Kumrabaria', 'কুমড়াবাড়ীয়া', 'kumrabariaup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2025, 224, 'Ganna', 'গান্না', 'gannaup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2026, 224, 'Maharazpur', 'মহারাজপুর', 'maharazpurup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2027, 224, 'Paglakanai', 'পাগলাকানাই', 'paglakanaiup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2028, 224, 'Porahati', 'পোড়াহাটী', 'porahatiup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2029, 224, 'Harishongkorpur', 'হরিশংকরপুর', 'harishongkorpurup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2030, 224, 'Padmakar', 'পদ্মাকর', 'padmakarup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2031, 224, 'Dogachhi', 'দোগাছি', 'dogachhiup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2032, 224, 'Furshondi', 'ফুরসন্দি', 'furshondiup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2033, 224, 'Ghorshal', 'ঘোড়শাল', 'ghorshalup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2034, 224, 'Kalicharanpur', 'কালীচরণপুর', 'kalicharanpurup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2035, 224, 'Surat', 'সুরাট', 'suratup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2036, 224, 'Naldanga', 'নলডাঙ্গা', 'naldangaup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2037, 225, 'Tribeni', 'ত্রিবেনী', 'tribeniup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2038, 225, 'Mirzapur', 'মির্জাপুর', 'mirzapurup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2039, 225, 'Dignagore', 'দিগনগর', 'dignagoreup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2040, 225, 'Kancherkol', 'কাঁচেরকোল', 'kancherkolup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2041, 225, 'Sarutia', 'সারুটিয়া', 'sarutiaup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2042, 225, 'Hakimpur', 'হাকিমপুর', 'hakimpurup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2043, 225, 'Dhaloharachandra', 'ধলহরাচন্দ্র', 'dhaloharachandraup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2044, 225, 'Manoharpur', 'মনোহরপুর', 'manoharpurup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2045, 225, 'Bogura', 'বগুড়া', 'boguraup.jhenaidah.gov.bd', '2025-09-15 02:52:42', '2025-09-15 02:52:42'),
(2046, 225, 'Abaipur', 'আবাইপুর', 'abaipurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2047, 225, 'Nityanandapur', 'নিত্যানন্দপুর', 'nityanandapurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2048, 225, 'Umedpur', 'উমেদপুর', 'umedpurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2049, 225, 'Dudshar', 'দুধসর', 'dudsharup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2050, 225, 'Fulhari', 'ফুলহরি', 'fulhariup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2051, 226, 'Bhayna', 'ভায়না', 'bhaynaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2052, 226, 'Joradah', 'জোড়াদহ', 'joradahup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2053, 226, 'Taherhuda', 'তাহেরহুদা', 'taherhudaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2054, 226, 'Daulatpur', 'দৌলতপুর', 'daulatpurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2055, 226, 'Kapashatia', 'কাপাশহাটিয়া', 'kapashatiaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2056, 226, 'Falsi', 'ফলসী', 'falsiup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2057, 226, 'Raghunathpur', 'রঘুনাথপুর', 'raghunathpurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2058, 226, 'Chandpur', 'চাঁদপুর', 'chandpurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2059, 227, 'Sundarpurdurgapur', 'সুন্দরপুর-দূর্গাপুর', 'sundarpurdurgapurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2060, 227, 'Jamal', 'জামাল', 'jamalup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2061, 227, 'Kola', 'কোলা', 'kolaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2062, 227, 'Niamatpur', 'নিয়ামতপুর', 'niamatpurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2063, 227, 'Simla-Rokonpur', 'শিমলা-রোকনপুর', 'simlarokonpurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2064, 227, 'Trilochanpur', 'ত্রিলোচনপুর', 'trilochanpurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2065, 227, 'Raygram', 'রায়গ্রাম', 'raygramup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2066, 227, 'Maliat', 'মালিয়াট', 'maliatup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2067, 227, 'Barabazar', 'বারবাজার', 'barabazarup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2068, 227, 'Kashtabhanga', 'কাষ্টভাঙ্গা', 'kashtabhangaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2069, 227, 'Rakhalgachhi', 'রাখালগাছি', 'rakhalgachhiup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2070, 228, 'Sabdalpur', 'সাবদালপুর', 'sabdalpurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2071, 228, 'Dora', 'দোড়া', 'doraup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2072, 228, 'Kushna', 'কুশনা', 'kushnaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2073, 228, 'Baluhar', 'বলুহর', 'baluharup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2074, 228, 'Elangi', 'এলাঙ্গী', 'elangiup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2075, 229, 'Sbk', 'এস, বি, কে', 'sbkup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2076, 229, 'Fatepur', 'ফতেপুর', 'fatepurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2077, 229, 'Panthapara', 'পান্থপাড়া', 'panthaparaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2078, 229, 'Swaruppur', 'স্বরুপপুর', 'swaruppurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2079, 229, 'Shyamkur', 'শ্যামকুড়', 'shyamkurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2080, 229, 'Nepa', 'নেপা', 'nepaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2081, 229, 'Kazirber', 'কাজীরবেড়', 'kazirberup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2082, 229, 'Banshbaria', 'বাঁশবাড়ীয়া', 'banshbariaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2083, 229, 'Jadabpur', 'যাদবপুর', 'jadabpurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2084, 229, 'Natima', 'নাটিমা', 'natimaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2085, 229, 'Manderbaria', 'মান্দারবাড়ীয়া', 'manderbariaup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2086, 229, 'Azampur', 'আজমপুর', 'azampurup.jhenaidah.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2087, 230, 'Basanda', 'বাসন্ডা', 'basandaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2088, 230, 'Binoykati', 'বিনয়কাঠী', 'binoykatiup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2089, 230, 'Gabharamchandrapur', 'গাভারামচন্দ্রপুর', 'gabharamchandrapurup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2090, 230, 'Keora', 'কেওড়া', 'keoraup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2091, 230, 'Kirtipasha', 'কীর্তিপাশা', 'kirtipashaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2092, 230, 'Nabagram', 'নবগ্রাম', 'nabagramup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2093, 230, 'Nathullabad', 'নথুলল্লাবাদ', 'nathullabadup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2094, 230, 'Ponabalia', 'পোনাবালিয়া', 'ponabaliaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2095, 230, 'Sekherhat', 'শেখেরহাট', 'sekherhatup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2096, 230, 'Gabkhandhansiri', 'গাবখান ধানসিঁড়ি', 'gabkhandhansiriup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2097, 231, 'Amua', 'আমুয়া', 'amuaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2098, 231, 'Awrabunia', 'আওরাবুনিয়া', 'awrabuniaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2099, 231, 'Chenchrirampur', 'চেঁচরীরামপুর', 'chenchrirampurup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2100, 231, 'Kanthalia', 'কাঠালিয়া', 'kanthaliaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2101, 231, 'Patikhalghata', 'পাটিখালঘাটা', 'patikhalghataup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2102, 231, 'Shaulajalia', 'শৌলজালিয়া', 'shaulajaliaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2103, 232, 'Subidpur', 'সুবিদপুর', 'subidpurup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2104, 232, 'Siddhakati', 'সিদ্ধকাঠী', 'siddhakatiup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2105, 232, 'Ranapasha', 'রানাপাশা', 'ranapashaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2106, 232, 'Nachanmohal', 'নাচনমহল', 'nachanmohalup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2107, 232, 'Mollahat', 'মোল্লারহাট', 'mollahatup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2108, 232, 'Magar', 'মগর', 'magarup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2109, 232, 'Kusanghal', 'কুশঙ্গল', 'kusanghalup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2110, 232, 'Kulkathi', 'কুলকাঠী', 'kulkathiup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2111, 232, 'Dapdapia', 'দপদপিয়া', 'dapdapiaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2112, 232, 'Bharabpasha', 'ভৈরবপাশা', 'bharabpashaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2113, 233, 'Suktagarh', 'শুক্তাগড়', 'suktagarhup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2114, 233, 'Saturia', 'সাতুরিয়া', 'saturiaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2115, 233, 'Mathbari', 'মঠবাড়ী', 'mathbariup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2116, 233, 'Galua', 'গালুয়া', 'galuaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2117, 233, 'Baraia', 'বড়ইয়া', 'baraiaup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2118, 233, 'Rajapur', 'রাজাপুর', 'rajapurup.jhalakathi.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2119, 234, 'Adabaria', 'আদাবারিয়া', 'adabariaup.gazipur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2120, 234, 'Bauphal', 'বাউফল', 'bauphalup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2121, 234, 'Daspara', 'দাস পাড়া', 'dasparaup.gazipur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2122, 234, 'Kalaiya', 'কালাইয়া', 'kalaiyaup.gazipur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2123, 234, 'Nawmala', 'নওমালা', 'nawmalaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2124, 234, 'Najirpur', 'নাজিরপুর', 'najirpurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2125, 234, 'Madanpura', 'মদনপুরা', 'madanpuraup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2126, 234, 'Boga', 'বগা', 'bogaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2127, 234, 'Kanakdia', 'কনকদিয়া', 'kanakdiaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2128, 234, 'Shurjamoni', 'সূর্য্যমনি', 'shurjamoniup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2129, 234, 'Keshabpur', 'কেশবপুর', 'keshabpurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2130, 234, 'Dhulia', 'ধুলিয়া', 'dhuliaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2131, 234, 'Kalisuri', 'কালিশুরী', 'kalisuriup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2132, 234, 'Kachipara', 'কাছিপাড়া', 'kachiparaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2133, 235, 'Laukathi', 'লাউকাঠী', 'laukathiup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2134, 235, 'Lohalia', 'লোহালিয়া', 'lohaliaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2135, 235, 'Kamalapur', 'কমলাপুর', 'kamalapurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2136, 235, 'Jainkathi', 'জৈনকাঠী', 'jainkathiup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2137, 235, 'Kalikapur', 'কালিকাপুর', 'kalikapurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2138, 235, 'Badarpur', 'বদরপুর', 'badarpurup.patuakhali.gov.bd ', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2139, 235, 'Itbaria', 'ইটবাড়ীয়া', 'itbariaup.patuakhali.gov.bd ', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2140, 235, 'Marichbunia', 'মরিচবুনিয়া', 'marichbuniaup.patuakhali.gov.bd ', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2141, 235, 'Auliapur', 'আউলিয়াপুর', 'auliapurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2142, 235, 'Chotobighai', 'ছোট বিঘাই', 'chotobighaiup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2143, 235, 'Borobighai', 'বড় বিঘাই', 'borobighaiup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2144, 235, 'Madarbunia', 'মাদারবুনিয়া', 'madarbuniaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2145, 236, 'Pangasia', 'পাংগাশিয়া', 'pangasiaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2146, 236, 'Muradia', 'মুরাদিয়া', 'muradiaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2147, 236, 'Labukhali', 'লেবুখালী', 'labukhaliup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2148, 236, 'Angaria', 'আংগারিয়া', 'angariaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2149, 236, 'Sreerampur', 'শ্রীরামপুর', 'sreerampurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2150, 237, 'Bashbaria', 'বাঁশবাড়ীয়া', 'bashbariaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2151, 237, 'Rangopaldi', 'রণগোপালদী', 'rangopaldiup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2152, 237, 'Alipur', 'আলীপুর', 'alipurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2153, 237, 'Betagi Shankipur', 'বেতাগী সানকিপুর', 'betagishankipurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2154, 237, 'Dashmina', 'দশমিনা', 'dashminaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2155, 237, 'Baharampur', 'বহরমপুর', 'baharampurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2156, 238, 'Chakamaia', 'চাকামইয়া', 'chakamaiaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2157, 238, 'Tiakhali', 'টিয়াখালী', 'tiakhaliup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2158, 238, 'Lalua', 'লালুয়া', 'laluaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2159, 238, 'Dhankhali', 'ধানখালী', 'dhankhaliup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2160, 238, 'Mithagonj', 'মিঠাগঞ্জ', 'mithagonjup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2161, 238, 'Nilgonj', 'নীলগঞ্জ', 'nilgonjup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2162, 238, 'Dulaser', 'ধুলাসার', 'dulaserup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2163, 238, 'Latachapli', 'লতাচাপলী', 'latachapliup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2164, 238, 'Mahipur', 'মহিপুর', 'mahipurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2165, 238, 'Dalbugonj', 'ডালবুগঞ্জ', 'dalbugonjup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2166, 238, 'Baliatali', 'বালিয়াতলী', 'baliataliup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2167, 238, 'Champapur', 'চম্পাপুর', 'champapurup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2168, 239, 'Madhabkhali', 'মাধবখালী', 'madhabkhaliup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2169, 239, 'Mirzaganj', 'মির্জাগঞ্জ', 'mirzaganjup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2170, 239, 'Amragachia', 'আমড়াগাছিয়া', 'amragachiaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2171, 239, 'Deuli Subidkhali', 'দেউলী সুবিদখালী', 'deulisubidkhaliup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2172, 239, 'Kakrabunia', 'কাকড়াবুনিয়া', 'kakrabuniaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2173, 239, 'Majidbaria', 'মজিদবাড়িয়া', 'majidbariaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2174, 240, 'Amkhola', 'আমখোলা', 'amkholaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2175, 240, 'Golkhali', 'গোলখালী', 'golkhaliup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2176, 240, 'Galachipa', 'গলাচিপা', 'galachipaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2177, 240, 'Panpatty', 'পানপট্টি', 'panpattyup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2178, 240, 'Ratandi Taltali', 'রতনদী তালতলী', 'ratanditaltaliup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2179, 240, 'Dakua', 'ডাকুয়া', 'dakuaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2180, 240, 'Chiknikandi', 'চিকনিকান্দী', 'chiknikandiup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2181, 240, 'Gazalia', 'গজালিয়া', 'gazaliaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2182, 240, 'Charkajol', 'চরকাজল', 'charkajolup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2183, 240, 'Charbiswas', 'চরবিশ্বাস', 'charbiswasup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2184, 240, 'Bakulbaria', 'বকুলবাড়ীয়া', 'bakulbariaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2185, 240, 'Kalagachhia', 'কলাগাছিয়া', 'kalagachhiaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2186, 241, 'Rangabali', 'রাঙ্গাবালী', 'rangabaliup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2187, 241, 'Barobaisdia', 'বড়বাইশদিয়া', 'barobaisdiaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2188, 241, 'Chattobaisdia', 'ছোটবাইশদিয়া', 'chattobaisdiaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2189, 241, 'Charmontaz', 'চরমোন্তাজ', 'charmontaz.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2190, 241, 'Chalitabunia', 'চালিতাবুনিয়া', 'chalitabuniaup.patuakhali.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2191, 242, 'Shikder Mallik', 'শিকদার মল্লিক', 'shikdermallikup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2192, 242, 'Kodomtala', 'কদমতলা', 'kodomtalaup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2193, 242, 'Durgapur', 'দূর্গাপুর', 'durgapurup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2194, 242, 'Kolakhali', 'কলাখালী', 'kolakhaliup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2195, 242, 'Tona', 'টোনা', 'tonaup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2196, 242, 'Shariktola', 'শরিকতলা', 'shariktolaup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2197, 242, 'Shankorpasa', 'শংকরপাশা', 'shankorpasaup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2198, 243, 'Mativangga', 'মাটিভাংগা', 'mativanggaup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2199, 243, 'Malikhali', 'মালিখালী', 'malikhaliup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2200, 243, 'Daulbari Dobra', 'দেউলবাড়ী দোবড়া', 'daulbaridobraup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2201, 243, 'Dirgha', 'দীর্ঘা', 'dirghaup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2202, 243, 'Kolardoania', 'কলারদোয়ানিয়া', 'kolardoaniaup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2203, 243, 'Sriramkathi', 'শ্রীরামকাঠী', 'sriramkathiup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2204, 243, 'Shakhmatia', 'সেখমাটিয়া', 'shakhmatiaup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2205, 243, 'Nazirpur Sadar', 'নাজিরপুর সদর', 'nazirpursadarup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2206, 243, 'Shakharikathi', 'শাখারীকাঠী', 'shakharikathiup.pirojpur.gov.bd', '2025-09-15 02:52:43', '2025-09-15 02:52:43'),
(2207, 244, 'Sayna Rogunathpur', 'সয়না রঘুনাথপুর', 'saynarogunathpurup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2208, 244, 'Amrazuri', 'আমড়াজুড়ি', 'amrazuriup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2209, 244, 'Kawkhali Sadar', 'কাউখালি সদর', 'kawkhalisadarup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2210, 244, 'Chirapara', 'চিরাপাড়া', 'chiraparaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2211, 244, 'Shialkhathi', 'শিয়ালকাঠী', 'shialkhathiup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2212, 245, 'Balipara', 'বালিপাড়া', 'baliparaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2213, 245, 'Pattashi', 'পত্তাশি', 'pattashiup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2214, 245, 'Parerhat', 'পাড়েরহাট', 'parerhatup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2215, 246, 'Vitabaria', 'ভিটাবাড়িয়া', 'vitabariaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2216, 246, 'Nodmulla', 'নদমূলা শিয়ালকাঠী', 'nodmullaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2217, 246, 'Telikhali', 'তেলিখালী', 'telikhaliup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2218, 246, 'Ekree', 'ইকড়ী', 'ekreeup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2219, 246, 'Dhaoa', 'ধাওয়া', 'dhaoaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2220, 246, 'Vandaria Sadar', 'ভান্ডারিয়া সদর', 'vandariasadarup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44');
INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(2221, 246, 'Gouripur', 'গৌরীপুর', 'gouripurup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2222, 247, 'Tuskhali', 'তুষখালী', 'tuskhaliup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2223, 247, 'Dhanisafa', 'ধানীসাফা', 'dhanisafaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2224, 247, 'Mirukhali', 'মিরুখালী', 'mirukhaliup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2225, 247, 'Tikikata', 'টিকিকাটা', 'tikikataup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2226, 247, 'Betmor Rajpara', 'বেতমোর রাজপাড়া', 'betmorrajparaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2227, 247, 'Amragachia', 'আমড়াগাছিয়া', 'amragachiaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2228, 247, 'Shapleza', 'শাপলেজা', 'shaplezaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2229, 247, 'Daudkhali', 'দাউদখালী', 'daudkhaliup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2230, 247, 'Mathbaria', 'মঠবাড়িয়া', 'mathbariaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2231, 247, 'Baramasua', 'বড়মাছুয়া', 'baramasuaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2232, 247, 'Haltagulishakhali', 'হলতাগুলিশাখালী', 'haltagulishakhaliup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2233, 248, 'Boldia', 'বলদিয়া', 'boldiaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2234, 248, 'Sohagdal', 'সোহাগদল', 'sohagdalup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2235, 248, 'Atghorkuriana', 'আটঘর কুড়িয়ানা', 'atghorkurianaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2236, 248, 'Jolabari', 'জলাবাড়ী', 'jolabariup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2237, 248, 'Doyhary', 'দৈহারী', 'doyharyup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2238, 248, 'Guarekha', 'গুয়ারেখা', 'guarekhaup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2239, 248, 'Somudoykathi', 'সমুদয়কাঠী', 'somudoykathiup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2240, 248, 'Sutiakathi', 'সুটিয়াকাঠী', 'sutiakathiup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2241, 248, 'Sarengkathi', 'সারেংকাঠী', 'sarengkathiup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2242, 248, 'Shorupkathi', 'স্বরুপকাঠী', 'shorupkathiup.pirojpur.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2243, 249, 'Raipasha Karapur', 'রায়পাশা কড়াপুর', 'raipashakarapurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2244, 249, 'Kashipur', 'কাশীপুর', 'kashipurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2245, 249, 'Charbaria', 'চরবাড়িয়া', 'charbariaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2246, 249, 'Shyastabad', 'সায়েস্তাবাদ', 'shyastabadup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2247, 249, 'Charmonai', 'চরমোনাই', 'charmonaiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2248, 249, 'Zagua', 'জাগুয়া', 'zaguaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2249, 249, 'Charcowa', 'চরকাউয়া', 'charcowaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2250, 249, 'Chandpura', 'চাঁদপুরা', 'chandpuraup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2251, 249, 'Tungibaria', 'টুঙ্গীবাড়িয়া', 'tungibariaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2252, 249, 'Chandramohan', 'চন্দ্রমোহন', 'chandramohanup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2253, 250, 'Charamaddi', 'চরামদ্দি', 'charamaddiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2254, 250, 'Charade', 'চরাদি', 'charadeup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2255, 250, 'Darial', 'দাড়িয়াল', 'darialup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2256, 250, 'Dudhal', 'দুধল', 'dudhalup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2257, 250, 'Durgapasha', 'দুর্গাপাশা', 'durgapashaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2258, 250, 'Faridpur', 'ফরিদপুর', 'faridpurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2259, 250, 'Kabai', 'কবাই', 'kabaiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2260, 250, 'Nalua', 'নলুয়া', 'naluaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2261, 250, 'Kalashkathi', 'কলসকাঠী', 'kalashkathiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2262, 250, 'Garuria', 'গারুরিয়া', 'garuriaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2263, 250, 'Bharpasha', 'ভরপাশা', 'bharpashaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2264, 250, 'Rangasree', 'রঙ্গশ্রী', 'rangasreeup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2265, 250, 'Padreeshibpur', 'পাদ্রিশিবপুর', 'padreeshibpurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2266, 250, 'Niamoti', 'নিয়ামতি', 'niamotiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2267, 251, 'Jahangir Nagar', 'জাহাঙ্গীর নগর', 'jahangirnagorup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2268, 251, 'Kaderpur', 'কেদারপুর', 'kaderpurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2269, 251, 'Deherhoti', 'দেহেরগতি', 'deherhotiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2270, 251, 'Chandpasha', 'চাঁদপাশা', 'chandpashaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2271, 251, 'Rahamtpur', 'রহমতপুর', 'rahamtpurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2272, 251, 'Madhbpasha', 'মাধবপাশা', 'madhbpashaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2273, 252, 'Shatla', 'সাতলা', 'shatlaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2274, 252, 'Harta', 'হারতা', 'hartaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2275, 252, 'Jalla', 'জল্লা', 'jallaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2276, 252, 'Otra', 'ওটরা', 'otraup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2277, 252, 'Sholok', 'শোলক', 'sholokup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2278, 252, 'Barakhota', 'বরাকোঠা', 'barakhotaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2279, 252, 'Bamrail', 'বামরাইল', 'bamrailup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2280, 252, 'Shikerpur Wazirpur', 'শিকারপুর উজিরপুর', 'shikerpurwazirpurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2281, 252, 'Gouthia', 'গুঠিয়া', 'gouthiaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2282, 253, 'Bisharkandi', 'বিশারকান্দি', 'bisharkandiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2283, 253, 'Illuhar', 'ইলুহার', 'illuharup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2284, 253, 'Sayedkathi', 'সৈয়দকাঠী', 'sayedkathiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2285, 253, 'Chakhar', 'চাখার', 'chakharup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2286, 253, 'Saliabakpur', 'সলিয়াবাকপুর', 'saliabakpurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2287, 253, 'Baishari', 'বাইশারী', 'baishariup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2288, 253, 'Banaripara', 'বানারিপাড়া', 'banariparaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2289, 253, 'Udykhati', 'উদয়কাঠী', 'udykhatiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2290, 254, 'Khanjapur', 'খাঞ্জাপুর', 'khanjapurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2291, 254, 'Barthi', 'বার্থী', 'barthiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2292, 254, 'Chandshi', 'চাঁদশী', 'chandshiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2293, 254, 'Mahilara', 'মাহিলারা', 'mahilaraup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2294, 254, 'Nalchira', 'নলচিড়া', 'nalchiraup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2295, 254, 'Batajore', 'বাটাজোর', 'batajoreup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2296, 254, 'Sarikal', 'সরিকল', 'sarikalup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2297, 255, 'Rajihar', 'রাজিহার', 'rajiharup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2298, 255, 'Bakal', 'বাকাল', 'bakalup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2299, 255, 'Bagdha', 'বাগধা', 'bagdhaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2300, 255, 'Goila', 'গৈলা', 'goilaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2301, 255, 'Ratnapur', 'রত্নপুর', 'ratnapurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2302, 256, 'Andarmanik', 'আন্দারমানিক', 'andarmanikup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2303, 256, 'Lata', 'লতা', 'lataup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2304, 256, 'Charakkorea', 'চরএককরিয়া', 'charakkoreaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2305, 256, 'Ulania', 'উলানিয়া', 'ulaniaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2306, 256, 'Mehendigong', 'মেহেন্দিগঞ্জ', 'mehendigongup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2307, 256, 'Biddanandapur', 'বিদ্যানন্দনপুর', 'biddanandapurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2308, 256, 'Bhashanchar', 'ভাষানচর', 'bhashancharup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2309, 256, 'Jangalia', 'জাঙ্গালিয়া', 'jangaliaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2310, 256, 'Alimabad', 'আলিমাবাদ', 'alimabadup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2311, 256, 'Chandpur', 'চানপুর', 'chandpurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2312, 256, 'Darirchar Khajuria', 'দড়িরচর খাজুরিয়া', 'darircharkhajuriaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2313, 256, 'Gobindapur', 'গোবিন্দপুর', 'gobindapurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2314, 256, 'Chargopalpur', 'চরগোপালপুর', 'chargopalpurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2315, 257, 'Batamara', 'বাটামারা', 'batamaraup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2316, 257, 'Nazirpur', 'নাজিরপুর', 'nazirpurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2317, 257, 'Safipur', 'সফিপুর', 'safipurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2318, 257, 'Gaschua', 'গাছুয়া', 'gaschuaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2319, 257, 'Charkalekha', 'চরকালেখা', 'charkalekhaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2320, 257, 'Muladi', 'মুলাদী', 'muladiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2321, 257, 'Kazirchar', 'কাজিরচর', 'kazircharup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2322, 258, 'Harinathpur', 'হরিনাথপুর', 'harinathpurup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2323, 258, 'Memania', 'মেমানিয়া', 'memaniaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2324, 258, 'Guabaria', 'গুয়াবাড়িয়া', 'guabariaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2325, 258, 'Barjalia', 'বড়জালিয়া', 'barjaliaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2326, 258, 'Hizla Gourabdi', 'হিজলা গৌরাব্দি', 'hizlagourabdiup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2327, 258, 'Dhulkhola', 'ধুলখোলা', 'dhulkholaup.barisal.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2328, 259, 'Razapur', 'রাজাপুর', 'razapurup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2329, 259, 'Ilisha', 'ইলিশা', 'ilishaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2330, 259, 'Westilisa', 'পশ্চিম ইলিশা', 'westilisaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2331, 259, 'Kachia', 'কাচিয়া', 'kachiaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2332, 259, 'Bapta', 'বাপ্তা', 'baptaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2333, 259, 'Dhania', 'ধনিয়া', 'dhaniaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2334, 259, 'Shibpur', 'শিবপুর', 'shibpurup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2335, 259, 'Alinagor', 'আলীনগর', 'alinagorup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2336, 259, 'Charshamya', 'চরসামাইয়া', 'charshamyaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2337, 259, 'Vhelumia', ' ভেলুমিয়া', 'vhelumiaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2338, 259, 'Vheduria', 'ভেদুরিয়া', 'vheduriaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2339, 259, 'North Digholdi', 'উত্তর দিঘলদী', 'northdigholdiup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2340, 259, 'South Digholdi', 'দক্ষিণ দিঘলদী', 'southdigholdiup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2341, 260, 'Boromanika', 'বড় মানিকা', 'boromanikaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2342, 260, 'Deula', 'দেউলা', 'deulaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2343, 260, 'Kutuba', 'কুতুবা', 'kutubaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2344, 260, 'Pakshia', 'পক্ষিয়া', 'pakshiaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2345, 260, 'Kachia', 'কাচিয়া', 'kachiaup4.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2346, 261, 'Osmangonj', 'ওসমানগঞ্জ', 'osmangonjup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2347, 261, 'Aslampur', 'আছলামপুর', 'aslampurup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2348, 261, 'Zinnagor', 'জিন্নাগড়', 'zinnagorup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2349, 261, 'Aminabad', 'আমিনাবাদ', 'aminabadup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2350, 261, 'Nilkomol', 'নীলকমল', 'nilkomolup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2351, 261, 'Charmadraj', 'চরমাদ্রাজ', 'charmadrajup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2352, 261, 'Awajpur', 'আওয়াজপুর', 'awajpurup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2353, 261, 'Awajpur', 'আওয়াজপুর', 'awajpurup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2354, 261, 'Charkolmi', 'চরকলমী', 'charkolmiup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2355, 261, 'Charmanika', 'চরমানিকা', 'charmanikaup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2356, 261, 'Hazarigonj', 'হাজারীগঞ্জ', 'hazarigonjup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2357, 261, 'Jahanpur', 'জাহানপুর', 'jahanpurup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2358, 261, 'Nurabad', 'নুরাবাদ', 'nurabadup.bhola.gov.bd', '2025-09-15 02:52:44', '2025-09-15 02:52:44'),
(2359, 261, 'Rasulpur', 'রসুলপুর', 'rasulpurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2360, 261, 'Kukrimukri', 'কুকরীমূকরী', 'kukrimukriup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2361, 261, 'Abubakarpur', 'আবুবকরপুর', 'abubakarpurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2362, 261, 'Abdullahpur', 'আবদুল্লাহ', 'abdullahpurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2363, 261, 'Nazrulnagar', 'নজরুল নগর', 'nazrulnagarup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2364, 261, 'Mujibnagar', 'মুজিব নগর', 'mujibnagarup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2365, 261, 'Dalchar', 'ঢালচর', 'dalcharup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2366, 262, 'Madanpur', 'মদনপুর', 'madanpurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2367, 262, 'Madua', 'মেদুয়া', 'maduaup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2368, 262, 'Charpata', 'চরপাতা', 'charpataup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2369, 262, 'North Joy Nagar', 'উত্তর জয়নগর', 'northjoynagarup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2370, 262, 'South Joy Nagar', 'দক্ষিন জয়নগর', 'southjoynagarup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2371, 262, 'Char Khalipa', 'চর খলিফা', 'charkhalipaup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2372, 262, 'Sayedpur', 'সৈয়দপুর', 'sayedpurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2373, 262, 'Hazipur', 'হাজীপুর', 'hazipurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2374, 262, 'Vhovanipur', 'ভবানীপুর', 'vhovanipurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2375, 263, 'Hazirhat', 'হাজীর হাট', 'hazirhatup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2376, 263, 'Monpura', 'মনপুরা', 'monpuraup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2377, 263, 'North Sakuchia', 'উত্তর সাকুচিয়া', 'sakuchianorthup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2378, 263, 'South Sakuchia', 'দক্ষিন সাকুচিয়া', 'sakuchiasouthup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2379, 264, 'Chanchra', 'চাচঁড়া', 'chanchraup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2380, 264, 'Shambupur', 'শম্ভুপুর', 'shambupurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2381, 264, 'Sonapur', 'সোনাপুর', 'sonapurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2382, 264, 'Chadpur', 'চাঁদপুর', 'chadpurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2383, 264, 'Baro Molongchora', 'বড় মলংচড়া', 'baromolongchoraup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2384, 265, 'Badarpur', 'বদরপুর', 'badarpurup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2385, 265, 'Charbhuta', 'চরভূতা', 'charbhutaup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2386, 265, 'Kalma', ' কালমা', 'kalmaup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2387, 265, 'Dholigour Nagar', 'ধলীগৌর নগর', 'dholigournagarup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2388, 265, 'Lalmohan', 'লালমোহন', 'lalmohanup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2389, 265, 'Lord Hardinge', 'লর্ড হার্ডিঞ্জ', 'lordhardingeup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2390, 265, 'Ramagonj', 'রমাগঞ্জ', 'ramagonjup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2391, 265, 'Paschim Char Umed', 'পশ্চিম চর উমেদ', 'paschimcharumedup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2392, 265, 'Farajgonj', 'ফরাজগঞ্জ', 'farajgonjup.bhola.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2393, 266, 'Amtali', 'আমতলী', 'amtaliup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2394, 266, 'Gulishakhali', 'গুলিশাখালী', 'gulishakhaliup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2395, 266, 'Athrogasia', 'আঠারগাছিয়া', 'athrogasiaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2396, 266, 'Kukua', 'কুকুয়া', 'kukuaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2397, 266, 'Haldia', 'হলদিয়া', 'haldiaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2398, 266, 'Chotobogi', 'ছোটবগী', 'chotobogiup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2399, 266, 'Arpangasia', 'আড়পাঙ্গাশিয়া', 'arpangasiaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2400, 266, 'Chowra', 'চাওড়া', 'chowraup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2401, 267, 'M. Baliatali', 'এম. বালিয়াতলী', 'm.baliataliup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2402, 267, 'Noltona', 'নলটোনা', 'noltonaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2403, 267, 'Bodorkhali', 'বদরখালী', 'bodorkhaliup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2404, 267, 'Gowrichanna', 'গৌরিচন্না', 'gowrichannaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2405, 267, 'Fuljhuri', 'ফুলঝুড়ি', 'fuljhuriup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2406, 267, 'Keorabunia', 'কেওড়াবুনিয়া', 'keorabuniaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2407, 267, 'Ayla Patakata', 'আয়লা পাতাকাটা', 'aylaPatakataup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2408, 267, 'Burirchor', 'বুড়িরচর', 'burirchorup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2409, 267, 'Dhalua', 'ঢলুয়া', 'dhaluaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2410, 267, 'Barguna', 'বরগুনা', 'bargunaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2411, 268, 'Bibichini', 'বিবিচিন', 'bibichiniup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2412, 268, 'Betagi', 'বেতাগী', 'betagiup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2413, 268, 'Hosnabad', 'হোসনাবাদ', 'hosnabadup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2414, 268, 'Mokamia', 'মোকামিয়া', 'mokamiaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2415, 268, 'Buramajumder', 'বুড়ামজুমদার', 'buramajumderup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2416, 268, 'Kazirabad', 'কাজীরাবাদ', 'kazirabadup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2417, 268, 'Sarisamuri', 'সরিষামুড়ী', 'sarisamuriup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2418, 269, 'Bukabunia', 'বুকাবুনিয়া', 'bukabuniaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2419, 269, 'Bamna', 'বামনা', 'bamnaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2420, 269, 'Ramna', 'রামনা', 'ramnaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2421, 269, 'Doutola', 'ডৌয়াতলা', 'doutolaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2422, 270, 'Raihanpur', 'রায়হানপুর', 'raihanpurup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2423, 270, 'Nachnapara', 'নাচনাপাড়া', 'nachnaparaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2424, 270, 'Charduany', 'চরদুয়ানী', 'charduanyup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2425, 270, 'Patharghata', 'পাথরঘাটা', 'patharghataup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2426, 270, 'Kalmegha', 'কালমেঘা', 'kalmeghaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2427, 270, 'Kakchira', 'কাকচিঢ়া', 'kakchiraup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2428, 270, 'Kathaltali', 'কাঠালতলী', 'kathaltaliup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2429, 271, 'Karibaria', 'কড়ইবাড়ীয়া', 'karibariaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2430, 271, 'Panchakoralia', 'পচাকোড়ালিয়া', 'panchakoraliaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2431, 271, 'Barabagi', 'বড়বগি', 'barabagiup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2432, 271, 'Chhotabagi', 'ছোটবগি', 'chhotabagiup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2433, 271, 'Nishanbaria', 'নিশানবাড়ীয়া', 'nishanbariaup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2434, 271, 'Sarikkhali', 'শারিকখালি', 'sarikkhaliup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2435, 271, 'Sonakata', 'সোনাকাটা', 'sonakataup.barguna.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2436, 284, 'Tazpur', 'তাজপুর', 'tazpurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2437, 284, 'Umorpur', 'উমরপুর', 'umorpurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2438, 284, 'West Poilanpur', 'পশ্চিম পৈলনপুর', 'westpoilanpurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2439, 272, 'East Poilanpur', 'পূর্ব পৈলনপুর', 'eastpoilanpurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2440, 272, 'Boaljur', 'বোয়ালজুর', 'boaljurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2441, 284, 'Burungabazar', 'বুরুঙ্গাবাজার', 'burungabazarup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2442, 284, 'Goalabazar', 'গোয়ালাবাজার', 'goalabazarup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2443, 284, 'Doyamir', 'দয়ামীর', 'doyamirup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2444, 284, 'Usmanpur', 'উসমানপুর', 'usmanpurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2445, 272, 'Dewanbazar', 'দেওয়ান বাজার', 'dewanbazarup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2446, 272, 'West Gouripur', 'পশ্চিম গৌরীপুর', 'westgouripurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2447, 272, 'East Gouripur', 'পূর্ব গৌরীপুর', 'eastgouripurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2448, 272, 'Balaganj', 'বালাগঞ্জ', 'balaganjup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2449, 284, 'Sadipur', 'সাদিরপুর', 'sadipurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2450, 273, 'Tilpara', 'তিলপাড়া', 'tilparaup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2451, 273, 'Alinagar', 'আলীনগর', 'alinagarup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2452, 273, 'Charkhai', 'চরখাই', 'charkhaiup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2453, 273, 'Dubag', 'দুবাগ', 'dubagup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2454, 273, 'Sheola', 'শেওলা', 'sheolaup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2455, 273, 'Kurarbazar', 'কুড়ারবাজার', 'kurarbazarup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2456, 273, 'Mathiura', 'মাথিউরা', 'mathiuraup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2457, 273, 'Mullapur', 'মোল্লাপুর', 'mullapurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2458, 273, 'Muria', 'মুড়িয়া', 'muriaup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2459, 273, 'Lauta', 'লাউতা', 'lautaup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2460, 274, 'Rampasha', 'রামপাশা', 'rampashaup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2461, 274, 'Lamakazi', 'লামাকাজী', 'lamakaziup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2462, 274, 'Khajanchi', 'খাজাঞ্চী', 'khajanchiup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2463, 274, 'Alankari', 'অলংকারী', 'alankariup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2464, 274, 'Dewkalash', 'দেওকলস', 'dewkalashup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2465, 274, 'Bishwanath', 'বিশ্বনাথ', 'bishwanathup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2466, 274, 'Doshghar', 'দশঘর', 'doshgharup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2467, 274, 'Daulatpur', 'দৌলতপুর', 'daulatpurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2468, 275, 'Telikhal', 'তেলিখাল', 'telikhalup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2469, 275, 'Islampur Paschim', 'ইসলামপুর পশ্চিম', 'islampurpaschimup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2470, 275, 'Islampur Purba', 'ইসলামপুর পূর্ব', 'islampurpurbaup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2471, 275, 'Isakalas', 'ইসাকলস', 'isakalasup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2472, 275, 'Uttor Ronikhai', 'উত্তর রনিখাই', 'uttorronikhaiup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2473, 275, 'Dakkin Ronikhai', 'দক্ষিন রনিখাই', 'dakkinronikhaiup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2474, 276, 'Ghilachora', 'ঘিলাছড়া', 'ghilachoraup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2475, 276, 'Fenchuganj', 'ফেঞ্চুগঞ্জ', '1nofenchuganjup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2476, 276, 'Uttar Kushiara', 'উত্তর কুশিয়ারা', 'uttarkushiaraup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2477, 276, 'Uttar Fenchuganj', 'উত্তর ফেঞ্চুগঞ্জ', 'uttarfenchuganjup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2478, 276, 'Maijgaon', 'মাইজগাঁও', 'maijgaonup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2479, 277, 'Golapganj', 'গোলাপগঞ্জ', 'golapganjup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2480, 277, 'Fulbari', 'ফুলবাড়ী', 'fulbariup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2481, 277, 'Lakshmipasha', 'লক্ষ্মীপাশা', 'lakshmipashaup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2482, 277, 'Budhbaribazar', 'বুধবারীবাজার', 'budhbaribazarup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2483, 277, 'Dhakadakshin', 'ঢাকাদক্ষিন', 'dhakadakshinup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2484, 277, 'Sharifganj', 'শরিফগঞ্জ', 'sharifganjup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2485, 277, 'Uttar Badepasha', 'উত্তর বাদেপাশা', 'uttarbadepashaup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2486, 277, 'Lakshanaband', 'লক্ষনাবন্দ', 'lakshanabandup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2487, 277, 'Bhadeshwar', 'ভাদেশ্বর', 'bhadeshwarup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2488, 277, 'West Amura', 'পশ্চিম আমুরা', 'westamuraup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2489, 278, 'Fothepur', 'ফতেপুর', 'fothepurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2490, 278, 'Rustampur', 'রুস্তমপুর', 'rustampurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2491, 278, 'Paschim Jaflong', 'পশ্চিম জাফলং', 'paschimjaflongup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2492, 278, 'Purba Jaflong', 'পূর্ব জাফলং', 'purbajaflongup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2493, 278, 'Lengura', 'লেঙ্গুড়া', 'lenguraup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2494, 278, 'Alirgaon', 'আলীরগাঁও', 'alirgaonup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2495, 278, 'Nandirgaon', 'নন্দিরগাঁও', 'nandirgaonup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2496, 278, 'Towakul', 'তোয়াকুল', 'towakulup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2497, 278, 'Daubari', 'ডৌবাড়ী', 'daubariup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2498, 279, 'Nijpat', 'নিজপাট', 'nijpatup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2499, 279, 'Jaintapur', 'জৈন্তাপুর', 'jaintapurup.sylhet.gov.bd', '2025-09-15 02:52:45', '2025-09-15 02:52:45'),
(2500, 279, 'Charikatha', 'চারিকাটা', 'charikathaup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2501, 279, 'Darbast', 'দরবস্ত', 'darbastup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2502, 279, 'Fatehpur', 'ফতেপুর', 'fatehpurup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2503, 279, 'Chiknagul', 'চিকনাগুল', 'chiknagulup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2504, 280, 'Rajagonj', 'রাজাগঞ্জ', 'rajagonjup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2505, 280, 'Lakshiprashad Purbo', 'লক্ষীপ্রাসাদ পূর্ব', 'lakshiprashadpurboup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2506, 280, 'Lakshiprashad Pashim', 'লক্ষীপ্রাসাদ পশ্চিম', 'lakshiprashadpashimup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2507, 280, 'Digirpar Purbo', 'দিঘিরপার পূর্ব', 'digirparpurboup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2508, 280, 'Satbakh', 'সাতবাক', 'satbakhup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2509, 280, 'Barachotul', 'বড়চতুল', 'barachotulup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2510, 280, 'Kanaighat', 'কানাইঘাট', 'kanaighatup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2511, 280, 'Dakhin Banigram', 'দক্ষিন বানিগ্রাম', 'dakhinbanigramup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2512, 280, 'Jinghabari', 'ঝিঙ্গাবাড়ী', 'jinghabariup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2513, 281, 'Jalalabad', 'জালালাবাদ', 'jalalabadup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2514, 281, 'Hatkhula', 'হাটখোলা', 'hatkhulaup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2515, 281, 'Khadimnagar', 'খাদিমনগর', 'khadimnagarup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2516, 281, 'Khadimpara', 'খাদিমপাড়া', 'khadimparaup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2517, 281, 'Tultikor', 'টুলটিকর', 'tultikorup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2518, 281, 'Tukerbazar', 'টুকেরবাজার', 'tukerbazarup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2519, 281, 'Mugolgaon', 'মোগলগাও', 'mugolgaonup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2520, 281, 'Kandigaon', 'কান্দিগাও', 'kandigaonup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2521, 282, 'Manikpur', 'মানিকপুর', 'manikpurup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2522, 282, 'Sultanpur', 'সুলতানপুর', 'sultanpurup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2523, 282, 'Barohal', 'বারহাল', 'barohalup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2524, 282, 'Birorsri', 'বিরশ্রী', 'birorsriup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2525, 282, 'Kajalshah', 'কাজলশার', 'kajalshahup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2526, 282, 'Kolachora', 'কলাছড়া', 'kolachora.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2527, 282, 'Zakiganj', 'জকিগঞ্জ', 'zakiganjup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2528, 282, 'Barothakuri', 'বারঠাকুরী', 'barothakuriup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2529, 282, 'Kaskanakpur', 'কসকনকপুর', 'kaskanakpurup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2530, 283, 'Lalabazar', 'লালাবাজার', 'lalabazarup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2531, 283, 'Moglabazar', 'মোগলাবাজার', 'moglabazarup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2532, 283, 'Boroikandi', 'বড়ইকান্দি', 'boroikandiup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2533, 283, 'Silam', 'সিলাম', 'silamup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2534, 283, 'Daudpur', 'দাউদপুর', 'daudpurup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2535, 283, 'Mollargaon', 'মোল্লারগাঁও', 'mollargaonup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2536, 283, 'Kuchai', 'কুচাই', 'kuchaiup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2537, 283, 'Kamalbazar', 'কামালবাজার', 'kamalbazarup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2538, 283, 'Jalalpur', 'জালালপুর', 'jalalpurup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2539, 283, 'Tetli', 'তেতলী', 'tetliup.sylhet.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2540, 285, 'Talimpur', 'তালিমপুর', 'talimpurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2541, 285, 'Borni', 'বর্ণি', 'borniup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2542, 285, 'Dasherbazar', 'দাসেরবাজার', 'dasherbazarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2543, 285, 'Nizbahadurpur', 'নিজবাহাদুরপুর', 'nizbahadurpurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2544, 285, 'Uttar Shahbajpur', 'উত্তর শাহবাজপুর', 'shahbajpuruttarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2545, 285, 'Dakkhin Shahbajpur', 'দক্ষিণ শাহবাজপুর', 'shahbajpurdakshinup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2546, 285, 'Talimpur', 'তালিমপুর', 'talimpurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2547, 285, 'Baralekha', 'বড়লেখা', 'baralekhaup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2548, 285, 'Dakshinbhag Uttar', 'দক্ষিণভাগ (উত্তর)', 'dakshinbhaguttarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2549, 285, 'Dakshinbhag Dakkhin', 'দক্ষিণভাগ (দক্ষিণ)', 'dakshinbhagdakshinup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2550, 285, 'Sujanagar', 'সুজানগর', 'sujanagarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2551, 286, 'Adampur', 'আদমপুর', 'adampurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2552, 286, 'Patanushar', 'পতনঊষার', 'patanusharup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2553, 286, 'Madhabpur', 'মাধবপুর', 'madhabpurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2554, 286, 'Rahimpur', 'রহিমপুর', 'rahimpurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2555, 286, 'Shamshernagar', 'শমশেরনগর', 'shamshernagarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2556, 286, 'Kamalgonj', 'কমলগঞ্জ', 'kamalgonjup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2557, 286, 'Islampur', 'ইসলামপুর', 'islampurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2558, 286, 'Munshibazar', 'মুন্সিবাজার', 'munshibazarup3.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2559, 286, 'Alinagar', 'আলী নগর', 'alinagarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2560, 287, 'Baramchal', 'বরমচাল', 'baramchalup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2561, 287, 'Bhukshimail', 'ভূকশিমইল', 'bhukshimailup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2562, 287, 'Joychandi', 'জয়চন্ডি', 'joychandiup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2563, 287, 'Brammanbazar', 'ব্রাহ্মণবাজার', 'brammanbazarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2564, 287, 'Kadipur', 'কাদিপুর', 'kadipurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2565, 287, 'Kulaura', 'কুলাউড়া', 'kulauraup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2566, 287, 'Rauthgaon', 'রাউৎগাঁও', 'rauthgaonup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2567, 287, 'Tilagaon', 'টিলাগাঁও', 'tilagaonup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2568, 287, 'Sharifpur', 'শরীফপুর', 'sharifpurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2569, 287, 'Prithimpassa', 'পৃথিমপাশা', 'prithimpassaup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2570, 287, 'Kormodha', 'কর্মধা', 'kormodhaup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2571, 287, 'Bhatera', 'ভাটেরা', 'bhateraup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2572, 287, 'Hazipur', 'হাজীপুর', 'hazipurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2573, 288, 'Amtail', 'আমতৈল', 'amtailup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2574, 288, 'Khalilpur', 'খলিলপুর', 'khalilpurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2575, 288, 'Monumukh', 'মনুমুখ', 'monumukhup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2576, 288, 'Kamalpur', 'কামালপুর', 'kamalpurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2577, 288, 'Apar Kagabala', 'আপার কাগাবলা', 'uparkagabalaup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2578, 288, 'Akhailkura', 'আখাইলকুড়া', 'akhailkuraup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2579, 288, 'Ekatuna', 'একাটুনা', 'ekatunaup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2580, 288, 'Chadnighat', 'চাঁদনীঘাট', 'chadnighatup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2581, 288, 'Konokpur', 'কনকপুর', 'konokpurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2582, 288, 'Nazirabad', 'নাজিরাবাদ', 'nazirabadup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2583, 288, 'Mostafapur', 'মোস্তফাপুর', 'mostafapurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2584, 288, 'Giasnagar', 'গিয়াসনগর', 'giasnagarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2585, 289, 'Fotepur', 'ফতেপুর', 'fotepurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2586, 289, 'Uttorbhag', 'উত্তরভাগ', 'uttorbhagup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2587, 289, 'Munsibazar', 'মুন্সিবাজার', 'munsibazarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2588, 289, 'Panchgaon', 'পাঁচগাঁও', 'panchgaonup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2589, 289, 'Rajnagar', 'রাজনগর', 'rajnagarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2590, 289, 'Tengra', 'টেংরা', 'tengraup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2591, 289, 'Kamarchak', 'কামারচাক', 'kamarchakup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2592, 289, 'Munsurnagar', 'মনসুরনগর', 'munsurnagarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2593, 290, 'Mirzapur', 'মির্জাপুর', 'mirzapurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2594, 290, 'Bhunabir', 'ভূনবীর', 'bhunabirup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2595, 290, 'Sreemangal', 'শ্রীমঙ্গল', 'sreemangalup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2596, 290, 'Sindurkhan', 'সিন্দুরখান', 'sindurkhanup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2597, 290, 'Kalapur', 'কালাপুর', 'kalapurup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2598, 290, 'Ashidron', 'আশিদ্রোন', 'ashidronup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2599, 290, 'Rajghat', 'রাজঘাট', 'rajghatup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2600, 290, 'Kalighat', 'কালীঘাট', 'kalighatup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2601, 290, 'Satgaon', 'সাতগাঁও', 'satgaonup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2602, 291, 'Jafornagar', 'জায়ফরনগর', 'jafornagarup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2603, 291, 'West Juri', 'পশ্চিম জুড়ী', 'westjuriup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2604, 291, 'Gualbari', 'গোয়ালবাড়ী', 'gualbariup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2605, 291, 'Sagornal', 'সাগরনাল', 'sagornalup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2606, 291, 'Fultola', 'ফুলতলা', 'fultolaup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2607, 291, 'Eastjuri', 'পুর্ব জুড়ী', 'eastjuriup.moulvibazar.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2608, 292, 'Barabhakoir Paschim', 'বড় ভাকৈর (পশ্চিম)', 'barabhakoirpaschimup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2609, 292, 'Barabhakoir Purba', 'বড় ভাকৈর (পূর্ব)', 'barabhakoirpurbaup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2610, 292, 'Inatganj', 'ইনাতগঞ্জ', 'inatganjup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2611, 292, 'Digholbak', 'দীঘলবাক', 'digholbakup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2612, 292, 'Aushkandi', 'আউশকান্দি', 'aushkandiup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2613, 292, 'Kurshi', 'কুর্শি', 'kurshiup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2614, 292, 'Kargoan', 'করগাঁও', 'kargoanup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2615, 292, 'Nabiganj Sadar', 'নবীগঞ্জ সদর', 'nabiganjsadarup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2616, 292, 'Bausha', 'বাউসা', 'baushaup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2617, 292, 'Debparra', 'দেবপাড়া', 'debparraup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2618, 292, 'Gaznaipur', 'গজনাইপুর', 'gaznaipurup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2619, 292, 'Kaliarbhanga', 'কালিয়ারভাংগা', 'kaliarbhangaup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2620, 292, 'Paniumda', 'পানিউমদা', 'paniumdaup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2621, 293, 'Snanghat', 'স্নানঘাট', 'snanghatup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2622, 293, 'Putijuri', 'পুটিজুরী', 'putijuriup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2623, 293, 'Satkapon', 'সাতকাপন', 'satkaponup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2624, 293, 'Bahubal Sadar', 'বাহুবল সদর', 'bahubalsadarup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2625, 293, 'Lamatashi', 'লামাতাশী', 'lamatashiup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2626, 293, 'Mirpur', 'মিরপুর', 'mirpurup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2627, 293, 'Bhadeshwar', 'ভাদেশ্বর', 'bhadeshwarup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2628, 294, 'Shibpasha', 'শিবপাশা', 'shibpashaup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2629, 294, 'Kakailsao', 'কাকাইলছেও', 'kakailsaoup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2630, 294, 'Ajmiriganj Sadar', 'আজমিরীগঞ্জ সদর', 'ajmiriganjsadarup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2631, 294, 'Badolpur', 'বদলপুর', 'badolpurup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2632, 294, 'Jolsuka', 'জলসুখা', 'jolsukaup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2633, 295, 'Baniachong North East', 'বানিয়াচং উত্তর পূর্ব', 'baniachongnortheastup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2634, 295, 'Baniachong North West', 'বানিয়াচং উত্তর পশ্চিম', 'baniachongnorthwestup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2635, 295, 'Baniachong South East', 'বানিয়াচং দক্ষিণ পূর্ব', 'baniachongsoutheastup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2636, 295, 'Baniachong South West', 'বানিয়াচং দক্ষিণ পশ্চিম', 'baniachongsouthwestup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2637, 295, 'Daulatpur', 'দৌলতপুর', 'daulatpur.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2638, 295, 'Khagaura', 'খাগাউড়া', 'khagauraup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2639, 295, 'Baraiuri', 'বড়ইউড়ি', 'baraiuriup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2640, 295, 'Kagapasha', 'কাগাপাশা', 'kagapashaup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2641, 295, 'Pukra', 'পুকড়া', 'pukraup.habiganj.gov.bd', '2025-09-15 02:52:46', '2025-09-15 02:52:46'),
(2642, 295, 'Subidpur', 'সুবিদপুর', 'subidpurup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2643, 295, 'Makrampur', 'মক্রমপুর', 'makrampurup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2644, 295, 'Sujatpur', 'সুজাতপুর', 'sujatpurup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2645, 295, 'Mandari', 'মন্দরী', 'mandariup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2646, 295, 'Muradpur', 'মুরাদপুর', 'muradpurup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2647, 295, 'Pailarkandi', 'পৈলারকান্দি', 'pailarkandiup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2648, 296, 'Lakhai', 'লাখাই', 'lakhaiup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2649, 296, 'Murakari', 'মোড়াকরি', 'murakariup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2650, 296, 'Muriauk', 'মুড়িয়াউক', 'muriaukup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2651, 296, 'Bamoi', 'বামৈ', 'bamoiup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2652, 296, 'Karab', 'করাব', 'karabup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2653, 296, 'Bulla', 'বুল্লা', 'bullaup6.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2654, 297, 'Gazipur', 'গাজীপুর', 'gazipurup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2655, 297, 'Ahammadabad', 'আহম্মদাবাদ', 'ahammadabadup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2656, 297, 'Deorgach', 'দেওরগাছ', 'deorgachup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2657, 297, 'Paikpara', 'পাইকপাড়া', 'paikparaup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2658, 297, 'Shankhala', 'শানখলা', 'shankhalaup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2659, 297, 'Chunarughat', 'চুনারুঘাট', 'chunarughatup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2660, 297, 'Ubahata', 'উবাহাটা', 'ubahataup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2661, 297, 'Shatiajuri', 'সাটিয়াজুরী', 'shatiajuriup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47');
INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(2662, 297, 'Ranigaon', 'রাণীগাঁও', 'ranigaonup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2663, 297, 'Mirashi', 'মিরাশী', 'mirashiup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2664, 298, 'Lukra', 'লুকড়া', 'lukraup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2665, 298, 'Richi', 'রিচি', 'richiup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2666, 298, 'Teghoria', 'তেঘরিয়া', 'teghoriaup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2667, 298, 'Poil', 'পইল', 'poilup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2668, 298, 'Gopaya', 'গোপায়া', 'gopayaup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2669, 298, 'Rajiura', 'রাজিউড়া', 'rajiuraup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2670, 298, 'Nurpur', 'নুরপুর', 'nurpurup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2671, 298, 'Shayestaganj', 'শায়েস্তাগঞ্জ', 'shayestaganjup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2672, 298, 'Nijampur', 'নিজামপুর', 'nijampurup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2673, 298, 'Laskerpur', 'লস্করপুর', 'laskerpurup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2674, 299, 'Dharmaghar', 'ধর্মঘর', 'dharmagharup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2675, 299, 'Choumohani', 'চৌমুহনী', 'choumohaniup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2676, 299, 'Bahara', 'বহরা', 'baharaup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2677, 299, 'Adaoir', 'আদাঐর', 'adaoirup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2678, 299, 'Andiura', 'আন্দিউড়া', 'andiuraup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2679, 299, 'Shahjahanpur', 'শাহজাহানপুর', 'shahjahanpurup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2680, 299, 'Jagadishpur', 'জগদীশপুর', 'jagadishpurup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2681, 299, 'Bulla', 'বুল্লা', 'bullaup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2682, 299, 'Noapara', 'নোয়াপাড়া', 'noaparaup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2683, 299, 'Chhatiain', 'ছাতিয়াইন', 'chhatiainup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2684, 299, 'Bagashura', 'বাঘাসুরা', 'bagashuraup.habiganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2685, 300, 'Jahangirnagar', 'জাহাঙ্গীরনগর', 'jahangirnagarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2686, 300, 'Rangarchar', 'রংগারচর', 'rangarcharup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2687, 300, 'Aptabnagar', 'আপ্তাবনগর', 'aptabnagarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2688, 300, 'Gourarang', 'গৌরারং', 'gourarang.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2689, 300, 'Mollapara', 'মোল্লাপাড়া', 'mollaparaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2690, 300, 'Laxmansree', 'লক্ষণশ্রী', 'laxmansreeup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2691, 300, 'Kathair', 'কাঠইর', 'kathairup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2692, 300, 'Surma', 'সুরমা', 'surmaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2693, 300, 'Mohonpur', 'মোহনপুর', 'mohonpurup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2694, 301, 'Shimulbak', 'শিমুলবাক', 'shimulbak.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2695, 301, 'Paschim Pagla', 'পশ্চিম পাগলা', 'paschimpagla.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2696, 301, 'Joykalash', 'জয়কলস', 'joykalashup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2697, 301, 'Purba Pagla', 'পূর্ব পাগলা', 'purbapaglaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2698, 301, 'Patharia', 'পাথারিয়া', 'pathariaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2699, 301, 'Purba Birgaon', 'পূর্ব বীরগাঁও', 'purbabirgaonup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2700, 301, 'Dargapasha', 'দরগাপাশা', 'dargapashaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2701, 301, 'Paschim Birgaon', 'পশ্চিম বীরগাঁও', 'paschimbirgaonup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2702, 302, 'Palash', 'পলাশ', 'palashup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2703, 302, 'Solukabad', 'সলুকাবাদ', 'solukabadup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2704, 302, 'Dhanpur', 'ধনপুর', 'dhanpurup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2705, 302, 'Badaghat South', 'বাদাঘাট দক্ষিণ', 'badaghatsouthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2706, 302, 'Fatepur', 'ফতেপুর', 'fatepurup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2707, 303, 'Islampur', 'ইসলামপুর', 'islampurup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2708, 303, 'Noarai', 'নোয়ারাই', 'noaraiup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2709, 303, 'Chhatak Sadar', 'ছাতক সদর', 'chhataksadarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2710, 303, 'Kalaruka', 'কালারুকা', 'kalarukaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2711, 303, 'Gobindganj-Syedergaon', 'গোবিন্দগঞ্জ-সৈদেরগাঁও', 'gobindganjsyedergaonup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2712, 303, 'Chhaila Afjalabad', 'ছৈলা আফজলাবাদ', 'chhailaafjalabadup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2713, 303, 'Khurma North', 'খুরমা উত্তর', 'khurmanorthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2714, 303, 'Khurma South', 'খুরমা দক্ষিণ', 'khurmasouthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2715, 303, 'Chormohalla', 'চরমহল্লা', 'chormohallaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2716, 303, 'Jauwabazar', 'জাউয়া বাজার', 'jauwabazarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2717, 303, 'Singchapair', 'সিংচাপইড়', 'singchapairup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2718, 303, 'Dolarbazar', 'দোলারবাজার', 'dolarbazarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2719, 303, 'Bhatgaon', 'ভাতগাঁও', 'bhatgaonup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2720, 304, 'Kolkolia', 'কলকলিয়া', 'kolkoliaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2721, 304, 'Patli', 'পাটলী', 'patliup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2722, 304, 'Mirpur', 'মীরপুর', 'mirpurup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2723, 304, 'Chilaura Holdipur', 'চিলাউড়া হলদিপুর', 'chilauraholdipurup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2724, 304, 'Raniganj', 'রানীগঞ্জ', 'raniganjup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2725, 304, 'Syedpur Shaharpara', 'সৈয়দপুর শাহাড়পাড়া', 'syedpurshaharparaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2726, 304, 'Asharkandi', 'আশারকান্দি', 'asharkandiup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2727, 304, 'Pailgaon', 'পাইলগাঁও', 'pailgaonup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2728, 305, 'Banglabazar', 'বাংলাবাজার', 'banglabazarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2729, 305, 'Norsingpur', 'নরসিংহপুর', 'norsingpurup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2730, 305, 'Dowarabazar', 'দোয়ারাবাজার', 'dowarabazarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2731, 305, 'Mannargaon', 'মান্নারগাঁও', 'mannargaonup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2732, 305, 'Pandargaon', 'পান্ডারগাঁও', 'pandargaonup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2733, 305, 'Dohalia', 'দোহালিয়া', 'dohaliaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2734, 305, 'Laxmipur', 'লক্ষীপুর', 'laxmipurup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2735, 305, 'Boglabazar', 'বোগলাবাজার', 'boglabazarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2736, 305, 'Surma', 'সুরমা', 'surma2up.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2737, 306, 'Sreepur North', 'শ্রীপুর উত্তর', 'sreepurnorthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2738, 306, 'Sreepur South', 'শ্রীপুর দক্ষিণ', 'sreepursouthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2739, 306, 'Bordal South', 'বড়দল দক্ষিণ', 'bordalsouthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2740, 306, 'Bordal North', 'বড়দল উত্তর', 'bordalnorthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2741, 306, 'Badaghat', 'বাদাঘাট', 'badaghatup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2742, 306, 'Tahirpur Sadar', 'তাহিরপুর সদর', 'tahirpursadarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2743, 306, 'Balijuri', 'বালিজুরী', 'balijuriup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2744, 307, 'Bongshikunda North', 'বংশীকুন্ডা উত্তর', 'bongshikundanorthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2745, 307, 'Bongshikunda South', 'বংশীকুন্ডা দক্ষিণ', 'bongshikundasouthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2746, 307, 'Chamordani', 'চামরদানী', 'chamordaniup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2747, 307, 'Madhyanagar', 'মধ্যনগর', 'madhyanagarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2748, 307, 'Paikurati', 'পাইকুরাটী', 'paikuratiup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2749, 307, 'Selbarash', 'সেলবরষ', 'selbarashup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2750, 307, 'Dharmapasha Sadar', 'ধর্মপাশা সদর', 'dharmapashasadarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2751, 307, 'Joyasree', 'জয়শ্রী', 'joyasreeup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2752, 307, 'Sukhair Rajapur North', 'সুখাইড় রাজাপুর উত্তর', 'sukhairrajapurnorthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2753, 307, 'Sukhair Rajapur South', 'সুখাইড় রাজাপুর দক্ষিণ', 'sukhairrajapursouthup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2754, 308, 'Beheli', 'বেহেলী', 'beheliup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2755, 308, 'Sachnabazar', 'সাচনাবাজার', 'sachnabazarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2756, 308, 'Bhimkhali', 'ভীমখালী', 'bhimkhaliup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2757, 308, 'Fenerbak', 'ফেনারবাক', 'fenerbakup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2758, 308, 'Jamalganj Sadar', 'জামালগঞ্জ সদর', 'jamalganjsadarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2759, 309, 'Atgaon', 'আটগাঁও', 'atgaonup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2760, 309, 'Habibpur', 'হবিবপুর', 'habibpurup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2761, 309, 'Bahara', 'বাহারা', 'baharaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2762, 309, 'Shalla Sadar', 'শাল্লা সদর', 'shallasadarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2763, 310, 'Rafinagar', 'রফিনগর', 'rafinagarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2764, 310, 'Bhatipara', 'ভাটিপাড়া', 'bhatiparaup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2765, 310, 'Rajanagar', 'রাজানগর', 'rajanagarup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2766, 310, 'Charnarchar', 'চরনারচর', 'charnarcharup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2767, 310, 'Derai Sarmangal', 'দিরাই সরমঙ্গল', 'deraisarmangalup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2768, 310, 'Karimpur', 'করিমপুর', 'karimpurup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2769, 310, 'Jagddol', 'জগদল', 'jagddolup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2770, 310, 'Taral', 'তাড়ল', 'taralup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2771, 310, 'Kulanj', 'কুলঞ্জ', 'kulanjup.sunamganj.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2772, 311, 'Amlaba', 'আমলাব', 'amlabaup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2773, 311, 'Bajnaba', 'বাজনাব', 'bajnabaup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2774, 311, 'Belabo', 'বেলাব', 'belaboup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2775, 311, 'Binnabayd', 'বিন্নাবাইদ', 'binnabaydup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2776, 311, 'Charuzilab', 'চরউজিলাব', 'charuzilabup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2777, 311, 'Naraynpur', 'নারায়নপুর', 'naraynpurup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2778, 311, 'Sallabad', 'সল্লাবাদ', 'sallabadup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2779, 311, 'Patuli', 'পাটুলী', 'patuliup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2780, 311, 'Diara', 'দেয়ারা মডেল', 'diaraup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2781, 312, 'Barachapa', 'বড়চাপা', 'barachapaup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2782, 312, 'Chalakchar', 'চালাকচর', 'chalakcharup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2783, 312, 'Charmandalia', 'চরমান্দালিয়া', 'charmandaliaup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2784, 312, 'Ekduaria', 'একদুয়ারিয়া', 'ekduariaup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2785, 312, 'Gotashia', 'গোতাশিয়া', 'gotashiaup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2786, 312, 'Kanchikata', 'কাচিকাটা', 'kanchikataup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2787, 312, 'Khidirpur', 'খিদিরপুর', 'khidirpurup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2788, 312, 'Shukundi', 'শুকুন্দি', 'shukundiup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2789, 312, 'Dawlatpur', 'দৌলতপুর', 'dawlatpurup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2790, 312, 'Krisnopur', 'কৃষ্ণপুর', 'krisnopurup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2791, 312, 'Labutala', 'লেবুতলা', 'labutalaup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2792, 312, 'Chandanbari', 'চন্দনবাড়ী', 'chandanbariup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2793, 313, 'Alokbali', 'আলোকবালী', 'alokbaliup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2794, 313, 'Chardighaldi', 'চরদিঘলদী', 'chardighaldiup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2795, 313, 'Chinishpur', 'চিনিশপুর', 'chinishpurup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2796, 313, 'Hajipur', 'হাজীপুর', 'hajipurup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2797, 313, 'Karimpur', 'করিমপুর', 'karimpurup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2798, 313, 'Khathalia', 'কাঠালিয়া', 'khathaliaup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2799, 313, 'Nuralapur', 'নূরালাপুর', 'nuralapurup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2800, 313, 'Mahishasura', 'মহিষাশুড়া', 'mahishasuraup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2801, 313, 'Meherpara', 'মেহেড়পাড়া', 'meherparaup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2802, 313, 'Nazarpur', 'নজরপুর', 'nazarpurup.narsingdi.gov.bd', '2025-09-15 02:52:47', '2025-09-15 02:52:47'),
(2803, 313, 'Paikarchar', 'পাইকারচর', 'paikarcharup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2804, 313, 'Panchdona', 'পাঁচদোনা', 'panchdonaup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2805, 313, 'Silmandi', 'শিলমান্দী', 'silmandiup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2806, 313, 'Amdia', 'আমদিয়া ২', 'amdiaup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2807, 314, 'Danga', 'ডাংঙ্গা', 'dangaup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2808, 314, 'Charsindur', 'চরসিন্দুর', 'charsindurup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2809, 314, 'Jinardi', 'জিনারদী', 'jinardiup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2810, 314, 'Gazaria', 'গজারিয়া', 'gazariaup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2811, 315, 'Chanpur', 'চানপুর', 'chanpurup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2812, 315, 'Alipura', 'অলিপুরা', 'alipuraup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2813, 315, 'Amirganj', 'আমিরগঞ্জ', 'amirganjup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2814, 315, 'Adiabad', 'আদিয়াবাদ', 'adiabadup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2815, 315, 'Banshgari', 'বাঁশগাড়ী', 'banshgariup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2816, 315, 'Chanderkandi', 'চান্দেরকান্দি', 'chanderkandiup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2817, 315, 'Chararalia', 'চরআড়ালিয়া', 'chararaliaup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2818, 315, 'Charmadhua', 'চরমধুয়া', 'charmadhuaup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2819, 315, 'Charsubuddi', 'চরসুবুদ্দি', 'charsubuddiup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2820, 315, 'Daukarchar', 'ডৌকারচর', 'daukarcharup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2821, 315, 'Hairmara', 'হাইরমারা', 'hairmaraup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2822, 315, 'Maheshpur', 'মহেষপুর', 'maheshpurup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2823, 315, 'Mirzanagar', 'মির্জানগর', 'mirzanagarup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2824, 315, 'Mirzarchar', 'মির্জারচর', 'mirzarcharup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2825, 315, 'Nilakhya', 'নিলক্ষ্যা', 'nilakhyaup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2826, 315, 'Palashtali', 'পলাশতলী', 'palashtaliup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2827, 315, 'Paratali', 'পাড়াতলী', 'parataliup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2828, 315, 'Sreenagar', 'শ্রীনগর', 'sreenagarup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2829, 315, 'Roypura', 'রায়পুরা', 'roypuraup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2830, 315, 'Musapur', 'মুছাপুর', 'musapurup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2831, 315, 'Uttar Bakharnagar', 'উত্তর বাখরনগর', 'uttarbakharnagarup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2832, 315, 'Marjal', 'মরজাল', 'marjal2up.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2833, 316, 'Dulalpur', 'দুলালপুর', 'dulalpurup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2834, 316, 'Joynagar', 'জয়নগর', 'joynagarup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2835, 316, 'Sadharchar', 'সাধারচর', 'sadharcharup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2836, 316, 'Masimpur', 'মাছিমপুর', 'masimpurup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2837, 316, 'Chakradha', 'চক্রধা', 'chakradhaup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2838, 316, 'Joshar', 'যোশর', 'josharup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2839, 316, 'Baghabo', 'বাঘাব', 'baghaboup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2840, 316, 'Ayubpur', 'আয়ুবপুর', 'ayubpurup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2841, 316, 'Putia', 'পুটিয়া', 'putiaup.narsingdi.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2842, 317, 'Bahadursadi', 'বাহাদুরশাদী', 'bahadursadi.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2843, 317, 'Baktarpur', 'বক্তারপুর', 'baktarpur.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2844, 317, 'Jamalpurnew', 'জামালপুর', 'jamalpurnew.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2845, 317, 'Jangalia', 'জাঙ্গালিয়া', 'jangalia.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2846, 317, 'Moktarpur', 'মোক্তারপুর', 'moktarpur.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2847, 317, 'Nagari', 'নাগরী', 'nagari.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2848, 317, 'Tumulia', 'তুমুলিয়া', 'tumulia.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2849, 318, 'Atabaha', 'আটাবহ', 'atabahaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2850, 318, 'Boali', 'বোয়ালী', 'boaliup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2851, 318, 'Chapair', 'চাপাইর', 'chapairup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2852, 318, 'Dhaliora', 'ঢালজোড়া', 'dhalioraup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2853, 318, 'Fulbaria', 'ফুলবাড়ীয়া', 'fulbariaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2854, 318, 'Madhyapara', 'মধ্যপাড়া', 'madhyapara.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2855, 318, 'Mouchak', 'মৌচাক', 'mouchakup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2856, 318, 'Sutrapur', 'সূত্রাপুর', 'sutrapurup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2857, 318, 'Srifaltali', 'শ্রীফলতলী', 'srifaltaliup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2858, 319, 'Barishaba', 'বারিষাব', 'barishabaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2859, 319, 'Ghagotia', 'ঘাগটিয়া', 'ghagotiaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2860, 319, 'Kapasia', 'কাপাসিয়া', 'kapasiaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2861, 319, 'Chandpur', 'চাঁদপুর', 'chandpur.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2862, 319, 'Targoan', 'তরগাঁও', 'targoan.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2863, 319, 'Karihata', 'কড়িহাতা', 'karihata.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2864, 319, 'Tokh', 'টোক', 'tokh.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2865, 319, 'Sinhasree', 'সিংহশ্রী', 'sinhasree.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2866, 319, 'Durgapur', 'দূর্গাপুর', 'durgapurup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2867, 319, 'Sonmania', 'সনমানিয়া', 'sonmaniaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2868, 319, 'Rayed', 'রায়েদ', 'rayedup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2869, 320, 'Baria', 'বাড়ীয়া', 'bariaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2870, 320, 'Basan', 'বাসন', 'basanup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2871, 320, 'Gachha', 'গাছা', 'gachhaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2872, 320, 'Kashimpur', 'কাশিমপুর', 'kashimpurup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2873, 320, 'Kayaltia', 'কাউলতিয়া', 'kayaltiaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2874, 320, 'Konabari', 'কোনাবাড়ী', 'konabariup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2875, 320, 'Mirzapur', 'মির্জাপুর', 'mirzapurup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2876, 320, 'Pubail', 'পূবাইল', 'pubailup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2877, 321, 'Barmi', 'বরমী', 'barmiup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2878, 321, 'Gazipur', 'গাজীপুর', 'gazipurup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2879, 321, 'Gosinga', 'গোসিংগা', 'gosingaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2880, 321, 'Maona', 'মাওনা', 'maonaup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2881, 321, 'Kaoraid', 'কাওরাইদ', 'kaoraidup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2882, 321, 'Prahladpur', 'প্রহলাদপুর', 'prahladpurup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2883, 321, 'Rajabari', 'রাজাবাড়ী', 'rajabariup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2884, 321, 'Telihati', 'তেলিহাটী', 'telihatiup.gazipur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2885, 322, 'Binodpur', 'বিনোদপুর', 'binodpurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2886, 322, 'Tulasar', 'তুলাসার', 'tulasarup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2887, 322, 'Palong', 'পালং', 'palongup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2888, 322, 'Domshar', 'ডোমসার', 'domsharup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2889, 322, 'Rudrakar', 'রুদ্রকর', 'rudrakarup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2890, 322, 'Angaria', 'আংগারিয়া', 'angariaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2891, 322, 'Chitolia', 'চিতলয়া', 'chitoliaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2892, 322, 'Mahmudpur', 'মাহমুদপুর', 'mahmudpurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2893, 322, 'Chikondi', 'চিকন্দি', 'chikondiup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2894, 322, 'Chandrapur', 'চন্দ্রপুর', 'chandrapurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2895, 322, 'Shulpara', 'শৌলপাড়া', 'shulparaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2896, 323, 'Kedarpur', 'কেদারপুর', 'kedarpurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2897, 323, 'Dingamanik', 'ডিংগামানিক', 'dingamanikup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2898, 323, 'Garishar', 'ঘড়িষার', 'garisharup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2899, 323, 'Nowpara', 'নওপাড়া', 'nowparaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2900, 323, 'Moktererchar', 'মোত্তারেরচর', 'mokterercharup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2901, 323, 'Charatra', 'চরআত্রা', 'charatraup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2902, 323, 'Rajnagar', 'রাজনগর', 'rajnagarup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2903, 323, 'Japsa', 'জপসা', 'japsaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2904, 323, 'Vojeshwar', 'ভোজেশ্বর', 'vojeshwarup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2905, 323, 'Fategongpur', 'ফতেজংপুর', 'fategongpurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2906, 323, 'Bijari', 'বিঝারি', 'bijariup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2907, 323, 'Vumkhara', 'ভূমখাড়া', 'vumkharaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2908, 323, 'Nashason', 'নশাসন', 'nashasonup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2909, 324, 'Zajira Sadar', 'জাজিরা সদর', 'zajirasadarup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2910, 324, 'Mulna', 'মূলনা', 'mulnaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2911, 324, 'Barokandi', 'বড়কান্দি', 'barokandiup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2912, 324, 'Bilaspur', 'বিলাসপুর', 'bilaspurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2913, 324, 'Kundarchar', 'কুন্ডেরচর', 'kundarcharup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2914, 324, 'Palerchar', 'পালেরচর', 'palercharup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2915, 324, 'Purba Nawdoba', 'পুর্ব নাওডোবা', 'purbanawdobaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2916, 324, 'Nawdoba', 'নাওডোবা', 'nawdobaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2917, 324, 'Shenerchar', 'সেনেরচর', 'shenercharup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2918, 324, 'Bknagar', 'বি. কে. নগর', 'bknagarup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2919, 324, 'Barogopalpur', 'বড়গোপালপুর', 'barogopalpurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2920, 324, 'Jaynagor', 'জয়নগর', 'jaynagorup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2921, 325, 'Nager Para', 'নাগের পাড়া', 'nagerparaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2922, 325, 'Alaolpur', 'আলাওলপুর', 'alaolpurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2923, 325, 'Kodalpur', 'কোদালপুর', 'kodalpurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2924, 325, 'Goshairhat', 'গোসাইরহাট', 'goshairhatup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2925, 325, 'Edilpur', 'ইদিলপুর', 'edilpurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2926, 325, 'Nalmuri', 'নলমুড়ি', 'nalmuriup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2927, 325, 'Samontasar', 'সামন্তসার', 'samontasarup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2928, 325, 'Kuchipatti', 'কুচাইপট্টি', 'kuchipattiup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2929, 326, 'Ramvadrapur', 'রামভদ্রপুর', 'ramvadrapurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2930, 326, 'Mahisar', 'মহিষার', 'mahisarup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2931, 326, 'Saygaon', 'ছয়গাঁও', 'saygaonup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2932, 326, 'Narayanpur', 'নারায়নপুর', 'narayanpurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2933, 326, 'D.M Khali', 'ডি.এম খালি', 'dmkhaliup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2934, 326, 'Charkumaria', 'চরকুমারিয়া', 'charkumariaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2935, 326, 'Sakhipur', 'সখিপুর', 'sakhipurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2936, 326, 'Kachikata', 'কাচিকাঁটা', 'kachikataup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2937, 326, 'North Tarabunia', 'উত্তর তারাবুনিয়া', 'northtarabuniaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2938, 326, 'Charvaga', 'চরভাগা', 'charvagaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2939, 326, 'Arsinagar', 'আরশিনগর', 'arsinagarup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2940, 326, 'South Tarabunia', 'দক্ষিন তারাবুনিয়া', 'southtarabuniaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2941, 326, 'Charsensas', 'চরসেনসাস', 'charsensasup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2942, 327, 'Shidulkura', 'শিধলকুড়া', 'shidulkuraup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2943, 327, 'Kaneshar', 'কনেস্বর', 'kanesharup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2944, 327, 'Purba Damudya', 'পুর্ব ডামুড্যা', 'purbadamudyaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2945, 327, 'Islampur', 'ইসলামপুর', 'islampurup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2946, 327, 'Dankati', 'ধানকাটি', 'dankatiup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2947, 327, 'Sidya', 'সিড্যা', 'sidyaup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2948, 327, 'Darulaman', 'দারুল আমান', 'darulamanup.shariatpur.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2949, 328, 'Satgram', 'সাতগ্রাম', 'satgramup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2950, 328, 'Duptara', 'দুপ্তারা', 'duptaraup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2951, 328, 'Brahammandi', 'ব্রা‏হ্মন্দী', 'brahammandiup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2952, 328, 'Fatepur', 'ফতেপুর', 'fatepurup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2953, 328, 'Bishnandi', 'বিশনন্দী', 'bishnandiup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2954, 328, 'Mahmudpur', 'মাহমুদপুর', 'mahmudpurup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2955, 328, 'Highjadi', 'হাইজাদী', 'highjadiup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2956, 328, 'Uchitpura', 'উচিৎপুরা', 'uchitpuraup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2957, 328, 'Kalapaharia', 'কালাপাহাড়িয়া', 'kalapahariaup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2958, 328, 'Kagkanda', 'খাগকান্দা', 'kagkandaUP.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2959, 329, 'Musapur', 'মুছাপুর', 'musapurup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2960, 329, 'Modonpur', 'মদনপুর', 'modonpurup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2961, 329, 'Bandar', 'বন্দর', 'bandarup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2962, 329, 'Dhamgar', 'ধামগর', 'dhamgar.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2963, 329, 'Kolagathia', ' কলাগাছিয়া', 'kolagathiaup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2964, 330, 'Alirtek', 'আলিরটেক', 'alirtekup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2965, 330, 'Kashipur', 'কাশীপুর', 'kashipurup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2966, 330, 'Kutubpur', 'কুতুবপুর', 'kutubpurup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2967, 330, 'Gognagar', 'গোগনগর', 'gognagarup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2968, 330, 'Baktaboli', 'বক্তাবলী', 'baktaboliup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2969, 330, 'Enayetnagor', 'এনায়েত নগর', 'enayetnagorup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2970, 331, 'Murapara', 'মুড়াপাড়া', 'muraparaup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2971, 331, 'Bhulta', 'ভূলতা', 'bhultaup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2972, 331, 'Golakandail', 'গোলাকান্দাইল', 'golakandailup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2973, 331, 'Daudpur', 'দাউদপুর', 'daudpurup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2974, 331, 'Rupganj', 'রূপগঞ্জ', 'rupganjup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2975, 331, 'Kayetpara', 'কায়েতপাড়া', 'kayetparaup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2976, 331, 'Bholobo', 'ভোলাব', 'bholoboup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2977, 332, 'Pirojpur', 'পিরোজপুর', 'pirojpurup.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2978, 332, 'Shambhupura', 'শম্ভুপুরা', 'shambhupura.narayanganj.gov.bd', '2025-09-15 02:52:48', '2025-09-15 02:52:48'),
(2979, 332, 'Mograpara', 'মোগরাপাড়া', 'mograpara.narayanganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2980, 332, 'Baidyerbazar', 'বৈদ্যেরবাজার', 'baidyerbazar.narayanganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2981, 332, 'Baradi', 'বারদী', 'baradiup.narayanganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2982, 332, 'Noagaon', 'নোয়াগাঁও', 'noagaonup.narayanganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2983, 332, 'Jampur', 'জামপুর', 'jampurup.narayanganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2984, 332, 'Sadipur', 'সাদীপুর', 'sadipurup.narayanganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2985, 332, 'Sonmandi', 'সনমান্দি', 'sonmandiup.narayanganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2986, 332, 'Kanchpur', 'কাচপুর', 'kanchpurup.narayanganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2987, 333, 'Basail', 'বাসাইল', 'basailup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2988, 333, 'Kanchanpur', 'কাঞ্চনপুর', 'kanchanpurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2989, 333, 'Habla', 'হাবলা', 'hablaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2990, 333, 'Kashil', 'কাশিল', 'kashilup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2991, 333, 'Fulki', 'ফুলকি', 'fulkiup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2992, 333, 'Kauljani', 'কাউলজানী', 'kauljaniup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2993, 334, 'Arjuna', 'অর্জুনা', 'arjunaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2994, 334, 'Gabshara', 'গাবসারা', 'gabsharaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2995, 334, 'Falda', 'ফলদা', 'faldaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2996, 334, 'Gobindashi', 'গোবিন্দাসী', 'gobindashiup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2997, 334, 'Aloa', 'আলোয়া', 'aloaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2998, 334, 'Nikrail', 'নিকরাইল', 'nikrailup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(2999, 335, 'Deuli', 'দেউলী', 'deuliup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3000, 335, 'Lauhati', 'লাউহাটি', 'lauhatiup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3001, 335, 'Patharail', 'পাথরাইল', 'patharailup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3002, 335, 'Delduar', 'দেলদুয়ার', 'delduarup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3003, 335, 'Fazilhati', 'ফাজিলহাটি', 'fazilhatiup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3004, 335, 'Elasin', 'এলাসিন', 'elasinup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3005, 335, 'Atia', 'আটিয়া', 'atiaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3006, 335, 'Dubail', 'ডুবাইল', 'dubailup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3007, 336, 'Deulabari', 'দেউলাবাড়ী', 'deulabariup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3008, 336, 'Ghatail', 'ঘাটাইল', 'ghatailup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3009, 336, 'Jamuria', 'জামুরিয়া', 'jamuriaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3010, 336, 'Lokerpara', 'লোকেরপাড়া', 'lokerparaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3011, 336, 'Anehola', 'আনেহলা', 'aneholaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3012, 336, 'Dighalkandia', 'দিঘলকান্দি', 'dighalkandiaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3013, 336, 'Digar', 'দিগড়', 'digarup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3014, 336, 'Deopara', 'দেওপাড়া', 'deoparaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3015, 336, 'Sandhanpur', 'সন্ধানপুর', 'sandhanpurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3016, 336, 'Rasulpur', 'রসুলপুর', 'rasulpurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3017, 336, 'Dhalapara', 'ধলাপাড়া', 'dhalaparaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3018, 337, 'Hadera', 'হাদিরা', 'haderaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3019, 337, 'Jhawail', 'ঝাওয়াইল', 'jhawailup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3020, 337, 'Nagdashimla', 'নগদাশিমলা', 'nagdashimlaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3021, 337, 'Dhopakandi', 'ধোপাকান্দি', 'dhopakandiup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3022, 337, 'Alamnagor', 'আলমনগর', 'alamnagorup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3023, 337, 'Hemnagor', 'হেমনগর', 'hemnagorup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3024, 337, 'Mirzapur', 'মির্জাপুর', 'mirzapurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3025, 338, 'Alokdia', 'আলোকদিয়া', 'alokdiaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3026, 338, 'Aushnara', 'আউশনারা', 'aushnaraup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3027, 338, 'Aronkhola', 'অরণখোলা', 'aronkholaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3028, 338, 'Sholakuri', 'শোলাকুড়ি', 'sholakuriup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3029, 338, 'Golabari', 'গোলাবাড়ী', 'golabariup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3030, 338, 'Mirjabari', 'মির্জাবাড়ী', 'mirjabariup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3031, 339, 'Mahera', 'মহেড়া', 'maheraup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3032, 339, 'Jamurki', 'জামুর্কী', 'jamurkiup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3033, 339, 'Fatepur', 'ফতেপুর', 'fatepurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3034, 339, 'Banail', 'বানাইল', 'banailup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3035, 339, 'Anaitara', 'আনাইতারা', 'anaitaraup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3036, 339, 'Warshi', 'ওয়ার্শী', 'warshiup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3037, 339, 'Bhatram', 'ভাতগ্রাম', 'bhatramup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3038, 339, 'Bahuria', 'বহুরিয়া', 'bahuriaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3039, 339, 'Gorai', 'গোড়াই', 'goraiup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3040, 339, 'Ajgana', 'আজগানা', 'ajganaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3041, 339, 'Tarafpur', 'তরফপুর', 'tarafpurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3042, 339, 'Bastail', 'বাঁশতৈল', 'bastailup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3043, 339, 'Baora', 'ভাওড়া', 'baoraup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3044, 339, 'Latifpur', 'লতিফপুর', 'latifpurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3045, 340, 'Bharra', 'ভারড়া', 'bharraup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3046, 340, 'Sahabathpur', 'সহবতপুর', 'sahabathpurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3047, 340, 'Goyhata', 'গয়হাটা', 'goyhataup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3048, 340, 'Solimabad', 'সলিমাবাদ', 'solimabadup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3049, 340, 'Nagorpur', 'নাগরপুর', 'nagorpurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3050, 340, 'Mamudnagor', 'মামুদনগর', 'mamudnagorup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3051, 340, 'Mokna', 'মোকনা', 'moknaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3052, 340, 'Pakutia', 'পাকুটিয়া', 'pakutiaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3053, 340, 'Bekrah Atgram', 'বেকরা আটগ্রাম', 'bekrahatgramup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3054, 340, 'Dhuburia', 'ধুবড়িয়া', 'dhuburiaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3055, 340, 'Bhadra', 'ভাদ্রা', 'bhadraup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3056, 340, 'Doptior', 'দপ্তিয়র', 'doptiorup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3057, 341, 'Kakrajan', 'কাকড়াজান', 'kakrajanup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3058, 341, 'Gajaria', 'গজারিয়া', 'gajariaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3059, 341, 'Jaduppur', 'যাদবপুর', 'jaduppurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3060, 341, 'Hatibandha', 'হাতীবান্ধা', 'hatibandhaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3061, 341, 'Kalia', 'কালিয়া', 'kaliaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3062, 341, 'Dariapur', 'দরিয়াপুর', 'dariapurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3063, 341, 'Kalmegha', 'কালমেঘা', 'kalmeghaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3064, 341, 'Baharatoil', 'বহেড়াতৈল', 'baharatoilup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3065, 342, 'Mogra', 'মগড়া', 'mograup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3066, 342, 'Gala', 'গালা', 'galaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3067, 342, 'Gharinda', 'ঘারিন্দা', 'gharindaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3068, 342, 'Karatia', 'করটিয়া', 'karatiaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3069, 342, 'Silimpur', 'ছিলিমপুর', 'silimpurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3070, 342, 'Porabari', 'পোড়াবাড়ী', 'porabariup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3071, 342, 'Dyenna', 'দাইন্যা', 'dyennaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3072, 342, 'Baghil', 'বাঘিল', 'baghilup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3073, 342, 'Kakua', 'কাকুয়া', 'kakuaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3074, 342, 'Hugra', 'হুগড়া', 'hugraup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3075, 342, 'Katuli', 'কাতুলী', 'katuliup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3076, 342, 'Mahamudnagar', 'মাহমুদনগর', 'mahamudnagarup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3077, 343, 'Durgapur', 'দুর্গাপুর', 'durgapurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3078, 343, 'Birbashinda', 'বীরবাসিন্দা', 'birbashindaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3079, 343, 'Narandia', 'নারান্দিয়া', 'narandiaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3080, 343, 'Shahadebpur', 'সহদেবপুর', 'shahadebpurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3081, 343, 'Kokdahara', 'কোকডহরা', 'kokdaharaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3082, 343, 'Balla', 'বল্লা', 'ballaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3083, 343, 'Salla', 'সল্লা', 'sallaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3084, 343, 'Nagbari', 'নাগবাড়ী', 'nagbariup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3085, 343, 'Bangra', 'বাংড়া', 'bangraup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3086, 343, 'Paikora', 'পাইকড়া', 'paikoraup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3087, 343, 'Dashokia', 'দশকিয়া', 'dashokiaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3088, 343, 'Parkhi', 'পারখী', 'parkhiup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3089, 343, 'Gohaliabari', 'গোহালিয়াবাড়ী', 'gohaliabariup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3090, 344, 'Dhopakhali', 'ধোপাখালী', 'dhopakhaliup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3091, 344, 'Paiska', 'পাইস্কা', 'paiskaup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3092, 344, 'Mushuddi', 'মুশুদ্দি', 'mushuddiup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3093, 344, 'Bolibodrow', 'বলিভদ্র', 'bolibodrowup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3094, 344, 'Birtara', 'বীরতারা', 'birtaraup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3095, 344, 'Baniajan', 'বানিয়াজান', 'baniajanup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3096, 344, 'Jadunathpur', 'যদুনাথপুর', 'jadunathpurup.tangail.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3097, 345, 'Chawganga', 'চৌগাংগা', 'chawgangaup.kishoreganj.gov.bd      ', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3098, 345, 'Joysiddi', 'জয়সিদ্ধি', 'joysiddiup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3099, 345, 'Alonjori', 'এলংজুরী', 'alonjoriup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3100, 345, 'Badla', 'বাদলা', 'badlaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3101, 345, 'Boribari', 'বড়িবাড়ি', 'boribariup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3102, 345, 'Itna', 'ইটনা', 'itnaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3103, 345, 'Mriga', 'মৃগা', 'mrigaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3104, 345, 'Dhonpur', 'ধনপুর', 'dhonpurup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3105, 345, 'Raytoti', 'রায়টুটি', 'raytotiup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49');
INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(3106, 346, 'Banagram', 'বনগ্রাম', 'banagramup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3107, 346, 'Shahasram Dhuldia', 'সহশ্রাম ধুলদিয়া', 'shahasramdhuldiaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3108, 346, 'Kargaon', 'কারগাঁও', 'kargaonup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3109, 346, 'Chandpur', 'চান্দপুর', 'chandpurup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3110, 346, 'Mumurdia', 'মুমুরদিয়া', 'mumurdiaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3111, 346, 'Acmita', 'আচমিতা', 'acmitaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3112, 346, 'Mosua', 'মসূয়া', 'mosuaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3113, 346, 'Lohajuree', 'লোহাজুরী', 'lohajureeup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3114, 346, 'Jalalpur', 'জালালপুর', 'jalalpurup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3115, 347, 'Sadekpur', 'সাদেকপুর', 'sadekpurup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3116, 347, 'Aganagar', 'আগানগর', 'aganagarup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3117, 347, 'Shimulkandi', 'শিমুলকান্দি', 'shimulkandiup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3118, 347, 'Gajaria', 'গজারিয়া', 'gajariaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3119, 347, 'Kalika Prashad', 'কালিকা প্রসাদ', 'kalikaprashadup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3120, 347, 'Sreenagar', 'শ্রীনগর', 'sreenagarup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3121, 347, 'Shibpur', 'শিবপুর', 'shibpurup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3122, 348, 'Taljanga', 'তালজাঙ্গা', 'taljangaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3123, 348, 'Rauti', 'রাউতি', 'rautiup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3124, 348, 'Dhola', 'ধলা', 'dholaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3125, 348, 'Jawar', 'জাওয়ার', 'jawarup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3126, 348, 'Damiha', 'দামিহা', 'damihaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3127, 348, 'Digdair', 'দিগদাইর', 'digdairup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3128, 348, 'Tarail-Sachail', 'তাড়াইল-সাচাইল', 'tarailsachailup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3129, 349, 'Jinari', 'জিনারী', 'jinariup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3130, 349, 'Gobindapur', 'গোবিন্দপুর', 'gobindapurup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3131, 349, 'Sidhla', 'সিদলা', 'sidhlaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3132, 349, 'Araibaria', 'আড়াইবাড়িয়া', 'araibariaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3133, 349, 'Sahedal', 'সাহেদল', 'sahedalup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3134, 349, 'Pumdi', 'পুমদি', 'pumdiup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3135, 350, 'Jangalia', 'জাঙ্গালিয়া', 'jangaliaup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3136, 350, 'Hosendi', 'হোসেনদি', 'hosendiup.kishoreganj.gov.bd', '2025-09-15 02:52:49', '2025-09-15 02:52:49'),
(3137, 350, 'Narandi', 'নারান্দি', 'narandiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3138, 350, 'Shukhia', 'সুখিয়া', 'shukhiaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3139, 350, 'Patuavabga', 'পটুয়াভাঙ্গা', 'patuavabgaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3140, 350, 'Chandipasha', 'চান্দিপাশা', 'chandipashaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3141, 350, 'Charfaradi', 'চারফারাদি', 'charfaradiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3142, 350, 'Burudia', 'বুড়ুদিয়া', 'burudiaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3143, 350, 'Egarasindur', 'ইজারাসিন্দুর', 'egarasindurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3144, 350, 'Pakundia', 'পাকন্দিয়া', 'pakundiaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3145, 351, 'Ramdi', 'রামদী', 'ramdiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3146, 351, 'Osmanpur', 'উছমানপুর', 'osmanpurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3147, 351, 'Chhaysuti', 'ছয়সূতী', 'chhaysutiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3148, 351, 'Salua', 'সালুয়া', 'saluaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3149, 351, 'Gobaria Abdullahpur', 'গোবরিয়া আব্দুল্লাহপুর', 'gobariaabdullahpurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3150, 351, 'Faridpur', 'ফরিদপুর', 'faridpurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3151, 352, 'Rashidabad', 'রশিদাবাদ', 'rashidabadup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3152, 352, 'Latibabad', 'লতিবাবাদ', 'latibabadup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3153, 352, 'Maizkhapan', 'মাইজখাপন', 'maizkhapanup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3154, 352, 'Mohinanda', 'মহিনন্দ', 'mohinandaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3155, 352, 'Joshodal', 'যশোদল', 'joshodalup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3156, 352, 'Bowlai', 'বৌলাই', 'bowlaiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3157, 352, 'Binnati', 'বিন্নাটি', 'binnatiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3158, 352, 'Maria', 'মারিয়া', 'mariaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3159, 352, 'Chowddoshata', 'চৌদ্দশত', 'chowddoshataup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3160, 352, 'Karshakarial', 'কর্শাকড়িয়াইল', 'karshakarialup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3161, 352, 'Danapatuli', 'দানাপাটুলী', 'danapatuliup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3162, 353, 'Kadirjangal', 'কাদিরজঙ্গল', 'kadirjangalup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3163, 353, 'Gujadia', 'গুজাদিয়া', 'gujadiaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3164, 353, 'Kiraton', 'কিরাটন', 'kiratonup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3165, 353, 'Barogharia', 'বারঘড়িয়া', 'baroghariaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3166, 353, 'Niamatpur', 'নিয়ামতপুর', 'niamatpurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3167, 353, 'Dehunda', 'দেহুন্দা', 'dehundaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3168, 353, 'Sutarpara', 'সুতারপাড়া', 'sutarparaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3169, 353, 'Gunodhar', 'গুনধর', 'gunodharup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3170, 353, 'Joyka', 'জয়কা', 'joykaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3171, 353, 'Zafrabad', 'জাফরাবাদ', 'zafrabadup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3172, 353, 'Noabad', 'নোয়াবাদ', 'noabadup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3173, 354, 'Kailag', 'কৈলাগ', 'kailagup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3174, 354, 'Pirijpur', 'পিরিজপুর', 'pirijpurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3175, 354, 'Gazirchar', 'গাজীরচর', 'gazircharup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3176, 354, 'Hilochia', 'হিলচিয়া', 'hilochiaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3177, 354, 'Maijchar9', 'মাইজচর', 'maijchar9up.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3178, 354, 'Homypur', 'হুমাইপর', 'homypurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3179, 354, 'Halimpur', 'হালিমপুর', 'halimpurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3180, 354, 'Sararchar', 'সরারচর', 'sararcharup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3181, 354, 'Dilalpur', 'দিলালপুর', 'dilalpurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3182, 354, 'Dighirpar', 'দিঘীরপাড়', 'dighirparup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3183, 354, 'Boliardi', 'বলিয়ার্দী', 'boliardiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3184, 355, 'Dewghar', 'দেওঘর', 'dewgharup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3185, 355, 'Kastul', 'কাস্তুল', 'kastulup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3186, 355, 'Austagram Sadar', 'অষ্টগ্রাম সদর', 'austagramsadarup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3187, 355, 'Bangalpara', 'বাঙ্গালপাড়া', 'bangalparaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3188, 355, 'Kalma', 'কলমা', 'kalmaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3189, 355, 'Adampur', 'আদমপুর', 'adampurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3190, 355, 'Khyerpur-Abdullahpur', 'খয়েরপুর-আব্দুল্লাপুর', 'khyerpurabdullahpurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3191, 355, 'Purba Austagram', 'পূর্ব অষ্টগ্রাম', 'purbaaustagramup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3192, 356, 'Gopdighi', 'গোপদিঘী', 'gopdighiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3193, 356, 'Mithamoin', 'মিঠামইন', 'mithamoinup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3194, 356, 'Dhaki', 'ঢাকী', 'dhakiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3195, 356, 'Ghagra', 'ঘাগড়া', 'ghagraup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3196, 356, 'Keoarjore', 'কেওয়ারজোর', 'keoarjoreup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3197, 356, 'Katkhal', 'কাটখাল', 'katkhalup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3198, 356, 'Bairati', 'বৈরাটি', 'bairatiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3199, 357, 'Chatirchar', 'ছাতিরচর', 'chatircharup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3200, 357, 'Guroi', 'গুরই', 'guroiup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3201, 357, 'Jaraitala', 'জারইতলা', 'jaraitalaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3202, 357, 'Nikli Sadar', 'নিকলী সদর', 'niklisadarup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3203, 357, 'Karpasa', 'কারপাশা', 'karpasaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3204, 357, 'Dampara', 'দামপাড়া', 'damparaup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3205, 357, 'Singpur', 'সিংপুর', 'singpurup.kishoreganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3206, 358, 'Balla', 'বাল্লা', 'ballaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3207, 358, 'Gala', 'গালা', 'galaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3208, 358, 'Chala', 'চালা', 'chalaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3209, 358, 'Blara', 'বলড়া', 'blaraup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3210, 358, 'Harukandi', 'হারুকান্দি', 'harukandiup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3211, 358, 'Baira', 'বয়রা', 'bairaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3212, 358, 'Ramkrishnapur', 'রামকৃঞ্চপুর', 'ramkrishnapurup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3213, 358, 'Gopinathpur', 'গোপীনাথপুর', 'gopinathpurup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3214, 358, 'Kanchanpur', 'কাঞ্চনপুর', 'kanchanpurup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3215, 358, 'Lacharagonj', 'লেছড়াগঞ্জ', 'lacharagonjup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3216, 358, 'Sutalorie', 'সুতালড়ী', 'sutalorieup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3217, 358, 'Dhulsura', 'ধূলশুড়া', 'dhulsuraup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3218, 358, 'Azimnagar', 'আজিমনগর', 'azimnagarup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3219, 359, 'Baried', 'বরাইদ', 'bariedup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3220, 359, 'Dighulia', 'দিঘুলিয়া', 'dighuliaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3221, 359, 'Baliyati', 'বালিয়াটি', 'baliyatiup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3222, 359, 'Dargram', 'দড়গ্রাম', 'dargramup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3223, 359, 'Tilli', 'তিল্লী', 'tilliup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3224, 359, 'Hargaj', 'হরগজ', 'hargajup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3225, 359, 'Saturia', 'সাটুরিয়া', 'saturiaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3226, 359, 'Dhankora', 'ধানকোড়া', 'dhankoraup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3227, 359, 'Fukurhati', 'ফুকুরহাটি', 'fukurhatiup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3228, 360, 'Betila-Mitara', 'বেতিলা-মিতরা', 'betilamitaraup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3229, 360, 'Jagir', 'জাগীর', 'jagirup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3230, 360, 'Atigram', 'আটিগ্রাম', 'atigramup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3231, 360, 'Dighi', 'দিঘী', 'dighiup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3232, 360, 'Putile', 'পুটাইল', 'putileup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3233, 360, 'Hatipara', 'হাটিপাড়া', 'hatiparaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3234, 360, 'Vararia', 'ভাড়ারিয়া', 'varariaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3235, 360, 'Nbogram', 'নবগ্রাম', 'nbogramup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3236, 360, 'Garpara', 'গড়পাড়া', 'garparaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3237, 360, 'Krishnapur', 'কৃঞ্চপুর', 'krishnapurup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3238, 361, 'Paila', 'পয়লা', 'pailaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3239, 361, 'Shingzuri', 'সিংজুড়ী', 'shingzuriup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3240, 361, 'Baliyakhora', 'বালিয়াখোড়া', 'baliyakhoraup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3241, 361, 'Gior', 'ঘিওর', 'giorup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3242, 361, 'Bartia', 'বড়টিয়া', 'bartiaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3243, 361, 'Baniazuri', 'বানিয়াজুড়ী', 'baniazuriup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3244, 361, 'Nalee', 'নালী', 'naleeup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3245, 362, 'Teota', 'তেওতা', 'teotaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3246, 362, 'Utholi', 'উথলী', 'utholiup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3247, 362, 'Shibaloy', 'শিবালয়', 'shibaloyup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3248, 362, 'Ulayel', 'উলাইল', 'ulayelup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3249, 362, 'Aruoa', 'আরুয়া', 'aruoaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3250, 362, 'Mohadebpur', 'মহাদেবপুর', 'mohadebpurup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3251, 362, 'Shimulia', 'শিমুলিয়া', 'shimuliaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3252, 363, 'Charkataree', 'চরকাটারী', 'charkatareeup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3253, 363, 'Bachamara', 'বাচামারা', 'bachamaraup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3254, 363, 'Baghutia', 'বাঘুটিয়া', 'baghutiaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3255, 363, 'Zionpur', 'জিয়নপুর', 'zionpurup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3256, 363, 'Khalshi', 'খলশী', 'khalshiup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3257, 363, 'Chakmirpur', 'চকমিরপুর', 'chakmirpurup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3258, 363, 'Klia', 'কলিয়া', 'kliaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3259, 363, 'Dhamswar', 'ধামশ্বর', 'dhamswarup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3260, 364, 'Buyra', 'বায়রা', 'buyraup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3261, 364, 'Talebpur', 'তালেবপুর', 'talebpurup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3262, 364, 'Singiar', 'সিংগাইর', 'singiarup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3263, 364, 'Baldhara', 'বলধারা', 'baldharaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3264, 364, 'Zamsha', 'জামশা', 'zamshaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3265, 364, 'Charigram', 'চারিগ্রাম', 'charigramup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3266, 364, 'Shayesta', 'শায়েস্তা', 'shayestaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3267, 364, 'Joymonto', 'জয়মন্টপ', 'joymontopup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3268, 364, 'Dhalla', 'ধল্লা', 'dhallaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3269, 364, 'Jamirta', 'জার্মিতা', 'jamirtaup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3270, 364, 'Chandhar', 'চান্দহর', 'chandharup.manikganj.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3271, 365, 'Savar', 'সাভার', 'savarup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3272, 365, 'Birulia', 'বিরুলিয়া', 'birulia.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3273, 365, 'Dhamsona', 'ধামসোনা', 'dhamsonaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3274, 365, 'Shimulia', 'শিমুলিয়া', 'shimuliaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3275, 365, 'Ashulia', 'আশুলিয়া', 'ashuliaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3276, 365, 'Yearpur', 'ইয়ারপুর', 'yearpurup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3277, 365, 'Vakurta', 'ভাকুর্তা', 'vakurtaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3278, 365, 'Pathalia', 'পাথালিয়া', 'pathaliaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3279, 365, 'Bongaon', 'বনগাঁও', 'bongaonup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3280, 365, 'Kaundia', 'কাউন্দিয়া', 'kaundiaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3281, 365, 'Tetuljhora', 'তেঁতুলঝোড়া', 'tetuljhora.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3282, 365, 'Aminbazar', 'আমিনবাজার', 'aminbazar.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3283, 366, 'Chauhat', 'চৌহাট', 'chauhatup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3284, 366, 'Amta', 'আমতা', 'amtaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3285, 366, 'Balia', 'বালিয়া', 'baliaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3286, 366, 'Jadabpur', 'যাদবপুর', 'jadabpurup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3287, 366, 'Baisakanda', 'বাইশাকান্দা', 'baisakandaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3288, 366, 'Kushura', 'কুশুরা', 'kushuraup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3289, 366, 'Gangutia', 'গাংগুটিয়া', 'gangutiaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3290, 366, 'Sanora', 'সানোড়া', 'sanoraup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3291, 366, 'Sutipara', 'সূতিপাড়া', 'sutiparaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3292, 366, 'Sombhag', 'সোমভাগ', 'sombhagup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3293, 366, 'Vararia', 'ভাড়ারিয়া', 'varariaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3294, 366, 'Dhamrai', 'ধামরাই', 'dhamraiup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3295, 366, 'Kulla', 'কুল্লা', 'kullaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3296, 366, 'Rowail', 'রোয়াইল', 'rowailup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3297, 366, 'Suapur', 'সুয়াপুর', 'suapurup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3298, 366, 'Nannar', 'নান্নার', 'nannarup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3299, 367, 'Hazratpur', 'হযরতপুর', 'hazratpurup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3300, 367, 'Kalatia', 'কলাতিয়া', 'kalatiaup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3301, 367, 'Taranagar', 'তারানগর', 'taranagarup.dhaka.gov.bd', '2025-09-15 02:52:50', '2025-09-15 02:52:50'),
(3302, 367, 'Sakta', 'শাক্তা', 'saktaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3303, 367, 'Ruhitpur', 'রোহিতপুর', 'ruhitpurup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3304, 367, 'Basta', 'বাস্তা', 'bastaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3305, 367, 'Kalindi', 'কালিন্দি', 'kalindiup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3306, 367, 'Zinzira', 'জিনজিরা', 'zinziraup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3307, 367, 'Suvadda', 'শুভাঢ্যা', 'suvaddaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3308, 367, 'Taghoria', 'তেঘরিয়া', 'taghoriaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3309, 367, 'Konda', 'কোন্ডা', 'kondaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3310, 367, 'Aganagar', 'আগানগর', 'aganagarup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3311, 368, 'Shikaripara', 'শিকারীপাড়া', 'shikariparaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3312, 368, 'Joykrishnapur', 'জয়কৃষ্ণপুর', 'joykrishnapurup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3313, 368, 'Baruakhali', 'বারুয়াখালী', 'baruakhaliup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3314, 368, 'Nayansree', 'নয়নশ্রী', 'nayansreeup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3315, 368, 'Sholla', 'শোল্লা', 'shollaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3316, 368, 'Jantrail', 'যন্ত্রাইল', 'jantrailup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3317, 368, 'Bandura', 'বান্দুরা', 'banduraup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3318, 368, 'Kalakopa', 'কলাকোপা', 'kalakopaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3319, 368, 'Bakshanagar', 'বক্সনগর', 'bakshanagarup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3320, 368, 'Barrah', 'বাহ্রা', 'barrahup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3321, 368, 'Kailail', 'কৈলাইল', 'kailailup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3322, 368, 'Agla', 'আগলা', 'aglaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3323, 368, 'Galimpur', 'গালিমপুর', 'galimpurup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3324, 368, 'Churain', 'চুড়াইন', 'churainup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3325, 369, 'Nayabari', 'নয়াবাড়ী', 'nayabariup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3326, 369, 'Kusumhathi', 'কুসুমহাটি', 'kusumhathiup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3327, 369, 'Raipara', 'রাইপাড়া', 'raiparaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3328, 369, 'Sutarpara', 'সুতারপাড়া', 'sutarparaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3329, 369, 'Narisha', 'নারিশা', 'narishaup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3330, 369, 'Muksudpur', 'মুকসুদপুর', 'muksudpurup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3331, 369, 'Mahmudpur', 'মাহমুদপুর', 'mahmudpurup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3332, 369, 'Bilaspur', 'বিলাসপুর', 'bilaspurup.dhaka.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3333, 370, 'Rampal', 'রামপাল', 'rampalup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3334, 370, 'Panchashar', 'পঞ্চসার', 'panchasharup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3335, 370, 'Bajrajogini', 'বজ্রযোগিনী', 'bajrajoginiup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3336, 370, 'Mohakali', 'মহাকালী', 'mohakaliup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3337, 370, 'Charkewar', 'চরকেওয়ার', 'charkewarup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3338, 370, 'Mollakandi', 'মোল্লাকান্দি', 'mollakandiup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3339, 370, 'Adhara', 'আধারা', 'adharaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3340, 370, 'Shiloy', 'শিলই', 'shiloyup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3341, 370, 'Banglabazar', 'বাংলাবাজার', 'banglabazarup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3342, 371, 'Baraikhali', 'বাড়েখাল', 'baraikhaliup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3343, 371, 'Hashara', 'হাসাড়া', 'hasharaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3344, 371, 'Birtara', 'বাড়তারা', 'birtaraup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3345, 371, 'Shologhor', 'ষোলঘর', 'shologhorup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3346, 371, 'Sreenagar', 'শ্রীনগর', 'sreenagarup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3347, 371, 'Patabhog', 'পাঢাভোগ', 'patabhogup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3348, 371, 'Shamshiddi', 'শ্যামসিদ্দি', 'shamshiddiup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3349, 371, 'Kolapara', 'কুলাপাড়া', 'kolaparaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3350, 371, 'Vaggakol', 'ভাগ্যকুল', 'vaggakolup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3351, 371, 'Bagra', 'বাঘড়া', 'bagraup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3352, 371, 'Rarikhal', 'রাঢ়ীখাল', 'rarikhalup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3353, 371, 'Kukutia', 'কুকুটিয়া', 'kukutiaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3354, 371, 'Atpara', 'আটপাড়া', 'atparaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3355, 371, 'Tantor', 'তন্তর', 'tantorup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3356, 372, 'Chitracoat', 'চিত্রকোট', 'chitracoatup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3357, 372, 'Sekhornagar', 'শেখরনগার', 'sekhornagarup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3358, 372, 'Rajanagar', 'রাজানগর', 'rajanagarup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3359, 372, 'Keyain', 'কেয়াইন', 'keyainup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3360, 372, 'Basail', 'বাসাইল', 'basailup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3361, 372, 'Baluchar', 'বালুচর', 'balucharup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3362, 372, 'Latabdi', 'লতাব্দী', 'latabdiup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3363, 372, 'Rasunia', 'রশুনিয়া', 'rasuniaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3364, 372, 'Ichhapura', 'ইছাপুরা', 'ichhapuraup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3365, 372, 'Bairagadi', 'বয়রাগাদি', 'bairagadiup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3366, 372, 'Malkhanagar', 'মালখানগর', 'malkhanagarup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3367, 372, 'Madhypara', 'মধ্যপাড়া', 'madhyparaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3368, 372, 'Kola', 'কোলা', 'kolaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3369, 372, 'Joyinshar', 'জৈনসার', 'joyinsharup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3370, 373, 'Medinimandal', 'মেদিনীমন্ডল', 'medinimandalup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3371, 373, 'Kumarbhog', 'কুমারভোগ', 'kumarbhogup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3372, 373, 'Haldia', 'হলদিয়া', 'haldiaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3373, 373, 'Kanaksar', 'কনকসার', 'kanaksarup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3374, 373, 'Lohajang-Teotia', 'লৌহজং-তেওটিয়া', 'lohajangteotiaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3375, 373, 'Bejgaon', 'বেজগাঁও', 'bejgaonup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3376, 373, 'Baultoli', 'বৌলতলী', 'baultoliup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3377, 373, 'Khidirpara', 'খিদিরপাড়া', 'khidirparaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3378, 373, 'Gaodia', 'গাওদিয়া', 'gaodiaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3379, 373, 'Kalma', 'কলমা', 'kalmaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3380, 374, 'Gajaria', 'গজারিয়া', 'gajariaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3381, 374, 'Baushia', 'বাউশিয়া', 'baushiaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3382, 374, 'Vaberchar', 'ভবেরচর', 'vabercharup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3383, 374, 'Baluakandi', 'বালুয়াকান্দী', 'baluakandiup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3384, 374, 'Tengarchar', 'টেংগারচর', 'tengarcharup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3385, 374, 'Hosendee', 'হোসেন্দী', 'hosendeeup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3386, 374, 'Guagachia', 'গুয়াগাছিয়া', 'guagachiaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3387, 374, 'Imampur', 'ইমামপুর', 'imampurup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3388, 375, 'Betka', 'বেতকা', 'betkaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3389, 375, 'Abdullapur', 'আব্দুল্লাপুর', 'abdullapurup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3390, 375, 'Sonarong Tongibari', 'সোনারং টংগীবাড়ী', 'sonarongtongibariup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3391, 375, 'Autshahi', 'আউটশাহী', 'autshahiup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3392, 375, 'Arial Baligaon', 'আড়িয়ল বালিগাঁও', 'arialbaligaonup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3393, 375, 'Dhipur', 'ধীপুর', 'dhipurup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3394, 375, 'Kathadia Shimolia', 'কাঠাদিয়া শিমুলিয়া', 'kathadiashimoliaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3395, 375, 'Joslong', 'যশলং', 'joslongup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3396, 375, 'Panchgaon', 'পাঁচগাও', 'panchgaonup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3397, 375, 'Kamarkhara', 'কামারখাড়া', 'kamarkharaup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3398, 375, 'Hasailbanari', 'হাসাইল বানারী', 'hasailbanariup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3399, 375, 'Dighirpar', 'দিঘীরপাড়', 'dighirparup.munshiganj.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3400, 376, 'Mijanpur', 'মিজানপুর', 'mijanpurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3401, 376, 'Borat', 'বরাট', 'boratup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3402, 376, 'Chandoni', 'চন্দনী', 'chandoniup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3403, 376, 'Khangonj', 'খানগঞ্জ', 'khangonjup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3404, 376, 'Banibaha', 'বানীবহ', 'banibahaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3405, 376, 'Dadshee', 'দাদশী', 'dadsheeup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3406, 376, 'Mulghar', 'মুলঘর', 'mulgharup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3407, 376, 'Basantapur', 'বসন্তপুর', 'basantapurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3408, 376, 'Khankhanapur', 'খানখানাপুর', 'khankhanapurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3409, 376, 'Alipur', 'আলীপুর', 'alipurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3410, 376, 'Ramkantapur', 'রামকান্তপুর', 'ramkantapurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3411, 376, 'Shahidwahabpur', 'শহীদওহাবপুর', 'shahidwahabpurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3412, 376, 'Panchuria', 'পাঁচুরিয়া', 'panchuriaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3413, 376, 'Sultanpur', 'সুলতানপুর', 'sultanpurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3414, 377, 'Doulatdia', 'দৌলতদিয়া', 'doulatdiaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3415, 377, 'Debugram', 'দেবগ্রাম', 'debugramup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3416, 377, 'Uzancar', 'উজানচর', 'uzancarup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3417, 377, 'Chotovakla', 'ছোটভাকলা', 'chotovaklaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3418, 378, 'Bahadurpur', 'বাহাদুরপুর', 'bahadurpurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3419, 378, 'Habashpur', 'হাবাসপুর', 'habashpurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3420, 378, 'Jashai', 'যশাই', 'jashaiup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3421, 378, 'Babupara', 'বাবুপাড়া', 'babuparaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3422, 378, 'Mourat', 'মৌরাট', 'mouratup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3423, 378, 'Patta', 'পাট্টা', 'pattaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3424, 378, 'Sarisha', 'সরিষা', 'sarishaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3425, 378, 'Kalimahar', 'কলিমহর', 'kalimaharup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3426, 378, 'Kasbamajhail', 'কসবামাজাইল', 'kasbamajhailup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3427, 378, 'Machhpara', 'মাছপাড়া', 'machhparaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3428, 379, 'Islampur', 'ইসলামপুর', 'islampurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3429, 379, 'Baharpur', 'বহরপুর', 'baharpurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3430, 379, 'Nawabpur', 'নবাবপুর', 'nawabpurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3431, 379, 'Narua', 'নারুয়া', 'naruaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3432, 379, 'Baliakandi', 'বালিয়াকান্দি', 'baliakandiup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3433, 379, 'Janjal', 'জঙ্গল', 'janjalup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3434, 379, 'Jamalpur', 'জামালপুর', 'jamalpurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3435, 380, 'Kalukhali', 'কালুখালী', 'kalukhaliup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3436, 380, 'Ratandia', 'রতনদিয়া', 'ratandiaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3437, 380, 'Kalikapur', 'কালিকাপুর', 'kalikapurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3438, 380, 'Boalia', 'বোয়ালিয়া', 'boaliaup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3439, 380, 'Majbari', 'মাজবাড়ী', 'majbariup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3440, 380, 'Madapur', 'মদাপুর', 'madapurup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3441, 380, 'Shawrail', 'সাওরাইল', 'shawrailup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3442, 380, 'Mrigi', 'মৃগী', 'mrigiup.rajbari.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3443, 381, 'Sirkhara', 'শিড়খাড়া', 'sirkharaup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3444, 381, 'Bahadurpur', 'বাহাদুরপুর', 'bahadurpurup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3445, 381, 'Kunia', 'কুনিয়া', 'kuniaup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3446, 381, 'Peyarpur', 'পেয়ারপুর', 'peyarpurup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3447, 381, 'Kandua', 'কেন্দুয়া', 'kanduaup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3448, 381, 'Mastofapur', 'মস্তফাপুর', 'mastofapurup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3449, 381, 'Dudkhali', 'দুধখালী', 'dudkhaliup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3450, 381, 'Kalikapur', 'কালিকাপুর', 'kalikapurup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3451, 381, 'Chilarchar', 'ছিলারচর', 'chilarcharup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3452, 381, 'Panchkhola', 'পাঁচখোলা', 'panchkholaup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3453, 381, 'Ghatmajhi', 'ঘটমাঝি', 'ghatmajhiup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3454, 381, 'Jhaoudi', 'ঝাউদী', 'jhaoudiup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3455, 381, 'Khoajpur', 'খোয়াজপুর', 'khoajpurup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3456, 381, 'Rasti', 'রাস্তি', 'rastiup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3457, 381, 'Dhurail', 'ধুরাইল', 'dhurailup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3458, 382, 'Shibchar', 'শিবচর', 'shibcharup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3459, 382, 'Ditiyakhando', 'দ্বিতীয়খন্ড', 'ditiyakhandoup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3460, 382, 'Nilokhe', 'নিলখি', 'nilokheup.madaripur.gov.bd', '2025-09-15 02:52:51', '2025-09-15 02:52:51'),
(3461, 382, 'Bandarkhola', 'বন্দরখোলা', 'bandarkholaup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3462, 382, 'Charjanazat', 'চরজানাজাত', 'charjanazatup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3463, 382, 'Madbarerchar', 'মাদবরেরচর', 'madbarercharup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3464, 382, 'Panchar', 'পাঁচচর', 'pancharup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3465, 382, 'Sannasirchar', 'সন্যাসিরচর', 'sannasircharup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3466, 382, 'Kathalbari', 'কাঁঠালবাড়ী', 'kathalbariup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3467, 382, 'Kutubpur', 'কুতুবপুর', 'kutubpurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3468, 382, 'Kadirpur', 'কাদিরপুর', 'kadirpurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3469, 382, 'Vhandarikandi', 'ভান্ডারীকান্দি', 'vhandarikandiup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3470, 382, 'Bahertala South', 'বহেরাতলা দক্ষিণ', 'bahertalasouthup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3471, 382, 'Baheratala North', 'বহেরাতলা উত্তর', 'baheratalanorthup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3472, 382, 'Baskandi', 'বাঁশকান্দি', 'baskandiup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3473, 382, 'Umedpur', 'উমেদপুর', 'umedpurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3474, 382, 'Vhadrasion', 'ভদ্রাসন', 'vhadrasionup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3475, 382, 'Shiruail', 'শিরুয়াইল', 'shiruailup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3476, 382, 'Dattapara', 'দত্তপাড়া', 'dattaparaup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3477, 383, 'Alinagar', 'আলীনগর', 'alinagarup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3478, 383, 'Baligram', 'বালীগ্রাম', 'baligramup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3479, 383, 'Basgari', 'বাঁশগাড়ী', 'basgariup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3480, 383, 'Chardoulatkhan', 'চরদৌলতখান', 'chardoulatkhanup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3481, 383, 'Dashar', 'ডাসার', 'dasharup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3482, 383, 'Enayetnagor', 'এনায়েতনগর', 'enayetnagorup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3483, 383, 'Gopalpur', 'গোপালপুর', 'gopalpurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3484, 383, 'Koyaria', 'কয়ারিয়া', 'koyariaup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3485, 383, 'Kazibakai', 'কাজীবাকাই', 'kazibakaiup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3486, 383, 'Laxmipur', 'লক্ষীপুর', 'laxmipurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3487, 383, 'Nabogram', 'নবগ্রাম', 'nabogramup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3488, 383, 'Ramjanpur', 'রমজানপুর', 'ramjanpurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3489, 383, 'Shahebrampur', 'সাহেবরামপুর', 'shahebrampurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3490, 383, 'Shikarmongol', 'শিকারমঙ্গল', 'shikarmongolup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3491, 384, 'Haridasdi-Mahendrodi', 'হরিদাসদী-মহেন্দ্রদী', 'haridasdi-mahendrodiup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3492, 384, 'Kadambari', 'কদমবাড়ী', 'kadambariup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3493, 384, 'Bajitpur', 'বাজিতপুর', 'bajitpurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3494, 384, 'Amgram', 'আমগ্রাম', 'amgramup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3495, 384, 'Rajoir', 'রাজৈর', 'rajoirup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3496, 384, 'Khaliya', 'খালিয়া', 'khaliyaup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3497, 384, 'Ishibpur', 'ইশিবপুর', 'ishibpurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3498, 384, 'Badarpasa', 'বদরপাশা', 'badarpasaup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3499, 384, 'Kabirajpur', 'কবিরাজপুর', 'kabirajpurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3500, 384, 'Hosenpur', 'হোসেনপুর', 'hosenpurup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3501, 384, 'Paikpara', 'পাইকপাড়া', 'paikparaup.madaripur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3502, 385, 'Jalalabad', 'জালালাবাদ', 'jalalabadup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3503, 385, 'Shuktail', 'শুকতাইল', 'shuktailup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3504, 385, 'Chandradighalia', 'চন্দ্রদিঘলিয়া', 'chandradighaliaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3505, 385, 'Gopinathpur', 'গোপীনাথপুর', 'gopinathpurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3506, 385, 'Paikkandi', 'পাইককান্দি', 'paikkandiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3507, 385, 'Urfi', 'উরফি', 'urfiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3508, 385, 'Lotifpur', 'লতিফপুর', 'lotifpurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3509, 385, 'Satpar', 'সাতপাড়', 'satparup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3510, 385, 'Sahapur', 'সাহাপুর', 'sahapurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3511, 385, 'Horidaspur', 'হরিদাসপুর', 'horidaspurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3512, 385, 'Ulpur', 'উলপুর', 'ulpurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3513, 385, 'Nizra', 'নিজড়া', 'nizraup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3514, 385, 'Karpara', 'করপাড়া', 'karparaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3515, 385, 'Durgapur', 'দুর্গাপুর', 'durgapurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3516, 385, 'Kajulia', 'কাজুলিয়া', 'kajuliaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3517, 385, 'Majhigati', 'মাঝিগাতী', 'majhigatiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3518, 385, 'Roghunathpur', 'রঘুনাথপুর', 'roghunathpurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3519, 385, 'Gobra', 'গোবরা', 'gobraup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3520, 385, 'Borashi', 'বোড়াশী', 'borashiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3521, 385, 'Kati', 'কাঠি', 'katiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3522, 385, 'Boultali', 'বৌলতলী', 'boultaliup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3523, 386, 'Kashiani', 'কাশিয়ানী', 'kashianiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3524, 386, 'Hatiara', 'হাতিয়াড়া', 'hatiaraup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3525, 386, 'Fukura', 'ফুকরা', 'fukuraup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3526, 386, 'Rajpat', 'রাজপাট', 'rajpatup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3527, 386, 'Bethuri', 'বেথুড়ী', 'bethuriup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3528, 386, 'Nijamkandi', 'নিজামকান্দি', 'nijamkandiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3529, 386, 'Sajail', 'সাজাইল', 'sajailup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3530, 386, 'Mamudpur', 'মাহমুদপুর', 'mamudpurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3531, 386, 'Maheshpur', 'মহেশপুর', 'maheshpurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3532, 386, 'Orakandia', 'ওড়াকান্দি', 'orakandiaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3533, 386, 'Parulia', 'পারুলিয়া', 'paruliaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3534, 386, 'Ratail', 'রাতইল', 'ratailup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3535, 386, 'Puisur', 'পুইশুর', 'puisurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3536, 386, 'Singa', 'সিংগা', 'singaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3537, 387, 'Kushli', 'কুশলী', 'kushliup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3538, 387, 'Gopalpur', 'গোপালপুর', 'gopalpurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3539, 387, 'Patgati', 'পাটগাতী', 'patgatiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3540, 387, 'Borni', 'বর্ণি', 'borniup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3541, 387, 'Dumaria', 'ডুমরিয়া', 'dumariaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3542, 388, 'Sadullapur', 'সাদুল্লাপুর', 'sadullapurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3543, 388, 'Ramshil', 'রামশীল', 'ramshilup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3544, 388, 'Bandhabari', 'বান্ধাবাড়ী', 'bandhabariup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3545, 388, 'Kolabari', 'কলাবাড়ী', 'kolabariup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3546, 388, 'Kushla', 'কুশলা', 'kushlaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3547, 388, 'Amtoli', 'আমতলী', 'amtoliup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3548, 388, 'Pinjuri', 'পিঞ্জুরী', 'pinjuriup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3549, 388, 'Ghaghor', 'ঘাঘর', 'ghaghorup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3550, 388, 'Radhaganj', 'রাধাগঞ্জ', 'radhaganjup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3551, 388, 'Hiron', 'হিরণ', 'hironup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52');
INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(3552, 388, 'Kandi', 'কান্দি', 'kandiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3553, 389, 'Ujani', 'উজানী', 'ujaniup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3554, 389, 'Nanikhir', 'ননীক্ষীর', 'nanikhirup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3555, 389, 'Dignagar', 'দিগনগর', 'dignagarup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3556, 389, 'Poshargati', 'পশারগাতি', 'poshargatiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3557, 389, 'Gobindopur', 'গোবিন্দপুর', 'gobindopurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3558, 389, 'Khandarpara', 'খান্দারপাড়া', 'khandarparaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3559, 389, 'Bohugram', 'বহুগ্রাম', 'bohugramup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3560, 389, 'Banshbaria', 'বাশঁবাড়িয়া', 'banshbariaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3561, 389, 'Vabrashur', 'ভাবড়াশুর', 'vabrashurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3562, 389, 'Moharajpur', 'মহারাজপুর', 'moharajpurup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3563, 389, 'Batikamari', 'বাটিকামারী', 'batikamariup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3564, 389, 'Jalirpar', 'জলিরপাড়', 'jalirparup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3565, 389, 'Raghdi', 'রাঘদী', 'raghdiup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3566, 389, 'Gohala', 'গোহালা', 'gohalaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3567, 389, 'Mochna', 'মোচনা', 'mochnaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3568, 389, 'Kashalia', 'কাশালিয়া', 'kashaliaup.gopalganj.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3569, 390, 'Ishangopalpur', 'ঈশানগোপালপুর', 'ishangopalpurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3570, 390, 'Charmadbdia', 'চরমাধবদিয়া', 'charmadbdiaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3571, 390, 'Aliabad', 'আলিয়াবাদ', 'aliabadup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3572, 390, 'Uttarchannel', 'নর্থচ্যানেল', 'uttarchannelup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3573, 390, 'Decreerchar', 'ডিক্রিরচর', 'decreercharup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3574, 390, 'Majchar', 'মাচ্চর', 'majcharup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3575, 390, 'Krishnanagar', 'কৃষ্ণনগর', 'krishnanagarup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3576, 390, 'Ambikapur', 'অম্বিকাপুর', 'ambikapurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3577, 390, 'Kanaipur', 'কানাইপুর', 'kanaipurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3578, 390, 'Kaijuri', 'কৈজুরী', 'kaijuriup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3579, 390, 'Greda', 'গেরদা', 'gredaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3580, 391, 'Buraich', 'বুড়াইচ', 'buraichup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3581, 391, 'Alfadanga', 'আলফাডাঙ্গা', 'alfadangaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3582, 391, 'Tagarbanda', 'টগরবন্দ', 'tagarbandaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3583, 391, 'Bana', 'বানা', 'banaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3584, 391, 'Panchuria', 'পাঁচুড়িয়া', 'panchuriaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3585, 391, 'Gopalpur', 'গোপালপুর', 'gopalpurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3586, 392, 'Boalmari', 'বোয়ালমারী', 'boalmariup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3587, 392, 'Dadpur', 'দাদপুর', 'dadpurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3588, 392, 'Chatul', 'চতুল', 'chatulup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3589, 392, 'Ghoshpur', 'ঘোষপুর', 'ghoshpurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3590, 392, 'Gunbaha', 'গুনবহা', 'gunbahaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3591, 392, 'Chandpur', 'চাঁদপুর', 'chandpurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3592, 392, 'Parameshwardi', 'পরমেশ্বরদী', 'parameshwardiup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3593, 392, 'Satair', 'সাতৈর', 'satairup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3594, 392, 'Rupapat', 'রূপাপাত', 'rupapatup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3595, 392, 'Shekhar', 'শেখর', 'shekharup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3596, 392, 'Moyna', 'ময়না', 'moynaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3597, 393, 'Char Bisnopur', 'চর বিষ্ণুপুর', 'charbisnopurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3598, 393, 'Akoter Char', 'আকোটের চর', 'akotercharup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3599, 393, 'Char Nasirpur', 'চর নাসিরপুর', 'charnasirpurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3600, 393, 'Narikel Bariya', 'নারিকেল বাড়িয়া', 'narikelbariyaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3601, 393, 'Bhashanchar', 'ভাষানচর', 'bhashancharup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3602, 393, 'Krishnapur', 'কৃষ্ণপুর', 'krishnapurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3603, 393, 'Sadarpur', 'সদরপুর', 'sadarpurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3604, 393, 'Char Manair', 'চর মানাইর', 'charmanairup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3605, 393, 'Dhaukhali', 'ঢেউখালী', 'dhaukhaliup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3606, 394, 'Charjashordi', 'চরযশোরদী', 'charjashordiup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3607, 394, 'Purapara', 'পুরাপাড়া', 'puraparaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3608, 394, 'Laskardia', 'লস্করদিয়া', 'laskardiaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3609, 394, 'Ramnagar', 'রামনগর', 'ramnagarup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3610, 394, 'Kaichail', 'কাইচাইল', 'kaichailup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3611, 394, 'Talma', 'তালমা', 'talmaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3612, 394, 'Fulsuti', 'ফুলসুতি', 'fulsutiup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3613, 394, 'Dangi', 'ডাঙ্গী', 'dangiup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3614, 394, 'Kodalia Shohidnagar', 'কোদালিয়া শহিদনগর', 'kodaliashohidnagarup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3615, 395, 'Gharua', 'ঘারুয়া', 'gharuaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3616, 395, 'Nurullagonj', 'নুরুল্যাগঞ্জ', 'nurullagonjup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3617, 395, 'Manikdha', 'মানিকদহ', 'manikdhaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3618, 395, 'Kawlibera', 'কাউলিবেড়া', 'kawliberaup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3619, 395, 'Nasirabad', 'নাছিরাবাদ', 'nasirabadup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3620, 395, 'Tujerpur', 'তুজারপুর', 'tujerpurup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3621, 395, 'Algi', 'আলগী', 'algiup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3622, 395, 'Chumurdi', 'চুমুরদী', 'chumurdiup.faridpur.gov.bd', '2025-09-15 02:52:52', '2025-09-15 02:52:52'),
(3623, 395, 'Kalamridha', 'কালামৃধা', 'kalamridhaup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3624, 395, 'Azimnagor', 'আজিমনগর', 'azimnagorup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3625, 395, 'Chandra', 'চান্দ্রা', 'chandraup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3626, 395, 'Hamirdi', 'হামিরদী', 'hamirdiup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3627, 396, 'Gazirtek', 'গাজীরটেক', 'gazirtekup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3628, 396, 'Char Bhadrasan', 'চর ভদ্রাসন', 'charbhadrasanup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3629, 396, 'Char Harirampur', 'চর হরিরামপুর', 'charharirampurup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3630, 396, 'Char Jahukanda', 'চর ঝাউকান্দা', 'charjahukandaup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3631, 397, 'Madhukhali', 'মধুখালী', 'madhukhaliup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3632, 397, 'Jahapur', 'জাহাপুর', 'jahapurup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3633, 397, 'Gazna', 'গাজনা', 'gaznaup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3634, 397, 'Megchami', 'মেগচামী', 'megchamiup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3635, 397, 'Raipur', 'রায়পুর', 'raipurup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3636, 397, 'Bagat', 'বাগাট', 'bagatup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3637, 397, 'Dumain', 'ডুমাইন', 'dumainup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3638, 397, 'Nowpara', 'নওপাড়া', 'nowparaup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3639, 397, 'Kamarkhali', 'কামারখালী', 'kamarkhaliup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3640, 398, 'Bhawal', 'ভাওয়াল', 'bhawalup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3641, 398, 'Atghar', 'আটঘর', 'atgharup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3642, 398, 'Mazadia', 'মাঝারদিয়া', 'mazadiaup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3643, 398, 'Ballabhdi', 'বল্লভদী', 'ballabhdiup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3644, 398, 'Gatti', 'গট্টি', 'gattiup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3645, 398, 'Jadunandi', 'যদুনন্দী', 'jadunandiup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3646, 398, 'Ramkantapur', 'রামকান্তপুর', 'ramkantapurup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3647, 398, 'Sonapur', 'সোনাপুর', 'sonapurup.faridpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3648, 399, 'Panchagarh Sadar', 'পঞ্চগড় সদর', 'panchagarhsadarup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3649, 399, 'Satmara', 'সাতমেরা', 'satmaraup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3650, 399, 'Amarkhana', 'অমরখানা', 'amarkhanaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3651, 399, 'Haribhasa', 'হাড়িভাসা', 'haribhasaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3652, 399, 'Chaklahat', 'চাকলাহাট', 'chaklahatup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3653, 399, 'Hafizabad', 'হাফিজাবাদ', 'hafizabadup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3654, 399, 'Kamat Kajol Dighi', 'কামাত কাজল দীঘি', 'kamatkajoldighiup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3655, 399, 'Dhakkamara', 'ধাক্কামারা', 'dhakkamaraup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3656, 399, 'Magura', 'মাগুরা', 'maguraup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3657, 399, 'Garinabari', 'গরিনাবাড়ী', 'garinabariup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3658, 400, 'Chilahati', 'চিলাহাটি', 'chilahatiup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3659, 400, 'Shaldanga', 'শালডাঙ্গা', 'shaldangaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3660, 400, 'Debiganj Sadar', 'দেবীগঞ্জ সদর', 'debiganjsadarup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3661, 400, 'Pamuli', 'পামুলী', 'pamuliup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3662, 400, 'Sundardighi', 'সুন্দরদিঘী', 'sundardighiup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3663, 400, 'Sonahar Mollikadaha', 'সোনাহার মল্লিকাদহ', 'sonaharmollikadahaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3664, 400, 'Tepriganj', 'টেপ্রীগঞ্জ', 'tepriganjup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3665, 400, 'Dandopal', 'দন্ডপাল', 'dandopalup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3666, 400, 'Debiduba', 'দেবীডুবা', 'debidubaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3667, 400, 'Chengthi Hazra Danga', 'চেংঠী হাজরা ডাঙ্গা', 'chengthihazradangaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3668, 401, 'Jholaishal Shiri', 'ঝলইশাল শিরি', 'jholaishalshiriup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3669, 401, 'Moidandighi', 'ময়দান দীঘি', 'moidandighiup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3670, 401, 'Banghari', 'বেংহারী', 'banghariup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3671, 401, 'Kajoldighi Kaligonj', 'কাজলদীঘি কালিগঞ্জ', 'kajoldighikaligonjup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3672, 401, 'Boroshoshi', 'বড়শশী', 'boroshoshiup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3673, 401, 'Chandanbari', 'চন্দনবাড়ী', 'chandanbariup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3674, 401, 'Marea Bamonhat', 'মাড়েয়া বামনহাট', 'mareabamonhatup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3675, 401, 'Boda', 'বোদা', 'bodaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3676, 401, 'Sakoa', 'সাকোয়া', 'sakoaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3677, 401, 'Pachpir', 'পাচপীর', 'pachpirup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3678, 402, 'Mirgapur', 'মির্জাপুর', 'mirgapurup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3679, 402, 'Radhanagar', 'রাধানগর', 'radhanagarup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3680, 402, 'Toria', 'তোড়িয়া', 'toriaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3681, 402, 'Balarampur', 'বলরামপুর', 'balarampurup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3682, 402, 'Alowakhowa', 'আলোয়াখোয়া', 'alowakhowaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3683, 402, 'Dhamor', 'ধামোর', 'dhamorup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3684, 403, 'Banglabandha', 'বাংলাবান্ধা', 'banglabandhaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3685, 403, 'Bhojoanpur', 'ভজনপুর', 'bhojoanpurup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3686, 403, 'Bhojoanpur', 'ভজনপুর', 'bhojoanpur.gazipur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3687, 403, 'Buraburi', 'বুড়াবুড়ী', 'buraburi.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3688, 403, 'Debnagar', 'দেবনগর', 'debnagarup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3689, 403, 'Salbahan', 'শালবাহান', 'salbahanup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3690, 403, 'Tentulia', 'তেতুলিয়া', 'tentuliaup.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3691, 403, 'Timaihat', 'তিমাইহাট', 'timaihat.panchagarh.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3692, 404, 'Joypur', 'জয়পুর', 'joypurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3693, 404, 'Binodnagar', 'বিনোদনগর', 'binodnagarup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3694, 404, 'Golapgonj', 'গোলাপগঞ্জ', 'golapgonjup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3695, 404, 'Shalkhuria', 'শালখুরিয়া', 'shalkhuriaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3696, 404, 'Putimara', 'পুটিমারা', 'putimaraup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3697, 404, 'Bhaduria', 'ভাদুরিয়া', 'bhaduriaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3698, 404, 'Daudpur', 'দাউদপুর', 'daudpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3699, 404, 'Mahmudpur', 'মাহামুদপুর', 'mahmudpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3700, 404, 'Kushdaha', 'কুশদহ', 'kushdahaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3701, 405, 'Shibrampur', 'শিবরামপুর', 'shibrampurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3702, 405, 'Polashbari', 'পলাশবাড়ী', 'polashbariup2.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3703, 405, 'Shatagram', 'শতগ্রাম', 'shatagramup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3704, 405, 'Paltapur', 'পাল্টাপুর', 'paltapurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3705, 405, 'Sujalpur', 'সুজালপুর', 'sujalpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3706, 405, 'Nijpara', 'নিজপাড়া', 'nijparaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3707, 405, 'Mohammadpur', 'মোহাম্মদপুর', 'mohammadpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3708, 405, 'Bhognagar', 'ভোগনগর', 'bhognagarup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3709, 405, 'Sator', 'সাতোর', 'satorup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3710, 405, 'Mohonpur', 'মোহনপুর', 'mohonpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3711, 405, 'Moricha', 'মরিচা', 'morichaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3712, 406, 'Bulakipur', 'বুলাকীপুর', 'bulakipurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3713, 406, 'Palsha', 'পালশা', 'palshaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3714, 406, 'Singra', 'সিংড়া', 'singraup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3715, 406, 'Ghoraghat', 'ঘোড়াঘাট', 'ghoraghatup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3716, 407, 'Mukundopur', 'মুকুন্দপুর', 'mukundopurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3717, 407, 'Katla', 'কাটলা', 'katlaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3718, 407, 'Khanpur', 'খানপুর', 'khanpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3719, 407, 'Dior', 'দিওড়', 'diorup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3720, 407, 'Binail', 'বিনাইল', 'binailup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3721, 407, 'Jatbani', 'জোতবানী', 'jatbaniup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3722, 407, 'Poliproyagpur', 'পলিপ্রয়াগপুর', 'poliproyagpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3723, 408, 'Belaichandi', 'বেলাইচন্ডি', 'belaichandiup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3724, 408, 'Monmothopur', 'মন্মথপুর', 'monmothopurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3725, 408, 'Rampur', 'রামপুর', 'rampurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3726, 408, 'Polashbari', 'পলাশবাড়ী', 'polashbariup4.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3727, 408, 'Chandipur', 'চন্ডীপুর', 'chandipurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3728, 408, 'Mominpur', 'মোমিনপুর', 'mominpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3729, 408, 'Mostofapur', 'মোস্তফাপুর', 'mostofapurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3730, 408, 'Habra', 'হাবড়া', 'habraup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3731, 408, 'Hamidpur', 'হামিদপুর', 'hamidpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3732, 408, 'Harirampur', 'হরিরামপুর', 'harirampurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3733, 409, 'Nafanagar', 'নাফানগর', 'nafanagarup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3734, 409, 'Eshania', 'ঈশানিয়া', 'eshaniaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3735, 409, 'Atgaon', 'আটগাঁও', 'atgaonup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3736, 409, 'Shatail', 'ছাতইল', 'shatailup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3737, 409, 'Rongaon', 'রনগাঁও', 'rongaonup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3738, 409, 'Murshidhat', 'মুর্শিদহাট', 'murshidhatup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3739, 410, 'Dabor', 'ডাবোর', 'daborup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3740, 410, 'Rasulpur', 'রসুলপুর', 'rasulpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3741, 410, 'Mukundapur', 'মুকুন্দপুর', 'mukundapurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3742, 410, 'Targao', 'তারগাঁও', 'targaoup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3743, 410, 'Ramchandrapur', 'রামচন্দ্রপুর', 'ramchandrapurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3744, 410, 'Sundarpur', 'সুন্দরপুর', 'sundarpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3745, 411, 'Aloary', 'এলুয়াড়ী', 'aloaryup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3746, 411, 'Aladipur', 'আলাদিপুর', 'aladipurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3747, 411, 'Kagihal', 'কাজীহাল', 'kagihalup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3748, 411, 'Bethdighi', 'বেতদিঘী', 'bethdighiup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3749, 411, 'Khairbari', 'খয়েরবাড়ী', 'khairbariup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3750, 411, 'Daulatpur', 'দৌলতপুর', 'daulatpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3751, 411, 'Shibnagor', 'শিবনগর', 'shibnagorup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3752, 412, 'Chealgazi', 'চেহেলগাজী', 'chealgaziup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3753, 412, 'Sundorbon', 'সুন্দরবন', 'sundorbonup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3754, 412, 'Fazilpur', 'ফাজিলপুর', 'fazilpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3755, 412, 'Shekpura', 'শেখপুরা', 'shekpuraup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3756, 412, 'Shashora', 'শশরা', 'shashoraup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3757, 412, 'Auliapur', 'আউলিয়াপুর', 'auliapurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3758, 412, 'Uthrail', 'উথরাইল', 'uthrailup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3759, 412, 'Sankarpur', 'শংকরপুর', 'sankarpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3760, 412, 'Askorpur', 'আস্করপুর', 'askorpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3761, 412, 'Kamalpur', 'কমলপুর', 'kamalpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3762, 413, 'Alihat', 'আলীহাট', 'alihatup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3763, 413, 'Khattamadobpara', 'খট্টামাধবপাড়া', 'khattamadobparaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3764, 413, 'Boalder', 'বোয়ালদার', 'boalderup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3765, 414, 'Alokjhari', 'আলোকঝাড়ী', 'alokjhariup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3766, 414, 'Bherbheri', 'ভেড়ভেড়ী', 'bherbheriup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3767, 414, 'Angarpara', 'আঙ্গারপাড়া', 'angarparaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3768, 414, 'Goaldihi', 'গোয়ালডিহি', 'goaldihiup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3769, 414, 'Bhabki', 'ভাবকী', 'bhabkiup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3770, 414, 'Khamarpara', 'খামারপাড়া', 'khamarparaup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3771, 415, 'Azimpur', 'আজিমপুর', 'azimpurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3772, 415, 'Farakkabad', 'ফরাক্কাবাদ', 'farakkabadup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3773, 415, 'Dhamoir', 'ধামইর', 'dhamoirup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3774, 415, 'Shohorgram', 'শহরগ্রাম', 'shohorgramup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3775, 415, 'Birol', 'বিরল', 'birolup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3776, 415, 'Bhandra', 'ভান্ডারা', 'bhandraup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3777, 415, 'Bijora', 'বিজোড়া', 'bijoraup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3778, 415, 'Dharmapur', 'ধর্মপুর', 'dharmapurup.dinajpur.gov.bd', '2025-09-15 02:52:53', '2025-09-15 02:52:53'),
(3779, 415, 'Mongalpur', 'মঙ্গলপুর', 'mongalpurup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3780, 415, 'Ranipukur', 'রাণীপুকুর', 'ranipukurup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3781, 415, 'Rajarampur', 'রাজারামপুর', 'rajarampurup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3782, 416, 'Nashratpur', 'নশরতপুর', 'nashratpurup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3783, 416, 'Satnala', 'সাতনালা', 'satnalaup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3784, 416, 'Fatejangpur', 'ফতেজংপুর', 'fatejangpurup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3785, 416, 'Isobpur', 'ইসবপুর', 'isobpurup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3786, 416, 'Abdulpur', 'আব্দুলপুর', 'abdulpurup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3787, 416, 'Amarpur', 'অমরপুর', 'amarpurup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3788, 416, 'Auliapukur', 'আউলিয়াপুকুর', 'auliapukurup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3789, 416, 'Saitara', 'সাইতারা', 'saitaraup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3790, 416, 'Viail', 'ভিয়াইল', 'viailup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3791, 416, 'Punotti', 'পুনট্টি', 'punottiup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3792, 416, 'Tetulia', 'তেতুলিয়া', 'tetuliaup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3793, 416, 'Alokdihi', 'আলোকডিহি', 'alokdihiup.dinajpur.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3794, 417, 'Rajpur', 'রাজপুর', 'rajpurup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3795, 417, 'Harati', 'হারাটি', 'haratiup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3796, 417, 'Mogolhat', 'মোগলহাট', 'mogolhatup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3797, 417, 'Gokunda', 'গোকুন্ডা', 'gokundaup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3798, 417, 'Barobari', 'বড়বাড়ী', 'barobariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3799, 417, 'Kulaghat', 'কুলাঘাট', 'kulaghatup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3800, 417, 'Mohendranagar', 'মহেন্দ্রনগর', 'mohendranagarup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3801, 417, 'Khuniagachh', 'খুনিয়াগাছ', 'khuniagachhup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3802, 417, 'Panchagram', 'পঞ্চগ্রাম', 'panchagramup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3803, 418, 'Bhotmari', 'ভোটমারী', 'bhotmariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3804, 418, 'Modati', 'মদাতী', 'modatiup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3805, 418, 'Dologram', 'দলগ্রাম', 'dologramup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3806, 418, 'Tushbhandar', 'তুষভান্ডার', 'tushbhandarup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3807, 418, 'Goral', 'গোড়ল', 'goralup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3808, 418, 'Chondropur', 'চন্দ্রপুর', 'chondropurup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3809, 418, 'Cholbola', 'চলবলা', 'cholbolaup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3810, 418, 'Kakina', 'কাকিনা', 'kakinaup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3811, 419, 'Barokhata', 'বড়খাতা', 'barokhataup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3812, 419, 'Goddimari', 'গড্ডিমারী', 'goddimariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3813, 419, 'Singimari', 'সিংগীমারী', 'singimariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3814, 419, 'Tongvhanga', 'টংভাঙ্গা', 'tongvhangaup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3815, 419, 'Sindurna', 'সিন্দুর্ণা', 'sindurnaup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3816, 419, 'Paticapara', 'পাটিকাপাড়া', 'paticaparaup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3817, 419, 'Nowdabas', 'নওদাবাস', 'nowdabasup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3818, 419, 'Gotamari', 'গোতামারী', 'gotamariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3819, 419, 'Vhelaguri', 'ভেলাগুড়ি', 'vhelaguriup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3820, 419, 'Shaniajan', 'সানিয়াজান', 'shaniajanup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3821, 419, 'Fakirpara', 'ফকিরপাড়া', 'fakirparaup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3822, 419, 'Dawabari', 'ডাউয়াবাড়ী', 'dawabariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3823, 420, 'Sreerampur', 'শ্রীরামপুর', 'sreerampurup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3824, 420, 'Patgram', 'পাটগ্রাম', 'patgramup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3825, 420, 'Jagatber', 'জগতবেড়', 'jagatberup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3826, 420, 'Kuchlibari', 'কুচলিবাড়ী', 'kuchlibariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3827, 420, 'Jongra', 'জোংড়া', 'jongraup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3828, 420, 'Baura', 'বাউড়া', 'bauraup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3829, 420, 'Dahagram', 'দহগ্রাম', 'dahagramup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3830, 420, 'Burimari', 'বুড়িমারী', 'burimariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3831, 421, 'Bhelabari', 'ভেলাবাড়ী', 'bhelabariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3832, 421, 'Bhadai', 'ভাদাই', 'bhadaiup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3833, 421, 'Kamlabari', 'কমলাবাড়ী', 'kamlabariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3834, 421, 'Durgapur', 'দূর্গাপুর', 'durgapurup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3835, 421, 'Sarpukur', 'সারপুকুর', 'sarpukurup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3836, 421, 'Saptibari', 'সাপ্টিবাড়ী', 'saptibariup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3837, 421, 'Palashi', 'পলাশী', 'palashiup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3838, 421, 'Mohishkhocha', 'মহিষখোচা', 'mohishkhochaup.lalmonirhat.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3839, 422, 'Kamarpukur', 'কামারপুকুর', 'kamarpukurup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3840, 422, 'Kasiram Belpukur', 'কাশিরাম বেলপুকুর', 'kasirambelpukurup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3841, 422, 'Bangalipur', 'বাঙ্গালীপুর', 'bangalipur.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3842, 422, 'Botlagari', 'বোতলাগাড়ী', 'botlagariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3843, 422, 'Khata Madhupur', 'খাতা মধুপুর', 'khatamadhupurup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3844, 423, 'Gomnati', 'গোমনাতি', 'gomnati.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3845, 423, 'Bhogdaburi', 'ভোগডাবুড়ী', 'bhogdaburiup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3846, 423, 'Ketkibari', 'কেতকীবাড়ী', 'ketkibariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3847, 423, 'Jorabari', 'জোড়াবাড়ী', 'jorabariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3848, 423, 'Bamunia', 'বামুনীয়া', 'bamuniaup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3849, 423, 'Panga Motukpur', 'পাংগা মটকপুর', 'pangamotukpurup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3850, 423, 'Boragari', 'বোড়াগাড়ী', 'boragariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3851, 423, 'Domar', 'ডোমার', 'domarup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3852, 423, 'Sonaray', 'সোনারায়', 'sonarayup2.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3853, 423, 'Harinchara', 'হরিণচরা', 'harincharaup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3854, 424, 'Paschim Chhatnay', 'পশ্চিম ছাতনাই', 'paschimchhatnayup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3855, 424, 'Balapara', 'বালাপাড়া', 'balaparaup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3856, 424, 'Dimla Sadar', 'ডিমলা সদর', 'dimlasadarup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3857, 424, 'Khogakharibari', 'খগা খড়িবাড়ী', 'khogakharibariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3858, 424, 'Gayabari', 'গয়াবাড়ী', 'gayabariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3859, 424, 'Noutara', 'নাউতারা', 'noutaraup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3860, 424, 'Khalisha Chapani', 'খালিশা চাপানী', 'khalishachapaniup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3861, 424, 'Jhunagach Chapani', 'ঝুনাগাছ চাপানী', 'jhunagachhchapaniup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3862, 424, 'Tepa Khribari', 'টেপা খরীবাড়ী', 'tepakhribariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3863, 424, 'Purba Chhatnay', 'পুর্ব ছাতনাই', 'purbachhatnayup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3864, 425, 'Douabari', 'ডাউয়াবাড়ী', 'douabariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3865, 425, 'Golmunda', 'গোলমুন্ডা', 'golmunda.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3866, 425, 'Balagram', 'বালাগ্রাম', 'balagram.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3867, 425, 'Golna', 'গোলনা', 'golna.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3868, 425, 'Dharmapal', 'ধর্মপাল', 'dharmapal.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3869, 425, 'Simulbari', 'শিমুলবাড়ী', 'simulbari.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3870, 425, 'Mirganj', 'মীরগঞ্জ', 'mirganj.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3871, 425, 'Kathali', 'কাঠালী', 'kathaliup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3872, 425, 'Khutamara', 'খুটামারা', 'khutamaraup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3873, 425, 'Shaulmari', 'শৌলমারী', 'shaulmariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3874, 425, 'Kaimari', 'কৈমারী', 'kaimariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3875, 426, 'Barabhita', 'বড়ভিটা', 'barabhitaup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3876, 426, 'Putimari', 'পুটিমারী', 'putimariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3877, 426, 'Nitai', 'নিতাই', 'nitaiup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3878, 426, 'Bahagili', 'বাহাগিলি', 'bahagiliup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3879, 426, 'Chandkhana', 'চাঁদখানা', 'chandkhanaup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3880, 426, 'Kishoreganj', 'কিশোরগঞ্জ', 'kishoreganjup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3881, 426, 'Ranachandi', 'রনচন্ডি', 'ranachandiup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3882, 426, 'Garagram', 'গাড়াগ্রাম', 'garagramup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3883, 426, 'Magura', 'মাগুরা', 'maguraup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3884, 427, 'Chaora Bargacha', 'চওড়া বড়গাছা', 'chaorabargachaup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3885, 427, 'Gorgram', 'গোড়গ্রাম', 'gorgramup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3886, 427, 'Khoksabari', 'খোকসাবাড়ী', 'khoksabariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3887, 427, 'Palasbari', 'পলাশবাড়ী', 'palasbariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3888, 427, 'Ramnagar', 'রামনগর', 'ramnagarup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3889, 427, 'Kachukata', 'কচুকাটা', 'kachukataup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3890, 427, 'Panchapukur', 'পঞ্চপুকুর', 'panchapukurup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3891, 427, 'Itakhola', 'ইটাখোলা', 'itakholaup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3892, 427, 'Kundapukur', 'কুন্দপুকুর', 'kundapukur.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3893, 427, 'Sonaray', 'সোনারায়', 'sonaray.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3894, 427, 'Songalsi', 'সংগলশী', 'songalsiup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3895, 427, 'Charaikhola', 'চড়াইখোলা', 'charaikhola.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3896, 427, 'Chapra Sarnjami', 'চাপড়া সরঞ্জানী', 'chaprasarnjami.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3897, 427, 'Lakshmicha', 'লক্ষ্মীচাপ', 'lakshmichapup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3898, 427, 'Tupamari', 'টুপামারী', 'tupamariup.nilphamari.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3899, 428, 'Rasulpur', 'রসুলপুর', 'rasulpurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3900, 428, 'Noldanga', 'নলডাঙ্গা', 'noldangaup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3901, 428, 'Damodorpur', 'দামোদরপুর', 'damodorpurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3902, 428, 'Jamalpur', 'জামালপুর', 'jamalpurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3903, 428, 'Faridpur', 'ফরিদপুর', 'faridpurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3904, 428, 'Dhaperhat', 'ধাপেরহাট', 'dhaperhatup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3905, 428, 'Idilpur', 'ইদিলপুর', 'idilpurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3906, 428, 'Vatgram', 'ভাতগ্রাম', 'vatgramup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3907, 428, 'Bongram', 'বনগ্রাম', 'bongramup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3908, 428, 'Kamarpara', 'কামারপাড়া', 'kamarparaup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3909, 428, 'Khodkomor', 'খোদকোমরপুর', 'khodkomorup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3910, 429, 'Laxmipur', 'লক্ষ্মীপুর', 'laxmipurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3911, 429, 'Malibari', 'মালীবাড়ী', 'malibariup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3912, 429, 'Kuptola', 'কুপতলা', 'kuptolaup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3913, 429, 'Shahapara', 'সাহাপাড়া', 'shahaparaup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3914, 429, 'Ballamjhar', 'বল্লমঝাড়', 'ballamjharup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3915, 429, 'Ramchandrapur', 'রামচন্দ্রপুর', 'ramchandrapurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3916, 429, 'Badiakhali', 'বাদিয়াখালী', 'badiakhaliup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3917, 429, 'Boali', 'বোয়ালী', 'boaliup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3918, 429, 'Ghagoa', 'ঘাগোয়া', 'ghagoaup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3919, 429, 'Gidari', 'গিদারী', 'gidariup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3920, 429, 'Kholahati', 'খোলাহাটী', 'kholahatiup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3921, 429, 'Mollarchar', 'মোল্লারচর', 'mollarcharup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3922, 429, 'Kamarjani', 'কামারজানি', 'kamarjaniup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3923, 430, 'Kishoregari', 'কিশোরগাড়ী', 'kishoregariup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3924, 430, 'Hosenpur', 'হোসেনপুর', 'hosenpurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3925, 430, 'Palashbari', 'পলাশবাড়ী', 'palashbariup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3926, 430, 'Barisal', 'বরিশাল', 'barisalup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3927, 430, 'Mohdipur', 'মহদীপুর', 'mohdipurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3928, 430, 'Betkapa', 'বেতকাপা', 'betkapaup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3929, 430, 'Pobnapur', 'পবনাপুর', 'pobnapurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3930, 430, 'Monohorpur', 'মনোহরপুর', 'monohorpurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3931, 430, 'Harinathpur', 'হরিণাথপুর', 'harinathpurup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3932, 431, 'Padumsahar', 'পদুমশহর', 'padumsaharup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3933, 431, 'Varotkhali', 'ভরতখালী', 'varotkhaliup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3934, 431, 'Saghata', 'সাঘাটা', 'saghataup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3935, 431, 'Muktinagar', 'মুক্তিনগর', 'muktinagarup.gaibandha.gov.bd', '2025-09-15 02:52:54', '2025-09-15 02:52:54'),
(3936, 431, 'Kachua', 'কচুয়া', 'kachuaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3937, 431, 'Ghuridah', 'ঘুরিদহ', 'ghuridahup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3938, 431, 'Holdia', 'হলদিয়া', 'holdiaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3939, 431, 'Jumarbari', 'জুমারবাড়ী', 'jumarbariup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3940, 431, 'Kamalerpara', 'কামালেরপাড়া', 'kamalerparaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3941, 431, 'Bonarpara', 'বোনারপাড়া', 'bonarparaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3942, 432, 'Kamdia', 'কামদিয়া', 'kamdiaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3943, 432, 'Katabari', 'কাটাবাড়ী', 'katabariup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3944, 432, 'Shakhahar', 'শাখাহার', 'shakhaharup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3945, 432, 'Rajahar', 'রাজাহার', 'rajaharup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3946, 432, 'Sapmara', 'সাপমারা', 'sapmaraup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3947, 432, 'Dorbosto', 'দরবস্ত ইয়নিয়ন', 'dorbostoup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3948, 432, 'Talukkanupur', 'তালুককানুপুর', 'talukkanupurup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3949, 432, 'Nakai', 'নাকাই', 'nakaiup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3950, 432, 'Harirampur', 'হরিরামপুর', 'harirampurup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3951, 432, 'Rakhalburuj', 'রাখালবুরুজ', 'rakhalburujup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3952, 432, 'Phulbari', 'ফুলবাড়ী', 'phulbariup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3953, 432, 'Gumaniganj', 'গুমানীগঞ্জ', 'gumaniganjup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3954, 432, 'Kamardoho', 'কামারদহ', 'kamardohoup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3955, 432, 'Kochasahar', 'কোচাশহর', 'kochasaharup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3956, 432, 'Shibpur', 'শিবপুর', 'shibpurup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3957, 432, 'Mahimaganj', 'মহিমাগঞ্জ', 'mahimaganjup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3958, 432, 'Shalmara', 'শালমারা', 'shalmaraup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3959, 433, 'Bamondanga', 'বামনডাঙ্গা', 'bamondangaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3960, 433, 'Sonaroy', 'সোনারায়', 'sonaroyup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3961, 433, 'Tarapur', 'তারাপুর', 'tarapurup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3962, 433, 'Belka', 'বেলকা', 'belkaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3963, 433, 'Dohbond', 'দহবন্দ', 'dohbondup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3964, 433, 'Sorbanondo', 'সর্বানন্দ', 'sorbanondoup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3965, 433, 'Ramjibon', 'রামজীবন', 'ramjibonup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3966, 433, 'Dhopadanga', 'ধোপাডাঙ্গা', 'dhopadangaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3967, 433, 'Chaporhati', 'ছাপরহাটী', 'chaporhatiup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3968, 433, 'Shantiram', 'শান্তিরাম', 'shantiramup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3969, 433, 'Konchibari', 'কঞ্চিবাড়ী', 'konchibariup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3970, 433, 'Sreepur', 'শ্রীপুর', 'sreepurup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3971, 433, 'Chandipur', 'চন্ডিপুর', 'chandipurup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3972, 433, 'Kapasia', 'কাপাসিয়া', 'kapasiaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3973, 433, 'Haripur', 'হরিপুর', 'haripurup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3974, 434, 'Kanchipara', 'কঞ্চিপাড়া', 'kanchiparaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3975, 434, 'Uria', 'উড়িয়া', 'uriaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3976, 434, 'Udakhali', 'উদাখালী', 'udakhaliup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3977, 434, 'Gazaria', 'গজারিয়া', 'gazariaup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3978, 434, 'Phulchari', 'ফুলছড়ি', 'phulchariup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3979, 434, 'Erendabari', 'এরেন্ডাবাড়ী', 'erendabariup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3980, 434, 'Fazlupur', 'ফজলুপুর', 'fazlupurup.gaibandha.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3981, 435, 'Ruhea', 'রুহিয়া', 'ruheaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3982, 435, 'Akhanagar', 'আখানগর', 'akhanagarup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3983, 435, 'Ahcha', 'আকচা', 'ahchaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3984, 435, 'Baragaon', 'বড়গাঁও', 'baragaonup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3985, 435, 'Balia', 'বালিয়া', 'baliaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3986, 435, 'Auliapur', 'আউলিয়াপুর', 'auliapurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3987, 435, 'Chilarang', 'চিলারং', 'chilarangup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3988, 435, 'Rahimanpur', 'রহিমানপুর', 'rahimanpurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3989, 435, 'Roypur', 'রায়পুর', 'roypurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3990, 435, 'Jamalpur', 'জামালপুর', 'jamalpurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3991, 435, 'Mohammadpur', 'মোহাম্মদপুর', 'mohammadpurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55');
INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(3992, 435, 'Salandar', 'সালন্দর', 'salandarup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3993, 435, 'Gareya', 'গড়েয়া', 'gareyaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3994, 435, 'Rajagaon', 'রাজাগাঁও', 'rajagaonup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3995, 435, 'Debipur', 'দেবীপুর', 'debipurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3996, 435, 'Nargun', 'নারগুন', 'nargunup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3997, 435, 'Jagannathpur', 'জগন্নাথপুর', 'jagannathpurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3998, 435, 'Sukhanpukhari', 'শুখানপুকুরী', 'sukhanpukhariup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(3999, 435, 'Begunbari', 'বেগুনবাড়ী', 'begunbariup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4000, 435, 'Ruhia Pashchim', 'রুহিয়া পশ্চিম', 'ruhiapashchimup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4001, 435, 'Dholarhat', 'ঢোলারহাট', 'dholarhatup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4002, 436, 'Bhomradaha', 'ভোমরাদহ', 'bhomradahaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4003, 436, 'Kosharaniganj', 'কোষারাণীগঞ্জ', 'kosharaniganjup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4004, 436, 'Khangaon', 'খনগাঁও', 'khangaonup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4005, 436, 'Saidpur', 'সৈয়দপুর', 'saidpurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4006, 436, 'Pirganj', 'পীরগঞ্জ', 'pirganjup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4007, 436, 'Hajipur', 'হাজীপুর', 'hajipurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4008, 436, 'Daulatpur', 'দৌলতপুর', 'daulatpurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4009, 436, 'Sengaon', 'সেনগাঁও', 'sengaonup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4010, 436, 'Jabarhat', 'জাবরহাট', 'jabarhatup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4011, 436, 'Bairchuna', 'বৈরচুনা', 'bairchunaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4012, 437, 'Dhormogarh', 'ধর্মগড়', 'dhormogarhup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4013, 437, 'Nekmorod', 'নেকমরদ', 'nekmorodup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4014, 437, 'Hosengaon', 'হোসেনগাঁও', 'hosengaonup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4015, 437, 'Lehemba', 'লেহেম্বা', 'lehembaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4016, 437, 'Bachor', 'বাচোর', 'bachorup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4017, 437, 'Kashipur', 'কাশিপুর', 'kashipurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4018, 437, 'Ratore', 'রাতোর', 'ratoreup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4019, 437, 'Nonduar', 'নন্দুয়ার', 'nonduarup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4020, 438, 'Gedura', 'গেদুড়া', 'geduraup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4021, 438, 'Amgaon', 'আমগাঁও', 'amgaonup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4022, 438, 'Bakua', 'বকুয়া', 'bakuaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4023, 438, 'Dangipara', 'ডাঙ্গীপাড়া', 'dangiparaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4024, 438, 'Haripur', 'হরিপুর', 'haripurup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4025, 438, 'Bhaturia', 'ভাতুরিয়া', 'bhaturiaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4026, 439, 'Paria', 'পাড়িয়া', 'pariaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4027, 439, 'Charol', 'চারোল', 'charolup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4028, 439, 'Dhontola', 'ধনতলা', 'dhontolaup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4029, 439, 'Boropalashbari', 'বড়পলাশবাড়ী', 'boropalashbariup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4030, 439, 'Duosuo', 'দুওসুও', 'duosuoup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4031, 439, 'Vanor', 'ভানোর', 'vanorup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4032, 439, 'Amjankhore', 'আমজানখোর', 'amjankhoreup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4033, 439, 'Borobari', 'বড়বাড়ী', 'borobariup.thakurgaon.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4034, 440, 'Mominpur', 'মমিনপুর', 'mominpurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4035, 440, 'Horidebpur', 'হরিদেবপুর', 'horidebpurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4036, 440, 'Uttam', 'উত্তম', 'uttamup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4037, 440, 'Porshuram', 'পরশুরাম', 'porshuramup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4038, 440, 'Topodhan', 'তপোধন', 'topodhanup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4039, 440, 'Satgara', 'সাতগারা', 'satgaraup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4040, 440, 'Rajendrapur', 'রাজেন্দ্রপুর', 'rajendrapurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4041, 440, 'Sadwapuskoroni', 'সদ্যপুস্করনী', 'sadwapuskoroniup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4042, 440, 'Chandanpat', 'চন্দনপাট', 'chandanpatup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4043, 440, 'Dorshona', 'দর্শানা', 'dorshonaup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4044, 440, 'Tampat', 'তামপাট', 'tampatup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4045, 441, 'Betgari', 'বেতগাড়ী', 'betgariup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4046, 441, 'Kholeya', 'খলেয়া', 'kholeyaup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4047, 441, 'Borobil', 'বড়বিল', 'borobilup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4048, 441, 'Kolcondo', 'কোলকোন্দ', 'kolcondoup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4049, 441, 'Gongachora', 'গংগাচড়া', 'gongachoraup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4050, 441, 'Gojoghonta', 'গজঘন্টা', 'gojoghontaup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4051, 441, 'Morneya', 'মর্ণেয়া', 'morneyaup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4052, 441, 'Alambiditor', 'আলমবিদিতর', 'alambiditorup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4053, 441, 'Lakkhitari', 'লক্ষীটারী', 'lakkhitariup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4054, 441, 'Nohali', 'নোহালী', 'nohaliup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4055, 442, 'Kurshatara', 'কুর্শা', 'kurshataraup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4056, 442, 'Alampur', 'আলমপুর', 'alampurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4057, 442, 'Soyar', 'সয়ার', 'soyarup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4058, 442, 'Ikorchali', 'ইকরচালী', 'ikorchaliup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4059, 442, 'Hariarkuthi', 'হাড়িয়ারকুঠি', 'hariarkuthiup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4060, 443, 'Radhanagar', 'রাধানগর', 'radhanagarup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4061, 443, 'Gopinathpur', 'গোপীনাথপুর', 'gopinathpurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4062, 443, 'Modhupur', 'মধুপুর', 'modhupurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4063, 443, 'Kutubpur', 'কুতুবপুর', 'kutubpurup.ranpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4064, 443, 'Bishnapur', 'বিষ্ণপুর', 'bishnapurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4065, 443, 'Kalupara', 'কালুপাড়া', 'kaluparaup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4066, 443, 'Lohanipara', 'লোহানীপাড়া', 'lohaniparaup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4067, 443, 'Gopalpur', 'গোপালপুর', 'gopalpurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4068, 443, 'Damodorpur', 'দামোদরপুর', 'damodorpurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4069, 443, 'Ramnathpurupb', 'রামনাথপুর', 'ramnathpurupb.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4070, 444, 'Khoragach', 'খোরাগাছ', 'khoragachup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4071, 444, 'Ranipukur', 'রাণীপুকুর', 'ranipukurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4072, 444, 'Payrabond', 'পায়রাবন্দ', 'payrabondup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4073, 444, 'Vangni', 'ভাংনী', 'vangniup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4074, 444, 'Balarhat', 'বালারহাট', 'balarhatup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4075, 444, 'Kafrikhal', 'কাফ্রিখাল', 'kafrikhalup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4076, 444, 'Latibpur', 'লতিবপুর', 'latibpurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4077, 444, 'Chengmari', 'চেংমারী', 'chengmariup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4078, 444, 'Moyenpur', 'ময়েনপুর', 'moyenpurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4079, 444, 'Baluya Masimpur', 'বালুয়া মাসিমপুর', 'baluyamasimpurup.rangpur.gov.bd', '2025-09-15 02:52:55', '2025-09-15 02:52:55'),
(4080, 444, 'Borobala', 'বড়বালা', 'borobalaup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4081, 444, 'Mirzapur', 'মির্জাপুর', 'mirzapurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4082, 444, 'Imadpur', 'ইমাদপুর', 'imadpurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4083, 444, 'Milonpur', 'মিলনপুর', 'milonpurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4084, 444, 'Mgopalpur', 'গোপালপুর', 'mgopalpurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4085, 444, 'Durgapur', 'দূর্গাপুর', 'durgapurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4086, 444, 'Boro Hazratpur', 'বড় হযরতপুর', 'borohazratpurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4087, 445, 'Chattracol', 'চৈত্রকোল', 'chattracolup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4088, 445, 'Vendabari', 'ভেন্ডাবাড়ী', 'vendabariup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4089, 445, 'Borodargah', 'বড়দরগাহ', 'borodargahup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4090, 445, 'Kumedpur', 'কুমেদপুর', 'kumedpurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4091, 445, 'Modankhali', 'মদনখালী', 'modankhaliup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4092, 445, 'Tukuria', 'টুকুরিয়া', 'tukuriaup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4093, 445, 'Boro Alampur', 'বড় আলমপুর', 'boroalampurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4094, 445, 'Raypur', 'রায়পুর', 'raypurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4095, 445, 'Pirgonj', 'পীরগঞ্জ', 'pirgonjup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4096, 445, 'Shanerhat', 'শানেরহাট', 'shanerhatup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4097, 445, 'Mithipur', 'মিঠিপুর', 'mithipurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4098, 445, 'Ramnathpur', 'রামনাথপুর', 'ramnathpurup1.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4099, 445, 'Chattra', 'চতরা', 'chattraup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4100, 445, 'Kabilpur', 'কাবিলপুর', 'kabilpurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4101, 445, 'Pachgachi', 'পাঁচগাছী', 'pachgachiup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4102, 446, 'Sarai', 'সারাই', 'saraiup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4103, 446, 'Balapara', 'বালাপাড়া', 'balaparaup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4104, 446, 'Shahidbag', 'শহীদবাগ', 'shahidbagup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4105, 446, 'Haragach', 'হারাগাছ', 'haragachup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4106, 446, 'Tepamodhupur', 'টেপামধুপুর', 'tepamodhupurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4107, 446, 'Kurshaupk', 'কুর্শা', 'kurshaupk.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4108, 447, 'Kollyani', 'কল্যাণী', 'kollyaniup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4109, 447, 'Parul', 'পারুল', 'parulup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4110, 447, 'Itakumari', 'ইটাকুমারী', 'itakumariup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4111, 447, 'Saula', 'ছাওলা', 'saulaup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4112, 447, 'Kandi', 'কান্দি', 'kandiup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4113, 447, 'Pirgacha', 'পীরগাছা', 'pirgachaup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4114, 447, 'Annodanagar', 'অন্নদানগর', 'annodanagarup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4115, 447, 'Tambulpur', 'তাম্বুলপুর', 'tambulpurup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4116, 447, 'Koikuri', 'কৈকুড়ী', 'koikuriup.rangpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4117, 448, 'Holokhana', 'হলোখানা', 'holokhanaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4118, 448, 'Ghogadhoh', 'ঘোগাদহ', 'ghogadhohup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4119, 448, 'Belgacha', 'বেলগাছা', 'belgachaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4120, 448, 'Mogolbasa', 'মোগলবাসা', 'mogolbasaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4121, 448, 'Panchgachi', 'পাঁচগাছি', 'panchgachiup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4122, 448, 'Jatrapur', 'যাত্রাপুর', 'jatrapurup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4123, 448, 'Kanthalbari', 'কাঁঠালবাড়ী', 'kanthalbariup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4124, 448, 'Bhogdanga', 'ভোগডাঙ্গা', 'bhogdangaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4125, 449, 'Ramkhana', 'রামখানা', 'ramkhanaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4126, 449, 'Raigonj', 'রায়গঞ্জ', 'raigonjup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4127, 449, 'Bamondanga', 'বামনডাঙ্গা', 'bamondangaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4128, 449, 'Berubari', 'বেরুবাড়ী', 'berubariup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4129, 449, 'Sontaspur', 'সন্তোষপুর', 'sontaspurup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4130, 449, 'Hasnabad', 'হাসনাবাদ', 'hasnabadup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4131, 449, 'Newyashi', 'নেওয়াশী', 'newyashiup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4132, 449, 'Bhitorbond', 'ভিতরবন্দ', 'bhitorbondup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4133, 449, 'Kaligonj', 'কালীগঞ্জ', 'kaligonjup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4134, 449, 'Noonkhawa', 'নুনখাওয়া', 'noonkhawaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4135, 449, 'Narayanpur', 'নারায়নপুর', 'narayanpurup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4136, 449, 'Kedar', 'কেদার', 'kedarup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4137, 449, 'Kachakata', 'কঁচাকাঁটা', 'kachakataup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4138, 449, 'Bollobherkhas', 'বল্লভেরখাস', 'bollobherkhasup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4139, 450, 'Pathordubi', 'পাথরডুবি', 'pathordubiup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4140, 450, 'Shilkhuri', 'শিলখুড়ি', 'shilkhuriup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4141, 450, 'Tilai', 'তিলাই', 'tilaiup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4142, 450, 'Paikarchara', 'পাইকেরছড়া', 'paikarcharaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4143, 450, 'Bhurungamari', 'ভূরুঙ্গামারী', 'bhurungamariup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4144, 450, 'Joymonirhat', 'জয়মনিরহাট', 'joymonirhatup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4145, 450, 'Andharirjhar', 'আন্ধারীরঝাড়', 'andharirjharup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4146, 450, 'Char-Bhurungamari', 'চর-ভূরুঙ্গামারী', 'charbhurungamariup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4147, 450, 'Bangasonahat', 'বঙ্গসোনাহাট', 'bangasonahatup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4148, 450, 'Boldia', 'বলদিয়া', 'boldiaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4149, 451, 'Nawdanga', 'নাওডাঙ্গা', 'nawdangaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4150, 451, 'Shimulbari', 'শিমুলবাড়ী', 'shimulbariup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4151, 451, 'Phulbari', 'ফুলবাড়ী', 'phulbariup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4152, 451, 'Baravita', 'বড়ভিটা', 'baravitaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4153, 451, 'Bhangamor', 'ভাঙ্গামোড়', 'bhangamorup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4154, 451, 'Kashipur', 'কাশিপুর', 'kashipurup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4155, 452, 'Chinai', 'ছিনাই', 'chinaiup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4156, 452, 'Rajarhat', 'রাজারহাট', 'rajarhatup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4157, 452, 'Nazimkhan', 'নাজিমখাঁন', 'nazimkhanup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4158, 452, 'Gharialdanga', 'ঘড়িয়ালডাঙ্গা', 'gharialdangaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4159, 452, 'Chakirpashar', 'চাকিরপশার', 'chakirpasharup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4160, 452, 'Biddanondo', 'বিদ্যানন্দ', 'biddanondoup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4161, 452, 'Umarmajid', 'উমর মজিদ', 'umarmajidup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4162, 453, 'Daldalia', 'দলদলিয়া', 'daldaliaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4163, 453, 'Durgapur', 'দুর্গাপুর', 'durgapurup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4164, 453, 'Pandul', 'পান্ডুল', 'pandulup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4165, 453, 'Buraburi', 'বুড়াবুড়ী', 'buraburiup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4166, 453, 'Dharanibari', 'ধরণীবাড়ী', 'dharanibariup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4167, 453, 'Dhamsreni', 'ধামশ্রেণী', 'dhamsreniup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4168, 453, 'Gunaigas', 'গুনাইগাছ', 'gunaigasup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4169, 453, 'Bazra', 'বজরা', 'bazraup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4170, 453, 'Tobockpur', 'তবকপুর', 'tobockpurup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4171, 453, 'Hatia', 'হাতিয়া', 'hatiaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4172, 453, 'Begumgonj', 'বেগমগঞ্জ', 'begumgonjup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4173, 453, 'Shahabiar Alga', 'সাহেবের আলগা', 'shahabiaralgaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4174, 453, 'Thetrai', 'থেতরাই', 'thetraiup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4175, 454, 'Ranigonj', 'রাণীগঞ্জ', 'ranigonjup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4176, 454, 'Nayarhat', 'নয়ারহাট', 'nayarhatup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4177, 454, 'Thanahat', 'থানাহাট', 'thanahatup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4178, 454, 'Ramna', 'রমনা', 'ramnaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4179, 454, 'Chilmari', 'চিলমারী', 'chilmariup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4180, 454, 'Austomirchar', 'অষ্টমীর চর', 'austomircharup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4181, 455, 'Dadevanga', 'দাঁতভাঙ্গা', 'dadevangaup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4182, 455, 'Shoulemari', 'শৌলমারী', 'shoulemariup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4183, 455, 'Bondober', 'বন্দবেড়', 'bondoberup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4184, 455, 'Rowmari', 'রৌমারী', 'rowmariup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4185, 455, 'Jadurchar', 'যাদুরচর', 'jadurcharup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4186, 456, 'Rajibpur', 'রাজিবপুর', 'rajibpurup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4187, 456, 'Kodalkati', 'কোদালকাটি', 'kodalkatiup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4188, 456, 'Mohongonj', 'মোহনগঞ্জ', 'mohongonjup.kurigram.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4189, 457, 'Kamararchor', 'কামারের চর', 'kamararchorup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4190, 457, 'Chorsherpur', 'চরশেরপুর', 'chorsherpurup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4191, 457, 'Bajitkhila', 'বাজিতখিলা', 'bajitkhilaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4192, 457, 'Gajir Khamar', 'গাজির খামার', 'gajirkhamarup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4193, 457, 'Dhola', 'ধলা', 'dholaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4194, 457, 'Pakuriya', 'পাকুরিয়া', 'pakuriyaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4195, 457, 'Vatshala', 'ভাতশালা', 'vatshalaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4196, 457, 'Losmonpur', 'লছমনপুর', 'losmonpurup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4197, 457, 'Rouha', 'রৌহা', 'rouhaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4198, 457, 'Kamariya', 'কামারিয়া', 'kamariyaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4199, 457, 'Chor Mochoriya', 'চর মোচারিয়া', 'chormochoriyaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4200, 457, 'Chorpokhimari', 'চর পক্ষীমারি', 'chorpokhimariup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4201, 457, 'Betmari Ghughurakandi', 'বেতমারি ঘুঘুরাকান্দি', 'betmarighughurakandiup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4202, 457, 'Balairchar', 'বলাইরচর', 'balaircharup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4203, 458, 'Puraga', 'পোড়াগাও', 'puragauup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4204, 458, 'Nonni', 'নন্নী', 'nonniup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4205, 458, 'Morichpuran', 'মরিচপুরাণ', 'morichpuranup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4206, 458, 'Rajnogor', 'রাজনগর', 'rajnogorup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4207, 458, 'Nayabil', 'নয়াবীল', 'nayabilup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4208, 458, 'Ramchondrokura', 'রামচন্দ্রকুড়া', 'ramchondrokuraup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4209, 458, 'Kakorkandhi', 'কাকরকান্দি', 'kakorkandhiup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4210, 458, 'Nalitabari', 'নালিতাবাড়ী', 'nalitabariup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4211, 458, 'Juganiya', 'যোগনীয়া', 'juganiyaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4212, 458, 'Bagber', 'বাঘবেড়', 'bagberup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4213, 458, 'Koloshpar', 'কলসপাড়', 'koloshparup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4214, 458, 'Rupnarayankura', 'রূপনারায়নকুড়া', 'rupnarayankuraup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4215, 459, 'Ranishimul', 'রানীশিমুল', 'ranishimulup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4216, 459, 'Singabaruna', 'সিংগাবরুনা', 'singabarunaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4217, 459, 'Kakilakura', 'কাকিলাকুড়া', 'kakilakuraup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4218, 459, 'Tatihati', 'তাতীহাটি', 'tatihatiup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4219, 459, 'Gosaipur', 'গোশাইপুর', 'gosaipurup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4220, 459, 'Sreebordi', 'শ্রীবরদী', 'sreebordiup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4221, 459, 'Bhelua', 'ভেলুয়া', 'bheluaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4222, 459, 'Kharia Kazirchar', 'খড়িয়া কাজিরচর', 'khariakazircharup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4223, 459, 'Kurikahonia', 'কুড়িকাহনিয়া', 'kurikahoniaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4224, 459, 'Garjaripa', 'গড়জরিপা', 'garjaripaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4225, 460, 'Gonopoddi', 'গণপদ্দী', 'gonopoddiup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4226, 460, 'Nokla', 'নকলা', 'noklaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4227, 460, 'Urpha', 'উরফা', 'urphaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4228, 460, 'Gourdwar', 'গৌড়দ্বার', 'gourdwarup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4229, 460, 'Baneshwardi', 'বানেশ্বর্দী', 'baneshwardiup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4230, 460, 'Pathakata', 'পাঠাকাটা', 'pathakataup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4231, 460, 'Talki', 'টালকী', 'talkiup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4232, 460, 'Choraustadhar', 'চরঅষ্টধর', 'choraustadharup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4233, 460, 'Chandrakona', 'চন্দ্রকোনা', 'chandrakonaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4234, 461, 'Kansa', 'কাংশা', 'kansaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4235, 461, 'Dansail', 'ধানশাইল', 'dansailup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4236, 461, 'Nolkura', 'নলকুড়া', 'nolkuraup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4237, 461, 'Gouripur', 'গৌরিপুর', 'gouripurup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4238, 461, 'Jhenaigati', 'ঝিনাইগাতী', 'jhenaigatiup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4239, 461, 'Hatibandha', 'হাতিবান্দা', 'hatibandhaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4240, 461, 'Malijhikanda', 'মালিঝিকান্দা', 'malijhikandaup.sherpur.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4241, 462, 'Deukhola', 'দেওখোলা', 'deukholaup.mymensingh.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4242, 462, 'Naogaon', 'নাওগাঁও', 'naogaonup.mymensingh.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4243, 462, 'Putijana', 'পুটিজানা', 'putijanaup.mymensingh.gov.bd', '2025-09-15 02:52:56', '2025-09-15 02:52:56'),
(4244, 462, 'Kushmail', 'কুশমাইল', 'kushmailup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4245, 462, 'Fulbaria', 'ফুলবাড়ীয়া', 'fulbariaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4246, 462, 'Bakta', 'বাক্তা', 'baktaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4247, 462, 'Rangamatia', 'রাঙ্গামাটিয়া', 'rangamatiaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4248, 462, 'Enayetpur', 'এনায়েতপুর', 'enayetpurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4249, 462, 'Kaladaha', 'কালাদহ', 'kaladahaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4250, 462, 'Radhakanai', 'রাধাকানাই', 'radhakanaiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4251, 462, 'Asimpatuli', 'আছিমপাটুলী', 'asimpatuliup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4252, 462, 'Vobanipur', 'ভবানীপুর', 'vobanipurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4253, 462, 'Balian', 'বালিয়ান', 'balianup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4254, 463, 'Dhanikhola', 'ধানীখোলা', 'dhanikholaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4255, 463, 'Bailor', 'বৈলর', 'bailorup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4256, 463, 'Kanthal', 'কাঁঠাল', 'kanthalup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4257, 463, 'Kanihari', 'কানিহারী', 'kanihariup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4258, 463, 'Trishal', 'ত্রিশাল', 'trishalup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4259, 463, 'Harirampur', 'হরিরামপুর', 'harirampurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4260, 463, 'Sakhua', 'সাখুয়া', 'www.sakhuaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4261, 463, 'Balipara', 'বালিপাড়া', 'baliparaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4262, 463, 'Mokshapur', 'মোক্ষপুর', 'mokshapurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4263, 463, 'Mathbari', 'মঠবাড়ী', 'mathbariup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4264, 463, 'Amirabari', 'আমিরাবাড়ী', 'amirabariup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4265, 463, 'Rampur', 'রামপুর', 'rampurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4266, 464, 'Uthura', 'উথুরা', 'uthuraup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4267, 464, 'Meduari', 'মেদুয়ারী', 'meduariup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4268, 464, 'Varadoba', 'ভরাডোবা', 'varadobaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4269, 464, 'Dhitpur', 'ধীতপুর', 'dhitpurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4270, 464, 'Dakatia', 'ডাকাতিয়া', 'dakatiaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4271, 464, 'Birunia', 'বিরুনিয়া', 'biruniaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4272, 464, 'Bhaluka', 'ভালুকা', 'bhalukaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4273, 464, 'Mallikbari', 'মল্লিকবাড়ী', 'mallikbariup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4274, 464, 'Kachina', 'কাচিনা', 'kachinaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4275, 464, 'Habirbari', 'হবিরবাড়ী', 'habirbariup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4276, 464, 'Rajoi', 'রাজৈ', 'rajoiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4277, 465, 'Dulla', 'দুল্লা', 'dullaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4278, 465, 'Borogram', 'বড়গ্রাম', 'borogramup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4279, 465, 'Tarati', 'তারাটি', 'taratiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4280, 465, 'Kumargata', 'কুমারগাতা', 'kumargataup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4281, 465, 'Basati', 'বাশাটি', 'basatiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4282, 465, 'Mankon', 'মানকোন', 'mankonup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4283, 465, 'Ghoga', 'ঘোগা', 'ghogaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4284, 465, 'Daogaon', 'দাওগাঁও', 'daogaonup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4285, 465, 'Kashimpur', 'কাশিমপুর', 'kashimpurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4286, 465, 'Kheruajani', 'খেরুয়াজানী', 'kheruajaniup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4287, 466, 'Austadhar', 'অষ্টধার', 'austadharup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4288, 466, 'Bororchar', 'বোররচর', 'bororcharup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4289, 466, 'Dapunia', 'দাপুনিয়া', 'dapuniaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4290, 466, 'Aqua', 'আকুয়া', 'aquaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4291, 466, 'Khagdohor', 'খাগডহর', 'khagdohorup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4292, 466, 'Charnilaxmia', 'চরনিলক্ষিয়া', 'charnilaxmiaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4293, 466, 'Kushtia', 'কুষ্টিয়া', 'kushtiaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4294, 466, 'Paranganj', 'পরানগঞ্জ', 'paranganjup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4295, 466, 'Sirta', 'সিরতা', 'sirtaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4296, 466, 'Char Ishwardia', 'চর ঈশ্বরদিয়া', 'charishwardiaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4297, 466, 'Ghagra', 'ঘাগড়া', 'ghagraup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4298, 466, 'Vabokhali', 'ভাবখালী', 'vabokhaliup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4299, 466, 'Boyra', 'বয়ড়া', 'boyraup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4300, 467, 'Dakshin Maijpara', 'দক্ষিণ মাইজপাড়া', 'dakshinmaijparaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4301, 467, 'Gamaritola', 'গামারীতলা', 'gamaritolaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4302, 467, 'Dhobaura', 'ধোবাউড়া', 'dhobauraup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4303, 467, 'Porakandulia', 'পোড়াকান্দুলিয়া', 'porakanduliaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4304, 467, 'Goatala', 'গোয়াতলা', 'goatalaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4305, 467, 'Ghoshgaon', 'ঘোষগাঁও', 'ghoshgaonup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4306, 467, 'Baghber', 'বাঘবেড়', 'baghberup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4307, 468, 'Rambhadrapur', 'রামভদ্রপুর', 'rambhadrapurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4308, 468, 'Sondhara', 'ছনধরা', 'sondharaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4309, 468, 'Vaitkandi', 'ভাইটকান্দি', 'vaitkandiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4310, 468, 'Singheshwar', 'সিংহেশ্বর', 'singheshwarup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4311, 468, 'Phulpur', 'ফুলপুর', 'phulpurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4312, 474, 'Banihala', 'বানিহালা', 'banihalaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4313, 474, 'Biska', 'বিস্কা', 'biskaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4314, 468, 'Baola', 'বওলা', 'baolaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4315, 468, 'Payari', 'পয়ারী', 'payariup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4316, 468, 'Balia', 'বালিয়া', 'baliaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4317, 468, 'Rahimganj', 'রহিমগঞ্জ', 'rahimganjup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4318, 474, 'Balikha', 'বালিখা', 'balikhaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4319, 474, 'Kakni', 'কাকনী', 'kakniup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4320, 474, 'Dhakua', 'ঢাকুয়া', 'dhakuaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4321, 468, 'Rupasi', 'রূপসী', 'rupasiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4322, 474, 'Tarakanda', 'তারাকান্দা', 'tarakandaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4323, 474, 'Galagaon', 'গালাগাঁও', 'galagaonup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4324, 474, 'Kamargaon', 'কামারগাঁও', 'kamargaonup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4325, 474, 'Kamaria', 'কামারিয়া', 'kamariaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4326, 474, 'Rampur', 'রামপুর', 'rampurup2.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4327, 469, 'Bhubankura', 'ভূবনকুড়া', 'bhubankuraup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4328, 469, 'Jugli', 'জুগলী', 'jugliup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4329, 469, 'Kaichapur', 'কৈচাপুর', 'kaichapurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4330, 469, 'Haluaghat', 'হালুয়াঘাট', 'haluaghatup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4331, 469, 'Gazirbhita', 'গাজিরভিটা', 'gazirbhitaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4332, 469, 'Bildora', 'বিলডোরা', 'bildoraup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4333, 469, 'Sakuai', 'শাকুয়াই', 'sakuaiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4334, 469, 'Narail', 'নড়াইল', 'narailup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4335, 469, 'Dhara', 'ধারা', 'dharaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4336, 469, 'Dhurail', 'ধুরাইল', 'dhurailup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4337, 469, 'Amtoil', 'আমতৈল', 'amtoilup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4338, 469, 'Swadeshi', 'স্বদেশী', 'swadeshiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4339, 470, 'Sahanati', 'সহনাটি', 'sahanatiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4340, 470, 'Achintapur', 'অচিন্তপুর', 'achintapurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4341, 470, 'Mailakanda', 'মইলাকান্দা', 'mailakandaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4342, 470, 'Bokainagar', 'বোকাইনগর', 'bokainagarup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4343, 470, 'Gouripur', 'গৌরীপুর', 'gouripurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4344, 470, 'Maoha', 'মাওহা', 'maohaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4345, 470, 'Ramgopalpur', 'রামগোপালপুর', 'ramgopalpurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4346, 470, 'Douhakhola', 'ডৌহাখলা', 'douhakholaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4347, 470, 'Bhangnamari', 'ভাংনামারী', 'bhangnamariup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4348, 470, 'Sidhla', 'সিধলা', 'sidhlaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4349, 471, 'Rasulpur', 'রসুলপুর', 'rasulpurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4350, 471, 'Barobaria', 'বারবারিয়া', 'barobariaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4351, 471, 'Charalgi', 'চরআলগী', 'charalgiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4352, 471, 'Saltia', 'সালটিয়া', 'saltiaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4353, 471, 'Raona', 'রাওনা', 'raonaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4354, 471, 'Longair', 'লংগাইর', 'longairup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4355, 471, 'Paithol', 'পাইথল', 'paitholup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4356, 471, 'Gafargaon', 'গফরগাঁও', 'gafargaonup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4357, 471, 'Josora', 'যশরা', 'josoraup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4358, 471, 'Moshakhali', 'মশাখালী', 'moshakhaliup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4359, 471, 'Panchbagh', 'পাঁচবাগ', 'panchbaghup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4360, 471, 'Usthi', 'উস্থি', 'usthiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4361, 471, 'Dotterbazar', 'দত্তেরবাজার', 'dotterbazarup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4362, 471, 'Niguari', 'নিগুয়ারী', 'niguariup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4363, 471, 'Tangabo', 'টাংগাব', 'tangaboup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4364, 472, 'Iswarganj', 'ঈশ্বরগঞ্জ', 'iswarganjup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4365, 472, 'Sarisha', 'সরিষা', 'sarishaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4366, 472, 'Sohagi', 'সোহাগী', 'sohagiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4367, 472, 'Atharabari', 'আঠারবাড়ী', 'atharabariup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4368, 472, 'Rajibpur', 'রাজিবপুর', 'rajibpurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4369, 472, 'Maijbagh', 'মাইজবাগ', 'maijbaghup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4370, 472, 'Magtula', 'মগটুলা', 'magtulaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4371, 472, 'Jatia', 'জাটিয়া', 'jatiaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4372, 472, 'Uchakhila', 'উচাখিলা', 'uchakhilaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4373, 472, 'Tarundia', 'তারুন্দিয়া', 'tarundiaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4374, 472, 'Barahit', 'বড়হিত', 'barahitup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4375, 473, 'Batagoir', 'বেতাগৈর', 'batagoirup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4376, 473, 'Nandail', 'নান্দাইল', 'nandailup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4377, 473, 'Chandipasha', 'চন্ডীপাশা', 'chandipashaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4378, 473, 'Gangail', 'গাংগাইল', 'gangailup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4379, 473, 'Rajgati', 'রাজগাতী', 'rajgatiup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4380, 473, 'Muajjempur', 'মোয়াজ্জেমপুর', 'muajjempurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4381, 473, 'Sherpur', 'শেরপুর', 'sherpurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4382, 473, 'Singroil', 'সিংরইল', 'singroilup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4383, 473, 'Achargaon', 'আচারগাঁও', 'achargaonup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4384, 473, 'Mushulli', 'মুশুল্লী', 'mushulliup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4385, 473, 'Kharua', 'খারুয়া', 'kharuaup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4386, 473, 'Jahangirpur', 'জাহাঙ্গীরপুর', 'jahangirpurup.mymensingh.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4387, 475, 'Kendua', 'কেন্দুয়া', 'kenduaup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4388, 475, 'Sharifpur', 'শরিফপুর', 'sharifpurup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4389, 475, 'Laxirchar', 'লক্ষীরচর', 'laxircharup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4390, 475, 'Tolshirchar', 'তুলশীরচর', 'tolshircharup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4391, 475, 'Itail', 'ইটাইল', 'itailup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4392, 475, 'Narundi', 'নরুন্দী', 'narundiup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4393, 475, 'Ghorada', 'ঘোড়াধাপ', 'ghoradapup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4394, 475, 'Bashchara', 'বাশঁচড়া', 'bashcharaup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4395, 475, 'Ranagacha', 'রানাগাছা', 'ranagachaup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4396, 475, 'Sheepur', 'শ্রীপুর', 'sheepurup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4397, 475, 'Shahbajpur', 'শাহবাজপুর', 'shahbajpurup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4398, 475, 'Titpalla', 'তিতপল্লা', 'titpallaup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4399, 475, 'Mesta', 'মেষ্টা', 'mestaup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4400, 475, 'Digpait', 'দিগপাইত', 'digpaitup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4401, 475, 'Rashidpur', 'রশিদপুর', 'rashidpurup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4402, 476, 'Durmot', 'দুরমুট', 'durmotup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4403, 476, 'Kulia', 'কুলিয়া', 'kuliaup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4404, 476, 'Mahmudpur', 'মাহমুদপুর', 'mahmudpurup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4405, 476, 'Nangla', 'নাংলা', 'nanglaup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4406, 476, 'Nayanagar', 'নয়ানগর', 'nayanagarup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4407, 476, 'Adra', 'আদ্রা', 'adraup.jamalpur.gov.bd', '2025-09-15 02:52:57', '2025-09-15 02:52:57'),
(4408, 476, 'Charbani Pakuria', 'চরবানী পাকুরিয়া', 'charbanipakuriaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4409, 476, 'Fulkucha', 'ফুলকোচা', 'fulkuchaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4410, 476, 'Ghuserpara', 'ঘোষেরপাড়া', 'ghuserparaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4411, 476, 'Jhaugara', 'ঝাউগড়া', 'jhaugaraup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4412, 476, 'Shuampur', 'শ্যামপুর', 'shuampurup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4413, 477, 'Kulkandi', 'কুলকান্দি', 'kulkandiup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4414, 477, 'Belghacha', 'বেলগাছা', 'belghachaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4415, 477, 'Chinaduli', 'চিনাডুলী', 'chinaduliup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4416, 477, 'Shapdari', 'সাপধরী', 'shapdariup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4417, 477, 'Noarpara', 'নোয়ারপাড়া', 'noarparaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4418, 477, 'Islampur', 'ইসলামপুর', 'islampurup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4419, 477, 'Partharshi', 'পাথশী', 'partharshiup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4420, 477, 'Palabandha', 'পলবান্ধা', 'palabandhaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4421, 477, 'Gualerchar', 'গোয়ালেরচর', 'gualercharup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4422, 477, 'Gaibandha', 'গাইবান্ধা', 'gaibandhaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4423, 477, 'Charputimari', 'চরপুটিমারী', 'charputimariup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4424, 477, 'Chargualini', 'চরগোয়ালীনি', 'chargualiniup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4425, 478, 'Dungdhara', 'ডাংধরা', 'dungdharaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4426, 478, 'Char Amkhawa', 'চর আমখাওয়া', 'charamkhawaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4427, 478, 'Parram Rampur', 'পাররাম রামপুর', 'parramrampurup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4428, 478, 'Hatibanga', 'হাতীভাঙ্গা', 'hatibangaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4429, 478, 'Bahadurabad', 'বাহাদুরাবাদ', 'bahadurabadup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4430, 478, 'Chikajani', 'চিকাজানী', 'chikajaniup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4431, 478, 'Chukaibari', 'চুকাইবাড়ী', 'chukaibariup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4432, 478, 'Dewangonj', 'দেওয়ানগঞ্জ', 'dewangonjup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4433, 479, 'Satpoa', 'সাতপোয়া', 'satpoaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4434, 479, 'Pogaldigha', 'পোগলদিঘা', 'pogaldighaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4435, 479, 'Doail', 'ডোয়াইল', 'doailup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58');
INSERT INTO `unions` (`id`, `upazila_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(4436, 479, 'Aona', 'আওনা', 'aonaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4437, 479, 'Pingna', 'পিংনা', 'pingnaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4438, 479, 'Bhatara', 'ভাটারা', 'bhataraup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4439, 479, 'Kamrabad', 'কামরাবাদ', 'kamrabadup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4440, 479, 'Mahadan', 'মহাদান', 'mahadanup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4441, 480, 'Char Pakerdah', 'চর পাকেরদহ', 'charpakerdahup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4442, 480, 'Karaichara', 'কড়ইচড়া', 'karaicharaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4443, 480, 'Gunaritala', 'গুনারীতলা', 'gunaritalaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4444, 480, 'Balijuri', 'বালিজুড়ী', 'balijuriup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4445, 480, 'Jorekhali', 'জোড়খালী', 'jorekhaliup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4446, 480, 'Adarvita', 'আদারভিটা', 'adarvitaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4447, 480, 'Sidhuli', 'সিধুলী', 'sidhuliup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4448, 481, 'Danua', 'ধানুয়া', 'danuaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4449, 481, 'Bagarchar', 'বগারচর', 'bagarcharup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4450, 481, 'Battajore', 'বাট্রাজোড়', 'battajoreup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4451, 481, 'Shadurpara', 'সাধুরপাড়া', 'shadurparaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4452, 481, 'Bakshigonj', 'বকসীগঞ্জ', 'bakshigonjup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4453, 481, 'Nilakhia', 'নিলক্ষিয়া', 'nilakhiaup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4454, 481, 'Merurchar', 'মেরুরচর', 'merurcharup.jamalpur.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4455, 482, 'Asma', 'আসমা', 'asma.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4456, 482, 'Chhiram', 'চিরাম', 'chhiram.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4457, 482, 'Baushi', 'বাউশী', 'baushiup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4458, 482, 'Barhatta', 'বারহাট্টা', 'barhattaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4459, 482, 'Raypur', 'রায়পুর', 'raypurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4460, 482, 'Sahata', 'সাহতা', 'sahataup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4461, 482, 'Singdha', 'সিংধা', 'singdhaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4462, 483, 'Durgapur', 'দূর্গাপুর', 'durgapurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4463, 483, 'Kakoirgora', 'কাকৈরগড়া', 'kakoirgoraup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4464, 483, 'Kullagora', 'কুল্লাগড়া', 'kullagoraup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4465, 483, 'Chandigarh', 'চণ্ডিগড়', 'chandigarhup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4466, 483, 'Birisiri', 'বিরিশিরি', 'birisiriup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4467, 483, 'Bakaljora', 'বাকলজোড়া', 'bakaljoraup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4468, 483, 'Gawkandia', 'গাঁওকান্দিয়া', 'gawkandiaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4469, 484, 'Asujia', 'আশুজিয়া', 'asujiaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4470, 484, 'Dalpa', 'দলপা', 'dalpaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4471, 484, 'Goraduba', 'গড়াডোবা', 'goradubaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4472, 484, 'Gonda', 'গণ্ডা', 'gondaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4473, 484, 'Sandikona', 'সান্দিকোনা', 'sandikonaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4474, 484, 'Maska', 'মাসকা', 'maskaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4475, 484, 'Bolaishimul', 'বলাইশিমুল', 'bolaishimulup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4476, 484, 'Noapara', 'নওপাড়া', 'noaparaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4477, 484, 'Kandiura', 'কান্দিউড়া', 'kandiuraup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4478, 484, 'Chirang', 'চিরাং', 'chirangup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4479, 484, 'Roailbari Amtala', 'রোয়াইলবাড়ী আমতলা', 'roailbariamtalaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4480, 484, 'Paikura', 'পাইকুড়া', 'paikuraup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4481, 484, 'Muzafarpur', 'মোজাফরপুর', 'muzafarpurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4482, 485, 'Shormushia', 'স্বরমুশিয়া', 'shormushiaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4483, 485, 'Shunoi', 'শুনই', 'shunoiup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4484, 485, 'Lunesshor', 'লুনেশ্বর', 'lunesshorup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4485, 485, 'Baniyajan', 'বানিয়াজান', 'baniyajanup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4486, 485, 'Teligati', 'তেলিগাতী', 'teligatiup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4487, 485, 'Duoj', 'দুওজ', 'duojup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4488, 485, 'Sukhari', 'সুখারী', 'sukhariup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4489, 486, 'Fathepur', 'ফতেপুর', 'fathepurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4490, 486, 'Nayekpur', 'নায়েকপুর', 'nayekpurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4491, 486, 'Teosree', 'তিয়শ্রী', 'teosreeup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4492, 486, 'Magan', 'মাঘান', 'maganup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4493, 486, 'Gobindasree', 'গেবিন্দশ্রী', 'gobindasreeup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4494, 486, 'Madan', 'মদন', 'madanup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4495, 486, 'Chandgaw', 'চানগাঁও', 'chandgawup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4496, 486, 'Kytail', 'কাইটাল', 'kytailup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4497, 487, 'Krishnapur', 'কৃষ্ণপুর', 'krishnapurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4498, 487, 'Nogor', 'নগর', 'nogorup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4499, 487, 'Chakua', 'চাকুয়া', 'chakuaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4500, 487, 'Khaliajuri', 'খালিয়াজুরী', 'khaliajuriup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4501, 487, 'Mendipur', 'মেন্দিপুর', 'mendipurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4502, 487, 'Gazipur', 'গাজীপুর', 'gazipurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4503, 488, 'Koilati', 'কৈলাটী', 'koilatiup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4504, 488, 'Najirpur', 'নাজিরপুর', 'najirpurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4505, 488, 'Pogla', 'পোগলা', 'poglaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4506, 488, 'Kolmakanda', 'কলমাকান্দা', 'kolmakandaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4507, 488, 'Rongchati', 'রংছাতি', 'rongchatiup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4508, 488, 'Lengura', 'লেংগুরা', 'lenguraup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4509, 488, 'Borokhapon', 'বড়খাপন', 'borokhaponup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4510, 488, 'Kharnoi', 'খারনৈ', 'kharnoiup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4511, 489, 'Borokashia Birampur', 'বড়কাশিয়া বিরামপুর', 'borokashiabirampurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4512, 489, 'Borotoli Banihari', 'বড়তলী বানিহারী', 'borotolibanihariup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4513, 489, 'Tetulia', 'তেতুলিয়া', 'tetuliaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4514, 489, 'Maghan Siadar', 'মাঘান সিয়াদার', 'maghansiadarup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4515, 489, 'Somaj Sohildeo', 'সমাজ সহিলদেও', 'somajsohildeoup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4516, 489, 'Suair', 'সুয়াইর', 'suairup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4517, 489, 'Gaglajur', 'গাগলাজুর', 'gaglajurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4518, 490, 'Khalishaur', 'খলিশাউড়', 'khalishaurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4519, 490, 'Ghagra', 'ঘাগড়া', 'ghagraup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4520, 490, 'Jaria', 'জারিয়া', 'jariaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4521, 490, 'Narandia', 'নারান্দিয়া', 'narandiaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4522, 490, 'Bishkakuni', 'বিশকাকুনী', 'bishkakuniup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4523, 490, 'Bairaty', 'বৈরাটী', 'bairaty.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4524, 490, 'Hogla', 'হোগলা', 'hoglaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4525, 490, 'Gohalakanda', 'গোহালাকান্দা', 'gohalakandaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4526, 490, 'Dhalamulgaon', 'ধলামুলগাঁও', 'dhalamulgaonup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4527, 490, 'Agia', 'আগিয়া', 'agia.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4528, 490, 'Purbadhala', 'পূর্বধলা', 'purbadhalaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4529, 491, 'Chollisha', 'চল্লিশা', 'chollishaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4530, 491, 'Kailati', 'কাইলাটি', 'kailatiup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4531, 491, 'Dokkhin Bishiura', 'দক্ষিণ বিশিউড়া', 'dokkhinbishiuraup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4532, 491, 'Modonpur', 'মদনপুর', 'modonpurup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4533, 491, 'Amtola', 'আমতলা', 'amtolaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4534, 491, 'Lokkhiganj', 'লক্ষীগঞ্জ', 'lokkhiganj.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4535, 491, 'Singher Bangla', 'সিংহের বাংলা', 'singherbanglaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4536, 491, 'Thakurakona', 'ঠাকুরাকোণা', 'thakurakonaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4537, 491, 'Mougati', 'মৌগাতি', 'mougatiup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4538, 491, 'Rouha', 'রৌহা', 'rouhaup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4539, 491, 'Medni', 'মেদনী', 'medniup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58'),
(4540, 491, 'Kaliara Babragati', 'কালিয়ারা গাবরাগাতি', 'kaliaragabragatiup.netrokona.gov.bd', '2025-09-15 02:52:58', '2025-09-15 02:52:58');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `unit_name`, `unit_note`, `created_by`, `updated_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Pcs', 'Pieces', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(2, 'Pac', 'Pack', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(3, 'Kgs', 'Kilograms', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(4, 'Grams', 'Grams', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(5, 'Box', 'Box', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(6, 'Ctn', 'Carton', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(7, 'Bag', 'Bag', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(8, 'L', 'L', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17'),
(9, 'ml', 'ml', NULL, NULL, 1, '2025-09-09 12:11:17', '2025-09-09 12:11:17');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `upazilas`
--

INSERT INTO `upazilas` (`id`, `district_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(1, 1, 'Debidwar', 'দেবিদ্বার', 'debidwar.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(2, 1, 'Barura', 'বরুড়া', 'barura.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(3, 1, 'Brahmanpara', 'ব্রাহ্মণপাড়া', 'brahmanpara.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(4, 1, 'Chandina', 'চান্দিনা', 'chandina.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(5, 1, 'Chauddagram', 'চৌদ্দগ্রাম', 'chauddagram.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(6, 1, 'Daudkandi', 'দাউদকান্দি', 'daudkandi.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(7, 1, 'Homna', 'হোমনা', 'homna.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(8, 1, 'Laksam', 'লাকসাম', 'laksam.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(9, 1, 'Muradnagar', 'মুরাদনগর', 'muradnagar.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(10, 1, 'Nangalkot', 'নাঙ্গলকোট', 'nangalkot.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(11, 1, 'Comilla Sadar', 'কুমিল্লা সদর', 'comillasadar.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(12, 1, 'Meghna', 'মেঘনা', 'meghna.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(13, 1, 'Monohargonj', 'মনোহরগঞ্জ', 'monohargonj.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(14, 1, 'Sadarsouth', 'সদর দক্ষিণ', 'sadarsouth.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(15, 1, 'Titas', 'তিতাস', 'titas.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(16, 1, 'Burichang', 'বুড়িচং', 'burichang.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(17, 1, 'Lalmai', 'লালমাই', 'lalmai.comilla.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(18, 2, 'Chhagalnaiya', 'ছাগলনাইয়া', 'chhagalnaiya.feni.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(19, 2, 'Feni Sadar', 'ফেনী সদর', 'sadar.feni.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(20, 2, 'Sonagazi', 'সোনাগাজী', 'sonagazi.feni.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(21, 2, 'Fulgazi', 'ফুলগাজী', 'fulgazi.feni.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(22, 2, 'Parshuram', 'পরশুরাম', 'parshuram.feni.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(23, 2, 'Daganbhuiyan', 'দাগনভূঞা', 'daganbhuiyan.feni.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(24, 3, 'Brahmanbaria Sadar', 'ব্রাহ্মণবাড়িয়া সদর', 'sadar.brahmanbaria.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(25, 3, 'Kasba', 'কসবা', 'kasba.brahmanbaria.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(26, 3, 'Nasirnagar', 'নাসিরনগর', 'nasirnagar.brahmanbaria.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(27, 3, 'Sarail', 'সরাইল', 'sarail.brahmanbaria.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(28, 3, 'Ashuganj', 'আশুগঞ্জ', 'ashuganj.brahmanbaria.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(29, 3, 'Akhaura', 'আখাউড়া', 'akhaura.brahmanbaria.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(30, 3, 'Nabinagar', 'নবীনগর', 'nabinagar.brahmanbaria.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(31, 3, 'Bancharampur', 'বাঞ্ছারামপুর', 'bancharampur.brahmanbaria.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(32, 3, 'Bijoynagar', 'বিজয়নগর', 'bijoynagar.brahmanbaria.gov.bd    ', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(33, 4, 'Rangamati Sadar', 'রাঙ্গামাটি সদর', 'sadar.rangamati.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(34, 4, 'Kaptai', 'কাপ্তাই', 'kaptai.rangamati.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(35, 4, 'Kawkhali', 'কাউখালী', 'kawkhali.rangamati.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(36, 4, 'Baghaichari', 'বাঘাইছড়ি', 'baghaichari.rangamati.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(37, 4, 'Barkal', 'বরকল', 'barkal.rangamati.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(38, 4, 'Langadu', 'লংগদু', 'langadu.rangamati.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(39, 4, 'Rajasthali', 'রাজস্থলী', 'rajasthali.rangamati.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(40, 4, 'Belaichari', 'বিলাইছড়ি', 'belaichari.rangamati.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(41, 4, 'Juraichari', 'জুরাছড়ি', 'juraichari.rangamati.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(42, 4, 'Naniarchar', 'নানিয়ারচর', 'naniarchar.rangamati.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(43, 5, 'Noakhali Sadar', 'নোয়াখালী সদর', 'sadar.noakhali.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(44, 5, 'Companiganj', 'কোম্পানীগঞ্জ', 'companiganj.noakhali.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(45, 5, 'Begumganj', 'বেগমগঞ্জ', 'begumganj.noakhali.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(46, 5, 'Hatia', 'হাতিয়া', 'hatia.noakhali.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(47, 5, 'Subarnachar', 'সুবর্ণচর', 'subarnachar.noakhali.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(48, 5, 'Kabirhat', 'কবিরহাট', 'kabirhat.noakhali.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(49, 5, 'Senbug', 'সেনবাগ', 'senbug.noakhali.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(50, 5, 'Chatkhil', 'চাটখিল', 'chatkhil.noakhali.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(51, 5, 'Sonaimori', 'সোনাইমুড়ী', 'sonaimori.noakhali.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(52, 6, 'Haimchar', 'হাইমচর', 'haimchar.chandpur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(53, 6, 'Kachua', 'কচুয়া', 'kachua.chandpur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(54, 6, 'Shahrasti', 'শাহরাস্তি	', 'shahrasti.chandpur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(55, 6, 'Chandpur Sadar', 'চাঁদপুর সদর', 'sadar.chandpur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(56, 6, 'Matlab South', 'মতলব দক্ষিণ', 'matlabsouth.chandpur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(57, 6, 'Hajiganj', 'হাজীগঞ্জ', 'hajiganj.chandpur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(58, 6, 'Matlab North', 'মতলব উত্তর', 'matlabnorth.chandpur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(59, 6, 'Faridgonj', 'ফরিদগঞ্জ', 'faridgonj.chandpur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(60, 7, 'Lakshmipur Sadar', 'লক্ষ্মীপুর সদর', 'sadar.lakshmipur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(61, 7, 'Kamalnagar', 'কমলনগর', 'kamalnagar.lakshmipur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(62, 7, 'Raipur', 'রায়পুর', 'raipur.lakshmipur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(63, 7, 'Ramgati', 'রামগতি', 'ramgati.lakshmipur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(64, 7, 'Ramganj', 'রামগঞ্জ', 'ramganj.lakshmipur.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(65, 8, 'Rangunia', 'রাঙ্গুনিয়া', 'rangunia.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(66, 8, 'Sitakunda', 'সীতাকুন্ড', 'sitakunda.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(67, 8, 'Mirsharai', 'মীরসরাই', 'mirsharai.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(68, 8, 'Patiya', 'পটিয়া', 'patiya.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(69, 8, 'Sandwip', 'সন্দ্বীপ', 'sandwip.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(70, 8, 'Banshkhali', 'বাঁশখালী', 'banshkhali.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(71, 8, 'Boalkhali', 'বোয়ালখালী', 'boalkhali.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(72, 8, 'Anwara', 'আনোয়ারা', 'anwara.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(73, 8, 'Chandanaish', 'চন্দনাইশ', 'chandanaish.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(74, 8, 'Satkania', 'সাতকানিয়া', 'satkania.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(75, 8, 'Lohagara', 'লোহাগাড়া', 'lohagara.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(76, 8, 'Hathazari', 'হাটহাজারী', 'hathazari.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(77, 8, 'Fatikchhari', 'ফটিকছড়ি', 'fatikchhari.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(78, 8, 'Raozan', 'রাউজান', 'raozan.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(79, 8, 'Karnafuli', 'কর্ণফুলী', 'karnafuli.chittagong.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(80, 9, 'Coxsbazar Sadar', 'কক্সবাজার সদর', 'sadar.coxsbazar.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(81, 9, 'Chakaria', 'চকরিয়া', 'chakaria.coxsbazar.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(82, 9, 'Kutubdia', 'কুতুবদিয়া', 'kutubdia.coxsbazar.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(83, 9, 'Ukhiya', 'উখিয়া', 'ukhiya.coxsbazar.gov.bd', '2025-09-15 02:52:25', '2025-09-15 02:52:25'),
(84, 9, 'Moheshkhali', 'মহেশখালী', 'moheshkhali.coxsbazar.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(85, 9, 'Pekua', 'পেকুয়া', 'pekua.coxsbazar.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(86, 9, 'Ramu', 'রামু', 'ramu.coxsbazar.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(87, 9, 'Teknaf', 'টেকনাফ', 'teknaf.coxsbazar.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(88, 10, 'Khagrachhari Sadar', 'খাগড়াছড়ি সদর', 'sadar.khagrachhari.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(89, 10, 'Dighinala', 'দিঘীনালা', 'dighinala.khagrachhari.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(90, 10, 'Panchari', 'পানছড়ি', 'panchari.khagrachhari.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(91, 10, 'Laxmichhari', 'লক্ষীছড়ি', 'laxmichhari.khagrachhari.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(92, 10, 'Mohalchari', 'মহালছড়ি', 'mohalchari.khagrachhari.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(93, 10, 'Manikchari', 'মানিকছড়ি', 'manikchari.khagrachhari.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(94, 10, 'Ramgarh', 'রামগড়', 'ramgarh.khagrachhari.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(95, 10, 'Matiranga', 'মাটিরাঙ্গা', 'matiranga.khagrachhari.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(96, 10, 'Guimara', 'গুইমারা', 'guimara.khagrachhari.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(97, 11, 'Bandarban Sadar', 'বান্দরবান সদর', 'sadar.bandarban.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(98, 11, 'Alikadam', 'আলীকদম', 'alikadam.bandarban.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(99, 11, 'Naikhongchhari', 'নাইক্ষ্যংছড়ি', 'naikhongchhari.bandarban.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(100, 11, 'Rowangchhari', 'রোয়াংছড়ি', 'rowangchhari.bandarban.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(101, 11, 'Lama', 'লামা', 'lama.bandarban.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(102, 11, 'Ruma', 'রুমা', 'ruma.bandarban.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(103, 11, 'Thanchi', 'থানচি', 'thanchi.bandarban.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(104, 12, 'Belkuchi', 'বেলকুচি', 'belkuchi.sirajganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(105, 12, 'Chauhali', 'চৌহালি', 'chauhali.sirajganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(106, 12, 'Kamarkhand', 'কামারখন্দ', 'kamarkhand.sirajganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(107, 12, 'Kazipur', 'কাজীপুর', 'kazipur.sirajganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(108, 12, 'Raigonj', 'রায়গঞ্জ', 'raigonj.sirajganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(109, 12, 'Shahjadpur', 'শাহজাদপুর', 'shahjadpur.sirajganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(110, 12, 'Sirajganj Sadar', 'সিরাজগঞ্জ সদর', 'sirajganjsadar.sirajganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(111, 12, 'Tarash', 'তাড়াশ', 'tarash.sirajganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(112, 12, 'Ullapara', 'উল্লাপাড়া', 'ullapara.sirajganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(113, 13, 'Sujanagar', 'সুজানগর', 'sujanagar.pabna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(114, 13, 'Ishurdi', 'ঈশ্বরদী', 'ishurdi.pabna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(115, 13, 'Bhangura', 'ভাঙ্গুড়া', 'bhangura.pabna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(116, 13, 'Pabna Sadar', 'পাবনা সদর', 'pabnasadar.pabna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(117, 13, 'Bera', 'বেড়া', 'bera.pabna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(118, 13, 'Atghoria', 'আটঘরিয়া', 'atghoria.pabna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(119, 13, 'Chatmohar', 'চাটমোহর', 'chatmohar.pabna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(120, 13, 'Santhia', 'সাঁথিয়া', 'santhia.pabna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(121, 13, 'Faridpur', 'ফরিদপুর', 'faridpur.pabna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(122, 14, 'Kahaloo', 'কাহালু', 'kahaloo.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(123, 14, 'Bogra Sadar', 'বগুড়া সদর', 'sadar.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(124, 14, 'Shariakandi', 'সারিয়াকান্দি', 'shariakandi.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(125, 14, 'Shajahanpur', 'শাজাহানপুর', 'shajahanpur.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(126, 14, 'Dupchanchia', 'দুপচাচিঁয়া', 'dupchanchia.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(127, 14, 'Adamdighi', 'আদমদিঘি', 'adamdighi.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(128, 14, 'Nondigram', 'নন্দিগ্রাম', 'nondigram.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(129, 14, 'Sonatala', 'সোনাতলা', 'sonatala.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(130, 14, 'Dhunot', 'ধুনট', 'dhunot.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(131, 14, 'Gabtali', 'গাবতলী', 'gabtali.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(132, 14, 'Sherpur', 'শেরপুর', 'sherpur.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(133, 14, 'Shibganj', 'শিবগঞ্জ', 'shibganj.bogra.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(134, 15, 'Paba', 'পবা', 'paba.rajshahi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(135, 15, 'Durgapur', 'দুর্গাপুর', 'durgapur.rajshahi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(136, 15, 'Mohonpur', 'মোহনপুর', 'mohonpur.rajshahi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(137, 15, 'Charghat', 'চারঘাট', 'charghat.rajshahi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(138, 15, 'Puthia', 'পুঠিয়া', 'puthia.rajshahi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(139, 15, 'Bagha', 'বাঘা', 'bagha.rajshahi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(140, 15, 'Godagari', 'গোদাগাড়ী', 'godagari.rajshahi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(141, 15, 'Tanore', 'তানোর', 'tanore.rajshahi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(142, 15, 'Bagmara', 'বাগমারা', 'bagmara.rajshahi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(143, 16, 'Natore Sadar', 'নাটোর সদর', 'natoresadar.natore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(144, 16, 'Singra', 'সিংড়া', 'singra.natore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(145, 16, 'Baraigram', 'বড়াইগ্রাম', 'baraigram.natore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(146, 16, 'Bagatipara', 'বাগাতিপাড়া', 'bagatipara.natore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(147, 16, 'Lalpur', 'লালপুর', 'lalpur.natore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(148, 16, 'Gurudaspur', 'গুরুদাসপুর', 'gurudaspur.natore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(149, 16, 'Naldanga', 'নলডাঙ্গা', 'naldanga.natore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(150, 17, 'Akkelpur', 'আক্কেলপুর', 'akkelpur.joypurhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(151, 17, 'Kalai', 'কালাই', 'kalai.joypurhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(152, 17, 'Khetlal', 'ক্ষেতলাল', 'khetlal.joypurhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(153, 17, 'Panchbibi', 'পাঁচবিবি', 'panchbibi.joypurhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(154, 17, 'Joypurhat Sadar', 'জয়পুরহাট সদর', 'joypurhatsadar.joypurhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(155, 18, 'Chapainawabganj Sadar', 'চাঁপাইনবাবগঞ্জ সদর', 'chapainawabganjsadar.chapainawabganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(156, 18, 'Gomostapur', 'গোমস্তাপুর', 'gomostapur.chapainawabganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(157, 18, 'Nachol', 'নাচোল', 'nachol.chapainawabganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(158, 18, 'Bholahat', 'ভোলাহাট', 'bholahat.chapainawabganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(159, 18, 'Shibganj', 'শিবগঞ্জ', 'shibganj.chapainawabganj.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(160, 19, 'Mohadevpur', 'মহাদেবপুর', 'mohadevpur.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(161, 19, 'Badalgachi', 'বদলগাছী', 'badalgachi.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(162, 19, 'Patnitala', 'পত্নিতলা', 'patnitala.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(163, 19, 'Dhamoirhat', 'ধামইরহাট', 'dhamoirhat.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(164, 19, 'Niamatpur', 'নিয়ামতপুর', 'niamatpur.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(165, 19, 'Manda', 'মান্দা', 'manda.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(166, 19, 'Atrai', 'আত্রাই', 'atrai.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(167, 19, 'Raninagar', 'রাণীনগর', 'raninagar.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(168, 19, 'Naogaon Sadar', 'নওগাঁ সদর', 'naogaonsadar.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(169, 19, 'Porsha', 'পোরশা', 'porsha.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(170, 19, 'Sapahar', 'সাপাহার', 'sapahar.naogaon.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(171, 20, 'Manirampur', 'মণিরামপুর', 'manirampur.jessore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(172, 20, 'Abhaynagar', 'অভয়নগর', 'abhaynagar.jessore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(173, 20, 'Bagherpara', 'বাঘারপাড়া', 'bagherpara.jessore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(174, 20, 'Chougachha', 'চৌগাছা', 'chougachha.jessore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(175, 20, 'Jhikargacha', 'ঝিকরগাছা', 'jhikargacha.jessore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(176, 20, 'Keshabpur', 'কেশবপুর', 'keshabpur.jessore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(177, 20, 'Jessore Sadar', 'যশোর সদর', 'sadar.jessore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(178, 20, 'Sharsha', 'শার্শা', 'sharsha.jessore.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(179, 21, 'Assasuni', 'আশাশুনি', 'assasuni.satkhira.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(180, 21, 'Debhata', 'দেবহাটা', 'debhata.satkhira.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(181, 21, 'Kalaroa', 'কলারোয়া', 'kalaroa.satkhira.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(182, 21, 'Satkhira Sadar', 'সাতক্ষীরা সদর', 'satkhirasadar.satkhira.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(183, 21, 'Shyamnagar', 'শ্যামনগর', 'shyamnagar.satkhira.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(184, 21, 'Tala', 'তালা', 'tala.satkhira.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(185, 21, 'Kaliganj', 'কালিগঞ্জ', 'kaliganj.satkhira.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(186, 22, 'Mujibnagar', 'মুজিবনগর', 'mujibnagar.meherpur.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(187, 22, 'Meherpur Sadar', 'মেহেরপুর সদর', 'meherpursadar.meherpur.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(188, 22, 'Gangni', 'গাংনী', 'gangni.meherpur.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(189, 23, 'Narail Sadar', 'নড়াইল সদর', 'narailsadar.narail.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(190, 23, 'Lohagara', 'লোহাগড়া', 'lohagara.narail.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(191, 23, 'Kalia', 'কালিয়া', 'kalia.narail.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(192, 24, 'Chuadanga Sadar', 'চুয়াডাঙ্গা সদর', 'chuadangasadar.chuadanga.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(193, 24, 'Alamdanga', 'আলমডাঙ্গা', 'alamdanga.chuadanga.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(194, 24, 'Damurhuda', 'দামুড়হুদা', 'damurhuda.chuadanga.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(195, 24, 'Jibannagar', 'জীবননগর', 'jibannagar.chuadanga.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(196, 25, 'Kushtia Sadar', 'কুষ্টিয়া সদর', 'kushtiasadar.kushtia.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(197, 25, 'Kumarkhali', 'কুমারখালী', 'kumarkhali.kushtia.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(198, 25, 'Khoksa', 'খোকসা', 'khoksa.kushtia.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(199, 25, 'Mirpur', 'মিরপুর', 'mirpurkushtia.kushtia.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(200, 25, 'Daulatpur', 'দৌলতপুর', 'daulatpur.kushtia.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(201, 25, 'Bheramara', 'ভেড়ামারা', 'bheramara.kushtia.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(202, 26, 'Shalikha', 'শালিখা', 'shalikha.magura.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(203, 26, 'Sreepur', 'শ্রীপুর', 'sreepur.magura.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(204, 26, 'Magura Sadar', 'মাগুরা সদর', 'magurasadar.magura.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(205, 26, 'Mohammadpur', 'মহম্মদপুর', 'mohammadpur.magura.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(206, 27, 'Paikgasa', 'পাইকগাছা', 'paikgasa.khulna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(207, 27, 'Fultola', 'ফুলতলা', 'fultola.khulna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(208, 27, 'Digholia', 'দিঘলিয়া', 'digholia.khulna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(209, 27, 'Rupsha', 'রূপসা', 'rupsha.khulna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(210, 27, 'Terokhada', 'তেরখাদা', 'terokhada.khulna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(211, 27, 'Dumuria', 'ডুমুরিয়া', 'dumuria.khulna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(212, 27, 'Botiaghata', 'বটিয়াঘাটা', 'botiaghata.khulna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(213, 27, 'Dakop', 'দাকোপ', 'dakop.khulna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(214, 27, 'Koyra', 'কয়রা', 'koyra.khulna.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(215, 28, 'Fakirhat', 'ফকিরহাট', 'fakirhat.bagerhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(216, 28, 'Bagerhat Sadar', 'বাগেরহাট সদর', 'sadar.bagerhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(217, 28, 'Mollahat', 'মোল্লাহাট', 'mollahat.bagerhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(218, 28, 'Sarankhola', 'শরণখোলা', 'sarankhola.bagerhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(219, 28, 'Rampal', 'রামপাল', 'rampal.bagerhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(220, 28, 'Morrelganj', 'মোড়েলগঞ্জ', 'morrelganj.bagerhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(221, 28, 'Kachua', 'কচুয়া', 'kachua.bagerhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(222, 28, 'Mongla', 'মোংলা', 'mongla.bagerhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(223, 28, 'Chitalmari', 'চিতলমারী', 'chitalmari.bagerhat.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(224, 29, 'Jhenaidah Sadar', 'ঝিনাইদহ সদর', 'sadar.jhenaidah.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(225, 29, 'Shailkupa', 'শৈলকুপা', 'shailkupa.jhenaidah.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(226, 29, 'Harinakundu', 'হরিণাকুন্ডু', 'harinakundu.jhenaidah.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(227, 29, 'Kaliganj', 'কালীগঞ্জ', 'kaliganj.jhenaidah.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(228, 29, 'Kotchandpur', 'কোটচাঁদপুর', 'kotchandpur.jhenaidah.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(229, 29, 'Moheshpur', 'মহেশপুর', 'moheshpur.jhenaidah.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(230, 30, 'Jhalakathi Sadar', 'ঝালকাঠি সদর', 'sadar.jhalakathi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(231, 30, 'Kathalia', 'কাঠালিয়া', 'kathalia.jhalakathi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(232, 30, 'Nalchity', 'নলছিটি', 'nalchity.jhalakathi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(233, 30, 'Rajapur', 'রাজাপুর', 'rajapur.jhalakathi.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(234, 31, 'Bauphal', 'বাউফল', 'bauphal.patuakhali.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(235, 31, 'Patuakhali Sadar', 'পটুয়াখালী সদর', 'sadar.patuakhali.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(236, 31, 'Dumki', 'দুমকি', 'dumki.patuakhali.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(237, 31, 'Dashmina', 'দশমিনা', 'dashmina.patuakhali.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(238, 31, 'Kalapara', 'কলাপাড়া', 'kalapara.patuakhali.gov.bd', '2025-09-15 02:52:26', '2025-09-15 02:52:26'),
(239, 31, 'Mirzaganj', 'মির্জাগঞ্জ', 'mirzaganj.patuakhali.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(240, 31, 'Galachipa', 'গলাচিপা', 'galachipa.patuakhali.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(241, 31, 'Rangabali', 'রাঙ্গাবালী', 'rangabali.patuakhali.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(242, 32, 'Pirojpur Sadar', 'পিরোজপুর সদর', 'sadar.pirojpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(243, 32, 'Nazirpur', 'নাজিরপুর', 'nazirpur.pirojpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(244, 32, 'Kawkhali', 'কাউখালী', 'kawkhali.pirojpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(245, 32, 'Zianagar', 'জিয়ানগর', 'zianagar.pirojpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(246, 32, 'Bhandaria', 'ভান্ডারিয়া', 'bhandaria.pirojpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(247, 32, 'Mathbaria', 'মঠবাড়ীয়া', 'mathbaria.pirojpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(248, 32, 'Nesarabad', 'নেছারাবাদ', 'nesarabad.pirojpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(249, 33, 'Barisal Sadar', 'বরিশাল সদর', 'barisalsadar.barisal.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(250, 33, 'Bakerganj', 'বাকেরগঞ্জ', 'bakerganj.barisal.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(251, 33, 'Babuganj', 'বাবুগঞ্জ', 'babuganj.barisal.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(252, 33, 'Wazirpur', 'উজিরপুর', 'wazirpur.barisal.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(253, 33, 'Banaripara', 'বানারীপাড়া', 'banaripara.barisal.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(254, 33, 'Gournadi', 'গৌরনদী', 'gournadi.barisal.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(255, 33, 'Agailjhara', 'আগৈলঝাড়া', 'agailjhara.barisal.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(256, 33, 'Mehendiganj', 'মেহেন্দিগঞ্জ', 'mehendiganj.barisal.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(257, 33, 'Muladi', 'মুলাদী', 'muladi.barisal.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(258, 33, 'Hizla', 'হিজলা', 'hizla.barisal.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(259, 34, 'Bhola Sadar', 'ভোলা সদর', 'sadar.bhola.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(260, 34, 'Borhan Sddin', 'বোরহান উদ্দিন', 'borhanuddin.bhola.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(261, 34, 'Charfesson', 'চরফ্যাশন', 'charfesson.bhola.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(262, 34, 'Doulatkhan', 'দৌলতখান', 'doulatkhan.bhola.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(263, 34, 'Monpura', 'মনপুরা', 'monpura.bhola.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(264, 34, 'Tazumuddin', 'তজুমদ্দিন', 'tazumuddin.bhola.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(265, 34, 'Lalmohan', 'লালমোহন', 'lalmohan.bhola.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(266, 35, 'Amtali', 'আমতলী', 'amtali.barguna.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(267, 35, 'Barguna Sadar', 'বরগুনা সদর', 'sadar.barguna.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(268, 35, 'Betagi', 'বেতাগী', 'betagi.barguna.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(269, 35, 'Bamna', 'বামনা', 'bamna.barguna.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(270, 35, 'Pathorghata', 'পাথরঘাটা', 'pathorghata.barguna.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(271, 35, 'Taltali', 'তালতলি', 'taltali.barguna.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(272, 36, 'Balaganj', 'বালাগঞ্জ', 'balaganj.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(273, 36, 'Beanibazar', 'বিয়ানীবাজার', 'beanibazar.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(274, 36, 'Bishwanath', 'বিশ্বনাথ', 'bishwanath.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(275, 36, 'Companiganj', 'কোম্পানীগঞ্জ', 'companiganj.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(276, 36, 'Fenchuganj', 'ফেঞ্চুগঞ্জ', 'fenchuganj.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(277, 36, 'Golapganj', 'গোলাপগঞ্জ', 'golapganj.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(278, 36, 'Gowainghat', 'গোয়াইনঘাট', 'gowainghat.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(279, 36, 'Jaintiapur', 'জৈন্তাপুর', 'jaintiapur.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(280, 36, 'Kanaighat', 'কানাইঘাট', 'kanaighat.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(281, 36, 'Sylhet Sadar', 'সিলেট সদর', 'sylhetsadar.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(282, 36, 'Zakiganj', 'জকিগঞ্জ', 'zakiganj.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(283, 36, 'Dakshinsurma', 'দক্ষিণ সুরমা', 'dakshinsurma.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(284, 36, 'Osmaninagar', 'ওসমানী নগর', 'osmaninagar.sylhet.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(285, 37, 'Barlekha', 'বড়লেখা', 'barlekha.moulvibazar.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(286, 37, 'Kamolganj', 'কমলগঞ্জ', 'kamolganj.moulvibazar.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(287, 37, 'Kulaura', 'কুলাউড়া', 'kulaura.moulvibazar.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(288, 37, 'Moulvibazar Sadar', 'মৌলভীবাজার সদর', 'moulvibazarsadar.moulvibazar.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(289, 37, 'Rajnagar', 'রাজনগর', 'rajnagar.moulvibazar.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(290, 37, 'Sreemangal', 'শ্রীমঙ্গল', 'sreemangal.moulvibazar.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(291, 37, 'Juri', 'জুড়ী', 'juri.moulvibazar.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(292, 38, 'Nabiganj', 'নবীগঞ্জ', 'nabiganj.habiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(293, 38, 'Bahubal', 'বাহুবল', 'bahubal.habiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(294, 38, 'Ajmiriganj', 'আজমিরীগঞ্জ', 'ajmiriganj.habiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(295, 38, 'Baniachong', 'বানিয়াচং', 'baniachong.habiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(296, 38, 'Lakhai', 'লাখাই', 'lakhai.habiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(297, 38, 'Chunarughat', 'চুনারুঘাট', 'chunarughat.habiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(298, 38, 'Habiganj Sadar', 'হবিগঞ্জ সদর', 'habiganjsadar.habiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(299, 38, 'Madhabpur', 'মাধবপুর', 'madhabpur.habiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(300, 39, 'Sunamganj Sadar', 'সুনামগঞ্জ সদর', 'sadar.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(301, 39, 'South Sunamganj', 'দক্ষিণ সুনামগঞ্জ', 'southsunamganj.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(302, 39, 'Bishwambarpur', 'বিশ্বম্ভরপুর', 'bishwambarpur.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(303, 39, 'Chhatak', 'ছাতক', 'chhatak.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(304, 39, 'Jagannathpur', 'জগন্নাথপুর', 'jagannathpur.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(305, 39, 'Dowarabazar', 'দোয়ারাবাজার', 'dowarabazar.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(306, 39, 'Tahirpur', 'তাহিরপুর', 'tahirpur.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(307, 39, 'Dharmapasha', 'ধর্মপাশা', 'dharmapasha.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(308, 39, 'Jamalganj', 'জামালগঞ্জ', 'jamalganj.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(309, 39, 'Shalla', 'শাল্লা', 'shalla.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(310, 39, 'Derai', 'দিরাই', 'derai.sunamganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(311, 40, 'Belabo', 'বেলাবো', 'belabo.narsingdi.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(312, 40, 'Monohardi', 'মনোহরদী', 'monohardi.narsingdi.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(313, 40, 'Narsingdi Sadar', 'নরসিংদী সদর', 'narsingdisadar.narsingdi.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(314, 40, 'Palash', 'পলাশ', 'palash.narsingdi.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(315, 40, 'Raipura', 'রায়পুরা', 'raipura.narsingdi.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(316, 40, 'Shibpur', 'শিবপুর', 'shibpur.narsingdi.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(317, 41, 'Kaliganj', 'কালীগঞ্জ', 'kaliganj.gazipur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(318, 41, 'Kaliakair', 'কালিয়াকৈর', 'kaliakair.gazipur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(319, 41, 'Kapasia', 'কাপাসিয়া', 'kapasia.gazipur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(320, 41, 'Gazipur Sadar', 'গাজীপুর সদর', 'sadar.gazipur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(321, 41, 'Sreepur', 'শ্রীপুর', 'sreepur.gazipur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(322, 42, 'Shariatpur Sadar', 'শরিয়তপুর সদর', 'sadar.shariatpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(323, 42, 'Naria', 'নড়িয়া', 'naria.shariatpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(324, 42, 'Zajira', 'জাজিরা', 'zajira.shariatpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(325, 42, 'Gosairhat', 'গোসাইরহাট', 'gosairhat.shariatpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(326, 42, 'Bhedarganj', 'ভেদরগঞ্জ', 'bhedarganj.shariatpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(327, 42, 'Damudya', 'ডামুড্যা', 'damudya.shariatpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(328, 43, 'Araihazar', 'আড়াইহাজার', 'araihazar.narayanganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(329, 43, 'Bandar', 'বন্দর', 'bandar.narayanganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(330, 43, 'Narayanganj Sadar', 'নারায়নগঞ্জ সদর', 'narayanganjsadar.narayanganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(331, 43, 'Rupganj', 'রূপগঞ্জ', 'rupganj.narayanganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(332, 43, 'Sonargaon', 'সোনারগাঁ', 'sonargaon.narayanganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(333, 44, 'Basail', 'বাসাইল', 'basail.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(334, 44, 'Bhuapur', 'ভুয়াপুর', 'bhuapur.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(335, 44, 'Delduar', 'দেলদুয়ার', 'delduar.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(336, 44, 'Ghatail', 'ঘাটাইল', 'ghatail.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(337, 44, 'Gopalpur', 'গোপালপুর', 'gopalpur.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(338, 44, 'Madhupur', 'মধুপুর', 'madhupur.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(339, 44, 'Mirzapur', 'মির্জাপুর', 'mirzapur.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(340, 44, 'Nagarpur', 'নাগরপুর', 'nagarpur.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(341, 44, 'Sakhipur', 'সখিপুর', 'sakhipur.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(342, 44, 'Tangail Sadar', 'টাঙ্গাইল সদর', 'tangailsadar.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(343, 44, 'Kalihati', 'কালিহাতী', 'kalihati.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(344, 44, 'Dhanbari', 'ধনবাড়ী', 'dhanbari.tangail.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(345, 45, 'Itna', 'ইটনা', 'itna.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(346, 45, 'Katiadi', 'কটিয়াদী', 'katiadi.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(347, 45, 'Bhairab', 'ভৈরব', 'bhairab.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(348, 45, 'Tarail', 'তাড়াইল', 'tarail.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(349, 45, 'Hossainpur', 'হোসেনপুর', 'hossainpur.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(350, 45, 'Pakundia', 'পাকুন্দিয়া', 'pakundia.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(351, 45, 'Kuliarchar', 'কুলিয়ারচর', 'kuliarchar.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(352, 45, 'Kishoreganj Sadar', 'কিশোরগঞ্জ সদর', 'kishoreganjsadar.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(353, 45, 'Karimgonj', 'করিমগঞ্জ', 'karimgonj.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(354, 45, 'Bajitpur', 'বাজিতপুর', 'bajitpur.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(355, 45, 'Austagram', 'অষ্টগ্রাম', 'austagram.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(356, 45, 'Mithamoin', 'মিঠামইন', 'mithamoin.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(357, 45, 'Nikli', 'নিকলী', 'nikli.kishoreganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(358, 46, 'Harirampur', 'হরিরামপুর', 'harirampur.manikganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(359, 46, 'Saturia', 'সাটুরিয়া', 'saturia.manikganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(360, 46, 'Manikganj Sadar', 'মানিকগঞ্জ সদর', 'sadar.manikganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(361, 46, 'Gior', 'ঘিওর', 'gior.manikganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(362, 46, 'Shibaloy', 'শিবালয়', 'shibaloy.manikganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(363, 46, 'Doulatpur', 'দৌলতপুর', 'doulatpur.manikganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(364, 46, 'Singiar', 'সিংগাইর', 'singiar.manikganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(365, 47, 'Savar', 'সাভার', 'savar.dhaka.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(366, 47, 'Dhamrai', 'ধামরাই', 'dhamrai.dhaka.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(367, 47, 'Keraniganj', 'কেরাণীগঞ্জ', 'keraniganj.dhaka.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(368, 47, 'Nawabganj', 'নবাবগঞ্জ', 'nawabganj.dhaka.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(369, 47, 'Dohar', 'দোহার', 'dohar.dhaka.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(370, 48, 'Munshiganj Sadar', 'মুন্সিগঞ্জ সদর', 'sadar.munshiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(371, 48, 'Sreenagar', 'শ্রীনগর', 'sreenagar.munshiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(372, 48, 'Sirajdikhan', 'সিরাজদিখান', 'sirajdikhan.munshiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(373, 48, 'Louhajanj', 'লৌহজং', 'louhajanj.munshiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(374, 48, 'Gajaria', 'গজারিয়া', 'gajaria.munshiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(375, 48, 'Tongibari', 'টংগীবাড়ি', 'tongibari.munshiganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(376, 49, 'Rajbari Sadar', 'রাজবাড়ী সদর', 'sadar.rajbari.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(377, 49, 'Goalanda', 'গোয়ালন্দ', 'goalanda.rajbari.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(378, 49, 'Pangsa', 'পাংশা', 'pangsa.rajbari.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(379, 49, 'Baliakandi', 'বালিয়াকান্দি', 'baliakandi.rajbari.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(380, 49, 'Kalukhali', 'কালুখালী', 'kalukhali.rajbari.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(381, 50, 'Madaripur Sadar', 'মাদারীপুর সদর', 'sadar.madaripur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(382, 50, 'Shibchar', 'শিবচর', 'shibchar.madaripur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(383, 50, 'Kalkini', 'কালকিনি', 'kalkini.madaripur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(384, 50, 'Rajoir', 'রাজৈর', 'rajoir.madaripur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(385, 51, 'Gopalganj Sadar', 'গোপালগঞ্জ সদর', 'sadar.gopalganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(386, 51, 'Kashiani', 'কাশিয়ানী', 'kashiani.gopalganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(387, 51, 'Tungipara', 'টুংগীপাড়া', 'tungipara.gopalganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(388, 51, 'Kotalipara', 'কোটালীপাড়া', 'kotalipara.gopalganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(389, 51, 'Muksudpur', 'মুকসুদপুর', 'muksudpur.gopalganj.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(390, 52, 'Faridpur Sadar', 'ফরিদপুর সদর', 'sadar.faridpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(391, 52, 'Alfadanga', 'আলফাডাঙ্গা', 'alfadanga.faridpur.gov.bd', '2025-09-15 02:52:27', '2025-09-15 02:52:27'),
(392, 52, 'Boalmari', 'বোয়ালমারী', 'boalmari.faridpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(393, 52, 'Sadarpur', 'সদরপুর', 'sadarpur.faridpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(394, 52, 'Nagarkanda', 'নগরকান্দা', 'nagarkanda.faridpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(395, 52, 'Bhanga', 'ভাঙ্গা', 'bhanga.faridpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(396, 52, 'Charbhadrasan', 'চরভদ্রাসন', 'charbhadrasan.faridpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(397, 52, 'Madhukhali', 'মধুখালী', 'madhukhali.faridpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(398, 52, 'Saltha', 'সালথা', 'saltha.faridpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(399, 53, 'Panchagarh Sadar', 'পঞ্চগড় সদর', 'panchagarhsadar.panchagarh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(400, 53, 'Debiganj', 'দেবীগঞ্জ', 'debiganj.panchagarh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(401, 53, 'Boda', 'বোদা', 'boda.panchagarh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(402, 53, 'Atwari', 'আটোয়ারী', 'atwari.panchagarh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(403, 53, 'Tetulia', 'তেতুলিয়া', 'tetulia.panchagarh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(404, 54, 'Nawabganj', 'নবাবগঞ্জ', 'nawabganj.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(405, 54, 'Birganj', 'বীরগঞ্জ', 'birganj.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(406, 54, 'Ghoraghat', 'ঘোড়াঘাট', 'ghoraghat.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(407, 54, 'Birampur', 'বিরামপুর', 'birampur.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(408, 54, 'Parbatipur', 'পার্বতীপুর', 'parbatipur.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(409, 54, 'Bochaganj', 'বোচাগঞ্জ', 'bochaganj.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(410, 54, 'Kaharol', 'কাহারোল', 'kaharol.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(411, 54, 'Fulbari', 'ফুলবাড়ী', 'fulbari.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(412, 54, 'Dinajpur Sadar', 'দিনাজপুর সদর', 'dinajpursadar.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(413, 54, 'Hakimpur', 'হাকিমপুর', 'hakimpur.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(414, 54, 'Khansama', 'খানসামা', 'khansama.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(415, 54, 'Birol', 'বিরল', 'birol.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(416, 54, 'Chirirbandar', 'চিরিরবন্দর', 'chirirbandar.dinajpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(417, 55, 'Lalmonirhat Sadar', 'লালমনিরহাট সদর', 'sadar.lalmonirhat.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(418, 55, 'Kaliganj', 'কালীগঞ্জ', 'kaliganj.lalmonirhat.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(419, 55, 'Hatibandha', 'হাতীবান্ধা', 'hatibandha.lalmonirhat.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(420, 55, 'Patgram', 'পাটগ্রাম', 'patgram.lalmonirhat.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(421, 55, 'Aditmari', 'আদিতমারী', 'aditmari.lalmonirhat.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(422, 56, 'Syedpur', 'সৈয়দপুর', 'syedpur.nilphamari.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(423, 56, 'Domar', 'ডোমার', 'domar.nilphamari.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(424, 56, 'Dimla', 'ডিমলা', 'dimla.nilphamari.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(425, 56, 'Jaldhaka', 'জলঢাকা', 'jaldhaka.nilphamari.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(426, 56, 'Kishorganj', 'কিশোরগঞ্জ', 'kishorganj.nilphamari.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(427, 56, 'Nilphamari Sadar', 'নীলফামারী সদর', 'nilphamarisadar.nilphamari.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(428, 57, 'Sadullapur', 'সাদুল্লাপুর', 'sadullapur.gaibandha.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(429, 57, 'Gaibandha Sadar', 'গাইবান্ধা সদর', 'gaibandhasadar.gaibandha.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(430, 57, 'Palashbari', 'পলাশবাড়ী', 'palashbari.gaibandha.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(431, 57, 'Saghata', 'সাঘাটা', 'saghata.gaibandha.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(432, 57, 'Gobindaganj', 'গোবিন্দগঞ্জ', 'gobindaganj.gaibandha.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(433, 57, 'Sundarganj', 'সুন্দরগঞ্জ', 'sundarganj.gaibandha.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(434, 57, 'Phulchari', 'ফুলছড়ি', 'phulchari.gaibandha.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(435, 58, 'Thakurgaon Sadar', 'ঠাকুরগাঁও সদর', 'thakurgaonsadar.thakurgaon.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(436, 58, 'Pirganj', 'পীরগঞ্জ', 'pirganj.thakurgaon.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(437, 58, 'Ranisankail', 'রাণীশংকৈল', 'ranisankail.thakurgaon.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(438, 58, 'Haripur', 'হরিপুর', 'haripur.thakurgaon.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(439, 58, 'Baliadangi', 'বালিয়াডাঙ্গী', 'baliadangi.thakurgaon.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(440, 59, 'Rangpur Sadar', 'রংপুর সদর', 'rangpursadar.rangpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(441, 59, 'Gangachara', 'গংগাচড়া', 'gangachara.rangpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(442, 59, 'Taragonj', 'তারাগঞ্জ', 'taragonj.rangpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(443, 59, 'Badargonj', 'বদরগঞ্জ', 'badargonj.rangpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(444, 59, 'Mithapukur', 'মিঠাপুকুর', 'mithapukur.rangpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(445, 59, 'Pirgonj', 'পীরগঞ্জ', 'pirgonj.rangpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(446, 59, 'Kaunia', 'কাউনিয়া', 'kaunia.rangpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(447, 59, 'Pirgacha', 'পীরগাছা', 'pirgacha.rangpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(448, 60, 'Kurigram Sadar', 'কুড়িগ্রাম সদর', 'kurigramsadar.kurigram.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(449, 60, 'Nageshwari', 'নাগেশ্বরী', 'nageshwari.kurigram.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(450, 60, 'Bhurungamari', 'ভুরুঙ্গামারী', 'bhurungamari.kurigram.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(451, 60, 'Phulbari', 'ফুলবাড়ী', 'phulbari.kurigram.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(452, 60, 'Rajarhat', 'রাজারহাট', 'rajarhat.kurigram.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(453, 60, 'Ulipur', 'উলিপুর', 'ulipur.kurigram.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(454, 60, 'Chilmari', 'চিলমারী', 'chilmari.kurigram.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(455, 60, 'Rowmari', 'রৌমারী', 'rowmari.kurigram.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(456, 60, 'Charrajibpur', 'চর রাজিবপুর', 'charrajibpur.kurigram.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(457, 61, 'Sherpur Sadar', 'শেরপুর সদর', 'sherpursadar.sherpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(458, 61, 'Nalitabari', 'নালিতাবাড়ী', 'nalitabari.sherpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(459, 61, 'Sreebordi', 'শ্রীবরদী', 'sreebordi.sherpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(460, 61, 'Nokla', 'নকলা', 'nokla.sherpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28');
INSERT INTO `upazilas` (`id`, `district_id`, `name`, `bn_name`, `url`, `created_at`, `updated_at`) VALUES
(461, 61, 'Jhenaigati', 'ঝিনাইগাতী', 'jhenaigati.sherpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(462, 62, 'Fulbaria', 'ফুলবাড়ীয়া', 'fulbaria.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(463, 62, 'Trishal', 'ত্রিশাল', 'trishal.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(464, 62, 'Bhaluka', 'ভালুকা', 'bhaluka.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(465, 62, 'Muktagacha', 'মুক্তাগাছা', 'muktagacha.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(466, 62, 'Mymensingh Sadar', 'ময়মনসিংহ সদর', 'mymensinghsadar.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(467, 62, 'Dhobaura', 'ধোবাউড়া', 'dhobaura.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(468, 62, 'Phulpur', 'ফুলপুর', 'phulpur.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(469, 62, 'Haluaghat', 'হালুয়াঘাট', 'haluaghat.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(470, 62, 'Gouripur', 'গৌরীপুর', 'gouripur.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(471, 62, 'Gafargaon', 'গফরগাঁও', 'gafargaon.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(472, 62, 'Iswarganj', 'ঈশ্বরগঞ্জ', 'iswarganj.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(473, 62, 'Nandail', 'নান্দাইল', 'nandail.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(474, 62, 'Tarakanda', 'তারাকান্দা', 'tarakanda.mymensingh.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(475, 63, 'Jamalpur Sadar', 'জামালপুর সদর', 'jamalpursadar.jamalpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(476, 63, 'Melandah', 'মেলান্দহ', 'melandah.jamalpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(477, 63, 'Islampur', 'ইসলামপুর', 'islampur.jamalpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(478, 63, 'Dewangonj', 'দেওয়ানগঞ্জ', 'dewangonj.jamalpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(479, 63, 'Sarishabari', 'সরিষাবাড়ী', 'sarishabari.jamalpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(480, 63, 'Madarganj', 'মাদারগঞ্জ', 'madarganj.jamalpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(481, 63, 'Bokshiganj', 'বকশীগঞ্জ', 'bokshiganj.jamalpur.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(482, 64, 'Barhatta', 'বারহাট্টা', 'barhatta.netrokona.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(483, 64, 'Durgapur', 'দুর্গাপুর', 'durgapur.netrokona.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(484, 64, 'Kendua', 'কেন্দুয়া', 'kendua.netrokona.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(485, 64, 'Atpara', 'আটপাড়া', 'atpara.netrokona.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(486, 64, 'Madan', 'মদন', 'madan.netrokona.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(487, 64, 'Khaliajuri', 'খালিয়াজুরী', 'khaliajuri.netrokona.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(488, 64, 'Kalmakanda', 'কলমাকান্দা', 'kalmakanda.netrokona.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(489, 64, 'Mohongonj', 'মোহনগঞ্জ', 'mohongonj.netrokona.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(490, 64, 'Purbadhala', 'পূর্বধলা', 'purbadhala.netrokona.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(491, 64, 'Netrokona Sadar', 'নেত্রকোণা সদর', 'netrokonasadar.netrokona.gov.bd', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(492, 9, 'Eidgaon', 'ঈদগাঁও', 'null', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(493, 39, 'Madhyanagar', 'মধ্যনগর', 'null', '2025-09-15 02:52:28', '2025-09-15 02:52:28'),
(494, 50, 'Dasar', 'ডাসার', 'null', '2025-09-15 02:52:28', '2025-09-15 02:52:28');

-- --------------------------------------------------------

--
-- Table structure for table `upcomming_payments`
--

CREATE TABLE `upcomming_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `party_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reminder_date` datetime NOT NULL,
  `amount` double NOT NULL,
  `is_notified` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0=inactive | 1=active | 2=inactive | 9=deleted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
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
  `branch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `connection`, `role`, `branch_id`, `photo`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(24, 'abc', 'abc@gmail.com', 'tenant', 'Admin', NULL, NULL, NULL, '$2y$12$XdPinGVL130Bj.U5FTzAZuPbQfR5aSPFxp3xLNzO/DmEQ.mAqwG8a', NULL, '2025-09-09 12:11:18', '2025-11-17 04:21:06'),
(25, 'Admin', 'test@gmail.com', 'tenant', 'Admin', 2, NULL, NULL, '$2y$12$zUG5980TSIK2RVCmPOQrA./77Gcoh5GF7jVLBioPti2FHyrKeKdgC', NULL, '2025-09-10 04:46:58', '2025-11-16 21:45:55'),
(26, 'Field officer', 'fieldofficer@gmail.com', 'tenant', 'Field officer', 2, NULL, NULL, '$2y$12$AiZMdodLIytBruqWNhL.Su/l/ZxJnBhPQ9SEhOw2h8xV46IJ4kJk6', NULL, '2025-09-10 20:03:29', '2025-09-10 20:52:13'),
(27, 'Manager', 'manager@gmail.com', 'tenant', 'Manager', 2, NULL, NULL, '$2y$12$474vdjL2BV5zVrRuc1TfbuKDMu5NAsHoWD9qMVTUBr6hcFLza6Z3.', NULL, '2025-09-10 20:04:57', '2025-09-10 20:51:57'),
(28, 'Admin', 'admin1@gmail.com', 'tenant', 'Admin', 2, NULL, NULL, '$2y$12$VBw29GfSRH1Uy.itg03UreMpSow4u.VOpDgaycpILeeU.jnh26Yxu', NULL, '2025-09-10 20:13:16', '2025-09-10 20:53:42'),
(29, 'super admin', 'superadmin@gmail.com', 'tenant', 'Admin', 2, NULL, NULL, '$2y$12$0kFzKhPnyVYt5YrlQVKXqOjEOcpDu/.gyvTTuOVUF8ndS2lEYtE0a', NULL, '2025-09-11 03:20:41', '2025-09-11 03:20:41'),
(30, 'field officer 2', 'fieldofficer2@gmail.com', 'tenant', 'Field officer', 2, NULL, NULL, '$2y$12$UoLs9UZIUHVManlIS2OkNO0pGaeydzomvKhJf55ykBPw/.6d2mvgK', NULL, '2025-10-26 08:20:57', '2025-11-17 04:44:45');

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
-- Indexes for table `advance_month_lists`
--
ALTER TABLE `advance_month_lists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `advance_month_lists_salary_pay_advance_id_foreign` (`salary_pay_advance_id`),
  ADD KEY `advance_month_lists_employee_id_foreign` (`employee_id`),
  ADD KEY `advance_month_lists_created_by_foreign` (`created_by`),
  ADD KEY `advance_month_lists_updated_by_foreign` (`updated_by`);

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
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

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
  ADD KEY `damage_records_batch_id_foreign` (`batch_id`),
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
  ADD KEY `egg_collections_field_officer_id_foreign` (`field_officer_id_e`),
  ADD KEY `egg_collections_product_id_foreign` (`product_id`),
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
  ADD KEY `egg_sales_product_id_foreign` (`product_id`),
  ADD KEY `egg_sales_egg_sale_delivery_by_foreign` (`egg_sale_delivery_by`),
  ADD KEY `egg_sales_created_by_foreign` (`created_by`),
  ADD KEY `egg_sales_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `egg_sale_lists`
--
ALTER TABLE `egg_sale_lists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `egg_sale_lists_egg_sale_inv_id_foreign` (`egg_sale_inv_id`),
  ADD KEY `egg_sale_lists_created_by_foreign` (`created_by`),
  ADD KEY `egg_sale_lists_updated_by_foreign` (`updated_by`);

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
  ADD KEY `feed_reports_feed_parameter_id_foreign` (`feed_parameter_id`),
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
-- Indexes for table `internal_transfers`
--
ALTER TABLE `internal_transfers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `internal_transfers_created_by_foreign` (`created_by`),
  ADD KEY `internal_transfers_updated_by_foreign` (`updated_by`);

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
  ADD KEY `medicine_reports_medicine_report_fided_by_foreign` (`medicine_report_fided_by`),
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
  ADD KEY `purchase_invoices_shade_id_foreign` (`shade_id`),
  ADD KEY `purchase_invoices_batch_id_foreign` (`batch_id`),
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
  ADD KEY `purchase_returns_batch_id_foreign` (`batch_id`),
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
  ADD KEY `sale_invoices_batch_id_foreign` (`batch_id`),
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
  ADD KEY `sale_returns_batch_id_foreign` (`batch_id`),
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
  ADD KEY `shade_stores_batch_id_foreign` (`batch_id`),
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
  ADD KEY `shade_store_logs_batch_id_foreign` (`batch_id`),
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
  ADD KEY `stores_batch_id_foreign` (`batch_id`),
  ADD KEY `stores_product_id_foreign` (`product_id`);

--
-- Indexes for table `store_logs`
--
ALTER TABLE `store_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_logs_branch_id_foreign` (`branch_id`),
  ADD KEY `store_logs_shade_id_foreign` (`shade_id`),
  ADD KEY `store_logs_batch_id_foreign` (`batch_id`),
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
-- Indexes for table `transportation_cost_setups`
--
ALTER TABLE `transportation_cost_setups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transportation_cost_setups_party_id_foreign` (`party_id`),
  ADD KEY `transportation_cost_setups_created_by_foreign` (`created_by`),
  ADD KEY `transportation_cost_setups_updated_by_foreign` (`updated_by`);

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
-- Indexes for table `upcomming_payments`
--
ALTER TABLE `upcomming_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `upcomming_payments_party_id_foreign` (`party_id`),
  ADD KEY `upcomming_payments_created_by_foreign` (`created_by`),
  ADD KEY `upcomming_payments_updated_by_foreign` (`updated_by`);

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `ac_bank_accounts`
--
ALTER TABLE `ac_bank_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `ac_bank_books`
--
ALTER TABLE `ac_bank_books`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ac_bank_branches`
--
ALTER TABLE `ac_bank_branches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `ac_cash_accounts`
--
ALTER TABLE `ac_cash_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ac_cash_books`
--
ALTER TABLE `ac_cash_books`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `ac_fixed_assets`
--
ALTER TABLE `ac_fixed_assets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ac_fixed_asset_lists`
--
ALTER TABLE `ac_fixed_asset_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ac_fixed_asset_types`
--
ALTER TABLE `ac_fixed_asset_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ac_heads`
--
ALTER TABLE `ac_heads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `ac_investments`
--
ALTER TABLE `ac_investments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=262;

--
-- AUTO_INCREMENT for table `advance_month_lists`
--
ALTER TABLE `advance_month_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `attendance_types`
--
ALTER TABLE `attendance_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `basic_setups`
--
ALTER TABLE `basic_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `batches`
--
ALTER TABLE `batches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_setups`
--
ALTER TABLE `company_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `designations`
--
ALTER TABLE `designations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `divisions`
--
ALTER TABLE `divisions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `egg_sale_lists`
--
ALTER TABLE `egg_sale_lists`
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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `expense_voucher_payments`
--
ALTER TABLE `expense_voucher_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feed_reports`
--
ALTER TABLE `feed_reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `feed_report_parameters`
--
ALTER TABLE `feed_report_parameters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `field_officers`
--
ALTER TABLE `field_officers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `images`
--
ALTER TABLE `images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `image_urls`
--
ALTER TABLE `image_urls`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `income_vouchers`
--
ALTER TABLE `income_vouchers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `income_voucher_payments`
--
ALTER TABLE `income_voucher_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `internal_transfers`
--
ALTER TABLE `internal_transfers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `module_setups`
--
ALTER TABLE `module_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `notes`
--
ALTER TABLE `notes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `parties`
--
ALTER TABLE `parties`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=533;

--
-- AUTO_INCREMENT for table `party_types`
--
ALTER TABLE `party_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=266;

--
-- AUTO_INCREMENT for table `print_setups`
--
ALTER TABLE `print_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `purchase_invoices`
--
ALTER TABLE `purchase_invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `purchase_invoice_items`
--
ALTER TABLE `purchase_invoice_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `purchase_invoice_payments`
--
ALTER TABLE `purchase_invoice_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `salary_pay_advances`
--
ALTER TABLE `salary_pay_advances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sale_invoices`
--
ALTER TABLE `sale_invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `sale_invoice_items`
--
ALTER TABLE `sale_invoice_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `sale_invoice_payments`
--
ALTER TABLE `sale_invoice_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `shade_equipment`
--
ALTER TABLE `shade_equipment`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shade_stores`
--
ALTER TABLE `shade_stores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `shade_store_logs`
--
ALTER TABLE `shade_store_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stores`
--
ALTER TABLE `stores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `store_logs`
--
ALTER TABLE `store_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `subscription_requests`
--
ALTER TABLE `subscription_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sub_module_setups`
--
ALTER TABLE `sub_module_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tenant_infos`
--
ALTER TABLE `tenant_infos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `theme_colors`
--
ALTER TABLE `theme_colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `timezones`
--
ALTER TABLE `timezones`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `transportation_cost_setups`
--
ALTER TABLE `transportation_cost_setups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `unions`
--
ALTER TABLE `unions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4541;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `upazilas`
--
ALTER TABLE `upazilas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=495;

--
-- AUTO_INCREMENT for table `upcomming_payments`
--
ALTER TABLE `upcomming_payments`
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
  ADD CONSTRAINT `ac_investments_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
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
-- Constraints for table `advance_month_lists`
--
ALTER TABLE `advance_month_lists`
  ADD CONSTRAINT `advance_month_lists_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `advance_month_lists_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `advance_month_lists_salary_pay_advance_id_foreign` FOREIGN KEY (`salary_pay_advance_id`) REFERENCES `salary_pay_advances` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `advance_month_lists_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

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
  ADD CONSTRAINT `damage_records_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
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
  ADD CONSTRAINT `egg_collections_field_officer_id_foreign` FOREIGN KEY (`field_officer_id_e`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_collections_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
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
  ADD CONSTRAINT `egg_sales_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_sales_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_sales_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `egg_sale_lists`
--
ALTER TABLE `egg_sale_lists`
  ADD CONSTRAINT `egg_sale_lists_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `egg_sale_lists_egg_sale_inv_id_foreign` FOREIGN KEY (`egg_sale_inv_id`) REFERENCES `egg_sales` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `egg_sale_lists_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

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
  ADD CONSTRAINT `feed_reports_feed_parameter_id_foreign` FOREIGN KEY (`feed_parameter_id`) REFERENCES `feed_report_parameters` (`id`) ON DELETE SET NULL,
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
-- Constraints for table `internal_transfers`
--
ALTER TABLE `internal_transfers`
  ADD CONSTRAINT `internal_transfers_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `internal_transfers_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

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
  ADD CONSTRAINT `medicine_reports_field_officer_id_foreign` FOREIGN KEY (`field_officer_id`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `medicine_reports_medicine_report_fided_by_foreign` FOREIGN KEY (`medicine_report_fided_by`) REFERENCES `parties` (`id`) ON DELETE CASCADE,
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
  ADD CONSTRAINT `purchase_invoices_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoices_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_invoices_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoices_note_id_foreign` FOREIGN KEY (`note_id`) REFERENCES `notes` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_invoices_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON DELETE SET NULL,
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
  ADD CONSTRAINT `purchase_returns_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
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
  ADD CONSTRAINT `sale_invoices_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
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
  ADD CONSTRAINT `sale_returns_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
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
  ADD CONSTRAINT `shade_stores_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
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
  ADD CONSTRAINT `shade_store_logs_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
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
  ADD CONSTRAINT `stores_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL ON UPDATE SET NULL,
  ADD CONSTRAINT `stores_branch_id_foreign` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE ON UPDATE SET NULL,
  ADD CONSTRAINT `stores_shade_id_foreign` FOREIGN KEY (`shade_id`) REFERENCES `shades` (`id`) ON UPDATE SET NULL;

--
-- Constraints for table `store_logs`
--
ALTER TABLE `store_logs`
  ADD CONSTRAINT `store_logs_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE SET NULL,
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
-- Constraints for table `transportation_cost_setups`
--
ALTER TABLE `transportation_cost_setups`
  ADD CONSTRAINT `transportation_cost_setups_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `transportation_cost_setups_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `transportation_cost_setups_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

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

--
-- Constraints for table `upcomming_payments`
--
ALTER TABLE `upcomming_payments`
  ADD CONSTRAINT `upcomming_payments_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `upcomming_payments_party_id_foreign` FOREIGN KEY (`party_id`) REFERENCES `parties` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `upcomming_payments_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
