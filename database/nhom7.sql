-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: shop
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `banners`
--

DROP TABLE IF EXISTS `banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `banners` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `banners_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banners`
--

LOCK TABLES `banners` WRITE;
/*!40000 ALTER TABLE `banners` DISABLE KEYS */;
INSERT INTO `banners` VALUES (1,'Lorem Ipsum is','lorem-ipsum-is','/storage/photos/1/Products/Screenshot (39).png','<h2><span style=\"font-weight: bold; color: rgb(99, 99, 99);\">Up to 10%</span></h2>','active','2020-08-14 01:47:38','2025-09-17 18:57:05'),(2,'Lorem Ipsum','lorem-ipsum','/storage/photos/1/Banner/banner-07.jpg','<p>Up to 90%</p>','active','2020-08-14 01:50:23','2020-08-14 01:50:23'),(4,'Banner','banner','/storage/photos/1/Banner/banner-06.jpg','<h2><span style=\"color: rgb(156, 0, 255); font-size: 2rem; font-weight: bold;\">Up to 40%</span><br></h2><h2><span style=\"color: rgb(156, 0, 255);\"></span></h2>','active','2020-08-17 20:46:59','2020-08-17 20:46:59');
/*!40000 ALTER TABLE `banners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brands`
--

DROP TABLE IF EXISTS `brands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brands` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `brands_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brands`
--

LOCK TABLES `brands` WRITE;
/*!40000 ALTER TABLE `brands` DISABLE KEYS */;
INSERT INTO `brands` VALUES (1,'Adidas','adidas','active','2020-08-14 04:23:00','2020-08-14 04:23:00'),(2,'Nike','nike','active','2020-08-14 04:23:08','2020-08-14 04:23:08'),(3,'Kappa','kappa','active','2020-08-14 04:23:48','2020-08-14 04:23:48'),(4,'Prada','prada','active','2020-08-14 04:24:08','2020-08-14 04:24:08'),(6,'Brand','brand','active','2020-08-17 20:50:31','2020-08-17 20:50:31'),(7,'$maker','maker','active','2025-09-13 04:27:23','2025-09-13 04:27:23');
/*!40000 ALTER TABLE `brands` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carts`
--

DROP TABLE IF EXISTS `carts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `order_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `price` double(8,2) NOT NULL,
  `status` enum('new','progress','delivered','cancel') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'new',
  `quantity` int NOT NULL,
  `amount` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `carts_product_id_foreign` (`product_id`),
  KEY `carts_user_id_foreign` (`user_id`),
  KEY `carts_order_id_foreign` (`order_id`),
  CONSTRAINT `carts_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  CONSTRAINT `carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carts`
--

LOCK TABLES `carts` WRITE;
/*!40000 ALTER TABLE `carts` DISABLE KEYS */;
INSERT INTO `carts` VALUES (1,8,1,3,200.00,'new',2,400.00,'2020-08-14 07:15:45','2020-08-14 07:20:45'),(2,7,1,3,1939.03,'new',1,1999.00,'2020-08-14 07:15:59','2020-08-14 07:20:45'),(3,5,1,3,3600.00,'new',3,12000.00,'2020-08-14 07:16:12','2020-08-14 07:20:45'),(4,7,2,2,1939.03,'new',1,1939.03,'2020-08-14 22:13:51','2020-08-14 22:14:59'),(5,8,3,3,200.00,'new',1,200.00,'2020-08-15 06:39:59','2020-08-15 06:41:00'),(8,9,4,3,190.00,'new',2,380.00,'2020-08-15 07:44:53','2020-08-15 07:54:53'),(9,6,4,3,5820.00,'new',4,23280.00,'2020-08-15 07:45:29','2020-08-15 07:54:53'),(10,10,NULL,2,270.00,'new',1,270.00,'2020-08-17 21:07:33','2020-08-17 21:17:03'),(11,9,NULL,2,190.00,'new',2,380.00,'2020-08-17 21:08:35','2020-08-17 21:17:03'),(13,4,6,1,2000.00,'new',3,6000.00,'2025-09-12 22:37:46','2025-09-17 05:00:03'),(14,16,6,1,18.00,'new',1,18.00,'2025-09-17 04:58:24','2025-09-17 05:00:03');
/*!40000 ALTER TABLE `carts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `photo` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_parent` tinyint(1) NOT NULL DEFAULT '1',
  `parent_id` bigint unsigned DEFAULT NULL,
  `added_by` bigint unsigned DEFAULT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`),
  KEY `categories_parent_id_foreign` (`parent_id`),
  KEY `categories_added_by_foreign` (`added_by`),
  CONSTRAINT `categories_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Men\'s Fashion','mens-fashion',NULL,'/storage/photos/1/Category/mini-banner1.jpg',1,NULL,NULL,'active','2020-08-14 04:26:15','2020-08-14 04:26:15'),(2,'Women\'s Fashion','womens-fashion',NULL,'/storage/photos/1/Category/mini-banner2.jpg',1,NULL,NULL,'active','2020-08-14 04:26:40','2020-08-14 04:26:40'),(3,'Kid\'s','kids',NULL,'/storage/photos/1/Category/mini-banner3.jpg',1,NULL,NULL,'active','2020-08-14 04:27:10','2020-08-14 04:27:42'),(4,'T-shirt\'s','t-shirts',NULL,'/storage/photos/1/Products/Screenshot (38).png',0,1,NULL,'active','2020-08-14 04:32:14','2025-09-17 18:27:56'),(5,'Jeans pants','jeans-pants',NULL,'/storage/photos/1/Products/Screenshot (40).png',0,1,NULL,'active','2020-08-14 04:32:49','2025-09-17 18:28:23'),(6,'Sweater & Jackets','sweater-jackets',NULL,'/storage/photos/1/Category/Screenshot (43).png',0,1,NULL,'active','2020-08-14 04:33:37','2025-09-17 04:51:01'),(13,'Glasses','glasses','&nbsp;Mắt kính của anh wrxdie á&nbsp;','/storage/photos/1/Category/Screenshot (5).png',1,NULL,NULL,'active','2025-09-17 04:26:41','2025-09-17 04:30:25'),(14,'Unisex','unisex',NULL,NULL,1,NULL,NULL,'active','2025-10-01 20:07:38','2025-10-01 20:07:38');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupons`
--

DROP TABLE IF EXISTS `coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coupons` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('fixed','percent') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fixed',
  `value` decimal(20,2) NOT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `coupons_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupons`
--

