-- Creates the invutility database for Inventory Utility on a new MySQL 8 server.
-- Generated from the live database on 2026-11-09 by: npm run db:script
-- Run it as a user that may create databases, e.g.:  mysql -u root -p < invutility-create.sql
-- Safe to run again: existing tables and rows are left as they are.

CREATE DATABASE IF NOT EXISTS `invutility` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- In case the database already existed with the server default collation
ALTER DATABASE `invutility` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `invutility`;

-- branch
CREATE TABLE IF NOT EXISTS `branch` (
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ba_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `brc_desc` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `brc_alias` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `brc_add1` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brc_add2` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brc_add3` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brc_add4` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brc_status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Y',
  `brc_link` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_update` datetime DEFAULT NULL,
  `brc_ho` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'N',
  `link_yn` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Y',
  `branch_place` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state_code` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gst_number` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`company_code`,`ba_code`),
  UNIQUE KEY `branch_brcdesc_uk` (`company_code`,`brc_desc`),
  UNIQUE KEY `branch_brcalias_uk` (`company_code`,`brc_alias`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- company
CREATE TABLE IF NOT EXISTS `company` (
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `coc_desc` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `coc_add1` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coc_add2` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coc_add3` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coc_add4` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`company_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- customer
CREATE TABLE IF NOT EXISTS `customer` (
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cu_code` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sa_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuc_desc` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cuc_alias` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cuc_add1` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuc_add2` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuc_add3` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuc_add4` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuc_pincode` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuc_mobile` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tr_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ba_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cun_creditlimit` decimal(12,2) DEFAULT '0.00',
  `avg_sales` decimal(12,2) DEFAULT NULL,
  `avg_coll` decimal(12,2) DEFAULT NULL,
  `avg_days` decimal(6,2) DEFAULT NULL,
  `outstanding` decimal(12,2) DEFAULT NULL,
  `over_due` decimal(12,2) DEFAULT NULL,
  `cuc_status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Y',
  `cud_eddate` datetime DEFAULT NULL,
  `new_cucode` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `main_cucode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `main_cucname` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_code` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuc_place` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gst_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`company_code`,`ba_code`,`cu_code`),
  UNIQUE KEY `customer_cucalias_uk` (`company_code`,`ba_code`,`cuc_alias`),
  UNIQUE KEY `customer_cucdesc_uk` (`company_code`,`ba_code`,`cuc_desc`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- driver
CREATE TABLE IF NOT EXISTS `driver` (
  `code` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL COMMENT 'user_code of the user who created the row',
  `updated_by` int DEFAULT NULL COMMENT 'user_code of the user who last changed the row',
  PRIMARY KEY (`code`),
  UNIQUE KEY `uq_driver_name` (`name`),
  UNIQUE KEY `uq_driver_short_code` (`short_code`),
  UNIQUE KEY `uq_driver_mobile` (`mobile`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- record_lock
CREATE TABLE IF NOT EXISTS `record_lock` (
  `lock_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `record_id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lock_id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_code` int DEFAULT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `locked_at` datetime NOT NULL,
  `seen_at` datetime NOT NULL,
  PRIMARY KEY (`lock_type`,`record_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- route
CREATE TABLE IF NOT EXISTS `route` (
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ro_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `roc_desc` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `roc_alias` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `se_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ba_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `roc_status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Y',
  `inp_dt_tm` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`company_code`,`ro_code`),
  UNIQUE KEY `route_rocdesc_uk` (`company_code`,`roc_desc`),
  UNIQUE KEY `route_rocalias_uk` (`company_code`,`roc_alias`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- salesdetails
CREATE TABLE IF NOT EXISTS `salesdetails` (
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ba_code` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sm_slno` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cu_code` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuc_desc` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `roc_desc` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smc_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smd_date` date DEFAULT NULL,
  `tp_code` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tpc_desc` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transporter_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `net_amount` decimal(12,2) DEFAULT NULL,
  `pack_qty` int DEFAULT NULL,
  `eway_billno` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `checked_ok` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `printed` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inp_dt_tm` datetime DEFAULT NULL,
  `is_manual` tinyint(1) NOT NULL DEFAULT '0',
  `cu_company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cu_ba_code` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `manual_by` int DEFAULT NULL,
  PRIMARY KEY (`company_code`,`ba_code`,`sm_slno`),
  KEY `idx_salesdetails_cu` (`company_code`,`ba_code`,`cu_code`),
  KEY `idx_salesdetails_smd_date` (`smd_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- salesexecutive
CREATE TABLE IF NOT EXISTS `salesexecutive` (
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `se_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sec_desc` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sec_alias` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sec_status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Y',
  `us_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `inp_dt_tm` datetime DEFAULT CURRENT_TIMESTAMP,
  `executive_type` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emc_alias` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ba_code` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`company_code`,`se_code`),
  UNIQUE KEY `salesexe_secalias_uk` (`company_code`,`sec_alias`),
  UNIQUE KEY `salesexe_secdesc_uk` (`company_code`,`sec_desc`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- sync_failed_row
CREATE TABLE IF NOT EXISTS `sync_failed_row` (
  `id` int NOT NULL AUTO_INCREMENT,
  `job` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` json NOT NULL,
  `error` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- sync_log
CREATE TABLE IF NOT EXISTS `sync_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `job` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `started_at` datetime NOT NULL,
  `finished_at` datetime DEFAULT NULL,
  `status` enum('Running','Success','Failed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Running',
  `batches` int NOT NULL DEFAULT '0',
  `row_count` int NOT NULL DEFAULT '0',
  `message` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_sync_log_job` (`job`,`started_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- sync_salesdetails_log: each bill received by a salesdetails sync run (sync_id = sync_log.id)
CREATE TABLE IF NOT EXISTS `sync_salesdetails_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `sync_id` int NOT NULL,
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ba_code` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sm_slno` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `net_amount` decimal(12,2) DEFAULT NULL,
  `pack_qty` int DEFAULT NULL,
  `received_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_sync_salesdetails_log_sync` (`sync_id`),
  KEY `ix_sync_salesdetails_log_bill` (`company_code`,`ba_code`,`sm_slno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- sys_menufile
CREATE TABLE IF NOT EXISTS `sys_menufile` (
  `menu_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `status` enum('Active','Inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`menu_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- sys_programfile
CREATE TABLE IF NOT EXISTS `sys_programfile` (
  `program_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `menu_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `route` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `status` enum('Active','Inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`program_code`),
  KEY `fk_program_menu` (`menu_code`),
  CONSTRAINT `fk_program_menu` FOREIGN KEY (`menu_code`) REFERENCES `sys_menufile` (`menu_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- sys_settings
CREATE TABLE IF NOT EXISTS `sys_settings` (
  `setting_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- sys_users
CREATE TABLE IF NOT EXISTS `sys_users` (
  `user_code` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_type` enum('Administrator','User') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'User',
  `status` enum('Active','Inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `password_set_at` datetime DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL COMMENT 'user_code of the user who created the row',
  `updated_by` int DEFAULT NULL COMMENT 'user_code of the user who last changed the row',
  PRIMARY KEY (`user_code`),
  UNIQUE KEY `uq_sys_users_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- sys_user_branches
CREATE TABLE IF NOT EXISTS `sys_user_branches` (
  `user_code` int NOT NULL,
  `company_code` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ba_code` varchar(4) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  PRIMARY KEY (`user_code`,`company_code`,`ba_code`),
  CONSTRAINT `fk_user_branches_user` FOREIGN KEY (`user_code`) REFERENCES `sys_users` (`user_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- sys_user_log
CREATE TABLE IF NOT EXISTS `sys_user_log` (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `log_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_code` int DEFAULT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `program_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `module` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `record_ref` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `details` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `ix_sys_user_log_time` (`log_time`),
  KEY `ix_sys_user_log_user` (`user_code`,`log_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- sys_user_rights
CREATE TABLE IF NOT EXISTS `sys_user_rights` (
  `user_code` int NOT NULL,
  `program_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int DEFAULT NULL COMMENT 'user_code of the user who created the row',
  `updated_by` int DEFAULT NULL COMMENT 'user_code of the user who last changed the row',
  PRIMARY KEY (`user_code`,`program_code`),
  KEY `fk_user_rights_program` (`program_code`),
  CONSTRAINT `fk_user_rights_program` FOREIGN KEY (`program_code`) REFERENCES `sys_programfile` (`program_code`),
  CONSTRAINT `fk_user_rights_user` FOREIGN KEY (`user_code`) REFERENCES `sys_users` (`user_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- territory
CREATE TABLE IF NOT EXISTS `territory` (
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tr_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `trc_desc` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `trc_alias` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `weekday` tinyint DEFAULT NULL,
  `ro_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `trc_status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Y',
  `inp_dt_tm` datetime DEFAULT NULL,
  PRIMARY KEY (`company_code`,`tr_code`),
  UNIQUE KEY `territory_trcdesc_uk` (`company_code`,`trc_desc`),
  UNIQUE KEY `territory_trcalias_uk` (`company_code`,`trc_alias`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- trip_route
CREATE TABLE IF NOT EXISTS `trip_route` (
  `code` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `weekdays` set('MON','TUE','WED','THU','FRI','SAT') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `status` enum('Active','Inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL COMMENT 'user_code of the user who created the row',
  `updated_by` int DEFAULT NULL COMMENT 'user_code of the user who last changed the row',
  PRIMARY KEY (`code`),
  UNIQUE KEY `uq_trip_route_name` (`name`),
  UNIQUE KEY `uq_trip_route_short_code` (`short_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- trip_route_branches
CREATE TABLE IF NOT EXISTS `trip_route_branches` (
  `trip_code` int NOT NULL,
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ba_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Active','Inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL COMMENT 'user_code of the user who created the row',
  `updated_by` int DEFAULT NULL COMMENT 'user_code of the user who last changed the row',
  PRIMARY KEY (`trip_code`,`company_code`,`ba_code`),
  CONSTRAINT `fk_trip_route_branches_route` FOREIGN KEY (`trip_code`) REFERENCES `trip_route` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- trip_route_customers
CREATE TABLE IF NOT EXISTS `trip_route_customers` (
  `trip_code` int NOT NULL,
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ba_code` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cu_code` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `main_sub` enum('Main','Sub') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Main',
  `sort_order` int NOT NULL,
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL COMMENT 'user_code of the user who created the row',
  `updated_by` int DEFAULT NULL COMMENT 'user_code of the user who last changed the row',
  PRIMARY KEY (`trip_code`,`company_code`,`ba_code`,`cu_code`),
  KEY `ix_trip_route_customers_order` (`trip_code`,`sort_order`),
  CONSTRAINT `fk_trip_route_customers_route` FOREIGN KEY (`trip_code`) REFERENCES `trip_route` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- trip_sheet
CREATE TABLE IF NOT EXISTS `trip_sheet` (
  `ts_code` int NOT NULL AUTO_INCREMENT,
  `tsc_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entry_date` date NOT NULL,
  `trip_code` int NOT NULL,
  `driver_code` int NOT NULL,
  `vehicle_code` int DEFAULT NULL,
  `loading_date` date DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `remarks` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Cancelled','Closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `cancelled_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `total_bills` int NOT NULL DEFAULT '0',
  `total_pack_qty` int NOT NULL DEFAULT '0',
  `driver_pin` char(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `driver_pin_from` datetime DEFAULT NULL,
  `driver_pin_till` datetime DEFAULT NULL,
  `bills_completed_at` datetime DEFAULT NULL,
  `bills_completed_by` int DEFAULT NULL,
  `inp_dt_tm` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL COMMENT 'user_code of the user who created the row',
  `updated_by` int DEFAULT NULL COMMENT 'user_code of the user who last changed the row',
  PRIMARY KEY (`ts_code`),
  UNIQUE KEY `uq_trip_sheet_no` (`tsc_no`),
  KEY `fk_trip_sheet_route` (`trip_code`),
  KEY `fk_trip_sheet_driver` (`driver_code`),
  KEY `idx_trip_sheet_vehicle` (`vehicle_code`),
  CONSTRAINT `fk_trip_sheet_driver` FOREIGN KEY (`driver_code`) REFERENCES `driver` (`code`),
  CONSTRAINT `fk_trip_sheet_route` FOREIGN KEY (`trip_code`) REFERENCES `trip_route` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- trip_sheet_branch_close
CREATE TABLE IF NOT EXISTS trip_sheet_branch_close (
  ts_code      INT        NOT NULL,
  company_code VARCHAR(3) NOT NULL,
  ba_code      CHAR(4)    NOT NULL,
  closed_at    DATETIME   NOT NULL,
  closed_by    INT        DEFAULT NULL, -- user_code
  PRIMARY KEY (ts_code, company_code, ba_code),
  CONSTRAINT fk_trip_sheet_branch_close_sheet FOREIGN KEY (ts_code) REFERENCES trip_sheet (ts_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- trip_sheet_bills
CREATE TABLE IF NOT EXISTS `trip_sheet_bills` (
  `ts_code` int NOT NULL,
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ba_code` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sm_slno` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pack_qty` int DEFAULT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  `sort_order` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL COMMENT 'user_code of the user who created the row',
  `updated_by` int DEFAULT NULL COMMENT 'user_code of the user who last changed the row',
  PRIMARY KEY (`ts_code`,`company_code`,`ba_code`,`sm_slno`),
  KEY `ix_trip_sheet_bills_bill` (`company_code`,`ba_code`,`sm_slno`),
  CONSTRAINT `fk_trip_sheet_bills_sheet` FOREIGN KEY (`ts_code`) REFERENCES `trip_sheet` (`ts_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- trip_sheet_delivery
CREATE TABLE IF NOT EXISTS `trip_sheet_delivery` (
  `ts_code` int NOT NULL,
  `company_code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ba_code` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cu_code` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `delivered_at` datetime NOT NULL,
  `driver_code` int NOT NULL,
  `method` enum('Scan','Manual') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Scan',
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `accuracy_m` int DEFAULT NULL,
  PRIMARY KEY (`ts_code`,`company_code`,`ba_code`,`cu_code`),
  CONSTRAINT `fk_trip_sheet_delivery_sheet` FOREIGN KEY (`ts_code`) REFERENCES `trip_sheet` (`ts_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- vehiclenumber
CREATE TABLE IF NOT EXISTS `vehiclenumber` (
  `code` int NOT NULL AUTO_INCREMENT,
  `number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `make` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Active','Inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL COMMENT 'user_code of the user who created the row',
  `updated_by` int DEFAULT NULL COMMENT 'user_code of the user who last changed the row',
  PRIMARY KEY (`code`),
  UNIQUE KEY `uq_vehicle_number` (`number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- view_branch_list
CREATE OR REPLACE SQL SECURITY INVOKER VIEW `view_branch_list` AS select `company`.`company_code` AS `company_code`,`branch`.`ba_code` AS `ba_code`,concat(`company`.`short_code`,' - ',`branch`.`brc_desc`) AS `company_branch`,concat(`company`.`short_code`,' - ',`branch`.`brc_alias`) AS `company_branch_code`,`company`.`coc_desc` AS `coc_desc`,`branch`.`brc_desc` AS `brc_desc` from (`branch` join `company` on((`company`.`company_code` = `branch`.`company_code`)));

-- view_customer_list
CREATE OR REPLACE SQL SECURITY INVOKER VIEW `view_customer_list` AS select `company`.`coc_desc` AS `company_name`,`branch`.`brc_desc` AS `branch_name`,concat(`company`.`short_code`,' - ',`branch`.`brc_desc`) AS `company_branch`,concat(`company`.`short_code`,' - ',`branch`.`brc_alias`) AS `company_branch_code`,`territory`.`trc_desc` AS `terriotry_name`,`territory`.`ro_code` AS `ro_code`,`route`.`roc_desc` AS `route_name`,`route`.`se_code` AS `se_code`,`salesexecutive`.`sec_desc` AS `salesexecutive_name`,`customer`.`company_code` AS `company_code`,`customer`.`cu_code` AS `cu_code`,`customer`.`sa_code` AS `sa_code`,`customer`.`cuc_desc` AS `cuc_desc`,`customer`.`cuc_alias` AS `cuc_alias`,`customer`.`cuc_add1` AS `cuc_add1`,`customer`.`cuc_add2` AS `cuc_add2`,`customer`.`cuc_add3` AS `cuc_add3`,`customer`.`cuc_add4` AS `cuc_add4`,`customer`.`cuc_pincode` AS `cuc_pincode`,`customer`.`cuc_mobile` AS `cuc_mobile`,`customer`.`tr_code` AS `tr_code`,`customer`.`ba_code` AS `ba_code`,`customer`.`cun_creditlimit` AS `cun_creditlimit`,`customer`.`avg_sales` AS `avg_sales`,`customer`.`avg_coll` AS `avg_coll`,`customer`.`avg_days` AS `avg_days`,`customer`.`outstanding` AS `outstanding`,`customer`.`over_due` AS `over_due`,`customer`.`cuc_status` AS `cuc_status`,`customer`.`cud_eddate` AS `cud_eddate`,`customer`.`new_cucode` AS `new_cucode`,`customer`.`main_cucode` AS `main_cucode`,`customer`.`main_cucname` AS `main_cucname`,`customer`.`account_code` AS `account_code`,`customer`.`cuc_place` AS `cuc_place`,`customer`.`gst_number` AS `gst_number` from (((((`customer` join `branch` on(((`branch`.`ba_code` = `customer`.`ba_code`) and (`branch`.`company_code` = `customer`.`company_code`)))) join `company` on((`company`.`company_code` = `customer`.`company_code`))) join `territory` on(((`territory`.`tr_code` = `customer`.`tr_code`) and (`territory`.`company_code` = `customer`.`company_code`)))) join `route` on(((`route`.`ro_code` = `territory`.`ro_code`) and (`territory`.`company_code` = `route`.`company_code`)))) join `salesexecutive` on(((`salesexecutive`.`se_code` = `route`.`se_code`) and (`salesexecutive`.`company_code` = `route`.`company_code`))));

-- sys_menufile rows
INSERT IGNORE INTO `sys_menufile` (`menu_code`, `name`, `sort_order`, `status`) VALUES
  ('M01', 'Master', 1, 'Active'),
  ('M02', 'Transaction', 2, 'Active'),
  ('M03', 'Administration', 3, 'Active');

-- sys_programfile rows
INSERT IGNORE INTO `sys_programfile` (`program_code`, `menu_code`, `name`, `route`, `sort_order`, `status`) VALUES
  ('P0101', 'M01', 'Vehicle', '/master/vehicle', 1, 'Active'),
  ('P0102', 'M01', 'Driver', '/master/driver', 2, 'Active'),
  ('P0103', 'M01', 'Trip Route', '/master/trip-route', 3, 'Active'),
  ('P0201', 'M02', 'Trip Route Wise Customers', '/transaction/trip-route-customers', 1, 'Active'),
  ('P0202', 'M02', 'Trip Sheet', '/transaction/trip-sheet', 2, 'Active'),
  ('P0203', 'M02', 'Trip Sheet - Bill Details', '/transaction/trip-sheet-bills', 3, 'Active'),
  ('P0204', 'M02', 'Branch Wise Bill Marking', '/transaction/branch-bill-marking', 4, 'Active'),
  ('P0301', 'M03', 'Users', '/admin/users', 1, 'Active'),
  ('P0302', 'M03', 'User Log', '/admin/user-log', 2, 'Active');

-- First administrator: sets a password at the first login
INSERT IGNORE INTO `sys_users` (`username`, `user_type`) VALUES ('admin', 'Administrator');

-- Attendance (sample): employees, face samples, punches; menu M04 with P0401-P0403
CREATE TABLE IF NOT EXISTS att_employee (
  code        INT          NOT NULL AUTO_INCREMENT,
  emp_no      VARCHAR(20)  NOT NULL,
  name        VARCHAR(100) NOT NULL,
  department  VARCHAR(100) DEFAULT NULL,
  mobile      VARCHAR(10)  DEFAULT NULL,
  status      ENUM('Active','Inactive') NOT NULL DEFAULT 'Active',
  created_by  INT          DEFAULT NULL,
  updated_by  INT          DEFAULT NULL,
  created_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (code),
  UNIQUE KEY uq_att_employee_emp_no (emp_no)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Face samples taken in Employee > Enrol Face (several per employee)
CREATE TABLE IF NOT EXISTS att_employee_face (
  id          INT       NOT NULL AUTO_INCREMENT,
  emp_code    INT       NOT NULL,
  descriptor  JSON      NOT NULL,
  created_by  INT       DEFAULT NULL,
  created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY ix_att_employee_face_emp (emp_code),
  CONSTRAINT fk_att_employee_face_emp FOREIGN KEY (emp_code) REFERENCES att_employee (code) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Each scan: In for the first of the day, then Out / In in turn. distance = how close the face matched (lower = closer)
CREATE TABLE IF NOT EXISTS att_punch (
  id          INT          NOT NULL AUTO_INCREMENT,
  emp_code    INT          NOT NULL,
  punch_at    DATETIME     NOT NULL,
  punch_type  ENUM('In','Out') NOT NULL,
  distance    DECIMAL(5,3) DEFAULT NULL,
  user_code   INT          DEFAULT NULL COMMENT 'user logged in on the kiosk',
  device      VARCHAR(100) DEFAULT NULL,
  PRIMARY KEY (id),
  KEY ix_att_punch_emp (emp_code, punch_at),
  KEY ix_att_punch_at (punch_at),
  CONSTRAINT fk_att_punch_emp FOREIGN KEY (emp_code) REFERENCES att_employee (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO sys_menufile (menu_code, name, sort_order, status) VALUES ('M04', 'Attendance', 4, 'Active');
INSERT IGNORE INTO sys_programfile (program_code, menu_code, name, route, sort_order) VALUES
  ('P0401', 'M04', 'Employee', '/attendance/employee', 1),
  ('P0402', 'M04', 'Attendance Kiosk', '/attendance/kiosk', 2),
  ('P0403', 'M04', 'Attendance Report', '/attendance/report', 3);
