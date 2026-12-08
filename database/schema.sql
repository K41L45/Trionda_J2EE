-- Trionda schema. Run in an empty demo database.

CREATE TABLE `users` (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'CUSTOMER',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `wc_match` (
  `match_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `home_team` varchar(100) NOT NULL,
  `away_team` varchar(100) NOT NULL,
  `match_date` datetime NOT NULL,
  `venue` varchar(150) NOT NULL,
  `host_city` varchar(100) NOT NULL,
  `group_name` varchar(10) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'OPEN',
  PRIMARY KEY (`match_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `ticket_category` (
  `category_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `match_id` bigint(20) NOT NULL,
  `category_name` varchar(20) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `total_quota` int(11) NOT NULL,
  `remaining_quota` int(11) NOT NULL,
  PRIMARY KEY (`category_id`),
  KEY `fk_category_match` (`match_id`),
  CONSTRAINT `fk_category_match` FOREIGN KEY (`match_id`) REFERENCES `wc_match` (`match_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `booking` (
  `booking_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `booking_code` varchar(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `category_id` bigint(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'CONFIRMED',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`booking_id`),
  UNIQUE KEY `booking_code` (`booking_code`),
  KEY `fk_booking_user` (`user_id`),
  KEY `fk_booking_category` (`category_id`),
  CONSTRAINT `fk_booking_category` FOREIGN KEY (`category_id`) REFERENCES `ticket_category` (`category_id`),
  CONSTRAINT `fk_booking_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `audit_log` (
  `log_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) DEFAULT NULL,
  `booking_id` bigint(20) DEFAULT NULL,
  `action_type` varchar(30) NOT NULL,
  `before_state` varchar(255) DEFAULT NULL,
  `after_state` varchar(255) DEFAULT NULL,
  `changed_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`log_id`),
  KEY `fk_audit_user` (`user_id`),
  KEY `fk_audit_booking` (`booking_id`),
  CONSTRAINT `fk_audit_booking` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `admin_action_log` (
  `action_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `match_id` bigint(20) DEFAULT NULL,
  `action_type` varchar(30) NOT NULL,
  `before_val` varchar(255) DEFAULT NULL,
  `after_val` varchar(255) DEFAULT NULL,
  `actioned_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`action_id`),
  KEY `fk_adminlog_user` (`user_id`),
  KEY `fk_adminlog_match` (`match_id`),
  CONSTRAINT `fk_adminlog_match` FOREIGN KEY (`match_id`) REFERENCES `wc_match` (`match_id`),
  CONSTRAINT `fk_adminlog_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
