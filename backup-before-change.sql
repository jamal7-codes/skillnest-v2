-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: skillnest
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
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(40) NOT NULL,
  `description` text,
  `created_at` date NOT NULL DEFAULT (curdate()),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nom` (`nom`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Web Development','Learn to build websites','2026-12-22'),(2,'Database','Learn database management','2026-12-22'),(3,'Programming','Learn programming languages','2026-12-22'),(4,'Design','Learn UI and UX design','2026-12-22'),(5,'Cybersecurity','Learn online security','2026-12-22'),(6,'Data Science','Learn data analysis','2026-12-22');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(40) NOT NULL,
  `short_description` varchar(200) NOT NULL,
  `formateur` varchar(40) NOT NULL,
  `nevo` enum('debutant','intermediare','avance') NOT NULL,
  `lang` enum('fr','en','ar','tmz') NOT NULL DEFAULT 'fr',
  `duration_hours` decimal(5,2) NOT NULL,
  `statuss` enum('published','draft') NOT NULL DEFAULT 'draft',
  `registrants` int NOT NULL DEFAULT '0',
  `score` decimal(2,1) DEFAULT NULL,
  `prix` decimal(8,2) NOT NULL DEFAULT '0.00',
  `published_at` date DEFAULT NULL,
  `category_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `courses_chk_1` CHECK ((`duration_hours` > 0)),
  CONSTRAINT `courses_chk_2` CHECK ((`score` between 0 and 5)),
  CONSTRAINT `courses_chk_3` CHECK ((`prix` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (1,'HTML Fundamentals','Learn HTML from zero','Ahmed Benali','debutant','fr',10.00,'published',120,4.5,0.00,'2026-01-10',1),(2,'CSS Masterclass','Learn modern CSS styling','Sara Amrani','intermediare','en',15.00,'published',85,4.8,150.00,'2026-02-15',1),(3,'JavaScript Basics','Learn JavaScript fundamentals','Youssef Karim','debutant','ar',20.00,'published',200,4.2,0.00,'2026-03-05',1),(4,'React Advanced','Build advanced React applications','Ahmed Benali','avance','en',30.00,'draft',60,4.9,300.00,NULL,1),(5,'Responsive Web Design','Create responsive websites','Fatima Zahra','intermediare','fr',12.00,'published',90,4.3,100.00,'2026-04-12',1),(6,'SQL Fundamentals','Learn SQL queries','Omar Hassan','debutant','fr',12.00,'published',150,4.6,0.00,'2026-01-20',2),(7,'MySQL Advanced','Master MySQL databases','Sara Amrani','avance','en',25.00,'published',45,4.7,250.00,'2026-05-10',2),(8,'Database Design','Learn relational modeling','Youssef Karim','intermediare','ar',18.00,'draft',70,4.4,180.00,NULL,2),(9,'Database Administration','Manage database servers','Omar Hassan','avance','fr',28.00,'published',30,4.8,350.00,'2026-06-18',2),(10,'Python for Beginners','Start programming with Python','Mohamed Ali','debutant','en',20.00,'published',180,4.5,0.00,'2026-02-05',3),(11,'PHP Fundamentals','Learn PHP programming','Khalid Mansouri','debutant','fr',16.00,'published',65,4.1,120.00,'2026-03-20',3),(12,'Object Oriented Programming','Understand OOP concepts','Mohamed Ali','intermediare','ar',22.00,'draft',55,4.6,200.00,NULL,3),(13,'Java Advanced','Master advanced Java','Hassan Rami','avance','en',35.00,'published',40,4.9,400.00,'2026-07-10',3),(14,'UI Design Basics','Learn user interface design','Nadia Karim','debutant','fr',10.00,'published',110,4.3,0.00,'2026-01-25',4),(15,'UX Research','Understand user experience','Nadia Karim','intermediare','en',14.00,'published',50,4.7,160.00,'2026-08-15',4),(16,'Figma Masterclass','Design interfaces with Figma','Fatima Zahra','avance','ar',20.00,'draft',75,4.8,220.00,NULL,4),(17,'Cybersecurity Introduction','Learn basic online security','Hassan Rami','debutant','en',12.00,'published',130,4.4,0.00,'2026-04-20',5),(18,'Network Security','Protect computer networks','Khalid Mansouri','intermediare','fr',24.00,'published',35,4.6,280.00,'2026-09-05',5),(19,'Ethical Hacking','Introduction to ethical hacking','Hassan Rami','avance','ar',30.00,'published',0,NULL,450.00,'2026-10-12',5),(20,'Data Analysis with Python','Analyze data using Python','Mohamed Ali','intermediare','en',20.00,'published',90,4.7,200.00,'2026-05-25',6),(21,'Excel for Data Analysis','Analyze data with Excel','Nadia Karim','debutant','fr',8.00,'published',160,4.2,0.00,'2026-06-05',6),(22,'Machine Learning Basics','Introduction to machine learning','Omar Hassan','intermediare','ar',25.00,'published',65,4.8,320.00,'2026-11-10',6),(23,'Deep Learning','Learn neural networks','Youssef Karim','avance','en',40.00,'published',0,NULL,500.00,'2026-12-01',6),(24,'Data Visualization','Create meaningful data charts','Fatima Zahra','debutant','fr',10.00,'published',40,4.5,90.00,'2026-07-20',6);
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-24 11:05:38
