-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: library_db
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
-- Table structure for table `authors`
--

DROP TABLE IF EXISTS `authors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `authors` (
  `author_no` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  PRIMARY KEY (`author_no`),
  CONSTRAINT `authors_chk_1` CHECK ((length(trim(`full_name`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `authors`
--

LOCK TABLES `authors` WRITE;
/*!40000 ALTER TABLE `authors` DISABLE KEYS */;
INSERT INTO `authors` VALUES (1,'Ngugi wa Thiong\'o'),(2,'Margaret Ogola'),(3,'Chinua Achebe'),(4,'Meja Mwangi');
/*!40000 ALTER TABLE `authors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `book_authors`
--

DROP TABLE IF EXISTS `book_authors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `book_authors` (
  `book_no` int NOT NULL,
  `author_no` int NOT NULL,
  PRIMARY KEY (`book_no`,`author_no`),
  KEY `author_no` (`author_no`),
  CONSTRAINT `book_authors_ibfk_1` FOREIGN KEY (`book_no`) REFERENCES `books` (`book_no`),
  CONSTRAINT `book_authors_ibfk_2` FOREIGN KEY (`author_no`) REFERENCES `authors` (`author_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `book_authors`
--

LOCK TABLES `book_authors` WRITE;
/*!40000 ALTER TABLE `book_authors` DISABLE KEYS */;
INSERT INTO `book_authors` VALUES (1,1),(2,1),(6,1),(3,2),(4,3),(5,4);
/*!40000 ALTER TABLE `book_authors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `books` (
  `book_no` int NOT NULL AUTO_INCREMENT,
  `isbn` varchar(17) NOT NULL,
  `title` varchar(200) NOT NULL,
  `published_year` int DEFAULT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'available',
  PRIMARY KEY (`book_no`),
  CONSTRAINT `books_chk_1` CHECK ((length(trim(`title`)) > 0)),
  CONSTRAINT `books_chk_2` CHECK ((`published_year` between 1450 and 2100)),
  CONSTRAINT `books_chk_3` CHECK ((`status` in (_utf8mb3'available',_utf8mb3'on_loan',_utf8mb3'lost')))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `books`
--

LOCK TABLES `books` WRITE;
/*!40000 ALTER TABLE `books` DISABLE KEYS */;
INSERT INTO `books` VALUES (1,'978-0435905484','The River Between',1965,'on_loan'),(2,'978-0435905484','The River Between',1965,'available'),(3,'978-9966882059','The River and the Source',1994,'on_loan'),(4,'978-0385474542','Things Fall Apart',1958,'available'),(5,'978-9966467690','Kill Me Quick',1973,'on_loan'),(6,'978-0141186887','Petals of Blood',1977,'lost');
/*!40000 ALTER TABLE `books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loans`
--

DROP TABLE IF EXISTS `loans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loans` (
  `loan_no` int NOT NULL AUTO_INCREMENT,
  `member_no` int NOT NULL,
  `book_no` int NOT NULL,
  `borrowed_on` date NOT NULL,
  `due_on` date NOT NULL,
  `returned_on` date DEFAULT NULL,
  `fine_kes` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`loan_no`),
  KEY `member_no` (`member_no`),
  KEY `book_no` (`book_no`),
  CONSTRAINT `loans_ibfk_1` FOREIGN KEY (`member_no`) REFERENCES `members` (`member_no`),
  CONSTRAINT `loans_ibfk_2` FOREIGN KEY (`book_no`) REFERENCES `books` (`book_no`),
  CONSTRAINT `loans_chk_1` CHECK ((`fine_kes` >= 0)),
  CONSTRAINT `loans_chk_2` CHECK ((`due_on` >= `borrowed_on`))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loans`
--

LOCK TABLES `loans` WRITE;
/*!40000 ALTER TABLE `loans` DISABLE KEYS */;
INSERT INTO `loans` VALUES (1,1,1,'2026-11-20','2026-12-04','2026-12-03',0.00),(2,2,3,'2026-11-25','2026-12-09',NULL,0.00),(3,3,5,'2026-11-28','2026-12-12',NULL,0.00),(4,4,1,'2026-12-05','2026-12-19',NULL,0.00),(5,1,4,'2026-10-01','2026-10-15','2026-10-20',50.00);
/*!40000 ALTER TABLE `loans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `member_no` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `joined_on` date NOT NULL,
  PRIMARY KEY (`member_no`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `members_chk_1` CHECK ((length(trim(`first_name`)) > 0)),
  CONSTRAINT `members_chk_2` CHECK ((length(trim(`last_name`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` VALUES (1,'Wanjiru','Kamau','0711 000 101','wanjiru.kamau@example.com','2026-01-15'),(2,'Otieno','Ochieng','0711 000 102',NULL,'2026-02-03'),(3,'Achieng','Atieno','0711 000 103','achieng.a@example.com','2026-03-21'),(4,'Kiprono','Bett','0711 000 104',NULL,'2026-06-10'),(5,'Njeri','Wambui','0711 000 105','njeri.w@example.com','2026-09-01');
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13 13:50:42
