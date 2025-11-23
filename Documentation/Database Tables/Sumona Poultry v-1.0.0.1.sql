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
