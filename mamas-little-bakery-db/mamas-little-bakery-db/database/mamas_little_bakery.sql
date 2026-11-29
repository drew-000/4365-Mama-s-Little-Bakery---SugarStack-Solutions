-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Database: mamas_little_bakery (sample data)
-- ------------------------------------------------------
-- Server version	8.4.9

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
-- Current Database: `mamas_little_bakery`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `mamas_little_bakery` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `mamas_little_bakery`;

--
-- Table structure for table `ALLERGY_INFORMATION`
--

DROP TABLE IF EXISTS `ALLERGY_INFORMATION`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ALLERGY_INFORMATION` (
  `ALLERGY_INFO_ID` int NOT NULL AUTO_INCREMENT,
  `PRODUCT_ID` int NOT NULL,
  `DAIRY` tinyint(1) DEFAULT NULL,
  `EGGS` tinyint(1) DEFAULT NULL,
  `FISH` tinyint(1) DEFAULT NULL,
  `SHELLFISH` tinyint(1) DEFAULT NULL,
  `SOY` tinyint(1) DEFAULT NULL,
  `SESAME` tinyint(1) DEFAULT NULL,
  `WHEAT` tinyint(1) DEFAULT NULL,
  `PEANUTS` tinyint(1) DEFAULT NULL,
  `TREE_NUTS` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`ALLERGY_INFO_ID`),
  UNIQUE KEY `UQ_ALLERGY_PRODUCT` (`PRODUCT_ID`),
  CONSTRAINT `FK_ALLERGY_PRODUCT` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `PRODUCT` (`PRODUCT_ID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ALLERGY_INFORMATION`
--

LOCK TABLES `ALLERGY_INFORMATION` WRITE;
/*!40000 ALTER TABLE `ALLERGY_INFORMATION` DISABLE KEYS */;
INSERT INTO `ALLERGY_INFORMATION` VALUES (1,1,0,0,0,0,0,0,1,0,0),(2,2,0,0,0,0,0,0,1,0,0),(3,3,1,1,0,0,1,0,1,0,0),(4,4,1,1,0,0,0,0,1,0,0),(5,5,1,1,0,0,0,0,1,0,0),(6,6,1,1,0,0,0,0,1,0,0),(7,7,1,1,0,0,1,0,1,0,0),(8,8,1,1,0,0,0,0,1,0,0),(9,9,1,1,0,0,0,0,1,0,0),(10,10,1,1,0,0,0,0,1,0,0),(11,11,1,1,0,0,0,0,1,0,0),(12,12,1,1,0,0,0,0,1,0,0),(13,13,1,1,0,0,0,0,1,0,0),(14,14,1,1,0,0,1,0,1,0,0),(15,15,1,1,0,0,1,0,1,0,NULL),(16,16,1,1,0,0,0,0,1,0,0),(17,17,1,1,0,0,0,0,1,0,0),(18,18,1,1,0,0,1,0,1,0,NULL);
/*!40000 ALTER TABLE `ALLERGY_INFORMATION` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CATERING`
--

DROP TABLE IF EXISTS `CATERING`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CATERING` (
  `CATERING_ID` int NOT NULL,
  `CUSTOMER_ID` int NOT NULL,
  `EVENT_ID` int NOT NULL,
  `ORDER_DATE` date DEFAULT NULL,
  `SERVICE_DATE` date DEFAULT NULL,
  `HEAD_COUNT` int DEFAULT NULL,
  `STATUS` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`CATERING_ID`),
  KEY `FK_CATERING_CUSTOMER` (`CUSTOMER_ID`),
  KEY `FK_CATERING_EVENT` (`EVENT_ID`),
  CONSTRAINT `FK_CATERING_CUSTOMER` FOREIGN KEY (`CUSTOMER_ID`) REFERENCES `CUSTOMER` (`CUSTOMER_ID`),
  CONSTRAINT `FK_CATERING_EVENT` FOREIGN KEY (`EVENT_ID`) REFERENCES `EVENT` (`EVENT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CATERING`
--

LOCK TABLES `CATERING` WRITE;
/*!40000 ALTER TABLE `CATERING` DISABLE KEYS */;
INSERT INTO `CATERING` VALUES (1,1,1,'2026-03-10','2026-05-16',120,'Completed'),(2,5,2,'2026-05-15','2026-06-20',25,'Completed'),(3,8,3,'2026-06-01','2026-07-15',80,'Completed'),(4,3,4,'2026-07-10','2026-08-08',50,'Completed'),(5,7,5,'2026-08-01','2026-09-12',35,'Completed'),(6,10,6,'2026-09-05','2026-10-17',150,'Completed'),(7,12,7,'2026-10-25','2026-11-20',60,'Scheduled'),(8,13,8,'2026-11-01','2026-12-19',40,'Scheduled'),(9,15,9,'2026-10-15','2027-01-02',75,'Scheduled'),(10,17,10,'2026-10-20','2027-04-24',110,'Scheduled');
/*!40000 ALTER TABLE `CATERING` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CUSTOMER`
--

