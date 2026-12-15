-- CHIMPILER HEALTHCARE - database schema
-- Run on a new, empty database. No original user or transaction data.
SET NAMES utf8mb4;

CREATE TABLE `ai_health_keyword` (
  `health_keyword_id` int(11) NOT NULL AUTO_INCREMENT,
  `health_keyword` varchar(50) NOT NULL,
  `health_answer` varchar(1000) NOT NULL,
  `clinic_search_keyword` varchar(100) NOT NULL,
  PRIMARY KEY (`health_keyword_id`),
  UNIQUE KEY `health_keyword` (`health_keyword`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `delivery_status` (
  `delivery_status_id` int(11) NOT NULL,
  `delivery_status_name` varchar(30) NOT NULL,
  PRIMARY KEY (`delivery_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `inquiry_status` (
  `inquiry_status_id` int(11) NOT NULL,
  `inquiry_status_name` varchar(30) NOT NULL,
  PRIMARY KEY (`inquiry_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_sheet` (
  `order_sheet_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_sheet_date` datetime DEFAULT NULL,
  `order_total_price` int(11) DEFAULT NULL,
  PRIMARY KEY (`order_sheet_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `order_status` (
  `order_status_id` int(11) NOT NULL,
  `order_status_name` varchar(30) NOT NULL,
  PRIMARY KEY (`order_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `payment_status` (
  `payment_status_id` int(11) NOT NULL,
  `payment_status_name` varchar(30) NOT NULL,
  PRIMARY KEY (`payment_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `reservation_status` (
  `reservation_status_id` int(11) NOT NULL,
  `reservation_status_name` varchar(30) NOT NULL,
  PRIMARY KEY (`reservation_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `users` (
  `user_id` varchar(50) NOT NULL,
  `user_password` varchar(255) DEFAULT NULL,
  `user_name` varchar(50) DEFAULT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `user_phone` varchar(20) DEFAULT NULL,
  `user_addr` varchar(255) DEFAULT NULL,
  `user_warning_count` int(11) NOT NULL DEFAULT 0,
  `user_status` varchar(30) DEFAULT '정상',
  `user_addr_detail` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `ai_chatbot` (
  `chat_id` int(11) NOT NULL AUTO_INCREMENT,
  `chat_question` varchar(2000) DEFAULT NULL,
  `chat_answer` varchar(4000) DEFAULT NULL,
  `user_id` varchar(50) NOT NULL,
  `chat_keyword` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`chat_id`),
  KEY `fk_ai_chatbot_users` (`user_id`),
  CONSTRAINT `fk_ai_chatbot_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `ai_health` (
  `health_id` int(11) NOT NULL AUTO_INCREMENT,
  `health_weight` decimal(5,1) NOT NULL,
  `health_age` int(11) NOT NULL,
  `health_gender` varchar(10) NOT NULL,
  `health_sleep` decimal(3,1) NOT NULL,
  `health_activity` int(11) DEFAULT NULL,
  `health_result` varchar(1000) DEFAULT NULL,
  `health_keyword_id` int(11) DEFAULT NULL,
  `health_created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `user_id` varchar(50) NOT NULL,
  PRIMARY KEY (`health_id`),
  KEY `fk_ai_health_keyword` (`health_keyword_id`),
  KEY `fk_ai_health_users` (`user_id`),
  CONSTRAINT `fk_ai_health_keyword` FOREIGN KEY (`health_keyword_id`) REFERENCES `ai_health_keyword` (`health_keyword_id`),
  CONSTRAINT `fk_ai_health_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `delivery` (
  `delivery_id` int(11) NOT NULL AUTO_INCREMENT,
  `delivery_start_date` date DEFAULT NULL,
  `delivery_complete_date` date DEFAULT NULL,
  `delivery_receiver` varchar(50) DEFAULT NULL,
  `delivery_addr` varchar(255) DEFAULT NULL,
  `delivery_phone` varchar(20) DEFAULT NULL,
  `delivery_status_id` int(11) NOT NULL,
  `order_sheet_id` int(11) NOT NULL,
  PRIMARY KEY (`delivery_id`),
  KEY `fk_delivery_status` (`delivery_status_id`),
  KEY `fk_delivery_order_sheet` (`order_sheet_id`),
  CONSTRAINT `fk_delivery_order_sheet` FOREIGN KEY (`order_sheet_id`) REFERENCES `order_sheet` (`order_sheet_id`),
  CONSTRAINT `fk_delivery_status` FOREIGN KEY (`delivery_status_id`) REFERENCES `delivery_status` (`delivery_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `faq` (
  `faq_id` int(11) NOT NULL AUTO_INCREMENT,
  `faq_title` varchar(200) DEFAULT NULL,
  `faq_detail` varchar(3000) DEFAULT NULL,
  `faq_date` date DEFAULT NULL,
  `user_id` varchar(50) NOT NULL,
  PRIMARY KEY (`faq_id`),
  KEY `fk_faq_users` (`user_id`),
  CONSTRAINT `fk_faq_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `inquiry` (
  `inquiry_id` int(11) NOT NULL AUTO_INCREMENT,
  `inquiry_title` varchar(200) DEFAULT NULL,
  `inquiry_detail` varchar(3000) DEFAULT NULL,
  `inquiry_attachment` varchar(500) DEFAULT NULL,
  `inquiry_date` date DEFAULT NULL,
  `inquiry_answer` varchar(3000) DEFAULT NULL,
  `inquiry_answer_date` date DEFAULT NULL,
  `user_id` varchar(50) NOT NULL,
  `inquiry_status_id` int(11) NOT NULL,
  `inquiry_type` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`inquiry_id`),
  KEY `fk_inquiry_status` (`inquiry_status_id`),
  KEY `fk_inquiry_users` (`user_id`),
  CONSTRAINT `fk_inquiry_status` FOREIGN KEY (`inquiry_status_id`) REFERENCES `inquiry_status` (`inquiry_status_id`),
  CONSTRAINT `fk_inquiry_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `notice` (
  `notice_id` int(11) NOT NULL AUTO_INCREMENT,
  `notice_title` varchar(200) DEFAULT NULL,
  `notice_detail` varchar(3000) DEFAULT NULL,
  `notice_date` date DEFAULT NULL,
  `user_id` varchar(50) NOT NULL,
  PRIMARY KEY (`notice_id`),
  KEY `fk_notice_users` (`user_id`),
  CONSTRAINT `fk_notice_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `payment` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `payment_method` varchar(30) DEFAULT NULL,
  `payment_failure_reason` varchar(255) DEFAULT NULL,
  `payment_status_id` int(11) NOT NULL,
  `order_sheet_id` int(11) NOT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `fk_payment_status` (`payment_status_id`),
  KEY `fk_payment_order_sheet` (`order_sheet_id`),
  CONSTRAINT `fk_payment_order_sheet` FOREIGN KEY (`order_sheet_id`) REFERENCES `order_sheet` (`order_sheet_id`),
  CONSTRAINT `fk_payment_status` FOREIGN KEY (`payment_status_id`) REFERENCES `payment_status` (`payment_status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_brand` varchar(100) NOT NULL,
  `product_name` varchar(200) NOT NULL,
  `product_price` int(11) NOT NULL,
  `product_sale_stock` int(11) NOT NULL DEFAULT 0,
  `product_reservation_stock` int(11) NOT NULL DEFAULT 0,
  `product_detail` varchar(3000) DEFAULT NULL,
  `product_info` varchar(3000) DEFAULT NULL,
  `product_delivery` varchar(2000) DEFAULT NULL,
  `product_image` varchar(500) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `product_view_count` int(11) NOT NULL DEFAULT 0,
  `product_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`product_id`),
  KEY `fk_product_category` (`category_id`),
  CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `ai_health_recommendation` (
  `health_recommendation_id` int(11) NOT NULL AUTO_INCREMENT,
  `health_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `recommendation_rank` int(11) NOT NULL,
  PRIMARY KEY (`health_recommendation_id`),
  UNIQUE KEY `uk_health_recommendation_rank` (`health_id`,`recommendation_rank`),
  UNIQUE KEY `uk_health_recommendation_product` (`health_id`,`product_id`),
  KEY `fk_health_recommendation_product` (`product_id`),
  CONSTRAINT `fk_health_recommendation_health` FOREIGN KEY (`health_id`) REFERENCES `ai_health` (`health_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_health_recommendation_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `cart` (
  `cart_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_quantity` int(11) NOT NULL DEFAULT 1,
  PRIMARY KEY (`cart_id`),
  KEY `fk_cart_product` (`product_id`),
  KEY `fk_cart_users` (`user_id`),
  CONSTRAINT `fk_cart_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_cart_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) NOT NULL,
  `order_status_id` int(11) NOT NULL,
  `order_name` varchar(50) DEFAULT NULL,
  `order_addr` varchar(255) DEFAULT NULL,
  `order_phone` varchar(20) DEFAULT NULL,
  `product_id` int(11) NOT NULL,
  `order_quantity` int(11) DEFAULT 1,
  `order_sheet_id` int(11) NOT NULL,
  `order_price` int(11) NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `fk_orders_users` (`user_id`),
  KEY `fk_orders_status` (`order_status_id`),
  KEY `fk_orders_product` (`product_id`),
  KEY `fk_orders_order_sheet` (`order_sheet_id`),
  CONSTRAINT `fk_orders_order_sheet` FOREIGN KEY (`order_sheet_id`) REFERENCES `order_sheet` (`order_sheet_id`),
  CONSTRAINT `fk_orders_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_orders_status` FOREIGN KEY (`order_status_id`) REFERENCES `order_status` (`order_status_id`),
  CONSTRAINT `fk_orders_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `product_health_keyword` (
  `product_health_keyword_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `health_keyword_id` int(11) NOT NULL,
  PRIMARY KEY (`product_health_keyword_id`),
  UNIQUE KEY `uk_product_health_keyword` (`product_id`,`health_keyword_id`),
  KEY `fk_product_health_keyword_keyword` (`health_keyword_id`),
  CONSTRAINT `fk_product_health_keyword_keyword` FOREIGN KEY (`health_keyword_id`) REFERENCES `ai_health_keyword` (`health_keyword_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_product_health_keyword_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `product_qna` (
  `product_question_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_question` varchar(2000) DEFAULT NULL,
  `product_answer` varchar(2000) DEFAULT NULL,
  `product_id` int(11) NOT NULL,
  `user_id` varchar(50) NOT NULL,
  PRIMARY KEY (`product_question_id`),
  KEY `fk_product_qna_product` (`product_id`),
  KEY `fk_product_qna_users` (`user_id`),
  CONSTRAINT `fk_product_qna_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_product_qna_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `product_review` (
  `product_review_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_review` varchar(2000) DEFAULT NULL,
  `product_rating` decimal(2,1) DEFAULT NULL,
  `product_id` int(11) NOT NULL,
  `user_id` varchar(50) NOT NULL,
  PRIMARY KEY (`product_review_id`),
  KEY `fk_product_review_product` (`product_id`),
  KEY `fk_product_review_users` (`user_id`),
  CONSTRAINT `fk_product_review_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_product_review_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `reservation` (
  `reservation_id` int(11) NOT NULL AUTO_INCREMENT,
  `reservation_date` datetime DEFAULT NULL,
  `reservation_expiration` datetime DEFAULT NULL,
  `reservation_quantity` int(11) NOT NULL DEFAULT 1,
  `product_id` int(11) NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `reservation_status_id` int(11) NOT NULL,
  PRIMARY KEY (`reservation_id`),
  KEY `fk_reservation_product` (`product_id`),
  KEY `fk_reservation_status` (`reservation_status_id`),
  KEY `fk_reservation_users` (`user_id`),
  CONSTRAINT `fk_reservation_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `fk_reservation_status` FOREIGN KEY (`reservation_status_id`) REFERENCES `reservation_status` (`reservation_status_id`),
  CONSTRAINT `fk_reservation_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `review_report` (
  `report_id` int(11) NOT NULL AUTO_INCREMENT,
  `report_detail` varchar(1000) DEFAULT NULL,
  `product_review_id` int(11) NOT NULL,
  PRIMARY KEY (`report_id`),
  KEY `fk_review_report_product_review` (`product_review_id`),
  CONSTRAINT `fk_review_report_product_review` FOREIGN KEY (`product_review_id`) REFERENCES `product_review` (`product_review_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
