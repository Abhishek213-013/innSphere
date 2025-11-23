CREATE TABLE `action_logs` (
  `log_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `module_name` varchar(255),
  `action_url` varchar(255),
  `modify_by` varchar(55),
  `modify_at` datetime,
  `modify_browser` varchar(255),
  `modify_location` varchar(255),
  `modify_data` varchar(55),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | 1=active | 2=visited | 3 = ready to delete | 4 = deleted'
);

CREATE TABLE `divisions` (
  `id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `name` varchar(127),
  `bn_name` varchar(127),
  `url` varchar(127)
);

CREATE TABLE `districts` (
  `id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `division_id` int(12),
  `name` varchar(127),
  `bn_name` varchar(127),
  `url` varchar(127)
);

CREATE TABLE `upazilas` (
  `id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `district_id` int(12),
  `name` varchar(127),
  `bn_name` varchar(127),
  `url` varchar(127)
);

CREATE TABLE `unions` (
  `id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `upazila_id` int(12),
  `name` varchar(127),
  `bn_name` varchar(127),
  `url` varchar(127)
);

CREATE TABLE `image_urls` (
  `img_url_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `img_base_url` varchar(127),
  `img_folder_url` varchar(127)
);

CREATE TABLE `images` (
  `img_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `img_url_id` int(12),
  `img_name` varchar(155),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '1=active | 0=inactive'
);

CREATE TABLE `users` (
  `user_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `user_name` varchar(255),
  `user_designation` varchar(255),
  `user_roll` varchar(55),
  `user_nid` varchar(55),
  `user_mobile` varchar(55),
  `user_email` varchar(255),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '1=active | 0=inactive'
);

CREATE TABLE `companys` (
  `company_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `company_name` varchar(255),
  `company_moto` varchar(255),
  `company_address` varchar(255),
  `company_mobile` varchar(55),
  `company_email` varchar(255),
  `company_owner_name` varchar(255),
  `company_owner_id` varchar(255),
  `compnay_reg_no` varchar(255),
  `compnay_reg_date` datetime,
  `company_lasr_reg_data` datetime,
  `company_next_reg_renewal_date` datetime,
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '1=active | 0=inactive'
);

CREATE TABLE `branchs` (
  `branch_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `company_id` int(12),
  `branch_name` varchar(255),
  `branch_address` varchar(255),
  `company_mobile` varchar(55),
  `company_email` varchar(255),
  `branch_manager` varchar(255),
  `branch_manager_id` varchar(255),
  `branch_reg_no` varchar(255),
  `branch_start_date` datetime,
  `branch_lasr_reg_data` datetime,
  `branch_next_reg_renewal_date` datetime,
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '1=active | 0=inactive'
);

CREATE TABLE `party_types` (
  `party_type_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `party_type_title` varchar(55) COMMENT 'all are small letter word connected by [ _ ] ex: running_customer',
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '1=active | 0=inactive'
);

CREATE TABLE `partys` (
  `party_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `user_id` int(12),
  `party_name` varchar(255),
  `party_type_id` int(12),
  `party_mobile` varchar(55),
  `party_email` varchar(255),
  `party_present_address` varchar(255),
  `party_present_ps` int(12),
  `party_present_district` int(12),
  `party_parmanent_address` varchar(255),
  `party_parmanent_ps` int(12),
  `party_parmanent_district` int(12),
  `party_img_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '1=active | 0=inactive'
);

CREATE TABLE `shades` (
  `shade_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `khamari_id` int(12),
  `shade_name` varchar(155),
  `shade_address` varchar(227),
  `shade_upazila_id` int(12),
  `shade_district_id` int(12),
  `shade_width` int(7) COMMENT 'in feet',
  `shade_length` int(7) COMMENT 'in feet',
  `shade_height` int(7) COMMENT 'in feet',
  `shade_capacity` int(7) COMMENT 'in feet',
  `shade_condition` varchar(127) COMMENT 'Note about shade current condition. Like: Chicks batch is running, it over heating and need to update heating system',
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '1=active | 0=inactive | 2=production running | 3=need to clean | 4=ready for new batch'
);