DROP TABLE IF EXISTS `CUSTOMER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CUSTOMER` (
  `CUSTOMER_ID` int NOT NULL,
  `CUST_FNAME` varchar(50) NOT NULL,
  `CUST_LNAME` varchar(50) NOT NULL,
  `CUST_EMAIL` varchar(50) NOT NULL,
  `CUST_PHONE` varchar(20) NOT NULL,
  `CUST_JOINDATE` date NOT NULL,
  `LOYALTY_ID` int DEFAULT NULL,
  `LOYALTY_JOINDATE` date DEFAULT NULL,
  PRIMARY KEY (`CUSTOMER_ID`),
  KEY `FK_CUSTOMER_LOYALTY` (`LOYALTY_ID`),
  CONSTRAINT `FK_CUSTOMER_LOYALTY` FOREIGN KEY (`LOYALTY_ID`) REFERENCES `LOYALTY_PROGRAM` (`LOYALTY_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CUSTOMER`
--

LOCK TABLES `CUSTOMER` WRITE;
/*!40000 ALTER TABLE `CUSTOMER` DISABLE KEYS */;
INSERT INTO `CUSTOMER` VALUES (1,'Olivia','Martinez','olivia.martinez@example.com','713-555-0101','2025-01-15',1,'2025-01-15'),(2,'James','Wilson','james.wilson@example.com','713-555-0102','2025-02-03',1,'2025-02-10'),(3,'Sofia','Rodriguez','sofia.rodriguez@example.com','713-555-0103','2025-02-18',1,'2025-03-01'),(4,'Noah','Thompson','noah.thompson@example.com','713-555-0104','2025-03-09',NULL,NULL),(5,'Emma','Johnson','emma.johnson@example.com','713-555-0105','2025-03-22',1,'2025-03-22'),(6,'Liam','Garcia','liam.garcia@example.com','713-555-0106','2025-04-10',NULL,NULL),(7,'Isabella','Brown','isabella.brown@example.com','713-555-0107','2025-04-25',1,'2025-05-02'),(8,'Ethan','Davis','ethan.davis@example.com','713-555-0108','2025-05-14',1,'2025-05-14'),(9,'Mia','Hernandez','mia.hernandez@example.com','713-555-0109','2025-06-02',NULL,NULL),(10,'Benjamin','Lee','benjamin.lee@example.com','713-555-0110','2025-06-19',1,'2025-07-01'),(11,'Ava','Robinson','ava.robinson@example.com','713-555-0111','2025-07-07',NULL,NULL),(12,'Lucas','Anderson','lucas.anderson@example.com','713-555-0112','2025-07-24',1,'2025-08-01'),(13,'Charlotte','Nguyen','charlotte.nguyen@example.com','713-555-0113','2025-08-12',1,'2025-08-12'),(14,'Daniel','Lopez','daniel.lopez@example.com','713-555-0114','2025-09-01',NULL,NULL),(15,'Amelia','Clark','amelia.clark@example.com','713-555-0115','2025-09-17',1,'2025-09-25'),(16,'Mateo','Ramirez','mateo.ramirez@example.com','713-555-0116','2025-10-06',NULL,NULL),(17,'Harper','Mitchell','harper.mitchell@example.com','713-555-0117','2025-11-03',1,'2025-11-03'),(18,'Alexander','Flores','alexander.flores@example.com','713-555-0118','2026-01-16',NULL,NULL),(19,'Evelyn','Carter','evelyn.carter@example.com','713-555-0119','2026-03-08',1,'2026-03-15'),(20,'Sebastian','Torres','sebastian.torres@example.com','713-555-0120','2026-05-20',NULL,NULL);
/*!40000 ALTER TABLE `CUSTOMER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CUSTOMER_ORDER`
--

DROP TABLE IF EXISTS `CUSTOMER_ORDER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CUSTOMER_ORDER` (
  `ORDER_ID` int NOT NULL,
  `CUSTOMER_ID` int NOT NULL,
  `STORELOCATION_ID` int NOT NULL,
  `ORDER_TIME` datetime DEFAULT NULL,
  `ORDER_STATUS` varchar(30) DEFAULT NULL,
  `CHANNEL_ID` int NOT NULL,
  PRIMARY KEY (`ORDER_ID`),
  KEY `FK_CUSTOMER_ORDER_CUSTOMER` (`CUSTOMER_ID`),
  KEY `FK_CUSTOMER_ORDER_STORE` (`STORELOCATION_ID`),
  KEY `FK_CUSTOMER_ORDER_CHANNEL` (`CHANNEL_ID`),
  CONSTRAINT `FK_CUSTOMER_ORDER_CHANNEL` FOREIGN KEY (`CHANNEL_ID`) REFERENCES `SALES_CHANNEL` (`CHANNEL_ID`),
  CONSTRAINT `FK_CUSTOMER_ORDER_CUSTOMER` FOREIGN KEY (`CUSTOMER_ID`) REFERENCES `CUSTOMER` (`CUSTOMER_ID`),
  CONSTRAINT `FK_CUSTOMER_ORDER_STORE` FOREIGN KEY (`STORELOCATION_ID`) REFERENCES `STORE_LOCATION` (`STORE_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CUSTOMER_ORDER`
--

LOCK TABLES `CUSTOMER_ORDER` WRITE;
/*!40000 ALTER TABLE `CUSTOMER_ORDER` DISABLE KEYS */;
INSERT INTO `CUSTOMER_ORDER` VALUES (1,1,1,'2025-02-12 10:15:00','Completed',1),(2,2,2,'2025-03-05 11:30:00','Completed',2),(3,4,1,'2025-03-15 09:45:00','Completed',1),(4,6,3,'2025-04-12 14:20:00','Completed',3),(5,3,1,'2025-05-10 10:30:00','Completed',4),(6,5,2,'2025-05-11 12:15:00','Completed',1),(7,9,1,'2025-06-10 08:40:00','Completed',1),(8,4,2,'2025-06-20 15:25:00','Completed',2),(9,7,3,'2025-07-07 11:10:00','Completed',4),(10,6,1,'2025-07-20 13:45:00','Completed',3),(11,8,2,'2025-08-03 09:20:00','Completed',1),(12,10,3,'2025-08-15 16:10:00','Completed',2),(13,9,1,'2025-08-21 10:55:00','Completed',4),(14,11,2,'2025-09-10 12:30:00','Completed',1),(15,4,3,'2025-09-25 15:15:00','Completed',3),(16,12,1,'2025-10-10 08:35:00','Completed',2),(17,14,2,'2025-10-19 14:50:00','Completed',1),(18,6,3,'2025-11-05 11:25:00','Completed',4),(19,13,1,'2025-11-25 10:10:00','Completed',2),(20,15,2,'2025-12-22 13:20:00','Completed',4),(21,9,1,'2025-12-23 09:30:00','Completed',1),(22,17,3,'2025-12-24 11:40:00','Completed',2),(23,4,1,'2026-01-08 10:20:00','Completed',1),(24,18,2,'2026-01-17 12:45:00','Completed',4),(25,1,1,'2026-02-12 09:15:00','Completed',2),(26,6,3,'2026-02-14 14:10:00','Completed',3),(27,2,2,'2026-02-14 11:35:00','Completed',1),(28,19,1,'2026-03-08 10:25:00','Completed',4),(29,9,3,'2026-03-10 15:40:00','Completed',2),(30,16,2,'2026-03-22 13:05:00','Completed',1),(31,4,1,'2026-04-04 09:50:00','Completed',4),(32,3,2,'2026-04-05 12:15:00','Completed',1),(33,5,3,'2026-04-15 10:40:00','Completed',2),(34,6,1,'2026-05-09 11:25:00','Completed',3),(35,7,2,'2026-05-10 14:30:00','Completed',4),(36,20,3,'2026-05-22 10:15:00','Completed',1),(37,9,1,'2026-06-01 08:45:00','Completed',2),(38,8,2,'2026-06-11 16:20:00','Completed',3),(39,10,3,'2026-06-20 12:50:00','Completed',4),(40,4,1,'2026-07-05 10:10:00','Completed',1),(41,11,2,'2026-07-12 14:25:00','Completed',2),(42,12,3,'2026-07-18 11:40:00','Completed',4),(43,6,1,'2026-07-29 15:05:00','Completed',3),(44,13,2,'2026-08-01 09:30:00','Completed',1),(45,14,3,'2026-08-09 13:15:00','Completed',2),(46,9,1,'2026-08-17 10:55:00','Completed',4),(47,15,2,'2026-08-23 16:30:00','Completed',1),(48,16,3,'2026-09-02 11:20:00','Completed',3),(49,4,1,'2026-09-12 09:45:00','Completed',2),(50,17,2,'2026-09-19 14:10:00','Completed',4),(51,18,3,'2026-09-22 12:35:00','Completed',1),(52,6,1,'2026-09-28 15:50:00','Completed',3),(53,19,2,'2026-10-02 10:25:00','Completed',2),(54,9,3,'2026-10-04 13:40:00','Completed',4),(55,20,1,'2026-10-11 09:15:00','Completed',1),(56,1,2,'2026-10-15 14:30:00','Completed',3),(57,4,3,'2026-10-18 11:05:00','Completed',2),(58,2,1,'2026-10-22 16:15:00','Completed',4),(59,6,2,'2026-10-27 10:50:00','Completed',1),(60,9,1,'2026-11-05 12:20:00','Completed',3);
/*!40000 ALTER TABLE `CUSTOMER_ORDER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DELIVERY`
--

DROP TABLE IF EXISTS `DELIVERY`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DELIVERY` (
  `DELIVERY_ID` int NOT NULL AUTO_INCREMENT,
  `ORDER_ID` int NOT NULL,
  `STORE_ID` int NOT NULL,
  `EMPLOYEE_ID` int DEFAULT NULL,
  `DELIVERY_STREET` varchar(150) NOT NULL,
  `DELIVERY_ZIP_CODE` varchar(10) NOT NULL,
  `STATUS` varchar(20) NOT NULL,
  `DELIVERED_TIME` datetime DEFAULT NULL,
  PRIMARY KEY (`DELIVERY_ID`),
  KEY `ORDER_ID` (`ORDER_ID`),
  KEY `STORE_ID` (`STORE_ID`),
  KEY `EMPLOYEE_ID` (`EMPLOYEE_ID`),
  KEY `DELIVERY_ZIP_CODE` (`DELIVERY_ZIP_CODE`),
  CONSTRAINT `DELIVERY_ibfk_1` FOREIGN KEY (`ORDER_ID`) REFERENCES `CUSTOMER_ORDER` (`ORDER_ID`),
  CONSTRAINT `DELIVERY_ibfk_2` FOREIGN KEY (`STORE_ID`) REFERENCES `STORE_LOCATION` (`STORE_ID`),
  CONSTRAINT `DELIVERY_ibfk_3` FOREIGN KEY (`EMPLOYEE_ID`) REFERENCES `EMPLOYEE` (`EMPLOYEE_ID`),
  CONSTRAINT `DELIVERY_ibfk_4` FOREIGN KEY (`DELIVERY_ZIP_CODE`) REFERENCES `ZIPCODE` (`ZIP_CODE`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DELIVERY`
--

LOCK TABLES `DELIVERY` WRITE;
/*!40000 ALTER TABLE `DELIVERY` DISABLE KEYS */;
INSERT INTO `DELIVERY` VALUES (1,4,3,13,'1450 Meadowbrook Lane','77449','Delivered','2025-04-12 15:15:00'),(2,10,1,1,'820 Walker Street','77002','Delivered','2025-07-20 14:30:00'),(3,15,3,17,'2375 Cypress Meadow Drive','77449','Delivered','2025-09-25 16:10:00'),(4,26,3,13,'1890 Greenfield Court','77449','Delivered','2026-02-14 15:00:00'),(5,34,1,5,'2415 Westheimer Road','77007','Delivered','2026-05-09 12:20:00'),(6,38,2,11,'650 Heights Boulevard','77008','Delivered','2026-06-11 17:05:00'),(7,43,1,5,'1700 Montrose Boulevard','77006','Delivered','2026-07-29 15:50:00'),(8,48,3,17,'3150 Spring Creek Lane','77449','Delivered','2026-09-02 12:10:00'),(9,52,1,1,'950 Main Street','77002','Delivered','2026-09-28 16:40:00'),(10,56,2,11,'1812 Yale Street','77008','Delivered','2026-10-15 15:20:00'),(11,60,1,5,'1225 Durham Drive','77007','Delivered','2026-11-05 13:10:00');
/*!40000 ALTER TABLE `DELIVERY` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DEPARTMENT`
--

DROP TABLE IF EXISTS `DEPARTMENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DEPARTMENT` (
  `DEPARTMENT_ID` int NOT NULL AUTO_INCREMENT,
  `DEPARTMENT_NAME` varchar(30) NOT NULL,
  `DEPARTMENT_EMAIL` varchar(255) NOT NULL,
  `IS_ACTIVE` tinyint(1) NOT NULL,
  `ANNUAL_BUDGET` decimal(10,2) NOT NULL,
  PRIMARY KEY (`DEPARTMENT_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DEPARTMENT`
--

LOCK TABLES `DEPARTMENT` WRITE;
/*!40000 ALTER TABLE `DEPARTMENT` DISABLE KEYS */;
INSERT INTO `DEPARTMENT` VALUES (1,'Bakery Production','production@mamaslittlebakery.example',1,250000.00),(2,'Sales & Customer Service','sales@mamaslittlebakery.example',1,120000.00),(3,'Inventory & Purchasing','inventory@mamaslittlebakery.example',1,95000.00),(4,'Catering & Events','catering@mamaslittlebakery.example',1,110000.00),(5,'Administration','admin@mamaslittlebakery.example',1,85000.00);
/*!40000 ALTER TABLE `DEPARTMENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DISCOUNT`
--

DROP TABLE IF EXISTS `DISCOUNT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DISCOUNT` (
  `DISCOUNT_ID` int NOT NULL,
  `DISCOUNT_NAME` varchar(100) DEFAULT NULL,
  `DISCOUNT_TYPE` varchar(100) DEFAULT NULL,
  `DISCOUNT_VALUE` decimal(6,2) DEFAULT NULL,
  PRIMARY KEY (`DISCOUNT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DISCOUNT`
--

LOCK TABLES `DISCOUNT` WRITE;
/*!40000 ALTER TABLE `DISCOUNT` DISABLE KEYS */;
INSERT INTO `DISCOUNT` VALUES (1,'First-Time Customer','Percentage',10.00),(2,'Loyalty Member','Percentage',5.00),(3,'Student Discount','Percentage',10.00),(4,'Senior Discount','Percentage',10.00),(5,'Birthday Discount','Percentage',15.00),(6,'Catering Order Discount','Percentage',10.00),(7,'Bulk Order Discount','Percentage',5.00),(8,'Holiday Special','Percentage',20.00),(9,'Bakery Anniversary','Fixed Amount',3.00),(10,'New Product Promotion','Fixed Amount',2.00);
/*!40000 ALTER TABLE `DISCOUNT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `EMPLOYEE`
--

DROP TABLE IF EXISTS `EMPLOYEE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EMPLOYEE` (
  `EMPLOYEE_ID` int NOT NULL AUTO_INCREMENT,
  `STORE_ID` int NOT NULL,
  `ROLE_ID` int NOT NULL,
  `DEPARTMENT_ID` int NOT NULL,
  `EMPLOYEE_FNAME` varchar(10) NOT NULL,
  `EMPLOYEE_LNAME` varchar(120) NOT NULL,
  `HIRE_DATE` date NOT NULL,
  `CURRENT_PAY` decimal(20,2) NOT NULL,
  `STATUS` varchar(30) NOT NULL,
  PRIMARY KEY (`EMPLOYEE_ID`),
  KEY `STORE_ID` (`STORE_ID`),
  KEY `ROLE_ID` (`ROLE_ID`),
  KEY `DEPARTMENT_ID` (`DEPARTMENT_ID`),
  CONSTRAINT `EMPLOYEE_ibfk_1` FOREIGN KEY (`STORE_ID`) REFERENCES `STORE_LOCATION` (`STORE_ID`),
  CONSTRAINT `EMPLOYEE_ibfk_2` FOREIGN KEY (`ROLE_ID`) REFERENCES `ROLE` (`ROLE_ID`),
  CONSTRAINT `EMPLOYEE_ibfk_3` FOREIGN KEY (`DEPARTMENT_ID`) REFERENCES `DEPARTMENT` (`DEPARTMENT_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `EMPLOYEE`
--

LOCK TABLES `EMPLOYEE` WRITE;
/*!40000 ALTER TABLE `EMPLOYEE` DISABLE KEYS */;
INSERT INTO `EMPLOYEE` VALUES (1,1,1,5,'Maria','Garcia','2024-01-15',28.00,'Active'),(2,1,2,1,'Daniel','Brooks','2024-02-10',23.00,'Active'),(3,1,3,1,'Sofia','Ramirez','2024-06-03',18.50,'Active'),(4,1,4,1,'Emily','Carter','2024-08-19',19.00,'Active'),(5,1,5,2,'James','Miller','2025-01-08',15.50,'Active'),(6,1,6,3,'Olivia','Perez','2025-03-12',20.00,'Active'),(7,2,1,5,'Carlos','Martinez','2024-03-04',29.00,'Active'),(8,2,2,1,'Isabella','Torres','2024-04-15',23.50,'Active'),(9,2,3,1,'Ethan','Wilson','2024-09-02',18.00,'Active'),(10,2,4,1,'Mia','Rodriguez','2025-01-20',19.50,'Active'),(11,2,5,2,'Noah','Davis','2025-02-17',15.00,'Active'),(12,2,7,4,'Grace','Thompson','2025-05-05',21.00,'Active'),(13,3,1,5,'Luis','Hernandez','2024-05-06',28.50,'Active'),(14,3,2,1,'Emma','Collins','2024-07-22',23.00,'Active'),(15,3,3,1,'Benjamin','Lee','2024-11-11',18.25,'Active'),(16,3,4,1,'Ava','Mitchell','2025-02-03',19.00,'Active'),(17,3,5,2,'Lucas','Anderson','2025-04-14',15.25,'Active'),(18,3,6,3,'Chloe','Nguyen','2025-06-09',20.50,'Active');
/*!40000 ALTER TABLE `EMPLOYEE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `EMPLOYEE_SHIFT`
--

DROP TABLE IF EXISTS `EMPLOYEE_SHIFT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EMPLOYEE_SHIFT` (
  `EMPLOYEE_SHIFT_ID` int NOT NULL AUTO_INCREMENT,
  `EMPLOYEE_ID` int NOT NULL,
  `SHIFT_ID` int NOT NULL,
  `STORE_ID` int NOT NULL,
  `SHIFT_DATE` date NOT NULL,
  `STATUS` varchar(20) NOT NULL DEFAULT 'Scheduled',
  PRIMARY KEY (`EMPLOYEE_SHIFT_ID`),
  UNIQUE KEY `UQ_EMPLOYEE_SHIFT` (`EMPLOYEE_ID`,`SHIFT_ID`,`SHIFT_DATE`),
  KEY `FK_EMPLOYEE_SHIFT_SHIFT` (`SHIFT_ID`),
  KEY `FK_EMPLOYEE_SHIFT_STORE` (`STORE_ID`),
  CONSTRAINT `FK_EMPLOYEE_SHIFT_EMPLOYEE` FOREIGN KEY (`EMPLOYEE_ID`) REFERENCES `EMPLOYEE` (`EMPLOYEE_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_EMPLOYEE_SHIFT_SHIFT` FOREIGN KEY (`SHIFT_ID`) REFERENCES `SHIFT` (`SHIFT_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_EMPLOYEE_SHIFT_STORE` FOREIGN KEY (`STORE_ID`) REFERENCES `STORE_LOCATION` (`STORE_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `CK_EMPLOYEE_SHIFT_STATUS` CHECK ((`STATUS` in (_utf8mb4'Scheduled',_utf8mb4'Completed',_utf8mb4'Absent')))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `EMPLOYEE_SHIFT`
--

LOCK TABLES `EMPLOYEE_SHIFT` WRITE;
/*!40000 ALTER TABLE `EMPLOYEE_SHIFT` DISABLE KEYS */;
INSERT INTO `EMPLOYEE_SHIFT` VALUES (1,1,1,1,'2026-11-09','Scheduled'),(2,8,1,2,'2026-11-09','Scheduled'),(3,14,1,3,'2026-11-09','Scheduled'),(4,5,2,1,'2026-11-09','Scheduled'),(5,11,2,2,'2026-11-09','Scheduled'),(6,17,2,3,'2026-11-09','Scheduled'),(7,2,3,1,'2026-11-10','Scheduled'),(8,9,3,2,'2026-11-10','Scheduled'),(9,15,3,3,'2026-11-10','Scheduled'),(10,4,4,1,'2026-11-10','Scheduled'),(11,10,4,2,'2026-11-10','Scheduled'),(12,16,4,3,'2026-11-10','Scheduled'),(13,3,5,1,'2026-11-11','Scheduled'),(14,8,5,2,'2026-11-11','Scheduled'),(15,14,5,3,'2026-11-11','Scheduled'),(16,6,6,1,'2026-11-11','Scheduled'),(17,12,6,2,'2026-11-11','Scheduled'),(18,18,6,3,'2026-11-11','Scheduled'),(19,1,7,1,'2026-11-12','Scheduled'),(20,7,7,2,'2026-11-12','Scheduled'),(21,13,7,3,'2026-11-12','Scheduled'),(22,5,8,1,'2026-11-12','Scheduled'),(23,11,8,2,'2026-11-12','Scheduled'),(24,17,8,3,'2026-11-12','Scheduled'),(25,2,9,1,'2026-11-13','Scheduled'),(26,9,9,2,'2026-11-13','Scheduled'),(27,15,9,3,'2026-11-13','Scheduled'),(28,4,10,1,'2026-11-13','Scheduled'),(29,10,10,2,'2026-11-13','Scheduled'),(30,16,10,3,'2026-11-13','Scheduled');
/*!40000 ALTER TABLE `EMPLOYEE_SHIFT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `EVENT`
--

DROP TABLE IF EXISTS `EVENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EVENT` (
  `EVENT_ID` int NOT NULL,
  `EVENT_NAME` varchar(100) DEFAULT NULL,
  `EVENT_TYPE` varchar(20) DEFAULT NULL,
  `EVENT_DATE` date DEFAULT NULL,
  `VENUE` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`EVENT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `EVENT`
--

LOCK TABLES `EVENT` WRITE;
/*!40000 ALTER TABLE `EVENT` DISABLE KEYS */;
INSERT INTO `EVENT` VALUES (1,'Johnson Wedding Reception','Wedding','2026-05-16','Willow Creek Event Hall'),(2,'Emma\'s 10th Birthday','Birthday','2026-06-20','Private Residence'),(3,'Summer Employee Appreciation','Corporate','2026-07-15','Houston Business Center'),(4,'Martinez Graduation Party','Graduation','2026-08-08','Oakwood Community Center'),(5,'Rivera Baby Shower','Baby Shower','2026-09-12','Rose Garden Event Space'),(6,'Fall Charity Fundraiser','Fundraiser','2026-10-17','Houston Civic Center'),(7,'Thanksgiving Office Luncheon','Corporate','2026-11-20','Downtown Houston Office'),(8,'Holiday Family Gathering','Holiday','2026-12-19','Private Residence'),(9,'New Year Celebration','Holiday','2027-01-02','Lakeside Banquet Hall'),(10,'Spring Wedding Reception','Wedding','2027-04-24','Magnolia Gardens Venue');
/*!40000 ALTER TABLE `EVENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `EXPENSE`
--

DROP TABLE IF EXISTS `EXPENSE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EXPENSE` (
  `EXPENSE_ID` int NOT NULL AUTO_INCREMENT,
  `STORE_ID` int NOT NULL,
  `SUPPLIER_ID` int NOT NULL,
  `EMPLOYEE_ID` int NOT NULL,
  `CATEGORY` varchar(120) NOT NULL,
  `AMOUNT` decimal(20,2) NOT NULL,
  `EXPENSE_DATE` date NOT NULL DEFAULT (curdate()),
  PRIMARY KEY (`EXPENSE_ID`),
  KEY `FK_EXPENSE_STORE` (`STORE_ID`),
  KEY `FK_EXPENSE_SUPPLIER` (`SUPPLIER_ID`),
  KEY `FK_EXPENSE_EMPLOYEE` (`EMPLOYEE_ID`),
  CONSTRAINT `FK_EXPENSE_EMPLOYEE` FOREIGN KEY (`EMPLOYEE_ID`) REFERENCES `EMPLOYEE` (`EMPLOYEE_ID`),
  CONSTRAINT `FK_EXPENSE_STORE` FOREIGN KEY (`STORE_ID`) REFERENCES `STORE_LOCATION` (`STORE_ID`),
  CONSTRAINT `FK_EXPENSE_SUPPLIER` FOREIGN KEY (`SUPPLIER_ID`) REFERENCES `SUPPLIER` (`SUPPLIER_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `EXPENSE`
--

LOCK TABLES `EXPENSE` WRITE;
/*!40000 ALTER TABLE `EXPENSE` DISABLE KEYS */;
INSERT INTO `EXPENSE` VALUES (1,1,1,6,'Ingredients',450.00,'2025-10-08'),(2,2,2,7,'Ingredients',325.50,'2025-11-12'),(3,3,3,18,'Ingredients',280.75,'2025-11-20'),(4,1,4,6,'Ingredients',195.00,'2025-12-10'),(5,1,5,6,'Produce',210.00,'2026-01-15'),(6,2,6,7,'Baking Supplies',175.50,'2026-02-10'),(7,3,7,18,'Ingredients',240.00,'2026-02-25'),(8,1,8,6,'Ingredients',190.75,'2026-03-18'),(9,2,9,7,'Baking Supplies',125.00,'2026-04-09'),(10,3,10,18,'Emergency Restock',385.00,'2026-05-14'),(11,1,11,6,'Packaging',220.00,'2026-06-03'),(12,2,12,7,'Packaging',175.25,'2026-06-22'),(13,1,1,6,'Ingredients',520.00,'2026-07-03'),(14,2,2,7,'Ingredients',410.00,'2026-07-07'),(15,3,3,18,'Ingredients',365.50,'2026-07-11'),(16,1,4,6,'Ingredients',285.75,'2026-07-16'),(17,2,5,7,'Produce',310.00,'2026-07-22'),(18,3,6,18,'Baking Supplies',195.50,'2026-07-28'),(19,1,7,6,'Ingredients',340.00,'2026-08-02'),(20,2,8,7,'Ingredients',275.25,'2026-08-08'),(21,3,9,18,'Baking Supplies',160.00,'2026-08-13'),(22,1,10,6,'Emergency Restock',425.00,'2026-08-18'),(23,2,11,7,'Packaging',290.50,'2026-08-23'),(24,3,12,18,'Packaging',215.75,'2026-08-29'),(25,1,1,6,'Ingredients',575.00,'2026-09-04'),(26,2,2,7,'Ingredients',435.25,'2026-09-09'),(27,3,3,18,'Ingredients',390.00,'2026-09-14'),(28,1,4,6,'Ingredients',310.50,'2026-09-19'),(29,2,5,7,'Produce',345.00,'2026-09-23'),(30,3,6,18,'Baking Supplies',225.75,'2026-09-28');
/*!40000 ALTER TABLE `EXPENSE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `GIFTCARD`
--

DROP TABLE IF EXISTS `GIFTCARD`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `GIFTCARD` (
  `GIFT_CARD_ID` int NOT NULL,
  `ORDER_ID` int NOT NULL,
  `CUSTOMER_ID` int NOT NULL,
  `STORE_ID` int NOT NULL,
  `CARD_NUMBER` varchar(20) NOT NULL,
  `INITIAL_VALUE` decimal(6,2) NOT NULL,
  `CURRENT_BALANCE` decimal(6,2) NOT NULL,
  `ISSUE_DATE` date NOT NULL,
  `EXPIRATION_DATE` date NOT NULL,
  `STATUS` varchar(20) NOT NULL,
  `GIFT_CARDcol` varchar(45) NOT NULL,
  PRIMARY KEY (`GIFT_CARD_ID`),
  UNIQUE KEY `ORDER_ID_UNIQUE` (`ORDER_ID`),
  UNIQUE KEY `GIFT_CARD_ID_UNIQUE` (`GIFT_CARD_ID`),
  UNIQUE KEY `CUSTOMER_ID_UNIQUE` (`CUSTOMER_ID`),
  KEY `STORE_ID_idx` (`STORE_ID`),
  CONSTRAINT `CUSTOMER_ID` FOREIGN KEY (`CUSTOMER_ID`) REFERENCES `CUSTOMER` (`CUSTOMER_ID`),
  CONSTRAINT `ORDER_ID` FOREIGN KEY (`ORDER_ID`) REFERENCES `CUSTOMER_ORDER` (`ORDER_ID`),
  CONSTRAINT `STORE_ID` FOREIGN KEY (`STORE_ID`) REFERENCES `STORE_LOCATION` (`STORE_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `GIFTCARD`
--

LOCK TABLES `GIFTCARD` WRITE;
/*!40000 ALTER TABLE `GIFTCARD` DISABLE KEYS */;
INSERT INTO `GIFTCARD` VALUES (1,2,2,2,'MLB-GC-0001',25.00,10.00,'2025-03-05','2030-03-05','Active','Physical'),(2,5,3,1,'MLB-GC-0002',50.00,50.00,'2025-05-10','2030-05-10','Active','Digital'),(3,9,7,3,'MLB-GC-0003',30.00,15.00,'2025-07-07','2030-07-07','Active','Digital'),(4,11,8,2,'MLB-GC-0004',20.00,0.00,'2025-08-03','2030-08-03','Redeemed','Physical'),(5,12,10,3,'MLB-GC-0005',75.00,40.00,'2025-08-15','2030-08-15','Active','Physical'),(6,16,12,1,'MLB-GC-0006',25.00,25.00,'2025-10-10','2030-10-10','Active','Digital'),(7,19,13,1,'MLB-GC-0007',100.00,65.00,'2025-11-25','2030-11-25','Active','Physical'),(8,28,19,1,'MLB-GC-0008',40.00,20.00,'2026-03-08','2031-03-08','Active','Digital'),(9,36,20,3,'MLB-GC-0009',50.00,50.00,'2026-05-22','2031-05-22','Active','Physical'),(10,45,14,3,'MLB-GC-0010',25.00,5.00,'2026-08-09','2031-08-09','Active','Digital');
/*!40000 ALTER TABLE `GIFTCARD` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `HOLIDAY`
--

DROP TABLE IF EXISTS `HOLIDAY`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HOLIDAY` (
  `HOLIDAY_ID` int NOT NULL AUTO_INCREMENT,
  `HOLIDAY_NAME` varchar(100) NOT NULL,
  `START_DATE` date NOT NULL,
  `END_DATE` date NOT NULL,
  `DESCRIPTION` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`HOLIDAY_ID`),
  UNIQUE KEY `UQ_HOLIDAY_NAME_START` (`HOLIDAY_NAME`,`START_DATE`),
  CONSTRAINT `CK_HOLIDAY_DATES` CHECK ((`END_DATE` >= `START_DATE`))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `HOLIDAY`
--

LOCK TABLES `HOLIDAY` WRITE;
/*!40000 ALTER TABLE `HOLIDAY` DISABLE KEYS */;
INSERT INTO `HOLIDAY` VALUES (1,'Valentine\'s Day','2025-02-10','2025-02-14','Valentine themed cakes, cookies, and desserts'),(2,'Easter','2025-04-18','2025-04-20','Easter cakes, cupcakes, and seasonal pastries'),(3,'Mother\'s Day','2025-05-09','2025-05-11','Special cakes and gift boxes for mothers'),(4,'Thanksgiving','2025-11-24','2025-11-27','Thanksgiving pies, breads, and desserts'),(5,'Christmas','2025-12-20','2025-12-25','Christmas cookies, cakes, and holiday pastries'),(6,'Valentine\'s Day','2026-02-10','2026-02-14','Valentine themed cakes, cookies, and desserts'),(7,'Easter','2026-04-03','2026-04-05','Easter cakes, cupcakes, and seasonal pastries'),(8,'Mother\'s Day','2026-05-08','2026-05-10','Special cakes and gift boxes for mothers'),(9,'Thanksgiving','2026-11-23','2026-11-26','Thanksgiving pies, breads, and desserts'),(10,'Christmas','2026-12-20','2026-12-25','Christmas cookies, cakes, and holiday pastries');
/*!40000 ALTER TABLE `HOLIDAY` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `INGREDIENT`
--

DROP TABLE IF EXISTS `INGREDIENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `INGREDIENT` (
  `INGREDIENT_ID` int NOT NULL,
  `INGREDIENT_NAME` varchar(100) DEFAULT NULL,
  `UNIT_MEASURE` varchar(20) DEFAULT NULL,
  `INGREDIENT_MEASURE` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`INGREDIENT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `INGREDIENT`
--

LOCK TABLES `INGREDIENT` WRITE;
/*!40000 ALTER TABLE `INGREDIENT` DISABLE KEYS */;
INSERT INTO `INGREDIENT` VALUES (1,'All-Purpose Flour','kg','Weight'),(2,'Granulated Sugar','kg','Weight'),(3,'Brown Sugar','kg','Weight'),(4,'Unsalted Butter','kg','Weight'),(5,'Whole Milk','L','Volume'),(6,'Large Eggs','pcs','Count'),(7,'Vanilla Extract','L','Volume'),(8,'Baking Powder','kg','Weight'),(9,'Baking Soda','kg','Weight'),(10,'Salt','kg','Weight'),(11,'Cocoa Powder','kg','Weight'),(12,'Chocolate Chips','kg','Weight'),(13,'Heavy Cream','L','Volume'),(14,'Cream Cheese','kg','Weight'),(15,'Powdered Sugar','kg','Weight'),(16,'Active Dry Yeast','kg','Weight'),(17,'Ground Cinnamon','kg','Weight'),(18,'Strawberries','kg','Weight'),(19,'Blueberries','kg','Weight'),(20,'Vegetable Oil','L','Volume'),(21,'Sourdough Starter','kg','Weight'),(22,'Buttermilk','L','Volume'),(23,'Red Food Coloring','L','Volume'),(24,'Rolled Oats','kg','Weight'),(25,'Raisins','kg','Weight'),(26,'Apples','kg','Weight'),(27,'Coffee Beans','kg','Weight'),(28,'Water','L','Volume'),(29,'Ice','kg','Weight');
/*!40000 ALTER TABLE `INGREDIENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `INVENTORY`
--

DROP TABLE IF EXISTS `INVENTORY`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `INVENTORY` (
  `INVENTORY_ID` int NOT NULL,
  `INGREDIENT_ID` int NOT NULL,
  `STORE_ID` int NOT NULL,
  `CURRENT_STOCK` decimal(10,2) DEFAULT NULL,
  `MIN_STOCK` decimal(10,2) DEFAULT NULL,
  `LAST_UPDATED` datetime DEFAULT NULL,
  PRIMARY KEY (`INVENTORY_ID`),
  KEY `FK_INVENTORY_INGREDIENT` (`INGREDIENT_ID`),
  KEY `FK_INVENTORY_STORE` (`STORE_ID`),
  CONSTRAINT `FK_INVENTORY_INGREDIENT` FOREIGN KEY (`INGREDIENT_ID`) REFERENCES `INGREDIENT` (`INGREDIENT_ID`),
  CONSTRAINT `FK_INVENTORY_STORE` FOREIGN KEY (`STORE_ID`) REFERENCES `STORE_LOCATION` (`STORE_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `INVENTORY`
--

LOCK TABLES `INVENTORY` WRITE;
/*!40000 ALTER TABLE `INVENTORY` DISABLE KEYS */;
INSERT INTO `INVENTORY` VALUES (1,1,1,18.00,25.00,'2026-11-08 08:00:00'),(2,2,1,35.00,20.00,'2026-11-08 08:05:00'),(3,4,1,8.00,10.00,'2026-11-08 08:10:00'),(4,5,1,30.00,20.00,'2026-11-08 08:15:00'),(5,6,1,180.00,120.00,'2026-11-08 08:20:00'),(6,7,1,2.50,1.00,'2026-11-08 08:25:00'),(7,11,1,3.00,5.00,'2026-11-08 08:30:00'),(8,12,1,9.00,5.00,'2026-11-08 08:35:00'),(9,13,1,12.00,10.00,'2026-11-08 08:40:00'),(10,18,1,7.00,5.00,'2026-11-08 08:45:00'),(11,1,2,40.00,25.00,'2026-11-08 09:00:00'),(12,2,2,14.00,20.00,'2026-11-08 09:05:00'),(13,3,2,15.00,10.00,'2026-11-08 09:10:00'),(14,4,2,16.00,10.00,'2026-11-08 09:15:00'),(15,5,2,12.00,20.00,'2026-11-08 09:20:00'),(16,6,2,100.00,120.00,'2026-11-08 09:25:00'),(17,8,2,4.00,2.00,'2026-11-08 09:30:00'),(18,14,2,8.00,5.00,'2026-11-08 09:35:00'),(19,15,2,14.00,10.00,'2026-11-08 09:40:00'),(20,19,2,7.00,5.00,'2026-11-08 09:45:00'),(21,1,3,30.00,25.00,'2026-11-08 10:00:00'),(22,2,3,28.00,20.00,'2026-11-08 10:05:00'),(23,4,3,7.00,10.00,'2026-11-08 10:10:00'),(24,5,3,25.00,20.00,'2026-11-08 10:15:00'),(25,6,3,150.00,120.00,'2026-11-08 10:20:00'),(26,9,3,3.00,2.00,'2026-11-08 10:25:00'),(27,10,3,8.00,5.00,'2026-11-08 10:30:00'),(28,16,3,1.50,2.00,'2026-11-08 10:35:00'),(29,17,3,0.75,1.00,'2026-11-08 10:40:00'),(30,20,3,15.00,10.00,'2026-11-08 10:45:00');
/*!40000 ALTER TABLE `INVENTORY` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `INVOICE`
--

DROP TABLE IF EXISTS `INVOICE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `INVOICE` (
  `INVOICE_ID` int NOT NULL,
  `INVOICE_DATE` date DEFAULT NULL,
  `INVOICE_DUE_DATE` date DEFAULT NULL,
  `INVOICE_TOTAL` decimal(10,2) DEFAULT NULL,
  `INVOICE_STATUS` varchar(20) DEFAULT NULL,
  `CATERING_ID` int DEFAULT NULL,
  `SUPPLIER_ID` int DEFAULT NULL,
  PRIMARY KEY (`INVOICE_ID`),
  KEY `FK_INVOICE_CATERING` (`CATERING_ID`),
  KEY `FK_INVOICE_SUPPLIER` (`SUPPLIER_ID`),
  CONSTRAINT `FK_INVOICE_CATERING` FOREIGN KEY (`CATERING_ID`) REFERENCES `CATERING` (`CATERING_ID`),
  CONSTRAINT `FK_INVOICE_SUPPLIER` FOREIGN KEY (`SUPPLIER_ID`) REFERENCES `SUPPLIER` (`SUPPLIER_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `INVOICE`
--

LOCK TABLES `INVOICE` WRITE;
/*!40000 ALTER TABLE `INVOICE` DISABLE KEYS */;
INSERT INTO `INVOICE` VALUES (1,'2026-05-16','2026-05-30',1800.00,'Paid',1,NULL),(2,'2026-06-20','2026-07-04',250.00,'Paid',2,NULL),(3,'2026-07-15','2026-07-29',960.00,'Paid',3,NULL),(4,'2026-08-08','2026-08-22',650.00,'Paid',4,NULL),(5,'2026-09-12','2026-09-26',420.00,'Paid',5,NULL),(6,'2026-10-17','2026-10-31',2250.00,'Paid',6,NULL),(7,'2026-10-25','2026-11-20',720.00,'Pending',7,NULL),(8,'2026-11-01','2026-12-19',480.00,'Pending',8,NULL),(9,'2026-10-15','2027-01-02',900.00,'Pending',9,NULL),(10,'2026-10-20','2027-04-24',1650.00,'Pending',10,NULL),(11,'2026-07-03','2026-08-02',520.00,'Paid',NULL,1),(12,'2026-07-07','2026-08-06',410.00,'Paid',NULL,2),(13,'2026-07-11','2026-08-10',365.50,'Paid',NULL,3),(14,'2026-07-16','2026-08-15',285.75,'Paid',NULL,4),(15,'2026-07-22','2026-08-21',310.00,'Paid',NULL,5),(16,'2026-07-28','2026-08-27',195.50,'Paid',NULL,6);
/*!40000 ALTER TABLE `INVOICE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `LOYALTY_PROGRAM`
--

DROP TABLE IF EXISTS `LOYALTY_PROGRAM`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LOYALTY_PROGRAM` (
  `LOYALTY_ID` int NOT NULL,
  `LOYALTY_NAME` varchar(100) DEFAULT NULL,
  `LOYALTY_DESC` varchar(255) DEFAULT NULL,
  `POINTS_DOLLAR` decimal(6,2) DEFAULT NULL,
  `MIN_POINTS_REDEEM` int DEFAULT NULL,
  `LOYALTY_ISACTIVE` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`LOYALTY_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `LOYALTY_PROGRAM`
--

LOCK TABLES `LOYALTY_PROGRAM` WRITE;
/*!40000 ALTER TABLE `LOYALTY_PROGRAM` DISABLE KEYS */;
INSERT INTO `LOYALTY_PROGRAM` VALUES (1,'Mama\'s Bakery Rewards','Earn points on purchases and redeem them for discounts on future orders.',1.00,100,1);
/*!40000 ALTER TABLE `LOYALTY_PROGRAM` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `NUTRITION_INFORMATION`
--

DROP TABLE IF EXISTS `NUTRITION_INFORMATION`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `NUTRITION_INFORMATION` (
  `NUTRITION_ID` int NOT NULL,
  `PRODUCT_ID` int NOT NULL,
  `SERVING_SIZE` varchar(30) NOT NULL,
  `CALORIES` int DEFAULT NULL,
  `TOTAL_FAT_G` decimal(5,1) DEFAULT NULL,
  `SATURATED_FAT_G` decimal(5,1) DEFAULT NULL,
  `SODIUM_MG` int DEFAULT NULL,
  `TOTAL_CARBS_G` decimal(5,1) DEFAULT NULL,
  `SUGARS_G` decimal(5,1) DEFAULT NULL,
  `PROTEIN_G` decimal(5,1) DEFAULT NULL,
  `LAST_UPDATED` date NOT NULL,
  PRIMARY KEY (`NUTRITION_ID`),
  UNIQUE KEY `NUTRITION_ID_UNIQUE` (`NUTRITION_ID`),
  UNIQUE KEY `PRODUCT_ID_UNIQUE` (`PRODUCT_ID`),
  CONSTRAINT `PRODUCT_ID` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `PRODUCT` (`PRODUCT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `NUTRITION_INFORMATION`
--

LOCK TABLES `NUTRITION_INFORMATION` WRITE;
/*!40000 ALTER TABLE `NUTRITION_INFORMATION` DISABLE KEYS */;
INSERT INTO `NUTRITION_INFORMATION` VALUES (1,1,'1 slice (50g)',130,1.0,0.2,250,26.0,1.0,5.0,'2026-10-01'),(2,2,'1/4 loaf (60g)',160,1.0,0.2,330,32.0,1.5,5.0,'2026-10-01'),(3,3,'1 slice (120g)',430,22.0,12.0,310,54.0,38.0,5.0,'2026-10-02'),(4,4,'1 slice (120g)',390,18.0,10.0,280,52.0,35.0,4.0,'2026-10-02'),(5,5,'1 cupcake (85g)',290,13.0,7.0,220,40.0,29.0,3.0,'2026-10-03'),(6,6,'1 cupcake (90g)',320,15.0,8.0,250,42.0,31.0,4.0,'2026-10-03'),(7,7,'1 cookie (45g)',220,11.0,6.0,150,28.0,17.0,3.0,'2026-10-04'),(8,8,'1 cookie (45g)',200,9.0,4.5,140,29.0,16.0,3.0,'2026-10-04'),(9,9,'1 croissant (70g)',280,16.0,9.0,330,29.0,5.0,6.0,'2026-10-05'),(10,10,'1 roll (100g)',370,14.0,7.0,320,55.0,27.0,6.0,'2026-10-05'),(11,11,'1 slice (125g)',320,14.0,6.0,270,48.0,26.0,3.0,'2026-10-06'),(12,12,'1 slice (125g)',340,15.0,7.0,260,50.0,28.0,3.0,'2026-10-06'),(13,13,'1 muffin (100g)',330,12.0,3.0,360,50.0,25.0,5.0,'2026-10-07'),(14,14,'1 muffin (100g)',350,14.0,5.0,350,49.0,27.0,5.0,'2026-10-07'),(15,15,'1 brownie (75g)',310,17.0,9.0,180,38.0,28.0,4.0,'2026-10-08'),(16,16,'1 blondie (75g)',300,15.0,NULL,190,40.0,27.0,3.0,'2026-10-08'),(17,17,'1 donut (65g)',260,13.0,6.0,300,32.0,15.0,4.0,'2026-10-09'),(18,18,'1 donut (75g)',310,17.0,8.0,320,37.0,NULL,4.0,'2026-10-09');
/*!40000 ALTER TABLE `NUTRITION_INFORMATION` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ORDER_ASSIGNMENT`
--

DROP TABLE IF EXISTS `ORDER_ASSIGNMENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ORDER_ASSIGNMENT` (
  `ASSIGNMENT_ID` int NOT NULL AUTO_INCREMENT,
  `EMPLOYEE_ID` int NOT NULL,
  `PRODUCT_ID` int NOT NULL,
  `ORDER_ID` int NOT NULL,
  `ASSIGNED_TIME` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `COMPLETED_TIME` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`ASSIGNMENT_ID`),
  KEY `FK_ASSIGN_EMPLOYEE` (`EMPLOYEE_ID`),
  KEY `FK_ASSIGN_PRODUCT` (`PRODUCT_ID`),
  KEY `FK_ASSIGN_ORDER` (`ORDER_ID`),
  CONSTRAINT `FK_ASSIGN_EMPLOYEE` FOREIGN KEY (`EMPLOYEE_ID`) REFERENCES `EMPLOYEE` (`EMPLOYEE_ID`),
  CONSTRAINT `FK_ASSIGN_ORDER` FOREIGN KEY (`ORDER_ID`) REFERENCES `CUSTOMER_ORDER` (`ORDER_ID`),
  CONSTRAINT `FK_ASSIGN_PRODUCT` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `PRODUCT` (`PRODUCT_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ORDER_ASSIGNMENT`
--

LOCK TABLES `ORDER_ASSIGNMENT` WRITE;
/*!40000 ALTER TABLE `ORDER_ASSIGNMENT` DISABLE KEYS */;
INSERT INTO `ORDER_ASSIGNMENT` VALUES (1,5,3,1,'2025-02-12 10:20:00','2025-02-12 10:50:00'),(2,11,13,2,'2025-03-05 11:35:00','2025-03-05 12:00:00'),(3,3,7,3,'2025-03-15 09:50:00','2025-03-15 10:15:00'),(4,13,9,4,'2025-04-12 14:25:00','2025-04-12 14:55:00'),(5,4,4,5,'2025-05-10 10:35:00','2025-05-10 11:15:00'),(6,10,12,6,'2025-05-11 12:20:00','2025-05-11 13:00:00'),(7,5,17,7,'2025-06-10 08:45:00','2025-06-10 09:05:00'),(8,11,19,8,'2025-06-20 15:30:00','2025-06-20 15:40:00'),(9,15,7,9,'2025-07-07 11:15:00','2025-07-07 11:35:00'),(10,3,1,10,'2025-07-20 13:50:00','2025-07-20 14:20:00'),(11,8,3,11,'2025-08-03 09:25:00','2025-08-03 10:00:00'),(12,17,11,12,'2025-08-15 16:15:00','2025-08-15 16:45:00'),(13,5,8,13,'2025-08-21 11:00:00','2025-08-21 11:25:00'),(14,11,4,14,'2025-09-10 12:35:00','2025-09-10 13:10:00'),(15,16,12,15,'2025-09-25 15:20:00','2025-09-25 15:50:00'),(16,4,10,16,'2025-10-10 08:40:00','2025-10-10 09:10:00'),(17,10,5,17,'2025-10-19 14:55:00','2025-10-19 15:20:00'),(18,15,7,18,'2025-11-05 11:30:00','2025-11-05 11:55:00'),(19,3,11,19,'2025-11-25 10:15:00','2025-11-25 10:50:00'),(20,8,3,20,'2025-12-22 13:25:00','2025-12-22 14:00:00'),(21,5,7,21,'2025-12-23 09:35:00','2025-12-23 10:00:00'),(22,17,10,22,'2025-12-24 11:45:00','2025-12-24 12:10:00'),(23,3,1,23,'2026-01-08 10:25:00','2026-01-08 10:50:00'),(24,11,2,24,'2026-01-17 12:50:00','2026-01-17 13:15:00'),(25,4,3,25,'2026-02-12 09:20:00','2026-02-12 09:55:00'),(26,16,6,26,'2026-02-14 14:15:00','2026-02-14 14:45:00'),(27,10,3,27,'2026-02-14 11:40:00','2026-02-14 12:10:00'),(28,5,16,28,'2026-03-08 10:30:00','2026-03-08 10:55:00'),(29,15,13,29,'2026-03-10 15:45:00','2026-03-10 16:10:00'),(30,11,8,30,'2026-03-22 13:10:00','2026-03-22 13:35:00'),(31,3,5,31,'2026-04-04 09:55:00','2026-04-04 10:20:00'),(32,9,13,32,'2026-04-05 12:20:00','2026-04-05 12:45:00'),(33,16,16,33,'2026-04-15 10:45:00','2026-04-15 11:10:00'),(34,4,4,34,'2026-05-09 11:30:00','2026-05-09 12:05:00'),(35,10,12,35,'2026-05-10 14:35:00','2026-05-10 15:10:00'),(36,17,17,36,'2026-05-22 10:20:00','2026-05-22 10:45:00'),(37,5,19,37,'2026-06-01 08:50:00','2026-06-01 09:05:00'),(38,9,13,38,'2026-06-11 16:25:00','2026-06-11 16:45:00'),(39,15,5,39,'2026-06-20 12:55:00','2026-06-20 13:20:00'),(40,3,1,40,'2026-07-05 10:15:00','2026-07-05 10:45:00'),(41,11,14,41,'2026-07-12 14:30:00','2026-07-12 14:55:00'),(42,17,19,42,'2026-07-18 11:45:00','2026-07-18 12:00:00'),(43,4,12,43,'2026-07-29 15:10:00','2026-07-29 15:40:00'),(44,9,7,44,'2026-08-01 09:35:00','2026-08-01 10:00:00'),(45,16,10,45,'2026-08-09 13:20:00','2026-08-09 13:50:00'),(46,5,13,46,'2026-08-17 11:00:00','2026-08-17 11:25:00'),(47,10,3,47,'2026-08-23 16:35:00','2026-08-23 17:10:00'),(48,15,6,48,'2026-09-02 11:25:00','2026-09-02 11:50:00'),(49,3,4,49,'2026-09-12 09:50:00','2026-09-12 10:25:00'),(50,11,11,50,'2026-09-19 14:15:00','2026-09-19 14:50:00'),(51,17,2,51,'2026-09-22 12:40:00','2026-09-22 13:05:00'),(52,4,17,52,'2026-09-28 15:55:00','2026-09-28 16:20:00'),(53,11,19,53,'2026-10-02 10:30:00','2026-10-02 10:45:00'),(54,17,5,54,'2026-10-04 13:45:00','2026-10-04 14:10:00'),(55,5,7,55,'2026-10-11 09:20:00','2026-10-11 09:45:00'),(56,11,12,56,'2026-10-15 14:35:00','2026-10-15 15:05:00'),(57,17,3,57,'2026-10-18 11:10:00','2026-10-18 11:45:00'),(58,5,16,58,'2026-10-22 16:20:00','2026-10-22 16:45:00'),(59,11,10,59,'2026-10-27 10:55:00','2026-10-27 11:25:00'),(60,3,13,60,'2026-11-05 12:25:00','2026-11-05 12:50:00');
/*!40000 ALTER TABLE `ORDER_ASSIGNMENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ORDER_LINE`
--

DROP TABLE IF EXISTS `ORDER_LINE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ORDER_LINE` (
  `ORDER_LINE_ID` int NOT NULL AUTO_INCREMENT,
  `ORDER_ID` int NOT NULL,
  `PRODUCT_ID` int NOT NULL,
  `QUANTITY` int NOT NULL,
  `UNIT_PRICE` decimal(8,2) NOT NULL,
  PRIMARY KEY (`ORDER_LINE_ID`),
  KEY `ORDER_ID` (`ORDER_ID`),
  KEY `PRODUCT_ID` (`PRODUCT_ID`),
  CONSTRAINT `ORDER_LINE_ibfk_1` FOREIGN KEY (`ORDER_ID`) REFERENCES `CUSTOMER_ORDER` (`ORDER_ID`),
  CONSTRAINT `ORDER_LINE_ibfk_2` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `PRODUCT` (`PRODUCT_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ORDER_LINE`
--

LOCK TABLES `ORDER_LINE` WRITE;
/*!40000 ALTER TABLE `ORDER_LINE` DISABLE KEYS */;
INSERT INTO `ORDER_LINE` VALUES (1,1,3,1,38.00),(2,2,13,2,3.25),(3,3,7,4,2.50),(4,4,9,2,3.75),(5,5,4,1,35.00),(6,6,12,1,24.00),(7,7,17,3,2.00),(8,8,19,2,2.75),(9,9,7,6,2.50),(10,10,1,1,7.50),(11,11,3,1,38.00),(12,12,11,1,22.00),(13,13,8,4,2.50),(14,14,4,1,35.00),(15,15,12,1,24.00),(16,16,10,3,4.25),(17,17,5,4,3.50),(18,18,7,6,2.50),(19,19,11,2,22.00),(20,20,3,1,38.00),(21,21,7,12,2.50),(22,22,10,6,4.25),(23,23,1,2,7.50),(24,24,2,2,4.50),(25,25,3,1,38.00),(26,26,6,6,4.00),(27,27,3,1,38.00),(28,28,16,3,3.50),(29,29,13,4,3.25),(30,30,8,6,2.50),(31,31,5,6,3.50),(32,32,13,4,3.25),(33,33,16,4,3.50),(34,34,4,1,35.00),(35,35,12,1,24.00),(36,36,17,4,2.00),(37,37,19,2,2.75),(38,38,13,3,3.25),(39,39,5,6,3.50),(40,40,1,2,7.50),(41,41,14,4,3.50),(42,42,19,2,2.75),(43,43,12,1,24.00),(44,44,7,6,2.50),(45,45,10,4,4.25),(46,46,13,4,3.25),(47,47,3,1,38.00),(48,48,6,6,4.00),(49,49,4,1,35.00),(50,50,11,1,22.00),(51,51,2,2,4.50),(52,52,17,6,2.00),(53,53,19,2,2.75),(54,54,5,6,3.50),(55,55,7,8,2.50),(56,56,12,1,24.00),(57,57,3,1,38.00),(58,58,16,4,3.50),(59,59,10,4,4.25),(60,60,13,6,3.25),(61,1,6,4,4.00),(62,2,19,2,2.75),(63,5,5,6,3.50),(64,6,4,1,35.00),(65,8,7,3,2.50),(66,9,8,4,2.50),(67,11,5,6,3.50),(68,12,7,6,2.50),(69,19,10,6,4.25),(70,20,7,12,2.50),(71,21,3,1,38.00),(72,22,7,8,2.50),(73,25,6,6,4.00),(74,26,3,1,38.00),(75,27,7,8,2.50),(76,31,13,4,3.25),(77,32,5,6,3.50),(78,34,12,1,24.00),(79,35,4,1,35.00),(80,38,19,2,2.75),(81,39,17,6,2.00),(82,41,19,2,2.75),(83,44,8,4,2.50),(84,46,14,4,3.50),(85,47,13,6,3.25),(86,49,5,6,3.50),(87,53,13,2,3.25),(88,54,7,6,2.50),(89,57,6,6,4.00),(90,60,19,2,2.75);
/*!40000 ALTER TABLE `ORDER_LINE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PACKAGING`
--

DROP TABLE IF EXISTS `PACKAGING`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PACKAGING` (
  `PACKAGING_ID` int NOT NULL AUTO_INCREMENT,
  `SUPPLIER_ID` int NOT NULL,
  `PACKAGING_NAME` varchar(50) NOT NULL,
  `PACKAGING_SIZE` varchar(10) NOT NULL,
  `UNIT_COST` decimal(6,2) NOT NULL,
  PRIMARY KEY (`PACKAGING_ID`),
  KEY `SUPPLIER_ID` (`SUPPLIER_ID`),
  CONSTRAINT `PACKAGING_ibfk_1` FOREIGN KEY (`SUPPLIER_ID`) REFERENCES `SUPPLIER` (`SUPPLIER_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PACKAGING`
--

LOCK TABLES `PACKAGING` WRITE;
/*!40000 ALTER TABLE `PACKAGING` DISABLE KEYS */;
INSERT INTO `PACKAGING` VALUES (1,11,'Small Cake Box','6x6x4',0.85),(2,11,'Medium Cake Box','10x10x5',1.25),(3,11,'Large Cake Box','12x12x6',1.75),(4,11,'Cupcake Box (4 Count)','4 ct',0.95),(5,11,'Cupcake Box (12 Count)','12 ct',1.65),(6,11,'Cookie Bag','Small',0.20),(7,11,'Bread Bag','Large',0.25),(8,12,'Pastry Clamshell','Medium',0.55),(9,12,'Paper Beverage Cup','12 oz',0.18),(10,12,'Catering Dessert Tray','Large',2.50);
/*!40000 ALTER TABLE `PACKAGING` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PAYMENT`
--

DROP TABLE IF EXISTS `PAYMENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PAYMENT` (
  `PAYMENT_ID` int NOT NULL AUTO_INCREMENT,
  `ORDER_ID` int NOT NULL,
  `GIFT_CARD_ID` int DEFAULT NULL,
  `AMOUNT` decimal(10,2) NOT NULL,
  `PAYMENT_DATETIME` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `STATUS` varchar(20) NOT NULL DEFAULT 'Completed',
  `TRANSACTION_REFERENCE` varchar(50) DEFAULT NULL,
  `PAYMENT_TYPE` varchar(50) NOT NULL,
  PRIMARY KEY (`PAYMENT_ID`),
  KEY `IDX_PAYMENT_ORDER` (`ORDER_ID`),
  KEY `IDX_PAYMENT_GIFTCARD` (`GIFT_CARD_ID`),
  CONSTRAINT `FK_PAYMENT_GIFTCARD` FOREIGN KEY (`GIFT_CARD_ID`) REFERENCES `GIFTCARD` (`GIFT_CARD_ID`),
  CONSTRAINT `FK_PAYMENT_ORDER` FOREIGN KEY (`ORDER_ID`) REFERENCES `CUSTOMER_ORDER` (`ORDER_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PAYMENT`
--

LOCK TABLES `PAYMENT` WRITE;
/*!40000 ALTER TABLE `PAYMENT` DISABLE KEYS */;
INSERT INTO `PAYMENT` VALUES (1,1,NULL,54.00,'2025-02-12 10:20:00','Completed','MLB-PAY-00001','Credit Card'),(2,2,NULL,12.00,'2025-03-05 11:35:00','Completed','MLB-PAY-00002','Debit Card'),(3,3,NULL,10.00,'2025-03-15 09:50:00','Completed','MLB-PAY-00003','Cash'),(4,4,NULL,7.50,'2025-04-12 14:25:00','Completed','MLB-PAY-00004','Debit Card'),(5,5,NULL,56.00,'2025-05-10 10:35:00','Completed','MLB-PAY-00005','Online Card'),(6,6,NULL,59.00,'2025-05-11 12:20:00','Completed','MLB-PAY-00006','Cash'),(7,7,NULL,6.00,'2025-06-10 08:45:00','Completed','MLB-PAY-00007','Credit Card'),(8,8,NULL,13.00,'2025-06-20 15:30:00','Completed','MLB-PAY-00008','Debit Card'),(9,9,NULL,25.00,'2025-07-07 11:15:00','Completed','MLB-PAY-00009','Online Card'),(10,10,NULL,7.50,'2025-07-20 13:50:00','Completed','MLB-PAY-00010','Debit Card'),(11,11,NULL,59.00,'2025-08-03 09:25:00','Completed','MLB-PAY-00011','Credit Card'),(12,12,NULL,37.00,'2025-08-15 16:15:00','Completed','MLB-PAY-00012','Debit Card'),(13,13,NULL,10.00,'2025-08-21 11:00:00','Completed','MLB-PAY-00013','Online Card'),(14,14,NULL,35.00,'2025-09-10 12:35:00','Completed','MLB-PAY-00014','Debit Card'),(15,15,NULL,24.00,'2025-09-25 15:20:00','Completed','MLB-PAY-00015','Credit Card'),(16,16,NULL,12.75,'2025-10-10 08:40:00','Completed','MLB-PAY-00016','Debit Card'),(17,17,NULL,14.00,'2025-10-19 14:55:00','Completed','MLB-PAY-00017','Credit Card'),(18,18,NULL,15.00,'2025-11-05 11:30:00','Completed','MLB-PAY-00018','Online Card'),(19,19,NULL,69.50,'2025-11-25 10:15:00','Completed','MLB-PAY-00019','Credit Card'),(20,20,NULL,68.00,'2025-12-22 13:25:00','Completed','MLB-PAY-00020','Online Card'),(21,21,NULL,68.00,'2025-12-23 09:35:00','Completed','MLB-PAY-00021','Cash'),(22,22,NULL,45.50,'2025-12-24 11:45:00','Completed','MLB-PAY-00022','Debit Card'),(23,23,NULL,15.00,'2026-01-08 10:25:00','Completed','MLB-PAY-00023','Credit Card'),(24,24,NULL,9.00,'2026-01-17 12:50:00','Completed','MLB-PAY-00024','Online Card'),(25,25,NULL,62.00,'2026-02-12 09:20:00','Completed','MLB-PAY-00025','Credit Card'),(26,26,NULL,62.00,'2026-02-14 14:15:00','Completed','MLB-PAY-00026','Debit Card'),(27,27,NULL,58.00,'2026-02-14 11:40:00','Completed','MLB-PAY-00027','Cash'),(28,28,NULL,10.50,'2026-03-08 10:30:00','Completed','MLB-PAY-00028','Online Card'),(29,29,NULL,13.00,'2026-03-10 15:45:00','Completed','MLB-PAY-00029','Credit Card'),(30,30,NULL,15.00,'2026-03-22 13:10:00','Completed','MLB-PAY-00030','Cash'),(31,31,NULL,34.00,'2026-04-04 09:55:00','Completed','MLB-PAY-00031','Online Card'),(32,32,NULL,34.00,'2026-04-05 12:20:00','Completed','MLB-PAY-00032','Debit Card'),(33,33,NULL,14.00,'2026-04-15 10:45:00','Completed','MLB-PAY-00033','Credit Card'),(34,34,NULL,59.00,'2026-05-09 11:30:00','Completed','MLB-PAY-00034','Debit Card'),(35,35,NULL,59.00,'2026-05-10 14:35:00','Completed','MLB-PAY-00035','Online Card'),(36,36,NULL,8.00,'2026-05-22 10:20:00','Completed','MLB-PAY-00036','Cash'),(37,37,NULL,5.50,'2026-06-01 08:50:00','Completed','MLB-PAY-00037','Credit Card'),(38,38,NULL,15.25,'2026-06-11 16:25:00','Completed','MLB-PAY-00038','Debit Card'),(39,39,NULL,33.00,'2026-06-20 12:55:00','Completed','MLB-PAY-00039','Online Card'),(40,40,NULL,15.00,'2026-07-05 10:15:00','Completed','MLB-PAY-00040','Debit Card'),(41,41,NULL,19.50,'2026-07-12 14:30:00','Completed','MLB-PAY-00041','Credit Card'),(42,42,NULL,5.50,'2026-07-18 11:45:00','Completed','MLB-PAY-00042','Online Card'),(43,43,NULL,24.00,'2026-07-29 15:10:00','Completed','MLB-PAY-00043','Credit Card'),(44,44,NULL,25.00,'2026-08-01 09:35:00','Completed','MLB-PAY-00044','Debit Card'),(45,45,NULL,17.00,'2026-08-09 13:20:00','Completed','MLB-PAY-00045','Credit Card'),(46,46,NULL,27.00,'2026-08-17 11:00:00','Completed','MLB-PAY-00046','Online Card'),(47,47,NULL,57.50,'2026-08-23 16:35:00','Completed','MLB-PAY-00047','Credit Card'),(48,48,NULL,24.00,'2026-09-02 11:25:00','Completed','MLB-PAY-00048','Debit Card'),(49,49,NULL,56.00,'2026-09-12 09:50:00','Completed','MLB-PAY-00049','Credit Card'),(50,50,NULL,22.00,'2026-09-19 14:15:00','Completed','MLB-PAY-00050','Online Card'),(51,51,NULL,9.00,'2026-09-22 12:40:00','Completed','MLB-PAY-00051','Cash'),(52,52,NULL,12.00,'2026-09-28 15:55:00','Completed','MLB-PAY-00052','Debit Card'),(53,53,NULL,12.00,'2026-10-02 10:30:00','Completed','MLB-PAY-00053','Credit Card'),(54,54,NULL,36.00,'2026-10-04 13:45:00','Completed','MLB-PAY-00054','Online Card'),(55,55,NULL,20.00,'2026-10-11 09:20:00','Completed','MLB-PAY-00055','Credit Card'),(56,56,NULL,24.00,'2026-10-15 14:35:00','Completed','MLB-PAY-00056','Debit Card'),(57,57,NULL,62.00,'2026-10-18 11:10:00','Completed','MLB-PAY-00057','Credit Card'),(58,58,NULL,14.00,'2026-10-22 16:20:00','Completed','MLB-PAY-00058','Online Card'),(59,59,NULL,17.00,'2026-10-27 10:55:00','Completed','MLB-PAY-00059','Credit Card'),(60,60,NULL,25.00,'2026-11-05 12:25:00','Completed','MLB-PAY-00060','Debit Card');
/*!40000 ALTER TABLE `PAYMENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PRODUCT`
--

DROP TABLE IF EXISTS `PRODUCT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PRODUCT` (
  `PRODUCT_ID` int NOT NULL,
  `PRODUCT_NAME` varchar(50) NOT NULL,
  `UNIT_PRICE` decimal(5,2) NOT NULL,
  `SIZE` varchar(50) DEFAULT NULL,
  `SHELF_LIFE` int DEFAULT NULL,
  `DATE_ADDED` date NOT NULL,
  `PRODUCT_ACTIVITY` tinyint NOT NULL,
  `PRODUCT_CATEGORY_ID` int NOT NULL,
  PRIMARY KEY (`PRODUCT_ID`),
  UNIQUE KEY `PRODUCT_ID_UNIQUE` (`PRODUCT_ID`),
  KEY `IDX_PRODUCT_CATEGORY_ID` (`PRODUCT_CATEGORY_ID`),
  CONSTRAINT `PRODUCT_CATEGORY_ID` FOREIGN KEY (`PRODUCT_CATEGORY_ID`) REFERENCES `PRODUCT_CATEGORY` (`PRODUCT_CATEGORY_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PRODUCT`
--

LOCK TABLES `PRODUCT` WRITE;
/*!40000 ALTER TABLE `PRODUCT` DISABLE KEYS */;
INSERT INTO `PRODUCT` VALUES (1,'Sourdough Bread',7.50,'1 loaf',4,'2025-01-10',1,1),(2,'French Baguette',4.50,'1 loaf',2,'2025-01-10',1,1),(3,'Chocolate Fudge Cake',38.00,'8 inch',4,'2025-01-15',1,2),(4,'Vanilla Birthday Cake',35.00,'8 inch',4,'2025-01-15',1,2),(5,'Vanilla Cupcake',3.50,'Single',3,'2025-02-01',1,3),(6,'Red Velvet Cupcake',4.00,'Single',3,'2025-02-01',1,3),(7,'Chocolate Chip Cookie',2.50,'Single',5,'2025-01-10',1,4),(8,'Oatmeal Raisin Cookie',2.50,'Single',5,'2025-03-01',1,4),(9,'Butter Croissant',3.75,'Single',2,'2025-01-20',1,5),(10,'Cinnamon Roll',4.25,'Single',2,'2025-01-20',1,5),(11,'Classic Apple Pie',22.00,'9 inch',4,'2025-03-10',1,6),(12,'Blueberry Pie',24.00,'9 inch',4,'2025-04-10',1,6),(13,'Blueberry Muffin',3.25,'Single',3,'2025-01-15',1,7),(14,'Chocolate Chip Muffin',3.50,'Single',3,'2025-01-15',1,7),(15,'Fudge Brownie',3.75,'Single',5,'2025-02-10',1,8),(16,'Cinnamon Blondie',3.50,'Single',5,'2025-04-15',1,8),(17,'Classic Glazed Donut',2.00,'Single',1,'2025-01-10',1,9),(18,'Chocolate Frosted Donut',2.50,'Single',1,'2025-01-10',1,9),(19,'Hot Coffee',2.75,'12 oz',1,'2025-01-10',1,10),(20,'Iced Coffee',3.75,'16 oz',1,'2025-05-01',1,10);
/*!40000 ALTER TABLE `PRODUCT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PRODUCT_CATEGORY`
--

DROP TABLE IF EXISTS `PRODUCT_CATEGORY`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PRODUCT_CATEGORY` (
  `PRODUCT_CATEGORY_ID` int NOT NULL AUTO_INCREMENT,
  `CATERGORY_NAME` varchar(50) NOT NULL,
  `CATEGORY_DESC` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PRODUCT_CATEGORY_ID`),
  UNIQUE KEY `UQ_CATEGORY_NAME` (`CATERGORY_NAME`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PRODUCT_CATEGORY`
--

LOCK TABLES `PRODUCT_CATEGORY` WRITE;
/*!40000 ALTER TABLE `PRODUCT_CATEGORY` DISABLE KEYS */;
INSERT INTO `PRODUCT_CATEGORY` VALUES (1,'Bread','Freshly baked loaves and specialty breads'),(2,'Cakes','Whole cakes for everyday purchases and celebrations'),(3,'Cupcakes','Individual cupcakes and assorted cupcake boxes'),(4,'Cookies','Freshly baked cookies and cookie assortments'),(5,'Pastries','Croissants, danishes, and other pastries'),(6,'Pies','Fruit pies, cream pies, and seasonal pies'),(7,'Muffins','Breakfast muffins and specialty muffins'),(8,'Brownies & Bars','Brownies, blondies, and dessert bars'),(9,'Donuts','Glazed, filled, and specialty donuts'),(10,'Beverages','Coffee, tea, milk, and other drinks');
/*!40000 ALTER TABLE `PRODUCT_CATEGORY` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PRODUCT_HOLIDAY`
--

DROP TABLE IF EXISTS `PRODUCT_HOLIDAY`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PRODUCT_HOLIDAY` (
  `PRODUCT_HOLIDAY_ID` int NOT NULL AUTO_INCREMENT,
  `PRODUCT_ID` int NOT NULL,
  `HOLIDAY_ID` int NOT NULL,
  `IS_FEATURED` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`PRODUCT_HOLIDAY_ID`),
  UNIQUE KEY `UQ_PRODUCT_HOLIDAY` (`PRODUCT_ID`,`HOLIDAY_ID`),
  KEY `FK_PRODUCT_HOLIDAY_HOLIDAY` (`HOLIDAY_ID`),
  CONSTRAINT `FK_PRODUCT_HOLIDAY_HOLIDAY` FOREIGN KEY (`HOLIDAY_ID`) REFERENCES `HOLIDAY` (`HOLIDAY_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_PRODUCT_HOLIDAY_PRODUCT` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `PRODUCT` (`PRODUCT_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PRODUCT_HOLIDAY`
--

LOCK TABLES `PRODUCT_HOLIDAY` WRITE;
/*!40000 ALTER TABLE `PRODUCT_HOLIDAY` DISABLE KEYS */;
INSERT INTO `PRODUCT_HOLIDAY` VALUES (1,3,1,1),(2,6,1,1),(3,7,1,0),(4,4,2,1),(5,5,2,1),(6,4,3,1),(7,12,3,1),(8,11,4,1),(9,1,4,0),(10,10,4,1),(11,3,5,1),(12,7,5,1),(13,10,5,0),(14,3,6,1),(15,6,6,1),(16,5,7,1),(17,13,7,0),(18,4,8,1),(19,12,8,1),(20,11,9,1),(21,10,9,1),(22,3,10,1),(23,7,10,1),(24,10,10,1);
/*!40000 ALTER TABLE `PRODUCT_HOLIDAY` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PRODUCT_PROMOTION`
--

DROP TABLE IF EXISTS `PRODUCT_PROMOTION`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PRODUCT_PROMOTION` (
  `PRODUCT_PROMO_ID` int NOT NULL,
  `PRODUCT_ID` int NOT NULL,
  `PROMO_ID` int NOT NULL,
  PRIMARY KEY (`PRODUCT_PROMO_ID`),
  UNIQUE KEY `UQ_PRODUCT_PROMOTION` (`PRODUCT_ID`,`PROMO_ID`),
  KEY `FK_PRODUCT_PROMOTION_PROMOTION` (`PROMO_ID`),
  CONSTRAINT `FK_PRODUCT_PROMOTION_PRODUCT` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `PRODUCT` (`PRODUCT_ID`),
  CONSTRAINT `FK_PRODUCT_PROMOTION_PROMOTION` FOREIGN KEY (`PROMO_ID`) REFERENCES `PROMOTION` (`PROMO_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PRODUCT_PROMOTION`
--

LOCK TABLES `PRODUCT_PROMOTION` WRITE;
/*!40000 ALTER TABLE `PRODUCT_PROMOTION` DISABLE KEYS */;
INSERT INTO `PRODUCT_PROMOTION` VALUES (21,1,8),(22,2,8),(1,3,1),(13,3,5),(18,3,7),(7,4,3),(14,4,5),(8,5,3),(25,5,10),(2,6,1),(3,7,1),(10,7,4),(19,7,7),(11,8,4),(20,10,7),(15,11,5),(16,11,6),(9,12,3),(17,12,6),(23,12,9),(4,13,2),(26,13,10),(5,14,2),(27,14,10),(24,16,9),(12,17,4),(6,19,2);
/*!40000 ALTER TABLE `PRODUCT_PROMOTION` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PROMOTION`
--

DROP TABLE IF EXISTS `PROMOTION`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PROMOTION` (
  `PROMO_ID` int NOT NULL,
  `PROMO_NAME` varchar(50) DEFAULT NULL,
  `PROMO_START` date DEFAULT NULL,
  `PROMO_END` date DEFAULT NULL,
  `DISCOUNT_ID` int DEFAULT NULL,
  PRIMARY KEY (`PROMO_ID`),
  KEY `FK_PROMOTION_DISCOUNT` (`DISCOUNT_ID`),
  CONSTRAINT `FK_PROMOTION_DISCOUNT` FOREIGN KEY (`DISCOUNT_ID`) REFERENCES `DISCOUNT` (`DISCOUNT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PROMOTION`
--

LOCK TABLES `PROMOTION` WRITE;
/*!40000 ALTER TABLE `PROMOTION` DISABLE KEYS */;
INSERT INTO `PROMOTION` VALUES (1,'Valentine\'s Day Special 2025','2025-02-10','2025-02-14',8),(2,'Spring Student Savings','2025-03-01','2025-03-31',3),(3,'Mother\'s Day Treats 2025','2025-05-09','2025-05-11',8),(4,'Summer Loyalty Rewards','2025-06-01','2025-06-30',2),(5,'Bakery Anniversary Sale','2025-08-01','2025-08-07',9),(6,'Thanksgiving Pie Special','2025-11-24','2025-11-27',8),(7,'Christmas Dessert Sale','2025-12-20','2025-12-25',8),(8,'New Year New Customer Offer','2026-01-01','2026-01-31',1),(9,'Spring Product Launch','2026-04-01','2026-04-15',10),(10,'Back-to-School Savings','2026-08-15','2026-09-15',3);
/*!40000 ALTER TABLE `PROMOTION` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `RECIPE`
--

DROP TABLE IF EXISTS `RECIPE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `RECIPE` (
  `RECIPE_ID` int NOT NULL AUTO_INCREMENT,
  `PRODUCT_ID` int NOT NULL,
  `RECIPE_NAME` varchar(100) NOT NULL,
  `INSTRUCTIONS` text,
  `PREP_TIME_MIN` int NOT NULL,
  `BAKE_TIME_MIN` int NOT NULL,
  `IS_ACTIVE` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`RECIPE_ID`),
  KEY `FK_RECIPE_PRODUCT` (`PRODUCT_ID`),
  CONSTRAINT `FK_RECIPE_PRODUCT` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `PRODUCT` (`PRODUCT_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `CK_RECIPE_BAKE` CHECK ((`BAKE_TIME_MIN` >= 0)),
  CONSTRAINT `CK_RECIPE_PREP` CHECK ((`PREP_TIME_MIN` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `RECIPE`
--

LOCK TABLES `RECIPE` WRITE;
/*!40000 ALTER TABLE `RECIPE` DISABLE KEYS */;
INSERT INTO `RECIPE` VALUES (1,1,'Classic Sourdough Bread','Combine flour, water, salt, and sourdough starter. Knead, ferment, shape, proof, and bake until golden.',45,40,1),(2,2,'Traditional French Baguette','Combine flour, water, yeast, and salt. Knead, allow dough to rise, shape into baguettes, and bake.',35,25,1),(3,3,'Chocolate Fudge Cake','Mix flour, cocoa powder, sugar, eggs, butter, and milk. Bake cake layers, cool, and apply chocolate frosting.',40,35,1),(4,4,'Vanilla Birthday Cake','Cream butter and sugar, add eggs and vanilla, then mix with flour and milk. Bake, cool, and decorate.',45,30,1),(5,5,'Vanilla Cupcake','Prepare vanilla cake batter, divide into cupcake liners, bake, cool, and frost.',25,20,1),(6,6,'Red Velvet Cupcake','Combine flour, cocoa, sugar, eggs, buttermilk, and red coloring. Bake and finish with cream cheese frosting.',30,22,1),(7,7,'Chocolate Chip Cookie','Cream butter and sugars, add eggs and vanilla, then mix in flour and chocolate chips. Portion and bake.',20,12,1),(8,8,'Oatmeal Raisin Cookie','Cream butter and sugars, add eggs, flour, oats, cinnamon, and raisins. Portion dough and bake.',20,14,1),(9,9,'Butter Croissant','Prepare yeast dough, laminate with butter, fold and roll into layers, shape, proof, and bake.',90,20,1),(10,10,'Cinnamon Roll','Prepare enriched yeast dough, roll with butter and cinnamon sugar, proof, bake, and glaze.',60,25,1),(11,11,'Classic Apple Pie','Prepare pastry crust, fill with sliced apples, sugar, and cinnamon, then bake until golden.',50,50,1),(12,12,'Blueberry Pie','Prepare pastry crust, add blueberry filling with sugar, assemble, and bake until filling thickens.',45,45,1),(13,13,'Blueberry Muffin','Combine dry and wet ingredients, fold in blueberries, portion into muffin tins, and bake.',20,22,1),(14,14,'Chocolate Chip Muffin','Prepare muffin batter, fold in chocolate chips, portion into muffin tins, and bake.',20,22,1),(15,15,'Fudge Brownie','Melt butter and chocolate, mix with sugar, eggs, flour, and cocoa powder, then bake.',25,30,1),(16,16,'Cinnamon Blondie','Cream butter and brown sugar, add eggs, vanilla, flour, and cinnamon, then bake.',25,28,1),(17,17,'Classic Glazed Donut','Prepare yeast dough, proof, cut into donut shapes, fry until golden, and coat with glaze.',45,0,1),(18,18,'Chocolate Frosted Donut','Prepare yeast dough, proof, cut and fry donuts, cool, then apply chocolate frosting.',45,0,1),(19,19,'Hot Coffee Preparation','Grind coffee beans, brew with hot water, and serve immediately.',5,0,1),(20,20,'Iced Coffee Preparation','Brew coffee, allow it to cool, pour over ice, and serve.',8,0,1);
/*!40000 ALTER TABLE `RECIPE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `RECIPE_INGREDIENT`
--

DROP TABLE IF EXISTS `RECIPE_INGREDIENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `RECIPE_INGREDIENT` (
  `RECIPE_INGREDIENT_ID` int NOT NULL AUTO_INCREMENT,
  `RECIPE_ID` int NOT NULL,
  `INGREDIENT_ID` int NOT NULL,
  `QUANTITY_REQUIRED` decimal(10,3) NOT NULL,
  PRIMARY KEY (`RECIPE_INGREDIENT_ID`),
  UNIQUE KEY `UQ_RECIPE_INGREDIENT` (`RECIPE_ID`,`INGREDIENT_ID`),
  KEY `FK_RECIPE_INGREDIENT_INGREDIENT` (`INGREDIENT_ID`),
  CONSTRAINT `FK_RECIPE_INGREDIENT_INGREDIENT` FOREIGN KEY (`INGREDIENT_ID`) REFERENCES `INGREDIENT` (`INGREDIENT_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `FK_RECIPE_INGREDIENT_RECIPE` FOREIGN KEY (`RECIPE_ID`) REFERENCES `RECIPE` (`RECIPE_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `CK_RECIPE_INGREDIENT_QTY` CHECK ((`QUANTITY_REQUIRED` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `RECIPE_INGREDIENT`
--

LOCK TABLES `RECIPE_INGREDIENT` WRITE;
/*!40000 ALTER TABLE `RECIPE_INGREDIENT` DISABLE KEYS */;
INSERT INTO `RECIPE_INGREDIENT` VALUES (1,1,1,1.000),(2,1,21,0.200),(3,1,28,0.700),(4,1,10,0.020),(5,2,1,1.000),(6,2,28,0.650),(7,2,16,0.010),(8,2,10,0.020),(9,3,1,0.400),(10,3,2,0.350),(11,3,11,0.100),(12,3,4,0.250),(13,3,6,4.000),(14,3,5,0.300),(15,3,12,0.150),(16,4,1,0.450),(17,4,2,0.350),(18,4,4,0.300),(19,4,6,4.000),(20,4,5,0.250),(21,4,7,0.020),(22,5,1,0.300),(23,5,2,0.250),(24,5,4,0.200),(25,5,6,3.000),(26,5,5,0.200),(27,5,7,0.015),(28,6,1,0.300),(29,6,2,0.250),(30,6,11,0.030),(31,6,6,3.000),(32,6,22,0.250),(33,6,23,0.015),(34,6,14,0.200),(35,7,1,0.400),(36,7,2,0.150),(37,7,3,0.200),(38,7,4,0.250),(39,7,6,2.000),(40,7,12,0.300),(41,7,7,0.010),(42,8,1,0.250),(43,8,3,0.200),(44,8,4,0.200),(45,8,6,2.000),(46,8,24,0.350),(47,8,25,0.200),(48,8,17,0.010),(49,9,1,1.000),(50,9,4,0.400),(51,9,16,0.015),(52,9,5,0.350),(53,9,2,0.080),(54,9,10,0.020),(55,10,1,0.800),(56,10,16,0.015),(57,10,5,0.350),(58,10,4,0.200),(59,10,3,0.200),(60,10,17,0.025),(61,11,1,0.350),(62,11,26,1.200),(63,11,2,0.200),(64,11,4,0.250),(65,11,17,0.010),(66,12,1,0.350),(67,12,19,0.900),(68,12,2,0.200),(69,12,4,0.250),(70,13,1,0.400),(71,13,19,0.250),(72,13,2,0.200),(73,13,6,2.000),(74,13,5,0.250),(75,13,8,0.015),(76,14,1,0.400),(77,14,12,0.250),(78,14,2,0.200),(79,14,6,2.000),(80,14,5,0.250),(81,14,8,0.015),(82,15,4,0.250),(83,15,12,0.250),(84,15,2,0.300),(85,15,6,3.000),(86,15,1,0.200),(87,15,11,0.080),(88,16,4,0.250),(89,16,3,0.300),(90,16,6,3.000),(91,16,7,0.015),(92,16,1,0.250),(93,16,17,0.015),(94,17,1,0.700),(95,17,16,0.015),(96,17,5,0.300),(97,17,2,0.120),(98,17,4,0.100),(99,17,15,0.200),(100,18,1,0.700),(101,18,16,0.015),(102,18,5,0.300),(103,18,2,0.120),(104,18,4,0.100),(105,18,11,0.080),(106,18,15,0.150),(107,19,27,0.020),(108,19,28,0.300),(109,20,27,0.025),(110,20,28,0.200),(111,20,29,0.150);
/*!40000 ALTER TABLE `RECIPE_INGREDIENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `REVIEW`
--

DROP TABLE IF EXISTS `REVIEW`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `REVIEW` (
  `REVIEW_ID` int NOT NULL AUTO_INCREMENT,
  `CUSTOMER_ID` int NOT NULL,
  `PRODUCT_ID` int NOT NULL,
  `RATING` int NOT NULL,
  `COMMENT` text,
  `REVIEW_DATE` date NOT NULL DEFAULT (curdate()),
  PRIMARY KEY (`REVIEW_ID`),
  KEY `FK_REVIEW_CUSTOMER` (`CUSTOMER_ID`),
  KEY `FK_REVIEW_PRODUCT` (`PRODUCT_ID`),
  CONSTRAINT `FK_REVIEW_CUSTOMER` FOREIGN KEY (`CUSTOMER_ID`) REFERENCES `CUSTOMER` (`CUSTOMER_ID`),
  CONSTRAINT `FK_REVIEW_PRODUCT` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `PRODUCT` (`PRODUCT_ID`),
  CONSTRAINT `CHK_REVIEW_RATING` CHECK (((`RATING` >= 1) and (`RATING` <= 5)))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `REVIEW`
--

LOCK TABLES `REVIEW` WRITE;
/*!40000 ALTER TABLE `REVIEW` DISABLE KEYS */;
INSERT INTO `REVIEW` VALUES (1,1,6,5,'The red velvet cupcake was super moist and the cream cheese frosting was perfection!','2026-10-02'),(2,2,13,4,'Fresh blueberries and a nice crumb top, though it was slightly smaller than I expected.','2026-10-05'),(3,4,7,5,'Warm, gooey chocolate chips with crispy edges made this the best cookie I have had all year.','2026-10-08'),(4,6,9,5,'Incredibly flaky and buttery layers that tasted like they came straight out of a Paris bakery.','2026-10-11'),(5,3,4,3,'The cake looked lovely for the party, but the vanilla sponge was a little dry.','2026-10-14'),(6,5,12,5,'The pie crust was golden and crisp, and the blueberry filling had the ideal balance of sweet and tart.','2026-10-18'),(7,9,17,2,'The donut tasted like it had been sitting out for hours and the glaze was sticky and stale.','2026-10-21'),(8,7,8,4,'Chewy oats and plenty of cinnamon flavor, making it a solid afternoon treat.','2026-10-24'),(9,8,3,5,'Rich, decadent chocolate fudge layers that satisfied every sweet tooth at our dinner table.','2026-10-28'),(10,10,11,1,'The bottom crust was completely soggy and the apples inside were undercooked and hard.','2026-11-01');
/*!40000 ALTER TABLE `REVIEW` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ROLE`
--

DROP TABLE IF EXISTS `ROLE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ROLE` (
  `ROLE_ID` int NOT NULL AUTO_INCREMENT,
  `TITLE` varchar(120) NOT NULL,
  `BASE_HOURLY_RATE` decimal(20,2) NOT NULL,
  `ACCESS_LEVEL` varchar(120) NOT NULL,
  `DESCRIPTION` text NOT NULL,
  PRIMARY KEY (`ROLE_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ROLE`
--

LOCK TABLES `ROLE` WRITE;
/*!40000 ALTER TABLE `ROLE` DISABLE KEYS */;
INSERT INTO `ROLE` VALUES (1,'Bakery Manager',28.00,'Admin','Oversees bakery operations, employees, budgets, and business performance.'),(2,'Head Baker',23.00,'Supervisor','Supervises baking operations, recipe quality, and production schedules.'),(3,'Baker',18.00,'Staff','Prepares dough, bakes products, and maintains food preparation standards.'),(4,'Cake Decorator',19.00,'Staff','Decorates cakes and prepares customized desserts for customer orders.'),(5,'Cashier',15.00,'Staff','Processes customer purchases, payments, and in-store transactions.'),(6,'Inventory Coordinator',20.00,'Supervisor','Tracks ingredient inventory, coordinates suppliers, and manages stock replenishment.'),(7,'Catering Coordinator',21.00,'Supervisor','Organizes catering orders, event requirements, and customer communications.');
/*!40000 ALTER TABLE `ROLE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SALES_CHANNEL`
--

DROP TABLE IF EXISTS `SALES_CHANNEL`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SALES_CHANNEL` (
  `CHANNEL_ID` int NOT NULL AUTO_INCREMENT,
  `CHANNEL_NAME` varchar(30) NOT NULL,
  `DESCRIPTION` varchar(255) DEFAULT NULL,
  `IS_ACTIVE` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`CHANNEL_ID`),
  UNIQUE KEY `UQ_SALES_CHANNEL_NAME` (`CHANNEL_NAME`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SALES_CHANNEL`
--

LOCK TABLES `SALES_CHANNEL` WRITE;
/*!40000 ALTER TABLE `SALES_CHANNEL` DISABLE KEYS */;
INSERT INTO `SALES_CHANNEL` VALUES (1,'In-Store','Orders placed directly at the bakery counter',1),(2,'Pickup','Advance orders placed for customer pickup',1),(3,'Delivery','Orders delivered to the customer location',1),(4,'Online','Orders placed through the bakery website',1);
/*!40000 ALTER TABLE `SALES_CHANNEL` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SALES_REPORT`
--

DROP TABLE IF EXISTS `SALES_REPORT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SALES_REPORT` (
  `REPORT_ID` int NOT NULL AUTO_INCREMENT,
  `STORE_ID` int NOT NULL,
  `REPORT_TYPE` varchar(20) NOT NULL,
  `PERIOD_START` date NOT NULL,
  `PERIOD_END` date NOT NULL,
  `TOTAL_SALES` decimal(10,2) NOT NULL,
  `TOTAL_ORDERS` int NOT NULL,
  `GENERATED_DATE` date NOT NULL,
  PRIMARY KEY (`REPORT_ID`),
  KEY `STORE_ID` (`STORE_ID`),
  CONSTRAINT `SALES_REPORT_ibfk_1` FOREIGN KEY (`STORE_ID`) REFERENCES `STORE_LOCATION` (`STORE_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SALES_REPORT`
--

LOCK TABLES `SALES_REPORT` WRITE;
/*!40000 ALTER TABLE `SALES_REPORT` DISABLE KEYS */;
INSERT INTO `SALES_REPORT` VALUES (1,1,'Quarterly','2025-10-01','2025-12-31',150.25,3,'2026-01-02'),(2,2,'Quarterly','2025-10-01','2025-12-31',82.00,2,'2026-01-02'),(3,3,'Quarterly','2025-10-01','2025-12-31',60.50,2,'2026-01-02'),(4,1,'Quarterly','2026-01-01','2026-03-31',87.50,3,'2026-04-02'),(5,2,'Quarterly','2026-01-01','2026-03-31',82.00,3,'2026-04-02'),(6,3,'Quarterly','2026-01-01','2026-03-31',75.00,2,'2026-04-02'),(7,1,'Quarterly','2026-04-01','2026-06-30',98.50,3,'2026-07-02'),(8,2,'Quarterly','2026-04-01','2026-06-30',108.25,3,'2026-07-02'),(9,3,'Quarterly','2026-04-01','2026-06-30',55.00,3,'2026-07-02'),(10,1,'Quarterly','2026-07-01','2026-09-30',134.00,5,'2026-10-02'),(11,2,'Quarterly','2026-07-01','2026-09-30',124.00,4,'2026-10-02'),(12,3,'Quarterly','2026-07-01','2026-09-30',55.50,4,'2026-10-02');
/*!40000 ALTER TABLE `SALES_REPORT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SHIFT`
--

DROP TABLE IF EXISTS `SHIFT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SHIFT` (
  `SHIFT_ID` int NOT NULL AUTO_INCREMENT,
  `SHIFT_NAME` varchar(50) NOT NULL,
  `START_TIME` datetime NOT NULL,
  `END_TIME` datetime NOT NULL,
  PRIMARY KEY (`SHIFT_ID`),
  UNIQUE KEY `UQ_SHIFT_NAME_START` (`SHIFT_NAME`,`START_TIME`),
  CONSTRAINT `CK_SHIFT_TIMES` CHECK ((`END_TIME` > `START_TIME`))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SHIFT`
--

LOCK TABLES `SHIFT` WRITE;
/*!40000 ALTER TABLE `SHIFT` DISABLE KEYS */;
INSERT INTO `SHIFT` VALUES (1,'Morning Shift','2026-11-09 05:00:00','2026-11-09 13:00:00'),(2,'Afternoon Shift','2026-11-09 13:00:00','2026-11-09 21:00:00'),(3,'Morning Shift','2026-11-10 05:00:00','2026-11-10 13:00:00'),(4,'Afternoon Shift','2026-11-10 13:00:00','2026-11-10 21:00:00'),(5,'Morning Shift','2026-11-11 05:00:00','2026-11-11 13:00:00'),(6,'Afternoon Shift','2026-11-11 13:00:00','2026-11-11 21:00:00'),(7,'Morning Shift','2026-11-12 05:00:00','2026-11-12 13:00:00'),(8,'Afternoon Shift','2026-11-12 13:00:00','2026-11-12 21:00:00'),(9,'Morning Shift','2026-11-13 05:00:00','2026-11-13 13:00:00'),(10,'Afternoon Shift','2026-11-13 13:00:00','2026-11-13 21:00:00');
/*!40000 ALTER TABLE `SHIFT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `STORE_LOCATION`
--

DROP TABLE IF EXISTS `STORE_LOCATION`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `STORE_LOCATION` (
  `STORE_ID` int NOT NULL AUTO_INCREMENT,
  `ZIP_CODE` varchar(10) NOT NULL,
  `STORE_NAME` varchar(100) NOT NULL,
  `STREET` varchar(150) NOT NULL,
  `PHONE` varchar(20) NOT NULL,
  `OPEN_TIME` time NOT NULL,
  `CLOSE_TIME` time NOT NULL,
  PRIMARY KEY (`STORE_ID`),
  KEY `ZIP_CODE` (`ZIP_CODE`),
  CONSTRAINT `STORE_LOCATION_ibfk_1` FOREIGN KEY (`ZIP_CODE`) REFERENCES `ZIPCODE` (`ZIP_CODE`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `STORE_LOCATION`
--

LOCK TABLES `STORE_LOCATION` WRITE;
/*!40000 ALTER TABLE `STORE_LOCATION` DISABLE KEYS */;
INSERT INTO `STORE_LOCATION` VALUES (1,'77002','Mama\'s Little Bakery - Downtown','125 Bakery Lane','713-555-0131','07:00:00','19:00:00'),(2,'77008','Mama\'s Little Bakery - Heights','248 Sweetwater Avenue','713-555-0132','07:00:00','20:00:00'),(3,'77449','Mama\'s Little Bakery - Katy','375 Sugarberry Drive','713-555-0133','08:00:00','19:00:00');
/*!40000 ALTER TABLE `STORE_LOCATION` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SUPPLIER`
--

DROP TABLE IF EXISTS `SUPPLIER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SUPPLIER` (
  `SUPPLIER_ID` int NOT NULL,
  `COMPANY_NAME` varchar(120) DEFAULT NULL,
  `SUPPLIER_EMAIL` varchar(120) DEFAULT NULL,
  `SUPPLIER_PHONE` varchar(20) DEFAULT NULL,
  `PAYMENT_METHOD` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`SUPPLIER_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SUPPLIER`
--

LOCK TABLES `SUPPLIER` WRITE;
/*!40000 ALTER TABLE `SUPPLIER` DISABLE KEYS */;
INSERT INTO `SUPPLIER` VALUES (1,'Golden Grain Distributors','orders@goldengrain.example','713-555-0101','Bank Transfer'),(2,'Lone Star Dairy Supply','sales@lonestardairy.example','713-555-0102','Net 30'),(3,'Sweet Valley Sugar Co.','orders@sweetvalleysugar.example','713-555-0103','Net 30'),(4,'Cocoa Craft Wholesale','sales@cocoacraft.example','713-555-0104','Credit Card'),(5,'Fresh Fields Produce','orders@freshfields.example','713-555-0105','Bank Transfer'),(6,'Baker\'s Essentials Supply','sales@bakersessentials.example','713-555-0106','Credit Card'),(7,'Sunrise Egg Distributors','orders@sunriseeggs.example','713-555-0107','Net 15'),(8,'Texas Creamery Wholesale','sales@texascreamery.example','713-555-0108','Bank Transfer'),(9,'Artisan Flavor Supply','orders@artisanflavor.example','713-555-0109','Credit Card'),(10,'Heritage Baking Wholesale','sales@heritagebaking.example','713-555-0110','Net 30'),(11,'Lone Star Packaging Co.','orders@lonestarpackaging.example','713-555-0111','Bank Transfer'),(12,'EcoWrap Packaging Supply','sales@ecowrap.example','713-555-0112','Credit Card');
/*!40000 ALTER TABLE `SUPPLIER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SUPPLIER_INGREDIENT`
--

DROP TABLE IF EXISTS `SUPPLIER_INGREDIENT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SUPPLIER_INGREDIENT` (
  `SUPPLIER_INGREDIENT_ID` int NOT NULL,
  `SUPPLIER_ID` int NOT NULL,
  `INGREDIENT_ID` int NOT NULL,
  `UNIT_COST` decimal(6,2) DEFAULT NULL,
  `LEAD_TIME_DAYS` int DEFAULT NULL,
  `MIN_ORDER_QTY` decimal(10,2) DEFAULT NULL,
  `IS_PREFERRED` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`SUPPLIER_INGREDIENT_ID`),
  KEY `FK_SUPPLIER_INGREDIENT_SUPPLIER` (`SUPPLIER_ID`),
  KEY `FK_SUPPLIER_INGREDIENT_INGREDIENT` (`INGREDIENT_ID`),
  CONSTRAINT `FK_SUPPLIER_INGREDIENT_INGREDIENT` FOREIGN KEY (`INGREDIENT_ID`) REFERENCES `INGREDIENT` (`INGREDIENT_ID`),
  CONSTRAINT `FK_SUPPLIER_INGREDIENT_SUPPLIER` FOREIGN KEY (`SUPPLIER_ID`) REFERENCES `SUPPLIER` (`SUPPLIER_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SUPPLIER_INGREDIENT`
--

LOCK TABLES `SUPPLIER_INGREDIENT` WRITE;
/*!40000 ALTER TABLE `SUPPLIER_INGREDIENT` DISABLE KEYS */;
INSERT INTO `SUPPLIER_INGREDIENT` VALUES (1,1,1,1.80,3,25.00,1),(2,1,16,14.00,4,2.00,1),(3,2,4,9.50,2,10.00,1),(4,2,5,1.60,2,20.00,1),(5,2,13,4.25,2,10.00,1),(6,3,2,1.40,3,20.00,1),(7,3,3,2.10,3,10.00,1),(8,3,15,2.30,3,10.00,1),(9,4,11,8.50,4,5.00,1),(10,4,12,7.80,4,5.00,1),(11,5,18,5.50,1,5.00,1),(12,5,19,8.00,1,5.00,1),(13,6,7,18.00,5,1.00,1),(14,6,8,4.20,4,2.00,1),(15,6,9,3.50,4,2.00,1),(16,7,6,0.28,2,120.00,1),(17,8,14,7.20,3,5.00,1),(18,9,10,0.90,4,5.00,1),(19,9,17,12.00,4,1.00,1),(20,10,1,2.10,5,25.00,0),(21,10,2,1.65,5,20.00,0),(22,10,4,10.25,5,10.00,0),(23,10,16,15.50,5,2.00,0);
/*!40000 ALTER TABLE `SUPPLIER_INGREDIENT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `WASTE_LOG`
--

DROP TABLE IF EXISTS `WASTE_LOG`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WASTE_LOG` (
  `WASTE_ID` int NOT NULL AUTO_INCREMENT,
  `INGREDIENT_ID` int NOT NULL,
  `WASTE_DATE` date NOT NULL,
  `QUANTITY_WASTED` decimal(10,2) NOT NULL,
  `WASTE_REASON` varchar(30) NOT NULL,
  PRIMARY KEY (`WASTE_ID`),
  KEY `FK_WASTE_LOG_INGREDIENT` (`INGREDIENT_ID`),
  CONSTRAINT `FK_WASTE_LOG_INGREDIENT` FOREIGN KEY (`INGREDIENT_ID`) REFERENCES `INGREDIENT` (`INGREDIENT_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `CK_WASTE_QUANTITY` CHECK ((`QUANTITY_WASTED` > 0)),
  CONSTRAINT `CK_WASTE_REASON` CHECK ((`WASTE_REASON` in (_utf8mb4'Expired',_utf8mb4'Spoiled',_utf8mb4'Damaged',_utf8mb4'Overproduction',_utf8mb4'Spilled',_utf8mb4'Other')))
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `WASTE_LOG`
--

LOCK TABLES `WASTE_LOG` WRITE;
/*!40000 ALTER TABLE `WASTE_LOG` DISABLE KEYS */;
INSERT INTO `WASTE_LOG` VALUES (1,1,'2025-12-05',3.50,'Spilled'),(2,1,'2026-02-18',2.75,'Damaged'),(3,1,'2026-06-12',4.00,'Spilled'),(4,1,'2026-09-20',3.25,'Expired'),(5,2,'2026-01-10',2.50,'Spilled'),(6,2,'2026-04-22',1.75,'Damaged'),(7,2,'2026-08-14',3.00,'Spilled'),(8,4,'2025-12-18',2.00,'Expired'),(9,4,'2026-05-07',1.50,'Spoiled'),(10,4,'2026-09-03',2.25,'Expired'),(11,5,'2026-01-23',3.00,'Expired'),(12,5,'2026-05-30',2.50,'Spilled'),(13,5,'2026-10-11',4.00,'Spoiled'),(14,6,'2025-12-14',12.00,'Damaged'),(15,6,'2026-04-09',6.00,'Damaged'),(16,6,'2026-08-27',18.00,'Expired'),(17,12,'2026-03-16',1.25,'Spilled'),(18,12,'2026-07-21',1.50,'Damaged'),(19,13,'2026-02-07',2.00,'Expired'),(20,13,'2026-06-28',1.50,'Spoiled'),(21,18,'2026-03-05',2.50,'Spoiled'),(22,18,'2026-06-17',3.00,'Expired'),(23,18,'2026-10-02',2.00,'Overproduction'),(24,19,'2026-04-14',1.50,'Spoiled'),(25,19,'2026-08-08',1.75,'Expired');
/*!40000 ALTER TABLE `WASTE_LOG` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ZIPCODE`
--

DROP TABLE IF EXISTS `ZIPCODE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ZIPCODE` (
  `ZIP_CODE` varchar(10) NOT NULL,
  `CITY` varchar(50) NOT NULL,
  `STATE` char(2) NOT NULL,
  PRIMARY KEY (`ZIP_CODE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ZIPCODE`
--

LOCK TABLES `ZIPCODE` WRITE;
/*!40000 ALTER TABLE `ZIPCODE` DISABLE KEYS */;
INSERT INTO `ZIPCODE` VALUES ('77002','Houston','TX'),('77006','Houston','TX'),('77007','Houston','TX'),('77008','Houston','TX'),('77373','Spring','TX'),('77429','Cypress','TX'),('77449','Katy','TX'),('77459','Missouri City','TX'),('77478','Sugar Land','TX'),('77581','Pearland','TX');
/*!40000 ALTER TABLE `ZIPCODE` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-16 18:17:32
