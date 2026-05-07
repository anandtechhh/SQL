-- MySQL dump 10.13  Distrib 8.0.46, for macos15 (x86_64)
--
-- Host: 127.0.0.1    Database: practice_db
-- ------------------------------------------------------
-- Server version	9.7.0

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

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '6884843a-484b-11f1-a153-945e1c71e421:1-93';

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `department` varchar(50) DEFAULT NULL,
  `salary` int DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Anand',22,'IT',30000,'Pune'),(2,'Rahul',25,'HR',25000,'Mumbai'),(3,'Sneha',28,'Finance',40000,'Delhi'),(4,'Amit',30,'IT',50000,'Pune'),(5,'Neha',24,'HR',27000,'Nagpur'),(6,'Rohit',29,'IT',45000,'Mumbai'),(7,'Priya',26,'Finance',38000,'Delhi'),(8,'Karan',31,'IT',52000,'Pune'),(9,'Pooja',27,'HR',26000,'Nagpur'),(10,'Vikas',35,'Finance',60000,'Mumbai'),(1,'Anand',22,'IT',30000,'Pune'),(2,'Rahul',25,'HR',25000,'Mumbai'),(3,'Sneha',28,'Finance',40000,'Delhi'),(4,'Amit',30,'IT',50000,'Pune'),(5,'Neha',24,'HR',27000,'Nagpur'),(6,'Rohit',29,'IT',45000,'Mumbai'),(7,'Priya',26,'Finance',38000,'Delhi'),(8,'Karan',31,'IT',52000,'Pune'),(9,'Pooja',27,'HR',26000,'Nagpur'),(10,'Vikas',35,'Finance',60000,'Mumbai'),(1,'Anand',22,'IT',30000,'Pune'),(2,'Rahul',25,'HR',25000,'Mumbai'),(3,'Sneha',28,'Finance',40000,'Delhi'),(4,'Amit',30,'IT',50000,'Pune'),(5,'Neha',24,'HR',27000,'Nagpur'),(6,'Rohit',29,'IT',45000,'Mumbai'),(7,'Priya',26,'Finance',38000,'Delhi'),(8,'Karan',31,'IT',52000,'Pune'),(9,'Pooja',27,'HR',26000,'Nagpur'),(10,'Vikas',35,'Finance',60000,'Mumbai');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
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

-- Dump completed on 2026-05-07 19:01:06
