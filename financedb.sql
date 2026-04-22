CREATE DATABASE  IF NOT EXISTS `financedb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `financedb`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: financedb
-- ------------------------------------------------------
-- Server version	9.6.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'a5c8f489-3b95-11f1-87a4-005056c00001:1-82';

--
-- Table structure for table `account`
--

DROP TABLE IF EXISTS `account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(500) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role_id` int NOT NULL,
  `isActivity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `account_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account`
--

LOCK TABLES `account` WRITE;
/*!40000 ALTER TABLE `account` DISABLE KEYS */;
INSERT INTO `account` VALUES (1,'chivtq','$2a$10$5ouvVHbiySMw1TAOxgSgA.hPWF/JhSLgQwRm9IHQKTdK310/GQOB.','chivtq@gmail.com',2,1),(2,'oanhnk','$2a$10$5ouvVHbiySMw1TAOxgSgA.hPWF/JhSLgQwRm9IHQKTdK310/GQOB.','oanhnk@gmail.com',2,1),(3,'thaobp','$2a$10$5ouvVHbiySMw1TAOxgSgA.hPWF/JhSLgQwRm9IHQKTdK310/GQOB.','bthao2311@gmail.com',2,1),(4,'thutt','$2a$10$5ouvVHbiySMw1TAOxgSgA.hPWF/JhSLgQwRm9IHQKTdK310/GQOB.','thutt@gmail.com',2,1),(5,'thuynt','$2a$10$5ouvVHbiySMw1TAOxgSgA.hPWF/JhSLgQwRm9IHQKTdK310/GQOB.','thuynt@gmail.com',2,1),(6,'user1','$2a$10$5ouvVHbiySMw1TAOxgSgA.hPWF/JhSLgQwRm9IHQKTdK310/GQOB.','abcdef@gmail.com',1,1),(27,'Chikk','$2a$10$5ouvVHbiySMw1TAOxgSgA.hPWF/JhSLgQwRm9IHQKTdK310/GQOB.','abc@gmail.com',2,1),(28,'t','$2a$10$/DvlORQpgd.XVfrjqKcUmOnq4.E.2zxUvaTts6gF7qYbumCKWmr5K','asd@gmail.com',2,0);
/*!40000 ALTER TABLE `account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bank_cards`
--

DROP TABLE IF EXISTS `bank_cards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank_cards` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `balance` decimal(65,2) NOT NULL,
  `cardnumber` varchar(255) DEFAULT NULL,
  `description` text,
  `created_at` text NOT NULL,
  `updated_at` text NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cardnumber` (`cardnumber`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `bank_cards_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=126 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bank_cards`
--

LOCK TABLES `bank_cards` WRITE;
/*!40000 ALTER TABLE `bank_cards` DISABLE KEYS */;
INSERT INTO `bank_cards` VALUES (10,1,'MSB',10024334.00,'12345678','Ngân hàng hàng hải Việt Nam','2026-03-07 14:22:27','04/06/2026 18:08:22'),(117,2,'VietcomBank',1500000.00,'0985723525','Ngân hàng Thương mại Cổ phần Ngoại thương','18/03/2026 11:40:44','19/03/2026 23:08:12'),(119,3,'VietcomBank',14900000.00,'098572352','Ngân hàng Tây Nam Bộ','21/03/2026 01:47:26','21/03/2026 01:47:26'),(120,4,'BIDV',15220000000.00,'010010183456','Ngân hàng TMCP Đầu tư và Phát triển Việt Nam','23/03/2026 12:08:26','19/04/2026 13:45:07'),(125,5,'Momo',100000000.00,'0343003630','Nguyễn Thanh Thủy','19/04/2026 13:26:37','19/04/2026 13:53:20');
/*!40000 ALTER TABLE `bank_cards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `budgets`
--

DROP TABLE IF EXISTS `budgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `budgets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `category_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `fromdate` date NOT NULL,
  `todate` date DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `mp_budgets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `mp_budgets_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `budgets`
--

LOCK TABLES `budgets` WRITE;
/*!40000 ALTER TABLE `budgets` DISABLE KEYS */;
INSERT INTO `budgets` VALUES (13,4,58,1100000.00,'2026-04-01','0000-00-00','Tiền mua đồ dùng học tập'),(15,4,68,1500000.00,'2026-04-01','0000-00-00','Sinh hoạt hàng ngày'),(16,4,65,1000000.00,'2026-04-01','0000-00-00','Mua quần áo');
/*!40000 ALTER TABLE `budgets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `color` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `type` int NOT NULL,
  `created_at` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `updated_at` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `user_id_type_idx` (`user_id`,`type`) USING BTREE,
  CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (3,1,'Bán xe máy mua xe máy mới','Bán xe máy','#00ffff',1,'2026-03-06 16:43:54','12/03/2026 17:23:25'),(58,1,'ABCDEF','Giáo dục','#7fff00',2,'13/03/2026 16:10:09','13/03/2026 17:10:18'),(61,2,'Đi khắp mọi nơi','Đi du lịch','#ec6349',2,'19/03/2026 23:00:03','20/03/2026 01:12:21'),(62,2,'Tiền lương các tháng','Lấy lương','#6cec49',1,'19/03/2026 23:03:09','19/03/2026 23:03:09'),(65,3,'Mua quần áo mới hàng tháng','Mua quần áo','#e32323',2,'23/03/2026 11:50:12','23/03/2026 11:53:22'),(66,4,'Tụ tập bạn bè cuối tuần','Giải trí','#2330e3',2,'23/03/2026 11:54:25','23/03/2026 11:54:25'),(67,3,'Lương đi làm hàng tháng','Lương','#3fe15f',1,'23/03/2026 11:54:59','23/03/2026 11:54:59'),(68,4,'Tiền ăn uống trang trải hàng ngày','Sinh hoạt phí','#e13faf',2,'23/03/2026 11:55:54','23/03/2026 11:55:54'),(69,4,'Để dành một khoản cho bản thân','Tiết kiệm','#8bace9',1,'23/03/2026 11:57:48','25/03/2026 22:19:54'),(70,5,'Concert','Đi concert','#FFDB1A',2,'26/03/2026 14:42:43','26/03/2026 14:42:43'),(74,5,'abc','abc','#FF8589',1,'19/04/2026 13:25:53','19/04/2026 13:25:53'),(75,23,'cba','cba','#00ffff',2,'19/04/2026 13:28:23','19/04/2026 13:28:23');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forgotpassword`
--

DROP TABLE IF EXISTS `forgotpassword`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `forgotpassword` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `expiryDate` bigint DEFAULT NULL,
  `useCode` bit(1) NOT NULL,
  `verifyCode` varchar(255) DEFAULT NULL,
  `accountModel_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forgotpassword`
--

LOCK TABLES `forgotpassword` WRITE;
/*!40000 ALTER TABLE `forgotpassword` DISABLE KEYS */;
/*!40000 ALTER TABLE `forgotpassword` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `goals`
--

DROP TABLE IF EXISTS `goals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `goals` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `balance` decimal(20,2) NOT NULL,
  `amount` decimal(20,2) NOT NULL,
  `deposit` decimal(20,2) NOT NULL,
  `deadline` date NOT NULL,
  `status` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `goals_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `goals`
--

LOCK TABLES `goals` WRITE;
/*!40000 ALTER TABLE `goals` DISABLE KEYS */;
INSERT INTO `goals` VALUES (62,4,'Để dành cho bố mẹ xây nhà',30020000.00,100000000.00,4000000.00,'2026-04-06',3),(67,4,'Tiết kiệm mua máy tính mới',10000000.00,15000000.00,0.00,'2026-04-07',3),(73,23,'1',10000.00,100000.00,0.00,'2026-04-22',1);
/*!40000 ALTER TABLE `goals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `title` text,
  `content` text,
  `is_read` tinyint(1) NOT NULL,
  `created_at` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=161 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (158,4,'Mục tiêu đã hết hạn','Mục tiêu Để dành cho bố mẹ xây nhà đã hết hạn',0,'2026-04-19'),(159,4,'Mục tiêu đã hết hạn','Mục tiêu Tiết kiệm mua máy tính mới đã hết hạn',0,'2026-04-19'),(160,23,'Mục tiêu sắp hết hạn','Mục tiêu 1 của bạn sắp hết hạn. Hãy thêm tiền cho mục tiêu để hoàn thành nhé',0,'2026-04-19');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `RoleName` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=95 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'ADMIN'),(2,'USER');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `category_id` int NOT NULL,
  `card_id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `transactiondate` date NOT NULL,
  `type` int NOT NULL,
  `description` text,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `category_id` (`category_id`),
  KEY `card_id` (`card_id`),
  KEY `type_user_id_transactiondate` (`type`,`user_id`,`transactiondate`) USING BTREE,
  CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user_info` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `transactions_ibfk_3` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `transactions_ibfk_4` FOREIGN KEY (`card_id`) REFERENCES `bank_cards` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=278 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (230,1,58,10,'Mua sách',300000.00,'Nhà sách Phương Nam','2026-03-25',2,'Mua sách Văn học'),(231,1,3,10,'Bán khung xe',100000.00,'Cửa hàng sửa xe honda','2026-03-23',1,'Bán cái khung xe cũ mua khung xe mới'),(237,3,68,10,'Mua mì ăn sáng',100000.00,'Quận 9','2026-03-18',2,'Mì tôm Hảo Hảo'),(238,1,66,119,'Đi sinh nhật bạn',200000.00,'Quận 9','2026-03-21',2,'Sinh nhật bạn Trưởng'),(240,1,67,10,'Lấy lương',3000000.00,'VNPT Quận 9','2026-03-29',1,'Lương tháng 03'),(241,3,68,120,'Cafe sáng',50000.00,'Trạm cafe','2026-03-25',2,'Đi cafe với Trung'),(242,1,66,120,'test',200000.00,'abc','2026-03-25',2,'test'),(243,5,69,10,'Mẹ gửi tiền',1000000.00,'Quận 9','2026-03-25',1,'Mẹ cho tiền sài'),(245,1,68,10,'Ăn tối',25000.00,'Quán hủ tiếu','2026-03-25',2,'Ăn hủ tiếu với PA'),(246,1,68,10,'Ăn sáng',15000.00,'BCVT','2026-03-25',2,'Ăn sáng'),(247,5,68,10,'Mua hoa',150000.00,'Quận 9','2026-04-10',2,'Mua hoa tặng bạn tốt nghiệp'),(248,1,68,10,'Ăn sáng',20000.00,'Quận 9','2026-03-26',2,'Ăn bánh mì'),(249,5,68,10,'Ăn tối',30000.00,'Quận 9','2026-03-27',2,'Ăn phở bò'),(250,5,68,119,'Đổ xăng',50000.00,'Quận 9','2026-03-27',2,'Đổ xăng 24k/lit'),(251,5,69,10,'Chú Hùng cho',500000.00,'Dĩ An','2026-03-27',1,'Chú Hùng cho tiền đổ xăng'),(252,5,69,10,'Trả nợ',100000.00,'Quận 9','2026-03-27',1,'có người trả nợ'),(253,1,67,10,'Trợ cấp',500000.00,'VNPT','2026-03-27',1,'Công ty cho trợ cấp'),(254,2,69,119,'Làm thêm job ngoài',500000.00,'Quận 9','2026-03-27',1,'Làm thêm job sau giờ hành chính'),(255,2,66,119,'Đi picnic',300000.00,'Dĩ An','2026-03-28',2,'Đi cắm trại 30/03'),(256,2,69,10,'Mẹ gửi',500000.00,'Quận 9','2026-04-08',1,'Mẹ gửi tiền tiêu vặt'),(257,4,58,10,'Mua sách',200000.00,'Quận 9','2026-04-09',2,'Mua sách về IT'),(258,4,67,10,'Làm thêm',300000.00,'Quận 9','2026-04-09',1,'Làm thêm sau giờ học'),(259,4,69,10,'ABC trả nợ',100000.00,'Quận 9','2026-04-11',1,'Nợ từ tháng trước. Đã trả'),(260,4,68,10,'Mua gạo',50000.00,'Quận 9','2026-04-11',2,'Mua gạo 14k/kg'),(263,4,65,10,'mua bỉm tả',64666.00,'Sài Gòn','2026-04-25',2,'Cho con'),(264,4,67,10,'Lấy lương',2000000.00,'Quận 9','2026-04-23',1,'Lương tháng 04'),(265,4,68,10,'Mua xe máy',200000.00,'Quận 9','2026-04-23',2,'Mua xe mới'),(266,4,58,10,'Mua abc',700000.00,'Quận 9','2026-04-23',2,'abc'),(267,4,68,10,'Đóng tiền trọ',1000000.00,'Quận 9','2026-06-01',2,'Đóng tiền trọ tháng 6'),(269,4,69,120,'Tiết kiệm',500000.00,'Quận 9','2026-06-01',1,'Để dành'),(270,4,68,10,'Mua gạo',50000.00,'Quận 9','2026-06-02',2,'Mua gạo ăn'),(271,4,70,120,'Photo tài liệu',30000.00,'PTIT','2026-06-02',2,'Photo tài liệu môn HDV'),(272,3,3,10,'Mẹ cho tiền',500000.00,'Quận 9','2026-06-02',1,'Mẹ cho tiền tiêu vặt'),(274,3,67,10,'Lấy lương',1000000.00,'Quận 9','2026-06-04',1,'Lương'),(276,3,74,125,'abc',100000.00,'hả','2026-04-20',1,'gì cơ'),(277,3,75,125,'ăn bún',600000.00,'quán bún','2026-04-20',2,'bún bò huế');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_info`
--

DROP TABLE IF EXISTS `user_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_info` (
  `id` int NOT NULL AUTO_INCREMENT,
  `firstname` varchar(255) NOT NULL,
  `lastname` varchar(255) NOT NULL,
  `date` varchar(255) NOT NULL,
  `avatar` varchar(255) NOT NULL,
  `account_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique` (`account_id`),
  KEY `id` (`id`),
  CONSTRAINT `user_info_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `account` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_info`
--

LOCK TABLES `user_info` WRITE;
/*!40000 ALTER TABLE `user_info` DISABLE KEYS */;
INSERT INTO `user_info` VALUES (1,'Vũ','Thị Quỳnh Chi','03/03/2026 09:00:16','https://i.pinimg.com/736x/7e/b5/8f/7eb58f7ca1cf0dc7f1269b1ad19f9532.jpg',1),(2,'Nguyễn','Kim Oanh','03/03/2026 09:03:09','https://cdn2.fptshop.com.vn/unsafe/1920x0/filters:format(webp):quality(75)/avatar_vo_tri_a49436c5de.jpg',2),(3,'Bùi','Phương Thảo','03/03/2026 09:09:32','https://www.acfc.com.vn/acfc_wp/wp-content/uploads/2026/01/image-456-819x1024.webp',3),(4,'Tạ','Thị Thu','11/03/2026 14:10:27','https://i.pinimg.com/736x/b1/0d/55/b10d55c62befc999df1d6dd202c4f42e.jpg',4),(5,'Nguyễn','Thanh Thủy','15/03/2026 11:08:41','https://cellphones.com.vn/sforum/wp-content/uploads/2024/02/avatar-anh-meo-cute-6.jpg',5),(6,'ABC','DEF','15/03/2026 11:22:42','',6),(23,'Nguyễn Kim','Chi','19/04/2026 11:50:21','',27),(24,'t','t','19/04/2026 13:47:44','',28);
/*!40000 ALTER TABLE `user_info` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-19 14:22:57
