CREATE DATABASE  IF NOT EXISTS `cordonia_data` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `cordonia_data`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: cordonia_data
-- ------------------------------------------------------
-- Server version	8.0.44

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

--
-- Table structure for table `article_metrics`
--

DROP TABLE IF EXISTS `article_metrics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article_metrics` (
  `metric_id` int NOT NULL AUTO_INCREMENT,
  `article_id` int DEFAULT NULL,
  `post_id` int DEFAULT NULL,
  `impressions` int DEFAULT NULL,
  `engagement_rate` decimal(5,2) DEFAULT NULL,
  `reach` int DEFAULT NULL,
  PRIMARY KEY (`metric_id`),
  KEY `article_id` (`article_id`),
  KEY `post_id` (`post_id`),
  CONSTRAINT `article_metrics_ibfk_1` FOREIGN KEY (`article_id`) REFERENCES `articles` (`article_id`),
  CONSTRAINT `article_metrics_ibfk_2` FOREIGN KEY (`post_id`) REFERENCES `instagram_posts` (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article_metrics`
--

LOCK TABLES `article_metrics` WRITE;
/*!40000 ALTER TABLE `article_metrics` DISABLE KEYS */;
INSERT INTO `article_metrics` VALUES (1,1,1,1840,0.15,1600),(2,2,3,1560,0.13,1410),(3,3,2,1735,0.14,1550),(4,4,4,1490,0.12,1330),(5,5,5,1650,0.13,1480),(6,6,6,1590,0.12,1400);
/*!40000 ALTER TABLE `article_metrics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `articles`
--

DROP TABLE IF EXISTS `articles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `articles` (
  `article_id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `author` varchar(100) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `publish_date` date DEFAULT NULL,
  `feature_tag` varchar(50) DEFAULT NULL,
  `cover_image` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`article_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `articles`
--

LOCK TABLES `articles` WRITE;
/*!40000 ALTER TABLE `articles` DISABLE KEYS */;
INSERT INTO `articles` VALUES (1,'Who\'s Moving Us – Sumayya Vally (Architect of Possibility)','Tatenda Ndoro','Culture','2025-07-18','Sumayya Vally','Assets/Sumayya/Cover.png'),(2,'Let\'s Talk About – Afrofuturism 2 Part 2','Tatenda Ndoro','Design','2025-07-05','Afrofuturism','Assets/Futurism 2/Cover Page With nothing.png'),(3,'Brands Under the Radar – IN COMPANY','Tatenda Ndoro','Brands','2025-07-03','IN COMPANY','Assets/In Company/pic 12.png'),(4,'Brands Under the Radar – NÜUMAGO','Tatenda Ndoro','Brands','2025-07-07','NÜUMAGO','Assets/Nuumago/Cover Nothing.png'),(5,'Local Sound Check – Joshua Futura','Tatenda Ndoro','Music','2025-07-09','Joshua Futura','Assets/Joshua/Background No Extras.png'),(6,'Brands Under the Radar – THEODD','Tatenda Ndoro','Design','2025-07-11','THEODD','Assets/TheOdd/Cover Back.png');
/*!40000 ALTER TABLE `articles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instagram_posts`
--

DROP TABLE IF EXISTS `instagram_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instagram_posts` (
  `post_id` int NOT NULL,
  `post_date` date DEFAULT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `views` int DEFAULT NULL,
  `likes` int DEFAULT NULL,
  `comments` int DEFAULT NULL,
  `saves` int DEFAULT NULL,
  `shares` int DEFAULT NULL,
  PRIMARY KEY (`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instagram_posts`
--

LOCK TABLES `instagram_posts` WRITE;
/*!40000 ALTER TABLE `instagram_posts` DISABLE KEYS */;
INSERT INTO `instagram_posts` VALUES (1,'2025-07-01','Sumayya Vally feature',1840,220,18,44,26),(2,'2025-07-03','Brands Under the Radar – IN COMPANY Glassware',1735,210,15,38,21),(3,'2025-07-05','Afrofuturism 2 – Part 2',1560,200,14,33,19),(4,'2025-07-07','Nüumago Accessories Reimagined',1490,188,11,28,16),(5,'2025-07-09','Joshua Futura – The Hood Fav',1650,205,16,37,22),(6,'2025-07-11','TheOdd – Where Dysphoria Meets Design',1590,192,12,29,18);
/*!40000 ALTER TABLE `instagram_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'cordonia_data'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-23 10:13:15
