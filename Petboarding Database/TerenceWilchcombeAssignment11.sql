CREATE DATABASE  IF NOT EXISTS `petboarding` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `petboarding`;
-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: petboarding
-- ------------------------------------------------------
-- Server version	8.0.36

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
-- Table structure for table `board`
--

DROP TABLE IF EXISTS `board`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `petId` int NOT NULL,
  `ratetypeId` int NOT NULL,
  `days` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `petId` (`petId`),
  KEY `ratetypeId` (`ratetypeId`),
  CONSTRAINT `board_ibfk_1` FOREIGN KEY (`petId`) REFERENCES `pet` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `board_ibfk_2` FOREIGN KEY (`ratetypeId`) REFERENCES `ratetype` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `board`
--

LOCK TABLES `board` WRITE;
/*!40000 ALTER TABLE `board` DISABLE KEYS */;
INSERT INTO `board` VALUES (1,550,1,3),(2,555,2,4),(3,560,3,2),(4,565,4,5),(5,570,1,3),(6,575,2,4),(7,580,3,6),(8,585,4,9),(9,590,1,2),(10,595,2,1);
/*!40000 ALTER TABLE `board` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `breed`
--

DROP TABLE IF EXISTS `breed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `breed` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `description` varchar(30) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `description` (`description`)
) ENGINE=InnoDB AUTO_INCREMENT=301 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `breed`
--

LOCK TABLES `breed` WRITE;
/*!40000 ALTER TABLE `breed` DISABLE KEYS */;
INSERT INTO `breed` VALUES (230,'Abyssinian'),(211,'Australian Shepherd'),(207,'Beagle'),(231,'Bengal'),(232,'Bombay'),(227,'Border Collie'),(222,'Boston Terrier'),(215,'Boxer'),(205,'Bulldog'),(233,'Burmese'),(217,'Cane Corso'),(213,'Cavalier King Charles Spaniel'),(226,'Cocker Spaniel'),(234,'Cornish Rex'),(208,'Dachshund'),(235,'Devon Rex'),(214,'Doberman Pinscher'),(229,'Domestic Longhair'),(228,'Domestic Shorthair'),(224,'English Springer Spaniel'),(200,'French Bulldog'),(203,'German Shepherd'),(209,'German Shorthaired Pointer'),(202,'Golden Retriever'),(218,'Great Dane'),(223,'Havanes'),(236,'Himalayan'),(201,'Labrador Retriever'),(237,'Maine Coon'),(238,'Manx'),(216,'Miniature Schnauzer'),(210,'Pembroke Welsh Corgi'),(239,'Persian'),(221,'Pomeranian'),(204,'Poodle'),(240,'Ragdoll'),(206,'Rottweiler'),(241,'Russian Blue'),(242,'Scottish Fold'),(225,'Shetland Sheepdog'),(219,'Shih Tzu'),(243,'Siamese'),(220,'Siberian Husky'),(244,'Sphynx'),(245,'Turkish Angora'),(246,'Turkish Van'),(300,'Unknown'),(212,'Yorkshire Terrier');
/*!40000 ALTER TABLE `breed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `citystatezip`
--

DROP TABLE IF EXISTS `citystatezip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `citystatezip` (
  `city` varchar(90) NOT NULL,
  `state` char(2) NOT NULL,
  `zipCode` char(5) NOT NULL,
  PRIMARY KEY (`zipCode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `citystatezip`
--

LOCK TABLES `citystatezip` WRITE;
/*!40000 ALTER TABLE `citystatezip` DISABLE KEYS */;
INSERT INTO `citystatezip` VALUES ('Apopka','FL','32703'),('Christmas','FL','32709'),('Eatonville','FL','32751'),('Tangerine','FL','32777'),('Winter Park','FL','32790'),('Lockhart','FL','32810'),('Belle Isle','FL','32812'),('Sand Lake','FL','32819'),('Pine Castle','FL','32839'),('Jupiter','FL','33458'),('Windermere','FL','34786'),('Winter Garden','FL','34787');
/*!40000 ALTER TABLE `citystatezip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `firstName` varchar(25) NOT NULL,
  `lastName` varchar(25) NOT NULL,
  `address` varchar(90) NOT NULL,
  `zipCode` char(5) NOT NULL,
  `phone` char(10) NOT NULL,
  `email` varchar(50) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `email` (`email`),
  KEY `zipCode` (`zipCode`),
  CONSTRAINT `client_ibfk_1` FOREIGN KEY (`zipCode`) REFERENCES `citystatezip` (`zipCode`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client`
--

LOCK TABLES `client` WRITE;
/*!40000 ALTER TABLE `client` DISABLE KEYS */;
INSERT INTO `client` VALUES (41,'Meera','White','484 Bridge St','34787','2025550166','mwhite@isp.com'),(42,'Bradlee','Esparza','7031 Gainsway St','34787','2025550173','besparza@isp.com'),(43,'Leilani','Leonard','37 Monroe Street','34787','2025550175','lleonard@isp.com'),(44,'Stefanie','Brook','7990 West Surrey St','34787','2025550179','sbrook@isp.com'),(45,'Grover','Squires','7618 Madison Court','34787','2025550180','gsquires@isp.com'),(46,'Efe','House','97 High Point Street','32839','2025550196','ehouse@isp.com'),(47,'Atticus','Atkinson','66 Harrison Dr','32839','2025550197','aatkinson@isp.com'),(48,'Michelle','Ramirez','370 Hill Field Ave','32839','2025550198','mramirez@isp.com'),(49,'Remy','Hassan','249 Devon Lane','32839','2225550199','rhassan@isp.com'),(50,'Jordana','Beck','7911 Carson Lane','32839','2025550200','jbeck@isp.com'),(51,'Igor','Prince','12 Creekside St','32777','2025550199','iprince@isp.com'),(52,'Avaya','Clarke','7771 Border Court','32777','2225550119','aclarke@isp.com'),(53,'Douglas','Guthrie','9 Wrangler Ave','32777','2225550124','dguthrie@isp.com'),(54,'Yvonne','Goodman','12 Creekside St','32790','2025550109','ygoodman@isp.com'),(55,'Dante','Mackenzie','137 Wall St','32790','2025550112','dmackenzie@isp.com'),(56,'Alysha','Rollins','411 Shirley St','32790','2025550115','arollins@isp.com'),(57,'Avaya','Gonzalez','7771 Border Court','32790','2025550119','agonzalez@isp.com'),(58,'Haniya','Kelly','6 South Sulphur Springs Street','32790','2025550121','hkelly@isp.com'),(59,'Jonathan','Kumar','25 Annadale Court','33458','2025550182','jkumar@isp.com'),(60,'Angus','Neville','9841 Smith Drive','33458','2025550187','aneville@isp.com'),(61,'Uzair','Sparrow','7999 Hall Street','33458','2025550188','usparrow@isp.com'),(62,'Amari','Currie','8411 Pleasant St','33458','2025550194','acurrie@isp.com'),(63,'Imaani','Wallace','33 Pierce Rd','33458','2025550195','iwallace@isp.com'),(64,'Nathalie','Chambers','942 New Saddle Drive','34786','2025550122','nchambers@isp.com'),(65,'Dante','Rollins','9 Wrangler Ave','34786','2025550124','drollins@isp.com'),(66,'Beverley','Mckee','7319 S. Greenview Drive','34786','2025550125','bmckee@isp.com'),(67,'Thomas','Waters','411 Shirley St','32810','2225550115','twaters@isp.com'),(68,'Haniya','Kaiser','6 South Sulphur Springs Street','32812','2225550121','hkaiser@isp.com'),(69,'Victor','Newman','942 New Saddle Drive','32812','2225550122','vnewman@isp.com'),(70,'Brian','Roberts','7319 S. Greenview Drive','32819','2225550125','broberts@isp.com'),(71,'Paris','Solis','763 West Mulberry St','32819','2025550132','psolis@isp.com'),(72,'Umaiza','Heath','545 Ohio Ave','32819','2025550135','uheath@isp.com'),(73,'Dante','Rennie','137 Wall St','32819','2225550112','drennie@isp.com'),(74,'Robin','Solis','8474 Wentworth Street','32819','2025550164','rsolis@isp.com'),(75,'Kavita','Heath','796 Hartford St','32819','2025550165','kheath@isp.com');
/*!40000 ALTER TABLE `client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientpet`
--

DROP TABLE IF EXISTS `clientpet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientpet` (
  `clientId` int NOT NULL,
  `petId` int NOT NULL,
  PRIMARY KEY (`clientId`,`petId`),
  KEY `petId` (`petId`),
  CONSTRAINT `clientpet_ibfk_1` FOREIGN KEY (`clientId`) REFERENCES `client` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `clientpet_ibfk_2` FOREIGN KEY (`petId`) REFERENCES `pet` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientpet`
--

LOCK TABLES `clientpet` WRITE;
/*!40000 ALTER TABLE `clientpet` DISABLE KEYS */;
INSERT INTO `clientpet` VALUES (64,550),(48,552),(74,554),(70,555),(59,556),(52,557),(45,558),(50,559),(67,560),(73,561),(53,562),(63,563),(66,564),(75,565),(56,566),(51,567),(46,568),(47,569),(42,570),(44,571),(62,573),(66,574),(69,575),(61,577),(54,579),(49,580),(43,581),(60,582),(65,583),(68,584),(72,585),(42,586),(50,587),(72,588),(47,589),(64,590),(55,591),(65,593),(66,594),(70,595),(59,596),(52,597),(72,598),(69,599);
/*!40000 ALTER TABLE `clientpet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `color`
--

DROP TABLE IF EXISTS `color`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `color` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `color` varchar(20) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `color` (`color`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `color`
--

LOCK TABLES `color` WRITE;
/*!40000 ALTER TABLE `color` DISABLE KEYS */;
INSERT INTO `color` VALUES (101,'Black'),(111,'Blue'),(108,'Brindle'),(100,'Brown'),(114,'Calico'),(103,'Golden'),(109,'Grey'),(116,'Pointed'),(110,'Red'),(112,'Sable'),(113,'Tabby'),(107,'Tan'),(115,'Tortoiseshell'),(102,'White');
/*!40000 ALTER TABLE `color` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `firstname` varchar(25) NOT NULL,
  `lastname` varchar(25) NOT NULL,
  `address` varchar(90) NOT NULL,
  `zipCode` char(5) NOT NULL,
  `phone` char(10) NOT NULL,
  `email` varchar(50) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `email` (`email`),
  KEY `zipCode` (`zipCode`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`zipCode`) REFERENCES `citystatezip` (`zipCode`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=124 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (21,'Paris','Lindsey','763 West Mulberry St','32703','2025550132','plindsey@isp.com'),(22,'Umaiza','Melia','545 Ohio Ave','32703','2025550135','umelia@isp.com'),(23,'Nico','Prince','20 Middle River Street','32709','2025550137','nprince@isp.com'),(24,'Javan','Rennie','8112 North Country St','32709','2025550139','jrennie@isp.com'),(25,'Ali','Waters','83 Rockland Lane','32709','2025550144','awaters@isp.com'),(26,'JohnPaul','Clarke','1 Riverside Lane','32709','2025550153','jpcClarke@isp.com'),(27,'Dane','Kaiser','694 Wall Road','32709','2025550155','kdaiser@isp.com'),(28,'Hammad','Newman','9970 State Court','32751','2025550157','hnewman@isp.com'),(29,'Maha','Guthrie','54 Woodsman Drive','32751','2025550161','mguthrie@isp.com'),(30,'Tulisa','Roberts','7174 Studebaker Street','32751','2025550163','troberts@isp.com'),(92,'Raheem','Montgomery','71 Paris Hill Rd.','32703','4134849795','rmontgomery@isp.com'),(93,'Leo','Bird','201 Eagle Dr.','32709','7747829407','lbird@isp.com'),(94,'Oliwier','Barnett','81 Cedar Swamp St.','32703','2764343958','obarnett@isp.com'),(95,'Fern','Garner','37 Gartner Court','32709','2256254378','fgarner@isp.com'),(96,'Dawson','Marquez','90 Mammoth Street','32751','7634882879','dmarquez@isp.com'),(97,'Raja','Glass','7918 Talbot Ave.','32751','2319969540','rglass@isp.com'),(98,'Alissa','Ortiz','7756 Fulton Court','32839','2397268929','aortiz@isp.com'),(99,'Nicholas','Pena','8123 Race Ave.','33458','7815242242','npena@isp.com'),(100,'Harvey','West','9 Cherry Ave','32839','7326232762','hwest@isp.com'),(101,'Aamina','Dillon','9 West Boston Lane','33458','2035745299','adillon@isp.com'),(102,'Louis','Giles','598 North Road','34786','2708583758','lgiles@isp.com'),(103,'Krystal','Walters','583 North Nichols Street','33458','3232591832','kwalters@isp.com'),(104,'Alexa','Preston','9227 North Bow Ridge Street','34786','4098496634','apreston@isp.com'),(105,'Rebekah','Morgan','9437 East 6th Street','32810','6073928343','rmorgan@isp.com'),(106,'Ethan','Ali','167 NE. Depot Dr.','34786','2245499884','eali@isp.com'),(107,'Malik','Vincent','312 Colonial Ave.','34787','9149573014','mvincent@isp.com'),(108,'Sara','Barron','9064 E. Swanson St.','32810','8707743244','sbarron@isp.com'),(109,'Lyra','Murphy','400 Nut Swamp Drive','34787','3527673126','lmurphy@isp.com'),(110,'Awais','Carrillo','225 South Manhattan Street','32790','6369577670','acarrillo@isp.com'),(111,'Kaya','Hodge','9572 William Lane','32709','2125271561','khodge@isp.com'),(112,'Jemima','Miller','9290 Indian Spring Rd.','32790','6206673264','jmiller@isp.com'),(113,'Laila','Christensen','15 Rose Avenue','32812','9017396978','lchristensen@isp.com'),(114,'Honey','Warren','7946 Leeton Ridge Street','32777','5858531050','hwarren@isp.com'),(115,'Brodie','Gordon','71 Jackson Ave.','32709','9016899813','bgordon@isp.com'),(116,'Lauren','Morton','7931 Rockaway Street','32790','4476721422','lmorton@isp.com'),(117,'Ty','Bell','921 Brook St.','32812','2393336881','tbell@isp.com'),(118,'Floyd','Johns','2 Shore Street','32777','4065842872','fjohns@isp.com'),(119,'Mathew','Horton','1 Rockland Ave.','32709','7195789907','mhorton@isp.com'),(120,'Ernest','Higgins','451 Marshall Lane','32777','7637651247','ehiggins@isp.com'),(121,'Kamil','Lozano','75 N. Golden Star Street','32812','7638554744','klozano@isp.com');
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employeedeposit`
--

DROP TABLE IF EXISTS `employeedeposit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employeedeposit` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `employeeId` int NOT NULL,
  `payDeposit` decimal(6,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`ID`),
  KEY `employeeId` (`employeeId`),
  CONSTRAINT `employeedeposit_ibfk_1` FOREIGN KEY (`employeeId`) REFERENCES `employee` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employeedeposit`
--

LOCK TABLES `employeedeposit` WRITE;
/*!40000 ALTER TABLE `employeedeposit` DISABLE KEYS */;
INSERT INTO `employeedeposit` VALUES (41,106,720.00),(42,94,800.00),(43,108,2100.00),(44,117,3400.00),(45,93,2100.00),(46,110,860.00),(47,113,429.00),(48,26,2975.00),(49,101,645.00),(50,95,2000.00),(51,102,700.00),(52,97,882.00),(53,115,520.00),(54,29,882.00),(55,120,2450.00),(56,111,1000.00),(57,119,520.00),(58,118,1075.00),(59,27,559.00),(60,21,660.00),(61,121,3655.00),(62,96,520.00),(63,22,2400.00),(64,112,630.00),(65,92,1280.00),(66,105,1280.00),(67,116,858.00),(68,109,2000.00),(69,28,825.00),(70,98,612.50),(71,99,735.00),(72,104,1000.00),(73,23,1056.00),(74,24,1750.00),(75,30,753.00),(76,107,700.00),(77,103,720.00),(78,114,735.00),(79,25,600.00),(80,100,600.00);
/*!40000 ALTER TABLE `employeedeposit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employeeposition`
--

DROP TABLE IF EXISTS `employeeposition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employeeposition` (
  `employeeId` int NOT NULL,
  `positionId` int NOT NULL,
  PRIMARY KEY (`employeeId`,`positionId`),
  UNIQUE KEY `employeeId` (`employeeId`),
  KEY `positionId` (`positionId`),
  CONSTRAINT `employeeposition_ibfk_1` FOREIGN KEY (`employeeId`) REFERENCES `employee` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `employeeposition_ibfk_2` FOREIGN KEY (`positionId`) REFERENCES `position` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employeeposition`
--

LOCK TABLES `employeeposition` WRITE;
/*!40000 ALTER TABLE `employeeposition` DISABLE KEYS */;
INSERT INTO `employeeposition` VALUES (21,14),(22,11),(23,19),(24,12),(25,18),(26,17),(27,15),(28,13),(29,20),(30,16),(92,19),(93,11),(94,14),(95,12),(96,15),(97,20),(98,16),(99,18),(100,18),(101,18),(102,16),(103,20),(104,13),(105,19),(106,20),(107,16),(108,11),(109,12),(110,14),(111,13),(112,20),(113,15),(114,18),(115,15),(116,16),(117,17),(118,13),(119,15),(120,12),(121,17);
/*!40000 ALTER TABLE `employeeposition` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pet`
--

DROP TABLE IF EXISTS `pet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pet` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `breedId` int NOT NULL,
  `petTypeId` int NOT NULL,
  `name` varchar(25) NOT NULL,
  `age` int NOT NULL,
  `weight` decimal(5,1) DEFAULT NULL,
  `colorId` int NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `breedId` (`breedId`),
  KEY `petTypeId` (`petTypeId`),
  KEY `colorId` (`colorId`),
  CONSTRAINT `pet_ibfk_1` FOREIGN KEY (`breedId`) REFERENCES `breed` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pet_ibfk_2` FOREIGN KEY (`petTypeId`) REFERENCES `pettype` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `pet_ibfk_3` FOREIGN KEY (`colorId`) REFERENCES `color` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=600 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pet`
--

LOCK TABLES `pet` WRITE;
/*!40000 ALTER TABLE `pet` DISABLE KEYS */;
INSERT INTO `pet` VALUES (550,201,32,'Buddy',3,60.5,100),(552,228,31,'Lucy',3,8.7,102),(554,205,32,'Charlie',6,38.6,100),(555,230,31,'Molly',3,6.4,101),(556,231,31,'Daisy',3,9.9,102),(557,208,32,'Rocky',7,20.1,103),(558,233,31,'Sadie',3,7.2,100),(559,210,32,'Luna',5,26.8,101),(560,211,32,'Cooper',4,44.5,102),(561,235,31,'Bella',3,8.3,103),(562,213,32,'Toby',6,16.2,100),(563,236,31,'Lola',3,9.1,101),(564,215,32,'Jack',4,62.7,102),(565,216,32,'Maggie',7,19.4,103),(566,238,31,'Duke',3,5.8,100),(567,218,32,'Chloe',5,133.9,101),(568,239,31,'Bear',3,9.5,102),(569,220,32,'Buster',4,45.3,103),(570,221,32,'Zoe',6,17.8,100),(571,240,31,'Riley',3,7.1,101),(573,224,32,'Sophie',3,40.2,103),(574,225,32,'Lily',4,24.7,100),(575,226,32,'Shadow',7,18.9,101),(577,228,32,'Coco',6,16.3,103),(579,200,32,'Rosie',4,13.5,101),(580,203,32,'Oreo',5,81.1,102),(581,232,31,'Sam',3,7.8,103),(582,206,32,'Ginger',7,119.6,100),(583,234,31,'Penny',3,9.3,101),(584,207,32,'Rusty',4,24.2,102),(585,209,32,'Jake',6,17.7,103),(586,237,31,'Holly',3,6.9,100),(587,212,32,'Zeus',5,6.5,101),(588,214,32,'Sasha',3,90.8,102),(589,217,32,'Sammy',4,99.4,103),(590,219,32,'Annie',7,9.1,100),(591,242,31,'Ruby',3,9.7,101),(593,244,31,'Leo',3,5.5,103),(594,227,32,'Princess',5,11.9,100),(595,246,31,'Cody',3,9.2,101),(596,220,32,'Tucker',4,54.8,102),(597,210,32,'Emma',7,18.3,103),(598,246,31,'Lady',3,7.6,100),(599,200,32,'Sandy',5,13.4,101);
/*!40000 ALTER TABLE `pet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pettype`
--

DROP TABLE IF EXISTS `pettype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pettype` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `description` varchar(30) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `description` (`description`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pettype`
--

LOCK TABLES `pettype` WRITE;
/*!40000 ALTER TABLE `pettype` DISABLE KEYS */;
INSERT INTO `pettype` VALUES (42,'Amphibian'),(34,'Bird'),(31,'Cat'),(32,'Dog'),(39,'Ferret'),(38,'Fish'),(37,'Guinea pig'),(43,'Hamster'),(33,'Horse'),(41,'Mouse'),(36,'Rabbit'),(40,'Rat'),(35,'Reptile'),(44,'Snake'),(45,'Turtle');
/*!40000 ALTER TABLE `pettype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `position`
--

DROP TABLE IF EXISTS `position`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `position` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `description` varchar(30) NOT NULL,
  `hourly` decimal(5,2) NOT NULL DEFAULT '15.00',
  PRIMARY KEY (`ID`),
  UNIQUE KEY `description` (`description`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `position`
--

LOCK TABLES `position` WRITE;
/*!40000 ALTER TABLE `position` DISABLE KEYS */;
INSERT INTO `position` VALUES (11,'Manager',60.00),(12,'Animal Trainer',50.00),(13,'Groom',25.00),(14,'Receptionist',20.00),(15,'Bather',13.00),(16,'Kennel Technician',17.50),(17,'Veterinarian',85.00),(18,'Pet Exerciser',15.00),(19,'Maintenance',32.00),(20,'Groomer',18.00);
/*!40000 ALTER TABLE `position` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ratetype`
--

DROP TABLE IF EXISTS `ratetype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ratetype` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `description` varchar(30) NOT NULL,
  `rate` decimal(5,2) NOT NULL DEFAULT '25.00',
  PRIMARY KEY (`ID`),
  UNIQUE KEY `description` (`description`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ratetype`
--

LOCK TABLES `ratetype` WRITE;
/*!40000 ALTER TABLE `ratetype` DISABLE KEYS */;
INSERT INTO `ratetype` VALUES (1,'Standard',25.00),(2,'Deluxe',35.00),(3,'Condo',45.00),(4,'Private',55.00);
/*!40000 ALTER TABLE `ratetype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `timecard`
--

DROP TABLE IF EXISTS `timecard`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `timecard` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `employeeId` int NOT NULL,
  `sun` int NOT NULL DEFAULT '0',
  `mon` int NOT NULL DEFAULT '0',
  `tues` int NOT NULL DEFAULT '0',
  `wed` int NOT NULL DEFAULT '0',
  `thurs` int NOT NULL DEFAULT '0',
  `fri` int NOT NULL DEFAULT '0',
  `sat` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `employeeId` (`employeeId`),
  CONSTRAINT `timecard_ibfk_1` FOREIGN KEY (`employeeId`) REFERENCES `employee` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=713 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `timecard`
--

LOCK TABLES `timecard` WRITE;
/*!40000 ALTER TABLE `timecard` DISABLE KEYS */;
INSERT INTO `timecard` VALUES (673,106,12,0,12,0,4,12,0),(674,94,12,0,12,0,4,12,0),(675,108,6,6,6,6,6,5,0),(676,117,0,8,8,8,8,8,0),(677,93,6,6,6,6,6,5,0),(678,110,0,12,6,10,6,8,0),(679,113,7,4,9,0,0,10,3),(680,26,6,6,6,6,6,5,0),(681,101,0,12,6,10,6,8,0),(682,95,12,0,12,0,4,12,0),(683,102,8,8,0,0,8,10,6),(684,97,10,8,0,0,8,10,10),(685,115,0,8,8,8,8,8,0),(686,29,10,8,0,0,8,10,10),(687,120,10,8,0,0,8,10,10),(688,111,8,8,0,0,8,10,6),(689,119,12,0,12,0,4,12,0),(690,118,0,12,6,10,6,8,0),(691,27,0,12,6,10,6,8,0),(692,21,7,4,9,0,0,10,3),(693,121,0,12,6,10,6,8,0),(694,96,8,8,0,0,8,10,6),(695,22,8,8,0,0,8,10,6),(696,112,6,6,6,6,6,5,0),(697,92,12,0,12,0,4,12,0),(698,105,12,0,12,0,4,12,0),(699,116,10,8,0,0,8,10,10),(700,109,0,8,8,8,8,8,0),(701,28,7,4,9,0,0,10,3),(702,98,6,6,6,6,6,5,0),(703,99,10,8,0,0,8,10,10),(704,104,0,8,8,8,8,8,0),(705,23,7,4,9,0,0,10,3),(706,24,6,6,6,6,6,5,0),(707,30,0,12,6,10,6,8,0),(708,107,0,8,8,8,8,8,0),(709,103,0,8,8,8,8,8,0),(710,114,10,8,0,0,8,10,10),(711,25,8,8,0,0,8,10,6),(712,100,0,8,8,8,8,8,0);
/*!40000 ALTER TABLE `timecard` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workschedule`
--

DROP TABLE IF EXISTS `workschedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workschedule` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `employeeId` int NOT NULL,
  `startDateTime` timestamp NOT NULL,
  `endDateTime` timestamp NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `employeeId` (`employeeId`),
  CONSTRAINT `workschedule_ibfk_1` FOREIGN KEY (`employeeId`) REFERENCES `employee` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workschedule`
--

LOCK TABLES `workschedule` WRITE;
/*!40000 ALTER TABLE `workschedule` DISABLE KEYS */;
INSERT INTO `workschedule` VALUES (81,21,'2024-04-01 12:00:00','2024-04-01 20:00:00'),(82,22,'2024-04-01 20:00:00','2024-04-02 03:00:00'),(83,23,'2024-04-01 13:00:00','2024-04-01 21:00:00'),(84,24,'2024-04-01 16:00:00','2024-04-02 01:00:00'),(85,93,'2024-04-02 11:00:00','2024-04-02 19:00:00'),(86,100,'2024-04-02 11:00:00','2024-04-02 18:00:00'),(87,101,'2024-04-02 13:00:00','2024-04-02 21:00:00'),(88,102,'2024-04-02 11:00:00','2024-04-02 20:00:00'),(89,92,'2024-04-03 10:00:00','2024-04-03 18:00:00'),(90,99,'2024-04-03 11:00:00','2024-04-03 19:00:00'),(91,103,'2024-04-03 13:00:00','2024-04-03 21:00:00'),(92,104,'2024-04-03 12:00:00','2024-04-03 20:00:00'),(93,30,'2024-04-04 10:00:00','2024-04-04 18:00:00'),(94,98,'2024-04-04 13:00:00','2024-04-04 22:00:00'),(95,105,'2024-04-04 12:00:00','2024-04-04 21:00:00'),(96,106,'2024-04-04 11:00:00','2024-04-04 20:00:00'),(97,29,'2024-04-05 12:00:00','2024-04-05 21:00:00'),(98,107,'2024-04-05 13:00:00','2024-04-05 21:00:00'),(99,108,'2024-04-05 11:00:00','2024-04-05 20:00:00'),(100,109,'2024-04-05 14:00:00','2024-04-06 22:00:00'),(101,110,'2024-04-06 11:00:00','2024-04-06 20:00:00'),(102,96,'2024-04-06 12:00:00','2024-04-06 21:00:00'),(103,97,'2024-04-06 13:00:00','2024-04-06 22:00:00'),(104,111,'2024-04-07 13:00:00','2024-04-07 21:00:00'),(105,112,'2024-04-07 11:00:00','2024-04-07 19:00:00'),(106,113,'2024-04-07 12:00:00','2024-04-07 21:00:00'),(107,114,'2024-04-07 11:00:00','2024-04-07 18:00:00'),(108,28,'2024-04-09 16:00:00','2024-04-10 00:00:00'),(109,94,'2024-04-09 11:00:00','2024-04-09 19:00:00'),(110,95,'2024-04-09 14:00:00','2024-04-09 23:00:00'),(111,115,'2024-04-09 13:00:00','2024-04-09 21:00:00'),(112,116,'2024-04-09 12:00:00','2024-04-09 20:00:00'),(113,117,'2024-04-10 17:00:00','2024-04-11 02:00:00'),(114,118,'2024-04-10 11:00:00','2024-04-10 19:00:00'),(115,119,'2024-04-10 12:00:00','2024-04-10 20:00:00'),(116,120,'2024-04-10 13:00:00','2024-04-10 21:00:00'),(117,121,'2024-04-10 14:00:00','2024-04-10 22:00:00'),(118,25,'2024-04-11 11:00:00','2024-04-11 20:00:00'),(119,26,'2024-04-11 12:00:00','2024-04-11 21:00:00'),(120,27,'2024-04-11 13:00:00','2024-04-11 22:00:00');
/*!40000 ALTER TABLE `workschedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `workscheduleview`
--

DROP TABLE IF EXISTS `workscheduleview`;
/*!50001 DROP VIEW IF EXISTS `workscheduleview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `workscheduleview` AS SELECT 
 1 AS `Employee`,
 1 AS `Position`,
 1 AS `Start`,
 1 AS `End`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `workscheduleview`
--

/*!50001 DROP VIEW IF EXISTS `workscheduleview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `workscheduleview` AS select concat(`e`.`firstname`,' ',`e`.`lastname`) AS `Employee`,`p`.`description` AS `Position`,`w`.`startDateTime` AS `Start`,`w`.`endDateTime` AS `End` from (((`employee` `e` join `workschedule` `w`) join `employeeposition` `ep`) join `position` `p`) where ((`w`.`employeeId` = `e`.`ID`) and (`ep`.`employeeId` = `e`.`ID`) and (`ep`.`positionId` = `p`.`ID`)) order by `w`.`startDateTime` */;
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

-- Dump completed on 2024-04-22 23:10:10
