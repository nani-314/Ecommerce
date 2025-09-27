-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommerce_db
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `admin_id` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `phone_no` varchar(10) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `password` varbinary(255) DEFAULT NULL,
  `agreed` enum('on','off') DEFAULT NULL,
  `adress` varchar(50) DEFAULT NULL,
  `profile_img` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone_no` (`phone_no`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (4,'mallesh','7893510233','majjidurgamallesh4@gmail.com',_binary '$2b$12$n71a7Mrv/BXB0818eK4hA.8zozx0ILzRUQmx1LbV6tps9K3kgrr9.','on','vijayawada','I1cP3t.jpg');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `item_id` binary(16) NOT NULL,
  `item_name` text NOT NULL,
  `item_description` longtext,
  `price` decimal(20,4) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `category` enum('Home appliances','electronics','fashion','sports','grocery') DEFAULT NULL,
  `item_image` varchar(15) DEFAULT NULL,
  `added_by` int unsigned DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`admin_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '[\Þc”y\ð—\\\ÄL¥','Nike Mens Air Max Systm Running Shoe-White/Dark Team Red-Summit White-Black-Dm9537-106-6Uk','Material typeFaux Leather\r\nClosure typeLace-Up\r\nHeel typeNo Heel\r\nWater resistance levelNot Water Resistant\r\nSole materialRubber\r\nStyleRunning shoue\r\nCountry of OriginVietnam',8595.0000,20,'sports','R2dA7v.jpg',4),(_binary 'U¥\ße”w\ð—\\\ÄL¥','Prestige PGMFB 800 Watt Grill Sandwich Toaster with Fixed Grill Plates, Black','\r\nSpecial Feature	Non Stick Coating\r\nColour	Black\r\nMaterial	Aluminium\r\nBrand	Prestige\r\nProduct Dimensions	9.4D x 10.6W x 11.8H Centimeters\r\nWattage	800 Watts\r\nItem Weight	1188 Grams\r\nIncluded Components	Sandwich Maker\r\nStyle	Non-stick heating Grill plate\r\nVoltage	230 Volts',1795.0000,100,'Home appliances','J7fS4f.jpg',4),(_binary '|É‘”y\ð—\\\ÄL¥','Quaker Oats 1Kg, Rolled Oats Natural Wholegrain, Nutritious Breakfast Cereals, Dalia Porridge, Easy To Cook, Honey','100% NATURAL WHOLEGRAIN: Get the right start to your day with nutritious rolled oats that provide lasting energy\r\nHELPS REDUCE CHOLESTEROL: Along with an active lifestyle, consuming 2 bowls of oats per day provides 3g of soluble fiber. Special soluble fiber helps reduce cholesterol as part of a diet low in sodium\r\nRICH IN FIBRE and a good SOURCE OF PROTEIN; LASTING ENERGY: Start your day with a bowl of nutritious Quaker Oats, 100% Natural Wholegrain Oats contain complex carbohydrates that break down slowly to provide lasting energy',210.0000,500,'grocery','Y7dX2x.jpg',4),(_binary 'šyK”x\ð—\\\ÄL¥','Louis Philippe Men\'s Regular Fit Mid Rise Premium Fabric Pleated Formal Trouser','Material typeRayon Blend\r\nLengthStandard Length\r\nStyleModern\r\nClosure typeButton\r\nCare instructionsMachine Wash\r\nFit typeClassic\r\nCountry of OriginIndia\r\n',2599.0000,200,'fashion','P4kE7r.jpg',4),(_binary '\é\Â	¾”w\ð—\\\ÄL¥','Apple 2025 MacBook Air (13-inch, Apple M4 chip with 10-core CPU and 8-core GPU, 16GB Unified Memory, 256GB) - Midnight','Brand	Apple\r\nModel Name	13-inch MacBook Air (M4, 2025)\r\nScreen Size	13.6 Inches\r\nColour	Midnight\r\nHard Disk Size	256 GB\r\nCPU Model	Apple M4\r\nRAM Memory Installed Size	16 GB\r\nOperating System	Mac OS\r\nGraphics Card Description	Integrated\r\nGraphics Coprocessor	Apple Integrated Graphics',99999.0000,100,'electronics','V6jA3a.jpg',4);
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` binary(30) NOT NULL,
  `item_id` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `quantity` int unsigned DEFAULT NULL,
  `total_amount` decimal(20,4) DEFAULT NULL,
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `item_image` varchar(20) DEFAULT NULL,
  `payment_by` int unsigned DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `payment_by` (`payment_by`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`payment_by`) REFERENCES `userdata` (`user_id`) ON DELETE SET NULL,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `items` (`item_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (_binary 'order_RLPcZksojmbjgM\0\0\0\0\0\0\0\0\0\0',_binary '|É‘”y\ð—\\\ÄL¥','Quaker Oats 1Kg, Rolled Oats Natural Wholegrain, Nutritious Breakfast Cereals, Dalia Porridge, Easy To Cook, Honey',1,21000.0000,'2025-09-24 16:22:38','Y7dX2x.jpg',1);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int unsigned NOT NULL AUTO_INCREMENT,
  `review_text` text,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `item_id` binary(16) DEFAULT NULL,
  `user_id` int unsigned DEFAULT NULL,
  `comment_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `review_title` text,
  PRIMARY KEY (`review_id`),
  KEY `item_id` (`item_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `items` (`item_id`) ON DELETE SET NULL,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `userdata` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (2,'they call him OG','3',_binary 'šyK”x\ð—\\\ÄL¥',1,'2025-09-26 16:33:39','OG');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `user_id` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `phone_no` varchar(10) DEFAULT NULL,
  `address` text,
  `usergender` enum('male','female') DEFAULT NULL,
  `useremail` varchar(50) NOT NULL,
  `password` varbinary(255) NOT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `phone_no` (`phone_no`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (1,'nani','7893510233','vijayawada','male','noobnani859@gmail.com',_binary '$2b$12$gmwdKhxjUKa.3SXuV0v0N.yeN7wqL0AYDnUFboEj1n09ElvTzAddu');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-27 15:57:51
