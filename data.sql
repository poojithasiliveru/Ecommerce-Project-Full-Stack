-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommerce
-- ------------------------------------------------------
-- Server version	8.0.46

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
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_useremail` varchar(50) NOT NULL,
  `admin_userpassword` varbinary(255) NOT NULL,
  `admin_useraddress` tinytext NOT NULL,
  `admin_profile_image` varchar(20) DEFAULT NULL,
  `admin_phone_no` varchar(12) DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_useremail` (`admin_useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary '¢\Òí\Ây\Òøå‘Å◊•\ı\◊','Poojitha','poojithasiliveru2003@gmail.com',_binary '$2b$12$P1H3sk4Fe26d4G1TdAC2Yua0qBDMggIIAOVujKAz8yDcoqHdvsaey','Vijayawada',NULL,NULL,NULL,NULL,'active'),(_binary '\Â#\«r\‰µ\ÒÜç‘Å◊•\ı\◊','Varshitha','siliverupoojitha13@gmail.com',_binary '$2b$12$kfAUoAC9leU3j2JddAVt/eq9F8sQo9Wu197miSQO35ILrHfb4L4iW','Vijayawada',NULL,NULL,NULL,NULL,'active');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cartid` binary(16) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`cartid`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (_binary '\‡\…Wi\Ó\Á\Òæ\»‘Å◊•\ı\◊',_binary 'í≥|˚\Á\Õ\Ò∑O‘Å◊•\ı\◊',_binary 'ÉUéµ\Ó\Á\Òæ\»‘Å◊•\ı\◊',1);
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` varchar(255) NOT NULL,
  `item_description` longtext,
  `item_about` longtext,
  `item_price` decimal(20,4) NOT NULL,
  `item_stock` int unsigned DEFAULT '1',
  `item_imagename` varchar(20) NOT NULL,
  `item_category` enum('home_appliences','fashion','toys','Electronics','sports') DEFAULT NULL,
  `added_by` binary(16) NOT NULL,
  PRIMARY KEY (`itemid`),
  UNIQUE KEY `item_imagename` (`item_imagename`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '?p\Ë†\Òöx‘Å◊•\ı\◊','Hockey Sticks for Men and Women Practice and Beginner Level','Attractive, durable and high grip to use Ideal for kids, men, women, adult\r\nMade by Solid wooden\r\nWooden perfect finish and optimum performance','Hockey Stick for Practice and Beginner Level\r\nTRUE SATISFACTION SERVICE : Best quality and service is our goal, if you have problem ‚Äù Please Contact With us. We promise to leave you without any worries, please buy with confidence.',499.0000,6,'J5zE6l.jpg','sports',_binary '¢\Òí\Ây\Òøå‘Å◊•\ı\◊'),(_binary '≥æ\Á\Œ\Ò∑O‘Å◊•\ı\◊','Wireless B','These stylish headphones deliver clear sound quality with deep bass and noise isolation. They feature a comfortable cushioned design, adjustable headband, and easy-to-use controls. They are ideal for daily use, entertainment, online classes, and office work.','Wireless headphones are audio devices designed to provide a comfortable and enjoyable listening experience. They are suitable for listening to music, watching movies, attending online meetings, and making calls.',2000.0000,3,'V1jI2a.jpg','Electronics',_binary '¢\Òí\Ây\Òøå‘Å◊•\ı\◊'),(_binary 'í≥|˚\Á\Õ\Ò∑O‘Å◊•\ı\◊','Women\'s Sl','This elegant sling bag features a premium green finish with brown borders, a secure zip closure, and a comfortable adjustable shoulder strap. It offers enough space to carry daily essentials like a mobile phone, wallet, keys, and cosmetics. Perfect for casual outings, shopping, and everyday use.','A stylish and fashionable sling bag designed for women to carry everyday essentials conveniently.',599.0000,4,'K9yI2l.jpeg','fashion',_binary '¢\Òí\Ây\Òøå‘Å◊•\ı\◊'),(_binary 'ì Pv\Ëü\Òöx‘Å◊•\ı\◊','LIMETRO STEEL Stainless Steel Copper Coated Serving Set','‚ú® Elegant Stainless Steel Serving Set with Copper Base: Beautifully crafted mirror-finish stainless steel bowls with copper Coated, designed to enhance your dining table presentation.\r\nüçΩÔ∏è Perfect for Indian Meal Serving: Ideal for serving dal, sabzi, curries, rice, sweets, snacks, and desserts during daily meals or special occasions.','üåü Premium Look for Home & Guests: Stylish copper base adds a rich, traditional touch, making it perfect for family dinners, festivals, parties, and guest serving.\r\n‚úÖ Durable & Food-Safe Material: Made from high-quality stainless steel that is rust-resistant, sturdy, and safe for everyday food serving.\r\nüßΩ Easy to Clean & Maintain: Smooth polished surface allows effortless washing and retains shine even after repeated use.',599.0000,4,'Y9aA2a.jpg','home_appliences',_binary '¢\Òí\Ây\Òøå‘Å◊•\ı\◊');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_details_id` int NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `itemname` longtext,
  `itemprice` decimal(10,2) DEFAULT NULL,
  `itemquantity` int DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `itemcategory` enum('home_appliences','fashion','toys','Electronics','sports','grocery') DEFAULT NULL,
  `itemimage` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_details_id`),
  KEY `orderid` (`orderid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,_binary '?p\Ë†\Òöx‘Å◊•\ı\◊','Hockey Sticks for Men and Women Practice and Beginner Level',499.00,1,499.00,'sports','J5zE6l.jpg'),(2,1,_binary 'í≥|˚\Á\Õ\Ò∑O‘Å◊•\ı\◊','Women\'s Sl',599.00,1,599.00,'fashion','K9yI2l.jpeg'),(3,2,_binary '≥æ\Á\Œ\Ò∑O‘Å◊•\ı\◊','Wireless B',2000.00,3,6000.00,'Electronics','V1jI2a.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_ordid` varchar(255) DEFAULT NULL,
  `razorpay_paymentid` varchar(255) DEFAULT NULL,
  `grand_total` decimal(20,4) DEFAULT NULL,
  `delivery` int DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `sub_total` decimal(20,4) DEFAULT NULL,
  `status` varchar(10) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `userid` (`userid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_U5W9fH53dU523N','pay_U5WA4t70Siey52',1192.9000,40,54.90,_binary 'ô\„eÆ\Ë§\Òöx‘Å◊•\ı\◊',1098.0000,'paid','2026-11-28 13:16:20'),(2,'order_U6HWuhZZzu6vMF','pay_U6HXsuVA7HXSvJ',6340.0000,40,300.00,_binary 'ô\„eÆ\Ë§\Òöx‘Å◊•\ı\◊',6000.0000,'paid','2026-11-30 11:37:29');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `useraddress` varchar(70) NOT NULL,
  `userphone` varchar(20) DEFAULT NULL,
  `userpassword` varbinary(255) NOT NULL,
  `usergender` enum('male','female','other') DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `userphone` (`userphone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary 'ÉUéµ\Ó\Á\Òæ\»‘Å◊•\ı\◊','Poojitha','poojithasiliveru2003@gmail.com','Vijayawada','99999999999',_binary '$2b$12$5nPn4z0I5k7CX8zcktdao.JoOpHTj4jIPrXwW20kFXN1UQN91GjLO','female',NULL,NULL,'active'),(_binary 'ô\„eÆ\Ë§\Òöx‘Å◊•\ı\◊','rama','velagalaramadevi14@gmail.com','Hyd','1234567891',_binary '$2b$12$n8VwlbsdgP6ECNhh5D/8KuJeVZ0qVcQvZjcQHGZETw13LitCYP/4.','female',NULL,NULL,'active');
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

-- Dump completed on 2026-12-03 13:02:23