CREATE TABLE `shade_equipments` (
  `shade_equipment_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `shade_equipment_number` varchar(7),
  `shade_equipment_name` varchar(127),
  `shade_equipment_add_date` datetime,
  `shade_equipment_warenty` datetime,
  `shade_equipment_gauranty` datetime,
  `shade_equipment_expirity_date` datetime,
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '1=active | 0=inactive | 2=expire'
);

CREATE TABLE `batchs` (
  `batch_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `shade_id` int(12),
  `batch_number` varchar(55),
  `batch_title` varchar(127),
  `batch_note` varchar(256),
  `production_item_type` varchar(55) COMMENT 'broiler | layer ',
  `batch_standard_quantity` int(7) COMMENT 'How many chickes should be place',
  `batch_start_date` datetime,
  `batch_end_date` datetime(null),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive  | 1=active | 2=ready for sale | 3=sold'
);

CREATE TABLE `heads` (
  `head_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `parent_head_id` int(12),
  `accept_child` int(1) COMMENT '1=yes | 0=No',
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive  | 1=active'
);

CREATE TABLE `cash_accounts` (
  `cash_account_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `cash_account_title` varchar(127) COMMENT 'mani_cash, patty_cash, counter_cash',
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive  | 1=active'
);

CREATE TABLE `banks` (
  `bank_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `bank_name` varchar(127) COMMENT 'mani_cash, patty_cash, counter_cash',
  `bank_head_office_address` varchar(127),
  `bank_web_address` varchar(127),
  `bank_swift_code` varchar(55),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive  | 1=active'
);

CREATE TABLE `bank_branchs` (
  `bank_branch_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `bank_id` int(12),
  `branch_address` varchar(127),
  `branch_swift_code` carchar(55),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive  | 1=active'
);

CREATE TABLE `bank_accounts` (
  `bank_account_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `bank_account_title` varchar(127),
  `bank_account_type` int(2) COMMENT 'Personal | company | current | savings | salary',
  `branch_id` int(12),
  `bank_id` int(12),
  `bank_account_opening_date` datetime,
  `bank_account_opening_amount` double,
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive  | 1=active'
);

CREATE TABLE `transactions` (
  `transaction_id` int(12) PRIMARY KEY AUTO_INCREMENT
);

ALTER TABLE `districts` ADD FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`);

ALTER TABLE `upazilas` ADD FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`);

ALTER TABLE `unions` ADD FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`);

ALTER TABLE `images` ADD FOREIGN KEY (`img_url_id`) REFERENCES `image_urls` (`img_url_id`);

ALTER TABLE `images` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `images` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `companys` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `companys` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `branchs` ADD FOREIGN KEY (`company_id`) REFERENCES `companys` (`company_id`);

ALTER TABLE `branchs` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `branchs` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `party_types` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `party_types` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_type_id`) REFERENCES `party_types` (`party_type_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_present_ps`) REFERENCES `upazilas` (`id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_present_district`) REFERENCES `districts` (`id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_parmanent_ps`) REFERENCES `upazilas` (`id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_parmanent_district`) REFERENCES `districts` (`id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_img_id`) REFERENCES `images` (`img_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `shades` ADD FOREIGN KEY (`khamari_id`) REFERENCES `partys` (`party_id`);

ALTER TABLE `shades` ADD FOREIGN KEY (`shade_upazila_id`) REFERENCES `upazilas` (`id`);

ALTER TABLE `shades` ADD FOREIGN KEY (`shade_district_id`) REFERENCES `districts` (`id`);

ALTER TABLE `shades` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `shades` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `shade_equipments` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `shade_equipments` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `batchs` ADD FOREIGN KEY (`shade_id`) REFERENCES `shades` (`shade_id`);

ALTER TABLE `batchs` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `batchs` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `heads` ADD FOREIGN KEY (`parent_head_id`) REFERENCES `heads` (`head_id`);

ALTER TABLE `heads` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `heads` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `cash_accounts` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `cash_accounts` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `banks` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `banks` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `bank_branchs` ADD FOREIGN KEY (`bank_id`) REFERENCES `banks` (`bank_id`);

ALTER TABLE `bank_branchs` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `bank_branchs` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `bank_accounts` ADD FOREIGN KEY (`branch_id`) REFERENCES `bank_branchs` (`bank_branch_id`);

ALTER TABLE `bank_accounts` ADD FOREIGN KEY (`bank_id`) REFERENCES `banks` (`bank_id`);

ALTER TABLE `bank_accounts` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `bank_accounts` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);
