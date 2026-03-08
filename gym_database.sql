-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: gym_database
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `member`
--

DROP TABLE IF EXISTS `member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member` (
  `member_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`member_id`),
  KEY `idx_member_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member`
--

LOCK TABLES `member` WRITE;
/*!40000 ALTER TABLE `member` DISABLE KEYS */;
INSERT INTO `member` VALUES (1,'Craig',21,'0771000001',NULL),(2,'Anna',24,'0771000002',NULL),(3,'John',29,'0771000003',NULL),(4,'Lisa',22,'0771000004',NULL),(5,'Brian',27,'0771000005',NULL),(6,'Kevin',31,'0771000006',NULL),(7,'Maria',26,'0771000007',NULL),(8,'Daniel',23,'0771000008',NULL),(9,'Sophia',28,'0771000009',NULL),(10,'James',35,'0771000010',NULL),(11,'Tariro',21,'0771000011',NULL),(12,'Nyasha',25,'0771000012',NULL);
/*!40000 ALTER TABLE `member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `membership`
--

DROP TABLE IF EXISTS `membership`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `membership` (
  `membership_id` int NOT NULL,
  `member_id` int DEFAULT NULL,
  `membership_type` varchar(30) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `fee` int DEFAULT NULL,
  PRIMARY KEY (`membership_id`),
  KEY `membership_ibfk_1` (`member_id`),
  CONSTRAINT `membership_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `member` (`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `membership`
--

LOCK TABLES `membership` WRITE;
/*!40000 ALTER TABLE `membership` DISABLE KEYS */;
INSERT INTO `membership` VALUES (1,1,'Premium','2026-01-01','2026-12-31',NULL),(2,2,'Standard','2026-02-01','2026-08-01',NULL),(3,3,'Premium','2026-03-01','2027-03-01',NULL),(4,4,'Basic','2026-01-15','2026-07-15',NULL),(5,5,'Standard','2026-04-01','2026-10-01',NULL),(6,6,'Premium','2026-01-20','2027-01-20',NULL),(7,7,'Basic','2026-02-10','2026-08-10',NULL),(8,8,'Standard','2026-03-05','2026-09-05',NULL),(9,9,'Premium','2026-04-15','2027-04-15',NULL),(10,10,'Basic','2026-01-01','2026-06-01',NULL),(11,11,'Standard','2026-02-20','2026-08-20',NULL),(12,12,'Premium','2026-03-10','2027-03-10',NULL);
/*!40000 ALTER TABLE `membership` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `membertrainersessions`
--

DROP TABLE IF EXISTS `membertrainersessions`;
/*!50001 DROP VIEW IF EXISTS `membertrainersessions`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `membertrainersessions` AS SELECT 
 1 AS `member_name`,
 1 AS `trainer_name`,
 1 AS `session_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `temptable`
--

DROP TABLE IF EXISTS `temptable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temptable` (
  `temp_id` int NOT NULL,
  `description` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`temp_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temptable`
--

LOCK TABLES `temptable` WRITE;
/*!40000 ALTER TABLE `temptable` DISABLE KEYS */;
/*!40000 ALTER TABLE `temptable` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trainer`
--

DROP TABLE IF EXISTS `trainer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trainer` (
  `trainer_id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `specialization` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`trainer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trainer`
--

LOCK TABLES `trainer` WRITE;
/*!40000 ALTER TABLE `trainer` DISABLE KEYS */;
INSERT INTO `trainer` VALUES (1,'Mike','Strength Training'),(2,'Sarah','Yoga'),(3,'David','Cardio'),(4,'Emma','Crossfit'),(5,'Lucas','Bodybuilding'),(6,'Olivia','Pilates'),(7,'Noah','Weight Loss'),(8,'Ava','HIIT'),(9,'Ethan','Rehabilitation'),(10,'Mia','Aerobics'),(11,'Liam','Nutrition'),(12,'Grace','Endurance Training');
/*!40000 ALTER TABLE `trainer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workoutsession`
--

DROP TABLE IF EXISTS `workoutsession`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workoutsession` (
  `session_id` int NOT NULL,
  `member_id` int DEFAULT NULL,
  `trainer_id` int DEFAULT NULL,
  `session_date` date DEFAULT NULL,
  PRIMARY KEY (`session_id`),
  KEY `trainer_id` (`trainer_id`),
  KEY `workoutsession_ibfk_1` (`member_id`),
  CONSTRAINT `workoutsession_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `member` (`member_id`),
  CONSTRAINT `workoutsession_ibfk_2` FOREIGN KEY (`trainer_id`) REFERENCES `trainer` (`trainer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workoutsession`
--

LOCK TABLES `workoutsession` WRITE;
/*!40000 ALTER TABLE `workoutsession` DISABLE KEYS */;
INSERT INTO `workoutsession` VALUES (1,1,1,'2026-03-01'),(2,2,2,'2026-03-02'),(3,3,3,'2026-03-03'),(4,4,4,'2026-03-04'),(5,5,5,'2026-03-05'),(6,6,6,'2026-03-06'),(7,7,7,'2026-03-07'),(8,8,8,'2026-03-08'),(9,9,9,'2026-03-09'),(10,10,10,'2026-03-10'),(11,11,11,'2026-03-11'),(12,12,12,'2026-03-12'),(13,1,2,'2026-03-15'),(14,1,3,'2026-03-16');
/*!40000 ALTER TABLE `workoutsession` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `membertrainersessions`
--

/*!50001 DROP VIEW IF EXISTS `membertrainersessions`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `membertrainersessions` AS select `m`.`name` AS `member_name`,`t`.`name` AS `trainer_name`,`ws`.`session_date` AS `session_date` from ((`workoutsession` `ws` join `trainer` `t` on((`ws`.`trainer_id` = `t`.`trainer_id`))) join `member` `m` on((`ws`.`member_id` = `m`.`member_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-08 19:17:04