LOCK TABLES `coupons` WRITE;
/*!40000 ALTER TABLE `coupons` DISABLE KEYS */;
INSERT INTO `coupons` VALUES (1,'abc123','fixed',300.00,'active',NULL,NULL),(2,'111111','percent',10.00,'active',NULL,NULL),(5,'abcd','fixed',250.00,'active','2020-08-17 20:54:58','2020-08-17 20:54:58'),(6,'2222','percent',25.00,'active','2025-09-13 04:38:43','2025-09-13 04:38:43');
/*!40000 ALTER TABLE `coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,'Prajwal Rai','About price','prajwal.iar@gmail.com',NULL,'9807009999','Hello sir i am from kathmandu nepal.','2020-08-14 08:25:46','2020-08-14 08:00:01','2020-08-14 08:25:46'),(2,'Prajwal Rai','About Price','prajwal.iar@gmail.com',NULL,'9800099000','Hello i am Prajwal Rai','2020-08-18 03:04:15','2020-08-15 07:52:39','2020-08-18 03:04:16'),(3,'Prajwal Rai','lorem ipsum','prajwal.iar@gmail.com',NULL,'1200990009','hello sir sdfdfd dfdjf ;dfjd fd ldkfd','2025-09-13 04:16:34','2020-08-17 21:15:12','2025-09-13 04:16:34'),(4,'Huỳnh Lâm Gia Linh','aaaaaa','gialinh.29032004@gmail.com',NULL,'0966276904','You giao chậm quá à :(((',NULL,'2025-09-17 19:16:10','2025-09-17 19:16:10'),(5,'Huỳnh Lâm Gia Linh','aaaaaa','gialinh.29032004@gmail.com',NULL,'0966276904','You giao chậm quá à :(((',NULL,'2025-09-17 19:16:13','2025-09-17 19:16:13');
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2014_10_12_100000_create_password_resets_table',1),(3,'2019_08_19_000000_create_failed_jobs_table',1),(4,'2020_07_10_021010_create_brands_table',1),(5,'2020_07_10_025334_create_banners_table',1),(6,'2020_07_10_112147_create_categories_table',1),(7,'2020_07_11_063857_create_products_table',1),(8,'2020_07_12_073132_create_post_categories_table',1),(9,'2020_07_12_073701_create_post_tags_table',1),(10,'2020_07_12_083638_create_posts_table',1),(11,'2020_07_13_151329_create_messages_table',1),(12,'2020_07_14_023748_create_shippings_table',1),(13,'2020_07_15_054356_create_orders_table',1),(14,'2020_07_15_102626_create_carts_table',1),(15,'2020_07_16_041623_create_notifications_table',1),(16,'2020_07_16_053240_create_coupons_table',1),(17,'2020_07_23_143757_create_wishlists_table',1),(18,'2020_07_24_074930_create_product_reviews_table',1),(19,'2020_07_24_131727_create_post_comments_table',1),(20,'2020_08_01_143408_create_settings_table',1),(21,'2019_12_14_000001_create_personal_access_tokens_table',2),(22,'2023_06_21_164432_create_jobs_table',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint unsigned NOT NULL,
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES ('2145a8e3-687d-444a-8873-b3b2fb77a342','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New Comment created\",\"actionURL\":\"http:\\/\\/e-shop.loc\\/blog-detail\\/where-can-i-get-some\",\"fas\":\"fas fa-comment\"}',NULL,'2020-08-15 07:31:21','2020-08-15 07:31:21'),('3af39f84-cab4-4152-9202-d448435c67de','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New order created\",\"actionURL\":\"http:\\/\\/localhost:8000\\/admin\\/order\\/4\",\"fas\":\"fa-file-alt\"}',NULL,'2020-08-15 07:54:52','2020-08-15 07:54:52'),('4a0afdb0-71ad-4ce6-bc70-c92ef491a525','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New Comment created\",\"actionURL\":\"http:\\/\\/localhost:8000\\/blog-detail\\/the-standard-lorem-ipsum-passage-used-since-the-1500s\",\"fas\":\"fas fa-comment\"}','2025-09-13 04:16:47','2020-08-17 21:13:51','2025-09-13 04:16:47'),('540ca3e9-0ff9-4e2e-9db3-6b5abc823422','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New Comment created\",\"actionURL\":\"http:\\/\\/e-shop.loc\\/blog-detail\\/where-can-i-get-some\",\"fas\":\"fas fa-comment\"}','2020-08-15 07:30:44','2020-08-14 07:12:28','2020-08-15 07:30:44'),('5da09dd1-3ffc-43b0-aba2-a4260ba4cc76','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New Comment created\",\"actionURL\":\"http:\\/\\/localhost:8000\\/blog-detail\\/the-standard-lorem-ipsum-passage\",\"fas\":\"fas fa-comment\"}',NULL,'2020-08-15 07:51:02','2020-08-15 07:51:02'),('5e91e603-024e-45c5-b22f-36931fef0d90','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New Product Rating!\",\"actionURL\":\"http:\\/\\/localhost:8000\\/product-detail\\/white-sports-casual-t\",\"fas\":\"fa-star\"}',NULL,'2020-08-15 07:44:07','2020-08-15 07:44:07'),('73a3b51a-416a-4e7d-8ca2-53b216d9ad8e','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New Comment created\",\"actionURL\":\"http:\\/\\/e-shop.loc\\/blog-detail\\/where-can-i-get-some\",\"fas\":\"fas fa-comment\"}',NULL,'2020-08-14 07:11:03','2020-08-14 07:11:03'),('8605db5d-1462-496e-8b5f-8b923d88912c','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New order created\",\"actionURL\":\"http:\\/\\/e-shop.loc\\/admin\\/order\\/1\",\"fas\":\"fa-file-alt\"}',NULL,'2020-08-14 07:20:44','2020-08-14 07:20:44'),('a6ec5643-748c-4128-92e2-9a9f293f53b5','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New order created\",\"actionURL\":\"http:\\/\\/localhost:8000\\/admin\\/order\\/5\",\"fas\":\"fa-file-alt\"}','2025-09-12 23:00:17','2020-08-17 21:17:03','2025-09-12 23:00:17'),('b186a883-42f2-4a05-8fc5-f0d3e10309ff','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New order created\",\"actionURL\":\"http:\\/\\/e-shop.loc\\/admin\\/order\\/2\",\"fas\":\"fa-file-alt\"}','2020-08-15 04:17:24','2020-08-14 22:14:55','2020-08-15 04:17:24'),('d2fd7c33-b0fe-47d6-8bc6-f377d404080d','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New Comment created\",\"actionURL\":\"http:\\/\\/e-shop.loc\\/blog-detail\\/where-can-i-get-some\",\"fas\":\"fas fa-comment\"}',NULL,'2020-08-14 07:08:50','2020-08-14 07:08:50'),('dc28c23a-b9ea-492e-b8dc-2afc58f96e9a','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New order created\",\"actionURL\":\"http:\\/\\/localhost\\/Complete-Ecommerce-in-laravel-10-master\\/public\\/index.php\\/admin\\/order\\/6\",\"fas\":\"fa-file-alt\"}',NULL,'2025-09-17 05:00:02','2025-09-17 05:00:02'),('dff78b90-85c8-42ee-a5b1-de8ad0b21be4','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New order created\",\"actionURL\":\"http:\\/\\/e-shop.loc\\/admin\\/order\\/3\",\"fas\":\"fa-file-alt\"}',NULL,'2020-08-15 06:40:54','2020-08-15 06:40:54'),('e28b0a73-4819-4016-b915-0e525d4148f5','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New Product Rating!\",\"actionURL\":\"http:\\/\\/localhost:8000\\/product-detail\\/lorem-ipsum-is-simply\",\"fas\":\"fa-star\"}',NULL,'2020-08-17 21:08:16','2020-08-17 21:08:16'),('ffffa177-c54e-4dfe-ba43-27c466ff1f4b','App\\Notifications\\StatusNotification','App\\User',1,'{\"title\":\"New Comment created\",\"actionURL\":\"http:\\/\\/localhost:8000\\/blog-detail\\/the-standard-lorem-ipsum-passage-used-since-the-1500s\",\"fas\":\"fas fa-comment\"}',NULL,'2020-08-17 21:13:29','2020-08-17 21:13:29');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_number` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `sub_total` double(8,2) NOT NULL,
  `shipping_id` bigint unsigned DEFAULT NULL,
  `coupon` double(8,2) DEFAULT NULL,
  `total_amount` double(8,2) NOT NULL,
  `quantity` int NOT NULL,
  `payment_method` enum('cod','paypal') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cod',
  `payment_status` enum('paid','unpaid') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `status` enum('new','process','delivered','cancel') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'new',
  `first_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `post_code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_order_number_unique` (`order_number`),
  KEY `orders_user_id_foreign` (`user_id`),
  KEY `orders_shipping_id_foreign` (`shipping_id`),
  CONSTRAINT `orders_shipping_id_foreign` FOREIGN KEY (`shipping_id`) REFERENCES `shippings` (`id`) ON DELETE SET NULL,
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'ORD-PMIQF5MYPK',3,14399.00,1,573.90,13925.10,6,'cod','unpaid','delivered','Prajwal','Rai','prajwal.iar@gmail.com','9800887778','NP','44600','Koteshwor','Kathmandu','2020-08-14 07:20:44','2020-08-14 09:37:37'),(2,'ORD-YFF8BF0YBK',2,1939.03,1,NULL,2039.03,1,'cod','unpaid','delivered','Sandhya','Rai','user@gmail.com','90000000990','NP',NULL,'Lalitpur',NULL,'2020-08-14 22:14:49','2020-08-14 22:15:19'),(3,'ORD-1CKWRWTTIK',3,200.00,1,NULL,300.00,1,'paypal','paid','process','Prajwal','Rai','prajwal.iar@gmail.com','9807009999','NP','44600','Kathmandu','Kadaghari','2020-08-15 06:40:49','2020-08-17 20:52:40'),(4,'ORD-HVO0KX0YHW',3,23660.00,3,150.00,23910.00,6,'paypal','paid','new','Prajwal','Rai','prajwal.iar@gmail.com','9800098878','NP','44600','Pokhara',NULL,'2020-08-15 07:54:52','2020-08-15 07:54:52'),(6,'ORD-QHQLHSM9CQ',1,6018.00,NULL,NULL,6018.00,4,'cod','unpaid','new','Tàu Hủ Bánh Lọt aka Gia Linh','Linh','gialinh.29032004@gmail.com','0966276904','VN','13343545','Le Trong Tan','Long Annnn','2025-09-17 05:00:00','2025-09-17 05:00:00');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_categories`
--

DROP TABLE IF EXISTS `post_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `post_categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_categories`
--

LOCK TABLES `post_categories` WRITE;
/*!40000 ALTER TABLE `post_categories` DISABLE KEYS */;
INSERT INTO `post_categories` VALUES (1,'Travel','contrary','active','2020-08-14 01:51:03','2020-08-14 01:51:39'),(2,'Electronics','richard','active','2020-08-14 01:51:22','2020-08-14 01:52:00'),(3,'Cloths','cloths','active','2020-08-14 01:52:22','2020-08-14 01:52:22'),(4,'enjoy','enjoy','active','2020-08-14 03:16:10','2020-08-14 03:16:10'),(5,'Post Category','post-category','active','2020-08-15 06:59:04','2020-08-15 06:59:04');
/*!40000 ALTER TABLE `post_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_comments`
--

DROP TABLE IF EXISTS `post_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_comments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `post_id` bigint unsigned DEFAULT NULL,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `replied_comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `parent_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `post_comments_user_id_foreign` (`user_id`),
  KEY `post_comments_post_id_foreign` (`post_id`),
  CONSTRAINT `post_comments_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `post_comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_comments`
--

LOCK TABLES `post_comments` WRITE;
/*!40000 ALTER TABLE `post_comments` DISABLE KEYS */;
INSERT INTO `post_comments` VALUES (1,1,2,'Testing comment edited','active',NULL,NULL,'2020-08-14 07:08:42','2020-08-15 06:59:58'),(2,3,2,'testing 2','active',NULL,1,'2020-08-14 07:11:03','2020-08-14 07:11:03'),(3,2,2,'That\'s cool','active',NULL,2,'2020-08-14 07:12:27','2020-08-14 07:12:27'),(4,1,2,'nice','active',NULL,NULL,'2020-08-15 07:31:19','2020-08-15 07:31:19'),(5,3,5,'nice blog','active',NULL,NULL,'2020-08-15 07:51:01','2020-08-15 07:51:01'),(6,2,3,'nice','active',NULL,NULL,'2020-08-17 21:13:29','2020-08-17 21:13:29'),(7,2,3,'really','active',NULL,6,'2020-08-17 21:13:51','2020-08-17 21:13:51');
/*!40000 ALTER TABLE `post_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_tags`
--

DROP TABLE IF EXISTS `post_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_tags` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `post_tags_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_tags`
--

LOCK TABLES `post_tags` WRITE;
/*!40000 ALTER TABLE `post_tags` DISABLE KEYS */;
INSERT INTO `post_tags` VALUES (1,'Enjoy','enjoy','active','2020-08-14 01:53:52','2020-08-14 01:53:52'),(2,'2020','2020','active','2020-08-14 01:54:09','2020-08-14 01:54:09'),(3,'Visit nepal 2020','visit-nepal-2020','active','2020-08-14 01:54:33','2020-08-14 01:54:33'),(4,'Tag','tag','active','2025-08-15 06:59:31','2020-08-15 06:59:31'),(5,'EcEc','ecec','active','2025-09-13 04:37:24','2025-09-13 04:37:24');
/*!40000 ALTER TABLE `post_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `quote` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `photo` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tags` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `post_cat_id` bigint unsigned DEFAULT NULL,
  `post_tag_id` bigint unsigned DEFAULT NULL,
  `added_by` bigint unsigned DEFAULT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `posts_slug_unique` (`slug`),
  KEY `posts_post_cat_id_foreign` (`post_cat_id`),
  KEY `posts_post_tag_id_foreign` (`post_tag_id`),
  KEY `posts_added_by_foreign` (`added_by`),
  CONSTRAINT `posts_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `posts_post_cat_id_foreign` FOREIGN KEY (`post_cat_id`) REFERENCES `post_categories` (`id`) ON DELETE SET NULL,
  CONSTRAINT `posts_post_tag_id_foreign` FOREIGN KEY (`post_tag_id`) REFERENCES `post_tags` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (1,'Where does it come from?','where-does-it-come-from','<h2 style=\"font-family:DauphinPlain; font-size:24px; line-height:28px;\"></h2><p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">Contrary to popular belief, this text is not random. It is used as sample content for layout design to help visualize structure before real content is added.</p>','<h2 style=\"font-family:DauphinPlain; font-size:24px; line-height:28px;\">What is placeholder text?</h2><p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">Placeholder text is widely used in publishing and web design to simulate real content. It helps visualize typography and layout without distraction.</p>','<p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">Here is a brief example of placeholder content for reference.</p>','/storage/photos/1/Blog/blog1.jpg','2020, Visit Nepal 2020',1,NULL,2,'active','2020-08-14 01:55:55','2020-08-14 04:29:56'),(2,'Where can I get some?','where-can-i-get-some','<h2 style=\"font-family:DauphinPlain; font-size:24px; line-height:28px;\"></h2><p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">Readable content attracts attention. Designers and developers use sample text to preview page structure and balance, giving a sense of how final content will look.</p>','<h2 style=\"font-family:DauphinPlain; font-size:24px; line-height:28px;\">Why do we use it?</h2><p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">Sample text helps designers test layout and spacing before actual content is added. It ensures visual consistency and readability across devices.</p>',NULL,'/storage/photos/1/Blog/blog2.jpg','Enjoy',2,NULL,1,'active','2020-08-14 01:58:52','2020-08-14 07:08:14'),(3,'The standard sample passage used in publishing','the-standard-lorem-ipsum-passage-used-since-the-1500s','<h2 style=\"font-family:DauphinPlain; font-size:24px; line-height:28px;\"></h2><p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">This is an example of a standard placeholder passage. It demonstrates how sample text can be formatted for testing design or typography without focusing on real meaning.</p>','<h2 style=\"font-family:DauphinPlain; font-size:24px; line-height:28px;\">Example Translation</h2><p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">This paragraph shows how placeholder content is styled and structured to simulate real articles during development.</p>',NULL,'/storage/photos/1/Blog/blog3.jpg','',3,NULL,3,'active','2020-08-14 02:59:33','2020-08-14 04:29:44'),(5,'Sample Passage Example','the-standard-lorem-ipsum-passage','<h2 style=\"font-family:DauphinPlain; font-size:24px; line-height:28px;\"></h2><p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">This section contains sample text for layout preview. It helps designers visualize spacing and alignment before publishing real content.</p>','<h2 style=\"font-family:DauphinPlain; font-size:24px; line-height:28px;\">Sample Content Block</h2><p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">This block is used for testing how content appears on screen before actual articles are written. It ensures spacing and alignment look correct.</p>','<p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">Example paragraph for demonstration only.</p>','/storage/photos/1/Blog/blog2.jpg','Enjoy, 2020, Visit Nepal 2020',1,NULL,1,'active','2020-08-15 06:58:45','2020-08-15 06:58:45'),(6,'Sample Demo Article','lorem-ipsum-is-simply','<h2 style=\"font-family:DauphinPlain; font-size:24px; line-height:28px;\"></h2><p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">Sample text is commonly used as a placeholder in design templates. It helps developers and designers visualize content flow and structure.</p>','<h2 style=\"font-family:DauphinPlain; font-size:24px; line-height:28px;\">What is sample content?</h2><p style=\"text-align:justify; font-family:Open Sans, Arial, sans-serif; font-size:13px;\">It’s demonstration text used to fill space during development or design stages, showing how final content will appear once added.</p>',NULL,'/storage/photos/1/Blog/blog3.jpg','Enjoy, 2020',2,NULL,1,'active','2020-08-17 20:54:19','2020-08-17 20:54:19');
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_reviews`
--

DROP TABLE IF EXISTS `product_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_reviews` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `product_id` bigint unsigned DEFAULT NULL,
  `rate` tinyint NOT NULL DEFAULT '0',
  `review` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_reviews_user_id_foreign` (`user_id`),
  KEY `product_reviews_product_id_foreign` (`product_id`),
  CONSTRAINT `product_reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  CONSTRAINT `product_reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_reviews`
--

LOCK TABLES `product_reviews` WRITE;
/*!40000 ALTER TABLE `product_reviews` DISABLE KEYS */;
INSERT INTO `product_reviews` VALUES (1,3,2,5,'nice product','active','2020-08-15 07:44:05','2020-08-15 07:44:05'),(2,2,9,5,'nice','active','2020-08-17 21:08:14','2020-08-17 21:18:31');
/*!40000 ALTER TABLE `product_reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int NOT NULL DEFAULT '1',
  `size` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'M',
  `condition` enum('default','new','hot') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `price` double(8,2) NOT NULL,
  `discount` double(8,2) NOT NULL,
  `is_featured` tinyint(1) NOT NULL,
  `cat_id` bigint unsigned DEFAULT NULL,
  `child_cat_id` bigint unsigned DEFAULT NULL,
  `brand_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_slug_unique` (`slug`),
  KEY `products_brand_id_foreign` (`brand_id`),
  KEY `products_cat_id_foreign` (`cat_id`),
  KEY `products_child_cat_id_foreign` (`child_cat_id`),
  CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL,
  CONSTRAINT `products_cat_id_foreign` FOREIGN KEY (`cat_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  CONSTRAINT `products_child_cat_id_foreign` FOREIGN KEY (`child_cat_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Áo thun nam Basic trắng','ao-thun-nam-basic-trang','<p>Áo thun nam cotton thoáng mát</p>','<p>Áo thun nam Basic trắng 100% cotton, phù hợp mặc hằng ngày.</p>','/storage/photos/1/Products/ao_thun_nam_mautrang.jpg',20,'M,L,XL','new','active',15.00,5.00,1,1,NULL,1,'2025-09-25 13:27:33','2025-10-21 18:57:04'),(2,'Áo sơ mi nam caro xanh','ao-so-mi-nam-caro-xanh','<p>Áo sơ mi caro lịch lãm</p>','<p>Áo sơ mi nam caro xanh, form regular fit, dễ phối đồ.</p>','/storage/photos/1/Products/ao_somi_caro_xanh.jpg',15,'M,L,XL','new','active',20.00,5.00,0,1,NULL,2,'2025-09-25 13:27:33','2025-10-21 18:56:50'),(3,'Áo polo nam đen trơn','ao-polo-nam-den-tron','<p>Áo polo nam cổ bẻ</p>','<p>Áo polo đen trơn chất liệu cá sấu cao cấp.</p>','/storage/photos/1/Products/ao_polo_nam_den.jpg',18,'L,XL','hot','active',20.00,8.00,1,1,NULL,3,'2025-09-25 13:27:33','2025-10-21 18:56:37'),(4,'Quần jeans slim fit xanh','quan-jeans-slim-fit-xanh','<p>Quần jeans slim fit</p>','<p>Quần jeans xanh đậm ôm dáng, dễ phối giày sneaker.</p>','/storage/photos/1/Products/quan_xanhhslim.jpg',25,'','default','active',15.00,5.00,0,1,NULL,4,'2025-09-25 13:27:33','2025-10-21 18:56:28'),(5,'Quần tây nam đen','quan-tay-nam-den','<p>Quần tây nam công sở</p>','<p>Quần tây nam đen lịch sự, phù hợp môi trường văn phòng.</p>','/storage/photos/1/Products/quan_tay_nam_den.jpg',12,'','new','active',20.00,5.00,0,1,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:56:17'),(6,'Áo hoodie unisex xám','ao-hoodie-unisex-xam','<p>Áo hoodie nỉ ấm áp</p>','<p>Áo hoodie unisex xám có mũ, phong cách trẻ trung.</p>','/storage/photos/1/Products/ao_hoodie_xam_unisex.jpg',30,'M,L,XL','hot','active',20.00,5.00,1,1,NULL,6,'2025-09-25 13:27:33','2025-10-21 18:56:05'),(7,'Áo khoác bomber đen','ao-khoac-bomber-den','<p>Áo khoác bomber cá tính</p>','<p>Áo khoác bomber đen chất liệu dù, chống gió hiệu quả.</p>','/storage/photos/1/Products/ao_khoac_bomber_den.jpg',10,'M,L,XL','default','active',20.00,5.00,0,1,NULL,7,'2025-09-25 13:27:33','2025-10-21 18:55:53'),(8,'Áo khoác jean xanh','ao-khoac-jean-xanh','<p>Áo khoác jean năng động</p>','<p>Áo khoác jean xanh basic, phù hợp đi học đi chơi.</p>','/storage/photos/1/Products/ao_khoac_jean_xanh.jpg',14,'M,L','new','active',20.00,5.00,0,1,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:55:40'),(9,'Quần short kaki be','quan-short-kaki-be','<p>Quần short kaki mùa hè</p>','<p>Quần short kaki be thoáng mát, phù hợp đi dạo phố.</p>','/storage/photos/1/Products/quan_short_kaki_be.jpg',22,'M,L,XL','new','active',22.00,8.00,0,1,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:55:29'),(10,'Quần jogger đen unisex','quan-jogger-den-unisex','<p>Quần jogger thể thao</p>','<p>Quần jogger đen unisex chất thun co giãn, thoải mái vận động.</p>','/storage/photos/1/Products/quan_jogger_den_unisex.jpg',28,'M,L,XL','hot','active',21.00,5.00,1,1,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:55:15'),(11,'Áo blazer công sở xám','ao-blazer-cong-so-xam','<p>Áo blazer công sở</p>','<p>Áo blazer xám, phong cách thanh lịch.</p>','/storage/photos/1/Products/11f4f-image1xxl.jpg',8,'M,L','default','active',20.00,5.00,0,1,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:54:58'),(12,'Áo len cổ lọ đen','ao-len-co-lo-den','<p>Áo len mùa đông</p>','<p>Áo len cổ lọ đen giữ ấm tốt, phù hợp trời lạnh.</p>','/storage/photos/1/Products/ao_len_co_lo_den.jpg',16,'M,L','new','active',15.00,10.00,0,1,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:54:38'),(13,'Váy hoa nữ vintage','vay-hoa-nu-vintage','<p>Váy hoa phong cách vintage</p>','<p>Thiết kế nhẹ nhàng, tôn dáng, phù hợp đi chơi.</p>','/storage/photos/1/Products/vay_hoa_nu_vintage.jpg',20,'S,M,L','new','active',20.00,5.00,1,2,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:53:34'),(14,'Đầm maxi trắng dự tiệc','dam-maxi-trang-du-tiec','<p>Đầm maxi sang trọng</p>','<p>Đầm maxi trắng thướt tha, phù hợp dự tiệc.</p>','/storage/photos/1/Products/Screenshot (20).png',12,'S,M,L','hot','active',20.00,5.00,1,2,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:52:31'),(15,'Áo crop top nữ đen','ao-crop-top-nu-den','<p>Áo crop top cá tính</p>','<p>Áo crop top nữ màu đen, trẻ trung năng động.</p>','/storage/photos/1/Products/ao_croptop_nu_den.jpg',20,'S,M,L','new','active',20.00,5.00,0,2,NULL,NULL,'2025-09-25 13:27:33','2025-10-03 05:33:47'),(16,'Chân váy chữ A caro','chan-vay-chu-a-caro','<p>Chân váy chữ A nữ tính</p>','<p>Chân váy caro dáng ngắn, dễ phối áo sơ mi.</p>','/storage/photos/1/Products/ChanvaychuAcaro.jpg',14,'S,M,L','new','active',20.00,7.00,0,2,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:52:00'),(17,'Áo khoác cardigan len','ao-khoac-cardigan-len','<p>Áo cardigan nữ</p>','<p>Áo cardigan len mềm mại, giữ ấm mùa đông.</p>','/storage/photos/1/Products/aocardigannu.jpg',10,'M,L','default','active',20.00,5.00,0,2,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:51:30'),(18,'Giày sneaker trắng unisex','giay-sneaker-trang-unisex','<p>Giày sneaker basic</p>','<p>Giày sneaker trắng dễ phối đồ, phong cách trẻ trung.</p>','/storage/photos/1/Products/Giaysneakertrangunisex.jpg',25,'','hot','active',20.00,5.00,1,14,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:50:48'),(19,'Giày cao gót 7cm','giay-cao-got-7cm','<p>Giày cao gót nữ</p>','<p>Giày cao gót 7cm màu nude, thanh lịch và dễ phối đồ.</p>','/storage/photos/1/Products/giaycaogot.jpg',12,'','new','active',15.00,3.00,0,2,NULL,4,'2025-09-25 13:27:33','2025-10-21 18:50:16'),(20,'Dép sandal unisex','dep-sandal-unisex','<p>Dép sandal thoáng mát</p>','<p>Dép sandal unisex chất liệu nhẹ, dễ mang mùa hè.</p>','/storage/photos/1/Products/Depsandalunisex.jpg',30,'','default','active',9.00,0.00,0,3,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:49:00'),(21,'Áo sơ mi nữ','ao-thun-nu-tay-lo-hong','<p>Áo sơ mi nữ basic</p>','<p>Áo sơ mi màu đen, trẻ trung năng động.</p>','/storage/photos/1/Products/9002f-pwt003t.jpg',20,'S,M,L','new','active',15.00,7.00,1,2,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:47:58'),(22,'Áo sơ mi trắng nữ','ao-so-mi-trang-nu','<p>Áo sơ mi nữ công sở</p>','<p>Áo sơ mi trắng form slim fit, thanh lịch, dễ phối đồ.</p>','/storage/photos/1/Products/0bc05-pwt000a.jpg',15,'S,M,L','new','active',15.00,2.00,0,2,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:47:15'),(23,'Set đồ thể thao unisex','set-do-the-thao-unisex','<p>Set thể thao 2 món</p>','<p>Bộ đồ thể thao unisex chất cotton thoáng mát.</p>','/storage/photos/1/Products/set_do_thethao_unisex.jpg',18,'M,L,XL','hot','active',21.00,5.00,1,14,NULL,1,'2025-09-25 13:27:33','2025-10-21 18:46:47'),(24,'Áo khoác dù chống nắng','ao-khoac-du-chong-nang','<p>Áo khoác dù mỏng nhẹ</p>','<p>Áo khoác dù chống nắng, phù hợp đi ngoài trời.</p>','/storage/photos/1/Products/1a69c-image3xxl-4-.jpg',22,'M,L,XL','default','active',15.00,5.00,0,1,6,3,'2025-09-25 13:27:33','2025-10-01 19:46:56'),(25,'Áo vest nam đen','ao-vest-nam-den','<p>Áo vest nam công sở</p>','<p>Áo vest nam màu đen, form chuẩn, sang trọng.</p>','/storage/photos/1/Products/3a815-pmo002a.jpg',10,'M,L,XL','default','active',25.99,5.00,1,1,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:45:41'),(26,'Kính râm unisex đen','kinh-ram-unisex-den','<p>Kính râm thời trang</p>','<p>Kính râm unisex đen, chống UV400, phong cách hiện đại.</p>','/storage/photos/1/Products/kinhden.jpg',20,'','default','active',20.00,5.00,1,13,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:45:05'),(27,'Kính cận gọng tròn','kinh-can-gong-tron','<p>Kính cận thời trang</p>','<p>Kính gọng tròn hợp thời trang, nhẹ và bền.</p>','/storage/photos/1/Products/Screenshot (5).png',18,'','new','active',20.00,5.00,0,13,NULL,NULL,'2025-09-25 13:27:33','2025-10-21 18:44:32'),(28,'Áo thun đen tay dài 68','ao-thun-den-tay-dai-68','<p>Áo thun đen tay dài 68</p>','<p>Vải 100% cotton<br>Chất lượng cao&nbsp;</p>','/storage/photos/1/Products/ao_den_tay_dai_78 - Copy.jpg',20,'S,M,L,XL','hot','active',20.00,10.00,1,1,6,7,'2025-10-01 19:18:25','2025-10-01 19:18:25'),(29,'Đồ trẻ em','do-tre-em','<p>Đồ cho trẻ em</p>','<p>Đồ trẻ em chất lượng cao</p>','/storage/photos/1/Products/Screenshot (35).png',10,'S,M,L','new','active',15.00,5.00,1,3,NULL,4,'2025-10-01 20:25:20','2025-10-21 18:43:58'),(30,'Áo hoodie nam màu xám','ao-hoodie-nam-mau-xam','<p>Áo hoodie nam màu xám</p>','<p>Áo hoodie nam màu xám<br>Phù hợp cho phái nam&nbsp;<br>Chất vải thoáng mát, 100 % cotton<br>Sản xuất và phân phối tại Việt Nam</p>','/storage/photos/1/Products/ahoodinam.jpg',20,'M,L,XL','hot','active',15.00,5.00,1,1,NULL,1,'2025-10-08 00:05:42','2025-10-08 00:05:42'),(31,'Áo ba lỗ màu đen cho nam','ao-ba-lo-mau-den-cho-nam','<p>Áo ba lỗ mầu đen cho nam</p>','<p>Áo ba lỗ màu đen<br>Thoáng mát<br>100% vải cotton<br>Phù hợp mặc ở nhà, đi tập gym, phối đồ thời trang&nbsp;</p>','/storage/photos/1/Products/aobalonam.jpg',20,'M,L,XL','new','active',10.00,3.00,1,1,NULL,NULL,'2025-10-08 00:09:38','2025-10-08 00:09:38'),(32,'Áo bomber màu nâu','ao-bomber-mau-nau','<p>Áo bomber màu nâu</p>','<p>Áo bomber màu nâu<br>Phù hợp cho cả nam và nữ&nbsp;<br>Dễ phối đồ&nbsp;<br>Chất lượng cao</p>','/storage/photos/1/Products/aobombernau.jpg',20,'M,L,XL','new','active',10.00,3.00,1,14,NULL,NULL,'2025-10-08 00:24:01','2025-10-08 00:24:01'),(33,'Áo hoodie trắng form nữ','ao-hoodie-trang-form-nu','<p>Áo hoodie trắng form nữ</p>','<p>Áo hoodie màu trắng<br>from chuyên cho nữ mặc<br>chất liệu dày dặn phù hợp cho các bạn hay đi ngoài trời</p>','/storage/photos/1/Products/aohoodinutrang.jpg',20,'M,L,XL','new','active',8.00,0.00,1,2,NULL,NULL,'2025-10-08 00:33:01','2025-10-08 00:33:01'),(34,'Áo khoác gió','ao-khoac-gio','<p>Áo khoác gió</p>','<p>Áo khoác gió&nbsp;<br>Chất liệu thoáng mát<br>Phù hợp cho cả nam và nữ</p>','/storage/photos/1/Products/aokhaocgio.jpg',20,'M,L,XL','new','active',10.00,0.00,1,14,NULL,NULL,'2025-10-08 00:35:04','2025-10-08 00:35:04'),(35,'Áo khoác jeans blue sky','ao-khoac-jeans-blue-sky','<p>Áo khoác jeans blue sky</p>','<p>Áo khoác jeans màu xanh trời&nbsp;<br>Phù hợp cho cả nam và nữ</p>','/storage/photos/1/Products/aokhoacjeam.jpg',20,'M,L,XL','new','active',20.00,4.00,1,14,NULL,NULL,'2025-10-08 00:37:45','2025-10-08 00:37:45'),(36,'Áo len trắng cổ lọ','ao-len-trang-co-lo','<p>Áo len trắng cổ lọ</p>','<p>Áo len trắng cổ lọ phù hợp cho nam và nữ</p>','/storage/photos/1/Products/aolen.jpg',20,'M,L,XL','new','active',12.00,0.00,1,14,NULL,NULL,'2025-10-08 00:45:15','2025-10-08 00:45:15'),(37,'Áo polo nam màu xanh đen','ao-polo-nam-mau-xanh-den','<p>Áo polo nam màu xanh đen</p>','<p>Áo polo nam màu xanh đen<br>Thoáng mát</p>','/storage/photos/1/Products/aopolonam.jpg',20,'M,L,XL','new','active',15.00,3.00,1,1,4,NULL,'2025-10-08 00:48:01','2025-10-08 00:48:01'),(38,'Áo polo nữ màu đen','ao-polo-nu-mau-den','<p>Áo polo nữ màu đen</p>','<p>Áo polo nữ màu đen<br>Vải thoáng mát</p>','/storage/photos/1/Products/aopolonu.jpg',20,'M,L,XL','new','active',10.00,3.00,1,2,NULL,NULL,'2025-10-08 00:50:16','2025-10-08 00:50:16'),(39,'Áo sơ mi nam caro đỏ','ao-so-mi-nam-caro-do','<p>Áo sơ mi nam caro đỏ</p>','<p>Áo sơ mi nam caro đỏ<br>Phối thời trang dễ dàng</p>','/storage/photos/1/Products/aosominam.jpg',20,'M,L,XL','new','active',13.00,0.00,1,1,NULL,NULL,'2025-10-08 00:52:17','2025-10-08 00:52:17'),(40,'Áo sơ mi nữ màu trắng','ao-so-mi-nu-mau-trang','<p>Áo sơ mi nữ màu trắng</p>','<p>Áo sơ mi nữ màu trắng<br>Vải thoáng mát phù hợp mặc đi làm văn phòng, phỏng vấn</p>','/storage/photos/1/Products/aosominutrang.jpg',20,'M','new','active',15.00,5.00,1,2,NULL,NULL,'2025-10-08 00:54:30','2025-10-08 00:54:30'),(41,'Áo sơ mi sọc tay ngắn','ao-so-mi-soc-tay-ngan','<p>Áo sơ mi sọc tay ngắn</p>','<p>Áo sơ mi sọc tay ngắn<br>Chất vải tươi mát</p>','/storage/photos/1/Products/aosomitayngan.jpg',20,'M,L,XL','new','active',8.00,0.00,1,1,NULL,NULL,'2025-10-08 03:20:00','2025-10-08 03:20:00'),(42,'Áo thun đen unisex','ao-thun-den-unisex','<p>Áo thun đen unisex</p>','<p>Áo thun đen unisex<br>Dành cho nam và nữ</p>','/storage/photos/1/Products/aothunden.jpg',30,'M,L,XL','new','active',5.00,0.00,1,14,NULL,NULL,'2025-10-08 03:26:46','2025-10-08 03:26:46'),(43,'Áo thun nữ cổ tròn màu hồng','ao-thun-nu-co-tron-mau-hong','<p>Áo thun nữ cổ tròn màu hồng</p>','<p>Áo thun nữ cổ tròn màu hồng<br>100% cotton</p>','/storage/photos/1/Products/aothunnucotron.jpg',50,'M,L,XL','hot','active',5.00,0.00,1,2,NULL,NULL,'2025-10-08 03:29:30','2025-10-08 03:29:43'),(44,'Áo thun trắng unisex','ao-thun-trang-unisex','<p>Áo thun trắng unisex</p>','<p>Áo thun trắng unisex<br>Phù hợp cho nam và nữ<br>100% cotton</p>','/storage/photos/1/Products/aothuntrang.jpeg',50,'M,L,XL','hot','active',5.00,0.00,1,2,NULL,NULL,'2025-10-08 03:33:25','2025-10-08 03:33:25'),(45,'Áo vest nam xanh đen','ao-vest-nam-xanh-den','<p>Áo vest nam xanh đen</p>','<p>Áo vest nam xanh đen mặc chuẩn form<br>Phù hợp đi làm, đi tiệc</p>','/storage/photos/1/Products/aovestnam.jpg',30,'M,L,XL','hot','active',25.00,5.00,1,1,NULL,NULL,'2025-10-08 03:40:04','2025-10-08 03:40:04'),(46,'Balo đen siêu đẹp','balo-den-sieu-dep','<p>Balo đen siêu đẹp</p>','<p>Balo đen siêu đẹp<br>Phù hợp cho học sinh, sinh viên, nhân viên văn phòng<br>Có nhiều ngăn chứa</p>','/storage/photos/1/Products/baloden.jpg',20,'','hot','active',15.00,5.00,1,14,NULL,NULL,'2025-10-08 03:42:12','2025-10-08 03:42:12'),(47,'Balo canvas màu be','balo-canvas-mau-be','<p>Balo canvas màu be</p>','<p>Balo canvas màu be thời trang phù hợp cho học sinh, sinh viên đi học đi chơi</p>','/storage/photos/1/Products/balovaicanvas.jpg',20,'','new','active',20.00,5.00,1,14,NULL,NULL,'2025-10-08 03:50:26','2025-10-08 03:50:26'),(48,'Bông tai dính đá','bong-tai-dinh-da','<p>Bông tai dính đá</p>','<p>Bông tai thời trang cho nữ</p>','/storage/photos/1/Products/bongtai.jpg',20,'','new','active',14.00,5.00,1,2,NULL,NULL,'2025-10-08 03:54:14','2025-10-08 03:54:14'),(49,'Cardigan trắng','cardigan-trang','<p>Cardigan trắng</p>','<p>Cardigan trắng cho nữ</p>','/storage/photos/1/Products/cardigan.jpg',20,'M,L,XL','new','active',15.00,0.00,1,2,NULL,NULL,'2025-10-08 04:14:32','2025-10-08 04:14:32'),(50,'Dây chuyền bạc phong cách hiện đại','day-chuyen-bac-phong-cach-hien-dai','<p>Dây chuyền bạc phong cách hiện đại</p>','<p>Dây chuyền bạc phối đồ thời trang phù hợp nam và nữ</p>','/storage/photos/1/Products/daychuyenbac.jpg',100,'','new','active',8.00,0.00,1,14,NULL,NULL,'2025-10-08 04:22:28','2025-10-08 04:22:28'),(51,'Dép crop unisex','dep-crop-unisex','<p>Dép crop unisex</p>','<p>Dép crop có quai, phong cách cho giới trẻ hiện đại</p>','/storage/photos/1/Products/depcrop.jpg',30,'L,XL','new','active',20.00,10.00,1,14,NULL,NULL,'2025-10-08 04:32:35','2025-10-08 04:32:35'),(52,'Dép da màu đen','dep-da-mau-den','<p>Dép da màu đen</p>','<p>Dép da màu đen mát cho mọi mùa</p>','/storage/photos/1/Products/depdanamden.jpg',30,'M,L,XL','default','active',5.00,0.00,1,14,NULL,NULL,'2025-10-08 04:48:09','2025-10-08 04:48:09'),(53,'Dép sandal nâu unixex','dep-sandal-nau-unixex','<p>Dép sandal nâu unisex</p>','<p>Dép phù hợp cho cả nam và nữ</p>','/storage/photos/1/Products/Depsandalunisex.jpg',30,'M,L,XL','new','active',14.00,0.00,1,14,NULL,NULL,'2025-10-08 04:55:32','2025-10-08 04:55:32'),(54,'Dép lê trắng','dep-le-trang','<p>Dép lê trắng</p>','<p>Dép lê màu trắng cho nam nữ&nbsp;</p>','/storage/photos/1/Products/depxongon.jpg',30,'M,L,XL','default','active',3.00,0.00,1,14,NULL,NULL,'2025-10-08 05:35:29','2025-10-08 05:35:29'),(55,'Giày cao gót 5cm','giay-cao-got-5cm','<p>Giày cao gót 5cm</p>','<p>Giày cao gót 5cm cho phái nữ</p>','/storage/photos/1/Products/giay5cm.jpg',30,'M,L,XL','new','active',20.00,5.00,1,2,NULL,NULL,'2025-10-08 05:39:42','2025-10-08 05:39:42'),(56,'Giày boot nữ','giay-boot-nu','<p>Giày boot nữ</p>','<p>Giày boot nữ sang chảnh</p>','/storage/photos/1/Products/giayboot.jpg',20,'M,L,XL','new','active',24.00,5.00,1,2,NULL,NULL,'2025-10-08 05:43:16','2025-10-08 05:43:16'),(57,'Giày boot cổ cao','giay-boot-co-cao','<p>Giày boot cổ cao</p>','<p>Giày boot cổ cao cho phái nữ</p>','/storage/photos/1/Products/giaybootcocao.jpg',30,'M,L,XL','new','active',25.00,5.00,1,2,NULL,NULL,'2025-10-08 05:46:07','2025-10-08 05:46:07'),(58,'Giày búp bê','giay-bup-be','<p>Giày búp bê</p>','<p>Giày búp bê cho phái nữ</p>','/storage/photos/1/Products/giaybupbe.jpg',20,'M,L,XL','new','active',20.00,5.00,1,2,NULL,NULL,'2025-10-08 05:49:31','2025-10-08 05:49:31'),(59,'Giày cao gót màu đỏ','giay-cao-got-mau-do','<p>Giày cao gót màu đỏ</p>','<p>Giày cao gót màu đỏ cho phái nữ</p>','/storage/photos/1/Products/giaycaogot.jpg',30,'M,L,XL','new','active',25.00,5.00,1,2,NULL,NULL,'2025-10-08 05:50:41','2025-10-08 05:50:41'),(60,'Giày caro xám','giay-caro-xam','<p>Giày caro xám</p>','<p>Giày caro xám cho nam và nữ</p>','/storage/photos/1/Products/giaycaroxam.jpg',30,'M,L,XL','new','active',20.00,5.00,1,14,NULL,NULL,'2025-10-08 05:55:37','2025-10-08 05:55:37'),(61,'Giày loafer','giay-loafer','<p>Giày loafer</p>','<p>Giày loafer cho nam</p>','/storage/photos/1/Products/giayloafer.jpg',100,'M,L,XL','hot','active',30.00,5.00,1,1,NULL,NULL,'2025-10-08 05:58:49','2025-10-08 05:58:49'),(62,'Giày oxford','giay-oxford','<p>Giày oxford</p>','<p>Giày oxford cho nam</p>','/storage/photos/1/Products/giayoxford.jpg',1000,'M,L,XL','hot','active',30.00,5.00,1,1,NULL,NULL,'2025-10-08 06:02:02','2025-10-08 06:02:02'),(63,'Giày sneaker trắng thời trang unisex','giay-sneaker-trang-thoi-trang-unisex','<p>Giày sneaker trắng thời trang unisex</p>','<p>Giày sneaker trắng cho nam và nữ</p>','/storage/photos/1/Products/giaysneaker.png',200,'M,L,XL','new','active',15.00,5.00,1,14,NULL,NULL,'2025-10-08 06:04:19','2025-10-08 06:04:19'),(64,'Giày sneaker đen thời trang','giay-sneaker-den-thoi-trang','<p>Giày sneaker đen thời trang</p>','<p>Giày sneaker đen unisex</p>','/storage/photos/1/Products/giaysneakerden.jpg',200,'M,L,XL','new','active',20.00,5.00,1,14,NULL,NULL,'2025-10-08 06:08:48','2025-10-08 06:08:48'),(65,'Giày thể thao nữ màu hồng','giay-the-thao-nu-mau-hong','<p>Giày thể thao nữ màu hồng</p>','<p>Giày thể thao nữ màu hồng</p>','/storage/photos/1/Products/giaythethaonuhong.jpg',100,'M,L,XL','new','active',25.00,5.00,1,2,NULL,NULL,'2025-10-08 06:11:24','2025-10-08 06:11:24'),(66,'Kính mát tròn','kinh-mat-tron','<p>Kính mát tròn</p>','<p>Kính mát tròn thời trang nam nữ</p>','/storage/photos/1/Products/kinhmattron.jpg',200,'','new','active',10.00,0.00,1,14,NULL,NULL,'2025-10-08 06:13:53','2025-10-08 06:13:53'),(67,'Kính chống tia UV','kinh-chong-tia-uv','<p>Kính chống tia UV</p>','<p>Kính chống tia UV&nbsp;</p>','/storage/photos/1/Products/kinhtchongnang.jpg',100,'','default','active',20.00,5.00,1,14,NULL,NULL,'2025-10-08 06:30:20','2025-10-08 06:30:20'),(68,'Lắc tay đen','lac-tay-den','<p>Lắc tay đen</p>','<p>Lắc tay đen unisex</p>','/storage/photos/1/Products/lactayden.jpg',100,'M,L','default','active',20.00,2.00,1,14,NULL,4,'2025-10-08 06:37:26','2025-10-08 06:37:26'),(69,'Mũ bucket','mu-bucket','<p>Mũ bucket</p>','<p>Mũ bucket unisex</p>','/storage/photos/1/Products/mubucket.jpg',200,'','new','active',20.00,5.00,1,14,NULL,NULL,'2025-10-08 06:45:35','2025-10-08 06:45:35'),(70,'Mũ lưỡi trai màu đen','mu-luoi-trai-mau-den','<p>Mũ lưỡi trai màu đen</p>','<p>Mũ lưỡi trai màu đen cho nam nữ</p>','/storage/photos/1/Products/muluoitraiden.jpg',250,'','new','active',21.00,0.00,1,14,NULL,NULL,'2025-10-08 06:47:54','2025-10-08 06:47:54'),(71,'Nón kết đen','non-ket-den','<p>Nón kết đen</p>','<p>Nón kết đen&nbsp;</p>','/storage/photos/1/Products/nonket.jpg',200,'','default','active',25.00,3.00,1,14,NULL,7,'2025-10-08 06:50:25','2025-10-08 06:50:25'),(72,'Nón trắng đi biển','non-trang-di-bien','<p>Nón trắng đi biển</p>','<p>Nón trắng đi biển</p>','/storage/photos/1/Products/nonrongtrang.png',30,'','default','active',21.00,6.00,1,2,NULL,NULL,'2025-10-08 06:54:17','2025-10-08 06:54:17'),(73,'Quần cargo đen','quan-cargo-den','<p>Quần cargo đen</p>','<p>Quần cargo đen nam nữ</p>','/storage/photos/1/Products/quancargo.jpg',49,'M,L,XL','default','active',26.00,5.00,1,14,NULL,NULL,'2025-10-08 06:59:40','2025-10-08 06:59:40'),(74,'Quần culottes','quan-culottes','<p>Quần culottes</p>','<p>Quần culottes</p>','/storage/photos/1/Products/quanculottes.jpg',100,'M,L,XL','default','active',27.00,5.00,1,2,NULL,NULL,'2025-10-08 07:05:02','2025-10-08 07:05:02'),(75,'Quần jeans ống đứng','quan-jeans-ong-dung','<p>Quần jeans ống đứng</p>','<p>Quần jeans ống đứng</p>','/storage/photos/1/Products/quạneamongdung.jpg',100,'M,L,XL','default','active',25.00,7.00,1,14,NULL,NULL,'2025-10-08 07:09:31','2025-10-08 07:09:31'),(76,'Quần jeans nam','quan-jeans-nam','<p>Quần jeans nam</p>','<p>Quần jeans nam</p>','/storage/photos/1/Products/quạneannam.jpg',70,'M,L,XL','new','active',30.00,12.00,1,1,5,NULL,'2025-10-08 07:11:41','2025-10-08 07:11:41'),(77,'Quần jeans rách','quan-jeans-rach','<p>Quần jeans rách</p>','<p>Quần jeans rách</p>','/storage/photos/1/Products/quanjeamrach.jpg',71,'','default','active',28.00,11.00,1,1,5,NULL,'2025-10-08 07:15:33','2025-10-08 07:15:33'),(78,'Quần jeans nữ','quan-jeans-nu','<p>Quần jeans nữ</p>','<p>Quần jeans nữ</p>','/storage/photos/1/Products/quanjeannu.jpg',100,'M,L,XL','default','active',25.00,9.00,1,2,NULL,NULL,'2025-10-08 07:20:18','2025-10-08 07:20:18'),(79,'Quần jeans ống loe','quan-jeans-ong-loe','<p>Quần jeans ống loe</p>','<p>Quần jeans ống loe cho nam nữ</p>','/storage/photos/1/Products/quanjeannuongloe.jpg',100,'M,L,XL','default','active',28.00,6.00,1,14,NULL,NULL,'2025-10-08 07:21:36','2025-10-08 07:21:36'),(80,'Quần jogger kaki màu nâu','quan-jogger-kaki-mau-nau','<p>Quần jogger kaki màu nâu</p>','<p>Quần jogger kaki màu nâu</p>','/storage/photos/1/Products/quanjoggerkaki.jpeg',100,'M,L,XL','default','active',28.00,7.00,1,1,NULL,NULL,'2025-10-08 07:23:55','2025-10-08 07:23:55'),(81,'Quần jogger nữ màu xám','quan-jogger-nu-mau-xam','<p>Quần jogger nữ màu xám</p>','<p>Quần jogger nữ màu xám</p>','/storage/photos/1/Products/quanjoggernu.jpg',100,'M,L,XL','default','active',28.00,8.00,1,2,NULL,NULL,'2025-10-08 07:24:48','2025-10-08 07:24:48'),(82,'Quần ngắn kaki nam màu nâu','quan-ngan-kaki-nam-mau-nau','<p>Quần ngắn kaki nam màu nâu</p>','<p>Quần ngắn kaki nam màu nâu</p>','/storage/photos/1/Products/quankakinau.jpg',100,'M,L,XL','default','active',33.00,11.00,1,1,NULL,NULL,'2025-10-08 07:25:49','2025-10-08 07:25:49'),(83,'Quần leggins','quan-leggins','<p>Quần leggins</p>','<p>Quần leggins</p>','/storage/photos/1/Products/quanleggins.png',101,'M,L,XL','default','active',24.00,9.00,1,14,NULL,NULL,'2025-10-08 07:28:02','2025-10-08 07:28:02'),(84,'Quần linen','quan-linen','<p>Quần linen</p>','<p>Quần linen</p>','/storage/photos/1/Products/quanlinen.jpg',69,'M,L,XL','default','active',34.00,13.00,1,14,NULL,NULL,'2025-10-08 07:29:01','2025-10-08 07:29:01'),(85,'Quần linen đen sọc trắng','quan-linen-den-soc-trang','<p>Quần linen đen sọc trắng</p>','<p>Quần linen đen sọc trắng</p>','/storage/photos/1/Products/quanlinetrang.png',101,'M,L,XL','default','active',26.00,8.00,1,14,NULL,NULL,'2025-10-08 07:31:14','2025-10-08 07:31:14'),(86,'Quần jogger đen','quan-jogger-den','<p>Quần jogger đen</p>','<p>Quần jogger đen</p>','/storage/photos/1/Products/quạnogger.jpg',102,'M,L,XL','default','active',24.00,6.00,1,14,NULL,NULL,'2025-10-08 07:32:05','2025-10-08 07:32:05'),(87,'Quần tây ống suông cho nữ','quan-tay-ong-suong-cho-nu','<p>Quần tây ống suông cho nữ</p>','<p>Quần tây ống suông cho nữ</p>','/storage/photos/1/Products/quanongsuong.jpg',104,'M,L,XL','default','active',29.00,9.00,1,2,NULL,NULL,'2025-10-08 07:33:38','2025-10-08 07:33:38'),(88,'Quần short nỉ màu xám','quan-short-ni-mau-xam','<p>Quần short nỉ màu xám</p>','<p>Quần short nỉ màu xám</p>','/storage/photos/1/Products/quanshortni.jpg',100,'M,L,XL','default','active',28.00,9.00,1,14,NULL,NULL,'2025-10-08 07:36:00','2025-10-08 07:36:00'),(89,'Quần short nam','quan-short-nam','<p>Quần short nam</p>','<p>Quần short nam</p>','/storage/photos/1/Products/quansortnam.jpg',80,'M,L,XL','default','active',26.00,10.00,1,1,NULL,NULL,'2025-10-08 07:37:06','2025-10-08 07:37:06'),(90,'Quần short nữ','quan-short-nu','<p>Quần short nữ</p>','<p>Quần short nữ</p>','/storage/photos/1/Products/quansortnu.jpg',101,'M,L,XL','default','active',24.00,8.00,1,2,NULL,NULL,'2025-10-08 07:39:24','2025-10-08 07:39:24'),(91,'Quần tây công sở nam','quan-tay-cong-so-nam','<p>Quần tây công sở nam</p>','<p>Quần tây công sở nam</p>','/storage/photos/1/Products/quantaycongsonam.jpg',84,'M,L,XL','hot','active',31.00,8.00,1,1,NULL,NULL,'2025-10-08 07:40:16','2025-10-08 07:40:16'),(92,'Quần jeans chăng bò thời trang','quan-jeans-chang-bo-thoi-trang','<p>Quần jeans chăng bò thời trang</p>','<p>Quần jeans chăng bò thời trang</p>','/storage/photos/1/Products/quanyemjean.jpg',100,'M,L,XL','new','active',43.00,8.00,1,14,NULL,NULL,'2025-10-08 07:42:57','2025-10-21 18:42:23'),(93,'Thắt lưng da bò màu đen','that-lung-da-bo-mau-den','<p>Thắt lưng da bò màu đen</p>','<p>Thắt lưng da bò màu đen</p>','/storage/photos/1/Products/thatlungdabo.jpg',104,'','default','active',23.00,6.00,1,1,NULL,NULL,'2025-10-08 07:44:08','2025-10-08 07:44:08'),(94,'Thắt lưng nữ','that-lung-nu','<p>Thắt lưng nữ&nbsp;</p>','<p>Thắt lưng nữ&nbsp;</p>','/storage/photos/1/Products/thatlungnu.jpg',91,'','default','active',26.00,12.00,1,2,NULL,NULL,'2025-10-08 07:46:14','2025-10-08 07:46:14'),(95,'Túi đeo chéo đen','tui-deo-cheo-den','<p>Túi đeo chéo đen</p>','<p>Túi đeo chéo đen</p>','/storage/photos/1/Products/tuideocheoden.jpg',34,'','default','active',39.00,13.00,1,14,NULL,NULL,'2025-10-08 07:47:00','2025-10-08 07:47:00'),(96,'Túi tote nữ','tui-tote-nu','<p>Túi tote nữ</p>','<p>Túi tote nữ</p>','/storage/photos/1/Products/tuitotenu.jpg',40,'','default','active',27.00,8.00,1,2,NULL,NULL,'2025-10-08 07:47:46','2025-10-08 07:47:46'),(97,'Túi xách tay công sở','tui-xach-tay-cong-so','<p>Túi xách tay công sở</p>','<p>Túi xách tay công sở</p>','/storage/photos/1/Products/tuixachtaycongso.jpg',44,'','default','active',37.00,12.00,1,14,NULL,NULL,'2025-10-08 07:48:39','2025-10-08 07:48:39'),(98,'Váy babydoll','vay-babydoll','<p>Váy babydoll&nbsp;</p>','<p>Váy babydoll&nbsp;</p>','/storage/photos/1/Products/vaybabydoll.jpg',58,'M,L,XL','hot','active',41.00,10.00,1,2,NULL,NULL,'2025-10-08 07:49:30','2025-10-21 18:40:59'),(99,'Váy carobe','vay-carobe','<p>Váy carobe</p>','<p>Váy carobe</p>','/storage/photos/1/Products/vaycarobe.jpg',57,'M,L,XL','hot','active',29.00,7.00,1,2,NULL,NULL,'2025-10-08 07:50:27','2025-10-21 18:40:29'),(100,'Váy đi biển','vay-di-bien','<p>Váy đi biển&nbsp;</p>','<p>Váy đi biển&nbsp;</p>','/storage/photos/1/Products/vaydibienxanh.jpg',102,'M,L,XL','hot','active',35.00,18.00,1,2,NULL,NULL,'2025-10-08 07:51:30','2025-10-08 07:51:30');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_des` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'Discover fashion with purpose.\r\n\r\nOur store offers more than style—it’s a journey of growth and self-expression. Each piece is designed to inspire confidence and reflect inner strength.\r\n\r\nWe believe fashion is intentional. By dressing with meaning, you embrace balance, perseverance, and authenticity.\r\n\r\nLet your wardrobe tell your story.\r\n\r\nWelcome to meaningful fashion.','','/storage/photos/1/logo.png','/storage/photos/1/blog3.jpg','140 Lê Trọng Tấn, Tân Phú, TP Hồ Chí Minh','+080 (666) 276-904','team7@gmail.com',NULL,'2025-08-14 01:49:09');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shippings`
--

DROP TABLE IF EXISTS `shippings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shippings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shippings`
--

LOCK TABLES `shippings` WRITE;
/*!40000 ALTER TABLE `shippings` DISABLE KEYS */;
INSERT INTO `shippings` VALUES (1,'Kahtmandu',100.00,'active','2020-08-14 04:22:17','2020-08-14 04:22:17'),(2,'Out of valley',300.00,'active','2020-08-14 04:22:41','2020-08-14 04:22:41'),(3,'Pokhara',400.00,'active','2020-08-15 06:54:04','2020-08-15 06:54:04'),(4,'Dharan',400.00,'active','2020-08-17 20:50:48','2020-08-17 20:50:48'),(5,'GL',77.00,'active','2025-09-13 04:35:54','2025-09-13 04:35:54');
/*!40000 ALTER TABLE `shippings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('admin','user') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `provider` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'GL-Cute','admin@gmail.com',NULL,'$2y$10$GOGIJdzJydYJ5nAZ42iZNO3IL1fdvXoSPdUOH3Ajy5hRmi0xBmTzm','http://localhost/Complete-Ecommerce-in-laravel-10-master/public/storage/photos/1/users/user1.jpg','admin',NULL,NULL,'active','wI0oRfwpJiE2ds4wN8o00nuC2qqX4f8NjvKakFI0wrqxUsq8NoEu8mI6pmLz',NULL,'2025-09-13 04:39:44'),(2,'User','user@gmail.com',NULL,'$2y$10$10jB2lupSfvAUfocjguzSeN95LkwgZJUM7aQBdb2Op7XzJ.BhNoHq','/storage/photos/1/users/user2.jpg','user',NULL,NULL,'active',NULL,NULL,'2020-08-15 07:30:07'),(3,'Prajwal Rai','prajwal.iar@gmail.com',NULL,'$2y$10$15ZVMgH040v4Ukf9KSAFiucPJcfDwmeRKCaguVJBXplTs93m48F1G','/storage/photos/1/users/user3.jpg','user',NULL,NULL,'active',NULL,'2020-08-11 04:20:58','2020-08-15 07:56:58'),(4,'Cynthia Beier','ernestina.wehner@example.net','2020-08-14 21:18:52','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'user',NULL,NULL,'active','fzmQDfEoaP','2020-08-14 21:18:52','2020-08-14 21:18:52'),(5,'Prof. Maybell Zulauf','wolf.harvey@example.org','2020-08-14 21:18:52','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'user',NULL,NULL,'active','B8cYq4huyT','2020-08-14 21:18:54','2020-08-14 21:18:54'),(6,'Diego Lind II','schroeder.emile@example.net','2025-08-14 21:18:52','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'user',NULL,NULL,'active','xLUaF26dE1','2020-08-14 21:18:54','2020-08-14 21:18:54'),(7,'Ian Macejkovic','ashlee16@example.com','2025-08-14 21:18:52','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'user',NULL,NULL,'active','i2ZIKbiM9O','2020-08-12 21:18:54','2020-08-14 21:18:54'),(8,'Perry McClure DDS','mayer.ashlynn@example.org','2025-08-14 21:18:52','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'user',NULL,NULL,'active','VD1MlsvW3I','2020-08-14 21:18:55','2020-08-14 21:18:55'),(9,'Juana Yost','carter47@example.net','2025-08-14 21:19:50','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'user',NULL,NULL,'active','kARxoay0FT','2020-08-11 21:19:50','2020-08-14 21:19:50'),(10,'Louvenia Will DDS','lowell06@example.net','2025-08-14 21:19:50','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'user',NULL,NULL,'active','QkbNNnO7ZG','2020-08-10 21:19:50','2020-08-14 21:19:50'),(11,'Miss Layla McClure','dcummings@example.com','2025-08-14 21:19:50','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'user',NULL,NULL,'active','DFnCS0bKFa','2020-08-08 21:19:51','2020-08-14 21:19:51'),(12,'Mrs. Taya Ziemann','anderson.luz@example.net','2025-08-14 21:19:50','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'user',NULL,NULL,'active','4Xgvb1HnFT','2020-08-09 21:19:51','2020-08-14 21:19:51'),(13,'Porter Olson','jaden24@example.com','2025-08-14 21:19:50','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'user',NULL,NULL,'active','gFX2w4WaMj','2020-08-14 21:19:51','2020-08-14 21:19:51'),(29,'Prajwal Rai','rae.prajwal@gmail.com','2025-09-14 14:04:53',NULL,NULL,'user','google','110717103019405487938','active',NULL,'2020-08-15 07:36:29','2020-08-15 07:36:29'),(30,'Tàu Hủ Bánh Lọt aka Gia Linh','gialinh.29032004@gmail.com','2025-09-14 14:04:50','$2y$10$N/AkF97i8OYr4H3fHp/2dO4skVJu1x1AXkXVU5U.8iw4S8YPFh/0e',NULL,'user',NULL,NULL,'active',NULL,'2025-09-14 04:56:09','2025-09-14 04:56:09'),(31,'Tàu Hủ Bánh Lọt aka Gia Linh','banhlot@gmail.com','2025-09-14 14:04:45','$2y$10$a6YQkUFBtzCP6GHQlQrvCewl.5y.nyIno66Ts/oO4Ix9ljiL3oAiW',NULL,'user',NULL,NULL,'active',NULL,'2025-09-14 07:03:58','2025-09-14 07:03:58');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlists`
--

DROP TABLE IF EXISTS `wishlists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlists` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `cart_id` bigint unsigned DEFAULT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `price` double(8,2) NOT NULL,
  `quantity` int NOT NULL,
  `amount` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `wishlists_product_id_foreign` (`product_id`),
  KEY `wishlists_user_id_foreign` (`user_id`),
  KEY `wishlists_cart_id_foreign` (`cart_id`),
  CONSTRAINT `wishlists_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `wishlists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlists`
--

LOCK TABLES `wishlists` WRITE;
/*!40000 ALTER TABLE `wishlists` DISABLE KEYS */;
/*!40000 ALTER TABLE `wishlists` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-22  8:59:50
