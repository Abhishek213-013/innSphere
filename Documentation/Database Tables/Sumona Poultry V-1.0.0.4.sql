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
  `status` int(2) COMMENT '0=inactive | 1=active | 2=visited | 3 = ready to delete | 4 = deleted | 9=deleted'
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
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `notes` (
  `note_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `note_info` varchar(256),
  `created_at` timestamp,
  `created_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `ac_heads` (
  `head_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `parent_head_id` int(12),
  `accept_child` int(1) COMMENT '1=yes | 0=No',
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `ac_cash_accounts` (
  `cash_account_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `cash_account_title` varchar(127) COMMENT 'mani_cash, patty_cash, counter_cash',
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `ac_cash_books` (
  `cash_book_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `cash_ac_id` int(12),
  `cash_reference` varchar(55),
  `cash_reference_id` int(12),
  `cash_transaction_for` varchar(55),
  `cash_transaction_for_id` int(12),
  `cash_transaction_event` varchar(55),
  `cash_transaction_event_id` int(12),
  `cash_transaction_date` datetime,
  `cash_transaction_amount_in` double,
  `cash_transaction_amount_out` double,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `ac_banks` (
  `bank_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `bank_name` varchar(127) COMMENT 'mani_cash, patty_cash, counter_cash',
  `bank_head_office_address` varchar(127),
  `bank_web_address` varchar(127),
  `bank_swift_code` varchar(55),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `ac_bank_branchs` (
  `bank_branch_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `bank_id` int(12),
  `branch_address` varchar(127),
  `branch_swift_code` carchar(55),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `ac_bank_accounts` (
  `bank_account_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `bank_id` int(12),
  `bank_account_title` varchar(127),
  `bank_account_type` int(2) COMMENT 'Personal | company | current | savings | salary | MFS ',
  `bank_account_opening_date` datetime,
  `bank_account_opening_amount` double,
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `ac_bank_books` (
  `bank_book_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `bank_ac_id` int(12),
  `bank_reference` varchar(55),
  `bank_reference_id` int(12),
  `bank_transaction_for` varchar(55),
  `bank_transaction_for_id` int(12),
  `bank_transaction_event` varchar(55),
  `bank_transaction_event_id` int(12),
  `bank_transaction_date` datetime,
  `bank_transaction_type` varchar(55) COMMENT '1=bank_transfer, 2=cheque, 3=deposit, 4=mfs',
  `client_bank_id` int(12),
  `client_cheque_no` varchar(55),
  `client_cheque_date` date,
  `bank_cheque_action` varchar(55) COMMENT '0=entry | 1=honored | 2=dishonored | 3=stoped | 4=cancelled',
  `bank_cheque_action_date` datetime,
  `bank_transaction_number` varchar(127) COMMENT 'The transaction number is a referance number or bank provided transaction identification number',
  `bank_transaction_amount_in` double,
  `bank_transaction_amount_out` double,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `ac_transactions` (
  `transaction_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `cash_book_id` int(12) COMMENT 'default NULL',
  `bank_book_id` int(12) COMMENT 'default NULL',
  `transaction_reference` varchar(55),
  `transaction_reference_id` int(12),
  `transaction_for` varchar(55),
  `transaction_for_id` int(12),
  `transaction_event` varchar(55),
  `transaction_event_id` int(12),
  `transaction_date` datetime,
  `head_id` int(12),
  `transaction_amount_dr` double,
  `transaction_amount_cr` double,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `users` (
  `user_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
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
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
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
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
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
  `status` int(2) COMMENT '0=inactive | [default] 1=active | 9=deleted'
);

CREATE TABLE `party_types` (
  `party_type_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `party_type_title` varchar(55) COMMENT 'all are small letter word connected by [ _ ] ex: running_customer',
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default] 1=active | 9=deleted'
);

CREATE TABLE `partys` (
  `party_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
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
  `status` int(2) COMMENT '0=inactive | [default] 1=active | 9=deleted'
);

CREATE TABLE `shades` (
  `shade_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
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
  `status` int(2) COMMENT '1=active | 0=inactive | 2=production running | 3=need to clean | 4=ready for new batch | 9=deleted'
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
  `status` int(2) COMMENT '0=inactive | [default]1=active | 2=expire | 9=deleted'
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
  `status` int(2) COMMENT '0=inactive  | [default] 1=active | 2=ready for sale | 3=sold | 4=delivered and close batch | 9=deleted'
);

CREATE TABLE `manufacturers` (
  `manuf_id` int(12),
  `manuf_name` varchar(127),
  `manuf_address` varchar(127),
  `manuf_origin` varchar(127),
  `manuf_phone` varchar(27),
  `manuf_email` varchar(55),
  `manuf_web_address` varchar(127),
  `manuf_note` varchar(256),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default] 1=active | 9=deleted'
);

CREATE TABLE `units` (
  `unit_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `unit_name` varchar(55),
  `unit_note` varchar(127),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default] 1=active | 9=deleted'
);

CREATE TABLE `product_categorys` (
  `product_category_id` int(12),
  `product_category_name` varchar(127),
  `product_category_note` varchar(256),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default] 1=active | 9=deleted'
);

CREATE TABLE `products` (
  `product_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `product_type_id` int(12),
  `product_manuf_id` int(12),
  `product_unit_id` int(12),
  `product_name` varchar(127),
  `product_detail` varchar(256),
  `product_weight` double,
  `product_color` varchar(255),
  `product_waranty` int(1) COMMENT '0=no warenty | 1= have warenty',
  `proudct_warnaty_duration` varchar(55),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default] 1=active | 9=deleted'
);

CREATE TABLE `purchase_invoices` (
  `purchase_inv_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `supplier_id` int(12) COMMENT 'party type must be supplier',
  `purchase_chalan_number` varchar(55),
  `purhcase_chalan_date` datetime,
  `purchase_inv_date` datetime,
  `purchase_inv_gross_amount` double,
  `purchase_inv_vat_amount` double,
  `purchase_inv_tax_amount` double,
  `purchase_inv_gst_amount` double,
  `purchase_inv_adjustment_up_amount` float,
  `purchase_inv_adjustment_down_amount` float,
  `purchase_inv_discount_percent` float,
  `purchase_inv_discount_amount` float,
  `purchase_inv_neet_amount` double,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `purchase_invoice_items` (
  `purchase_inv_item_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `purchase_inv_id` int(12),
  `product_id` int(12),
  `purchase_prduct_quantity` int(10),
  `purchase_price` float,
  `product_mrp` float,
  `product_sale_price` float,
  `product_whole_sale_price` float,
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `purchase_invoice_payments` (
  `purchase_inv_payment_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `purchase_inv_id` int(12),
  `purchase_inv_payment_date` datetime,
  `purchase_inv_payment_amount` double,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=inactive | [default]1=active | 9=deleted'
);

CREATE TABLE `stores` (
  `store_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `shade_id` int(12),
  `product_id` int(12),
  `minimum_stock_quantity` double,
  `average_buy_price` float,
  `average_sale_price` float,
  `average_mrp` float,
  `average_whole_sale_price` float,
  `last_buy_price` float,
  `last_mrp` float,
  `last_sale_price` float,
  `last_whole_sale_price` float,
  `stock_quantity` double,
  `status` int(2) COMMENT '0=inactive | [default] 1=active | 9=deleted'
);

CREATE TABLE `store_logs` (
  `store_log_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `shade_id` int(12),
  `product_id` int(12),
  `store_log_reference` varchar(55),
  `store_log_reference_id` int(12),
  `store_log_event` varchar(55),
  `store_log_event_id` int(12),
  `store_log_in_quantity` double,
  `store_log_out_quantity` double,
  `average_buy_price` float,
  `product_mrp` float,
  `sale_inv_item_price` float,
  `whole_sale_price` float,
  `shade_log_in_quantity` double,
  `shade_log_out_quantity` double,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=created | 1=delivered | [default] 2=received by shade | 9=deleted'
);

CREATE TABLE `sale_invoices` (
  `sale_inv_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `party_id` int(12) COMMENT 'only customer type party will allowed in sale',
  `shade_id` int(12) COMMENT 'If product for any shade or CBF customer it not be null',
  `sale_inv_memo_no` varchar(12) COMMENT 'X manual memo or receipt number if have',
  `sale_inv_quantity` int(10),
  `sale_inv_date` datetime,
  `sale_inv_gross_amount` double,
  `sale_inv_discount_percent` float,
  `sale_inv_discount_amount` float,
  `slae_inv_vat_amount` float,
  `slae_inv_gst_amount` float,
  `sale_inv_adjustment_up_amount` float,
  `sale_inv_adjustment_down_amount` float,
  `sale_inv_neet_amount` double,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=created | [default] 1=delivered | 9=deleted'
);

CREATE TABLE `sale_invoice_items` (
  `slae_inv_item_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `sale_inv_id` int(12),
  `product_id` int(12),
  `product_unit` int(12),
  `product_quantity` double,
  `sale_inv_item_price` float,
  `sale_inv_item_setup_discount` float,
  `sale_inv_item_sale_discount` float,
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=created | [default] 1=delivered | 9=deleted'
);

CREATE TABLE `sale_invoice_payments` (
  `sale_inv_payment_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `sale_inv_id` int(12),
  `cash_book_id` int(12),
  `bank_book_id` int(12),
  `collection_method` int(1) COMMENT '1=cash | 2=bank | 3=mfs',
  `sale_payment_date` datetime,
  `sale_payment_amount` double,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=created | [default] 1=approved | 9=deleted'
);

CREATE TABLE `purchase_returns` (
  `purchase_return_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `shade_id` int(12),
  `purchase_inv_id` int(12),
  `party_id` int(12) COMMENT 'party type supplyer only',
  `purchase_return_date` datetime,
  `purchase_return_amount` double,
  `purchase_return_discount_amount` float,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=created | [default] 1=approved | 9=deleted'
);

CREATE TABLE `purchase_return_items` (
  `purchase_return_item_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `purchase_return_id` int(12),
  `unit_id` int(12),
  `purchase_return_quantity` int(10)
);

CREATE TABLE `sale_returns` (
  `sale_return_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `shade_id` int(12),
  `sale_inv_id` int(12),
  `party_id` int(12) COMMENT 'party type supplyer only',
  `sale_return_date` datetime,
  `sale_return_amount` double,
  `sale_return_discount_amount` float,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=created | [default] 1=approved | 9=deleted'
);

CREATE TABLE `sale_return_items` (
  `sale_return_item_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `sale_return_id` int(12),
  `unit_id` int(12),
  `sale_return_quantity` int(10)
);

CREATE TABLE `damage_records` (
  `damage_record_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `shade_id` int(12),
  `party_id` int(12) COMMENT 'party type supplyer only',
  `damage_record_date` datetime,
  `damage_record_amount` double,
  `damage_record_discount_amount` float,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=created | [default] 1=approved | 9=deleted'
);

CREATE TABLE `damage_record_items` (
  `damage_record_item_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `damage_record_id` int(12),
  `unit_id` int(12),
  `damage_record_quantity` int(10)
);

CREATE TABLE `transfer_records` (
  `transfer_record_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `branch_id` int(12),
  `shade_id` int(12),
  `party_id` int(12) COMMENT 'party type supplyer only',
  `transfer_record_date` datetime,
  `transfer_record_amount` double,
  `transfer_record_discount_amount` float,
  `note_id` int(12),
  `created_at` timestamp,
  `updated_at` timestamp,
  `created_by` int(12),
  `updated_by` int(12),
  `status` int(2) COMMENT '0=created | [default] 1=approved | 9=deleted'
);

CREATE TABLE `transfer_record_items` (
  `transfer_record_item_id` int(12) PRIMARY KEY AUTO_INCREMENT,
  `transfer_record_id` int(12),
  `unit_id` int(12),
  `transfer_record_quantity` int(10)
);

ALTER TABLE `divisions` COMMENT = 'This data seed form https://github.com/nuhil/bangladesh-geocode';

ALTER TABLE `districts` COMMENT = 'This data seed form https://github.com/nuhil/bangladesh-geocode';

ALTER TABLE `upazilas` COMMENT = 'This data seed form https://github.com/nuhil/bangladesh-geocode';

ALTER TABLE `unions` COMMENT = 'This data seed form https://github.com/nuhil/bangladesh-geocode';

ALTER TABLE `districts` ADD FOREIGN KEY (`division_id`) REFERENCES `divisions` (`id`);

ALTER TABLE `upazilas` ADD FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`);

ALTER TABLE `unions` ADD FOREIGN KEY (`upazila_id`) REFERENCES `upazilas` (`id`);

ALTER TABLE `images` ADD FOREIGN KEY (`img_url_id`) REFERENCES `image_urls` (`img_url_id`);

ALTER TABLE `images` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `images` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `notes` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_heads` ADD FOREIGN KEY (`parent_head_id`) REFERENCES `ac_heads` (`head_id`);

ALTER TABLE `ac_heads` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_heads` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_cash_accounts` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `ac_cash_accounts` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_cash_accounts` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_cash_books` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `ac_cash_books` ADD FOREIGN KEY (`cash_ac_id`) REFERENCES `ac_cash_accounts` (`cash_account_id`);

ALTER TABLE `ac_cash_books` ADD FOREIGN KEY (`cash_transaction_for_id`) REFERENCES `partys` (`party_id`);

ALTER TABLE `ac_cash_books` ADD FOREIGN KEY (`note_id`) REFERENCES `notes` (`note_id`);

ALTER TABLE `ac_cash_books` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_cash_books` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_banks` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_banks` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_bank_branchs` ADD FOREIGN KEY (`bank_id`) REFERENCES `ac_banks` (`bank_id`);

ALTER TABLE `ac_bank_branchs` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_bank_branchs` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_bank_accounts` ADD FOREIGN KEY (`branch_id`) REFERENCES `ac_bank_branchs` (`bank_branch_id`);

ALTER TABLE `ac_bank_accounts` ADD FOREIGN KEY (`bank_id`) REFERENCES `ac_banks` (`bank_id`);

ALTER TABLE `ac_bank_accounts` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_bank_accounts` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_bank_books` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `ac_bank_books` ADD FOREIGN KEY (`bank_ac_id`) REFERENCES `ac_bank_accounts` (`bank_account_id`);

ALTER TABLE `ac_bank_books` ADD FOREIGN KEY (`bank_transaction_for_id`) REFERENCES `partys` (`party_id`);

ALTER TABLE `ac_bank_books` ADD FOREIGN KEY (`client_bank_id`) REFERENCES `ac_banks` (`bank_id`);

ALTER TABLE `ac_bank_books` ADD FOREIGN KEY (`note_id`) REFERENCES `notes` (`note_id`);

ALTER TABLE `ac_bank_books` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_bank_books` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_transactions` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `ac_transactions` ADD FOREIGN KEY (`cash_book_id`) REFERENCES `ac_cash_books` (`cash_book_id`);

ALTER TABLE `ac_transactions` ADD FOREIGN KEY (`bank_book_id`) REFERENCES `ac_bank_books` (`bank_book_id`);

ALTER TABLE `ac_transactions` ADD FOREIGN KEY (`transaction_for_id`) REFERENCES `partys` (`party_id`);

ALTER TABLE `ac_transactions` ADD FOREIGN KEY (`head_id`) REFERENCES `ac_heads` (`head_id`);

ALTER TABLE `ac_transactions` ADD FOREIGN KEY (`note_id`) REFERENCES `notes` (`note_id`);

ALTER TABLE `ac_transactions` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `ac_transactions` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `users` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `users` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `users` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `companys` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `companys` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `branchs` ADD FOREIGN KEY (`company_id`) REFERENCES `companys` (`company_id`);

ALTER TABLE `branchs` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `branchs` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `party_types` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `party_types` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_type_id`) REFERENCES `party_types` (`party_type_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_present_ps`) REFERENCES `upazilas` (`id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_present_district`) REFERENCES `districts` (`id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_parmanent_ps`) REFERENCES `upazilas` (`id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_parmanent_district`) REFERENCES `districts` (`id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`party_img_id`) REFERENCES `images` (`img_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `partys` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `shades` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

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

ALTER TABLE `manufacturers` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `manufacturers` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `units` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `units` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `product_categorys` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `product_categorys` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `products` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `products` ADD FOREIGN KEY (`product_type_id`) REFERENCES `product_categorys` (`product_category_id`);

ALTER TABLE `products` ADD FOREIGN KEY (`product_manuf_id`) REFERENCES `manufacturers` (`manuf_id`);

ALTER TABLE `products` ADD FOREIGN KEY (`product_unit_id`) REFERENCES `manufacturers` (`manuf_id`);

ALTER TABLE `products` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `products` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `purchase_invoices` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `purchase_invoices` ADD FOREIGN KEY (`supplier_id`) REFERENCES `partys` (`party_id`);

ALTER TABLE `purchase_invoices` ADD FOREIGN KEY (`note_id`) REFERENCES `notes` (`note_id`);

ALTER TABLE `purchase_invoices` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `purchase_invoices` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `purchase_invoice_items` ADD FOREIGN KEY (`purchase_inv_id`) REFERENCES `purchase_invoices` (`purchase_inv_id`);

ALTER TABLE `purchase_invoice_items` ADD FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

ALTER TABLE `purchase_invoice_items` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `purchase_invoice_items` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `purchase_invoice_payments` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `purchase_invoice_payments` ADD FOREIGN KEY (`purchase_inv_id`) REFERENCES `purchase_invoices` (`purchase_inv_id`);

ALTER TABLE `purchase_invoice_payments` ADD FOREIGN KEY (`note_id`) REFERENCES `notes` (`note_id`);

ALTER TABLE `purchase_invoice_payments` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `purchase_invoice_payments` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `stores` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `stores` ADD FOREIGN KEY (`shade_id`) REFERENCES `shades` (`shade_id`);

ALTER TABLE `stores` ADD FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

ALTER TABLE `store_logs` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `store_logs` ADD FOREIGN KEY (`shade_id`) REFERENCES `shades` (`shade_id`);

ALTER TABLE `store_logs` ADD FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

ALTER TABLE `store_logs` ADD FOREIGN KEY (`note_id`) REFERENCES `notes` (`note_id`);

ALTER TABLE `store_logs` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `store_logs` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `sale_invoices` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `sale_invoices` ADD FOREIGN KEY (`shade_id`) REFERENCES `shades` (`shade_id`);

ALTER TABLE `sale_invoices` ADD FOREIGN KEY (`note_id`) REFERENCES `notes` (`note_id`);

ALTER TABLE `sale_invoices` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `sale_invoices` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `sale_invoice_items` ADD FOREIGN KEY (`sale_inv_id`) REFERENCES `sale_invoices` (`sale_inv_id`);

ALTER TABLE `sale_invoice_items` ADD FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

ALTER TABLE `sale_invoice_items` ADD FOREIGN KEY (`product_unit`) REFERENCES `units` (`unit_id`);

ALTER TABLE `sale_invoice_items` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `sale_invoice_items` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `sale_invoice_payments` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `sale_invoice_payments` ADD FOREIGN KEY (`sale_inv_id`) REFERENCES `sale_invoices` (`sale_inv_id`);

ALTER TABLE `sale_invoice_payments` ADD FOREIGN KEY (`cash_book_id`) REFERENCES `ac_cash_books` (`cash_book_id`);

ALTER TABLE `sale_invoice_payments` ADD FOREIGN KEY (`bank_book_id`) REFERENCES `ac_bank_books` (`bank_book_id`);

ALTER TABLE `sale_invoice_payments` ADD FOREIGN KEY (`note_id`) REFERENCES `notes` (`note_id`);

ALTER TABLE `sale_invoice_payments` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `sale_invoice_payments` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `purchase_returns` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `purchase_returns` ADD FOREIGN KEY (`shade_id`) REFERENCES `shades` (`shade_id`);

ALTER TABLE `purchase_returns` ADD FOREIGN KEY (`purchase_inv_id`) REFERENCES `purchase_invoices` (`purchase_inv_id`);

ALTER TABLE `purchase_returns` ADD FOREIGN KEY (`party_id`) REFERENCES `partys` (`party_id`);

ALTER TABLE `purchase_returns` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `purchase_returns` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `purchase_return_items` ADD FOREIGN KEY (`purchase_return_id`) REFERENCES `purchase_returns` (`purchase_return_id`);

ALTER TABLE `purchase_return_items` ADD FOREIGN KEY (`unit_id`) REFERENCES `units` (`unit_id`);

ALTER TABLE `sale_returns` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `sale_returns` ADD FOREIGN KEY (`shade_id`) REFERENCES `shades` (`shade_id`);

ALTER TABLE `sale_returns` ADD FOREIGN KEY (`sale_inv_id`) REFERENCES `sale_invoices` (`sale_inv_id`);

ALTER TABLE `sale_returns` ADD FOREIGN KEY (`party_id`) REFERENCES `partys` (`party_id`);

ALTER TABLE `sale_returns` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `sale_returns` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `sale_return_items` ADD FOREIGN KEY (`sale_return_id`) REFERENCES `sale_returns` (`sale_return_id`);

ALTER TABLE `sale_return_items` ADD FOREIGN KEY (`unit_id`) REFERENCES `units` (`unit_id`);

ALTER TABLE `damage_records` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `damage_records` ADD FOREIGN KEY (`shade_id`) REFERENCES `shades` (`shade_id`);

ALTER TABLE `damage_records` ADD FOREIGN KEY (`party_id`) REFERENCES `partys` (`party_id`);

ALTER TABLE `damage_records` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `damage_records` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `damage_record_items` ADD FOREIGN KEY (`damage_record_id`) REFERENCES `damage_records` (`damage_record_id`);

ALTER TABLE `damage_record_items` ADD FOREIGN KEY (`unit_id`) REFERENCES `units` (`unit_id`);

ALTER TABLE `transfer_records` ADD FOREIGN KEY (`branch_id`) REFERENCES `branchs` (`branch_id`);

ALTER TABLE `transfer_records` ADD FOREIGN KEY (`shade_id`) REFERENCES `shades` (`shade_id`);

ALTER TABLE `transfer_records` ADD FOREIGN KEY (`party_id`) REFERENCES `partys` (`party_id`);

ALTER TABLE `transfer_records` ADD FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `transfer_records` ADD FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`);

ALTER TABLE `transfer_record_items` ADD FOREIGN KEY (`transfer_record_id`) REFERENCES `transfer_records` (`transfer_record_id`);

ALTER TABLE `transfer_record_items` ADD FOREIGN KEY (`unit_id`) REFERENCES `units` (`unit_id`);
