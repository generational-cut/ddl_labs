-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: daraja_cafe_db
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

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
-- Table structure for table `accessories`
--

DROP TABLE IF EXISTS `accessories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accessories` (
  `accessory_no` int NOT NULL AUTO_INCREMENT,
  `computer_no` int DEFAULT NULL,
  `accessory_type` varchar(20) NOT NULL,
  `serial_no` varchar(40) NOT NULL,
  PRIMARY KEY (`accessory_no`),
  UNIQUE KEY `serial_no` (`serial_no`),
  KEY `computer_no` (`computer_no`),
  CONSTRAINT `accessories_ibfk_1` FOREIGN KEY (`computer_no`) REFERENCES `computers` (`computer_no`),
  CONSTRAINT `accessories_chk_1` CHECK ((`accessory_type` in (_utf8mb4'keyboard',_utf8mb4'mouse',_utf8mb4'headset',_utf8mb4'monitor',_utf8mb4'webcam',_utf8mb4'other')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accessories`
--

LOCK TABLES `accessories` WRITE;
/*!40000 ALTER TABLE `accessories` DISABLE KEYS */;
INSERT INTO `accessories` VALUES (1,1,'keyboard','KB-0001'),(2,1,'mouse','MS-0001'),(3,2,'headset','HS-0001'),(4,NULL,'mouse','MS-0099');
/*!40000 ALTER TABLE `accessories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `computers`
--

DROP TABLE IF EXISTS `computers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `computers` (
  `computer_no` int NOT NULL AUTO_INCREMENT,
  `station_no` int NOT NULL,
  `serial_no` varchar(40) NOT NULL,
  `status` varchar(10) NOT NULL DEFAULT 'free',
  `bought_on` date DEFAULT NULL,
  PRIMARY KEY (`computer_no`),
  UNIQUE KEY `station_no` (`station_no`),
  UNIQUE KEY `serial_no` (`serial_no`),
  CONSTRAINT `computers_chk_1` CHECK ((`status` in (_utf8mb4'free',_utf8mb4'occupied',_utf8mb4'broken')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `computers`
--

LOCK TABLES `computers` WRITE;
/*!40000 ALTER TABLE `computers` DISABLE KEYS */;
INSERT INTO `computers` VALUES (1,1,'SN-DRJ-0001','free','2025-06-01'),(2,2,'SN-DRJ-0002','occupied','2025-06-01'),(3,3,'SN-DRJ-0003','broken','2025-06-01'),(4,4,'SN-DRJ-0004','free','2026-02-15');
/*!40000 ALTER TABLE `computers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_no` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `phone` varchar(15) NOT NULL,
  `has_account` tinyint(1) NOT NULL DEFAULT '0',
  `joined_on` date NOT NULL,
  PRIMARY KEY (`customer_no`),
  CONSTRAINT `customers_chk_1` CHECK ((length(trim(`first_name`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Brian','Kiptoo','0722 000 201',1,'2026-08-01'),(2,'Mercy',NULL,'0722 000 202',0,'2026-09-14'),(3,'Daniel','Mushindi','0722 000 203',1,'2026-10-02'),(4,'Faith','Chebet','0722 000 204',0,'2026-11-11');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_no` int NOT NULL AUTO_INCREMENT,
  `customer_no` int DEFAULT NULL,
  `amount_kes` decimal(10,2) NOT NULL,
  `method` varchar(10) NOT NULL,
  `mpesa_code` varchar(12) DEFAULT NULL,
  `paid_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_no`),
  UNIQUE KEY `mpesa_code` (`mpesa_code`),
  KEY `customer_no` (`customer_no`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`customer_no`) REFERENCES `customers` (`customer_no`),
  CONSTRAINT `payments_chk_1` CHECK ((`amount_kes` > 0)),
  CONSTRAINT `payments_chk_2` CHECK ((`method` in (_utf8mb4'cash',_utf8mb4'mpesa',_utf8mb4'account')))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (9,1,160.00,'mpesa','SLA1B2C3D4','2026-12-10 10:01:00'),(10,NULL,30.00,'cash',NULL,'2026-12-10 10:46:00'),(11,NULL,30.00,'mpesa','SLA5E6F7G8','2026-12-10 10:06:00'),(12,3,500.00,'account',NULL,'2026-12-10 13:05:00');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `print_jobs`
--

DROP TABLE IF EXISTS `print_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `print_jobs` (
  `job_no` int NOT NULL AUTO_INCREMENT,
  `customer_no` int DEFAULT NULL,
  `job_type` varchar(10) NOT NULL,
  `pages` int NOT NULL,
  `is_colour` tinyint(1) NOT NULL DEFAULT '0',
  `done_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `amount_KES` decimal(10,2) NOT NULL,
  `is_paid` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`job_no`),
  KEY `customer_no` (`customer_no`),
  CONSTRAINT `print_jobs_ibfk_1` FOREIGN KEY (`customer_no`) REFERENCES `customers` (`customer_no`),
  CONSTRAINT `print_jobs_chk_1` CHECK ((`job_type` in (_utf8mb4'print',_utf8mb4'scan',_utf8mb4'copy'))),
  CONSTRAINT `print_jobs_chk_2` CHECK ((`pages` > 0)),
  CONSTRAINT `print_jobs_chk_3` CHECK ((`amount_KES` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `print_jobs`
--

LOCK TABLES `print_jobs` WRITE;
/*!40000 ALTER TABLE `print_jobs` DISABLE KEYS */;
INSERT INTO `print_jobs` VALUES (1,1,'print',10,0,'2026-12-10 09:20:00',100.00,1),(2,NULL,'scan',3,0,'2026-12-10 10:05:00',30.00,1),(3,4,'print',2,1,'2026-12-10 12:40:00',40.00,0),(4,NULL,'copy',20,0,'2026-12-10 08:10:00',100.00,0);
/*!40000 ALTER TABLE `print_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `session_no` int NOT NULL AUTO_INCREMENT,
  `customer_no` int DEFAULT NULL,
  `computer_no` int NOT NULL,
  `started_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ended_at` datetime DEFAULT NULL,
  `amount_kes` decimal(10,2) NOT NULL DEFAULT '0.00',
  `is_paid` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`session_no`),
  KEY `customer_no` (`customer_no`),
  KEY `computer_no` (`computer_no`),
  CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`customer_no`) REFERENCES `customers` (`customer_no`),
  CONSTRAINT `sessions_ibfk_2` FOREIGN KEY (`computer_no`) REFERENCES `computers` (`computer_no`),
  CONSTRAINT `sessions_chk_1` CHECK ((`amount_kes` >= 0)),
  CONSTRAINT `sessions_chk_2` CHECK (((`ended_at` is null) or (`ended_at` > `started_at`)))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES (1,1,1,'2026-12-10 09:00:00','2026-12-10 10:00:00',60.00,1),(2,NULL,2,'2026-12-10 10:15:00','2026-12-10 10:45:00',30.00,1),(3,3,4,'2026-12-10 11:00:00','2026-12-10 13:00:00',120.00,0),(4,2,2,'2026-12-11 08:30:00',NULL,0.00,0);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13 10:53:49
