CREATE DATABASE  IF NOT EXISTS `yume_practice` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `yume_practice`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: yume_practice
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `access_rights`
--

DROP TABLE IF EXISTS `access_rights`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `access_rights` (
  `ID_Access_rights` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_Access_rights`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `access_rights`
--

LOCK TABLES `access_rights` WRITE;
/*!40000 ALTER TABLE `access_rights` DISABLE KEYS */;
INSERT INTO `access_rights` VALUES (1,'ADMIN'),(2,'USER');
/*!40000 ALTER TABLE `access_rights` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `ID_Category` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_Category`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Роллы'),(2,'Сеты'),(3,'Горячие блюда'),(4,'Напитки');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dishes`
--

DROP TABLE IF EXISTS `dishes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dishes` (
  `ID_Dishes` int NOT NULL AUTO_INCREMENT,
  `ID_Category` int NOT NULL,
  `Name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Description` text COLLATE utf8mb4_unicode_ci,
  `Price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`ID_Dishes`),
  KEY `ID_Category` (`ID_Category`),
  CONSTRAINT `dishes_ibfk_1` FOREIGN KEY (`ID_Category`) REFERENCES `category` (`ID_Category`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dishes`
--

LOCK TABLES `dishes` WRITE;
/*!40000 ALTER TABLE `dishes` DISABLE KEYS */;
INSERT INTO `dishes` VALUES (1,1,'Филадельфия с авокадо и икрой тобико','Охлаждённый лосось, сливочный сыр, спелый авокадо, рис, нори, икра летучей рыбы тобико.',890.00),(2,3,'Гёдза со свининой и креветкой','Жареные пельмени с начинкой из рубленой свинины, креветок и пекинской капусты, соус понзу с кунжутным маслом.',690.00),(3,3,'Лосось терияки с паровым рисом','Стейк лосося на гриле в глазури терияки, отварной рис гохан, бобы эдамамэ, долька лимона.',1290.00),(4,2,'Сет «Лосось и Угорь» (28 шт.)','Филадельфия с авокадо (8 шт.), Канада (8 шт.), нигири с лососем (4 шт.), нигири с угрём (4 шт.), гунканы с лососем (4 шт.).',3490.00),(5,4,'Матча-тоник с японским юдзу','Японский юдзу, матча, тоник, лёд и лимон.',590.00),(6,1,'Канада с угрем и кунжутом','Копчёный угорь унаги, лосось, сливочный сыр, свежий огурец, соус унаги, жареный белый кунжут.',920.00),(7,1,'Калифорния с креветкой и манго','Тигровая креветка, спелый манго, огурец, икра тобико, японский майонез.',720.00),(8,1,'Запечённый ролл с крабом и сырной шапкой','Снежный краб, сливочный сыр, огурец, сырная шапка из моцареллы и спайси-соуса, терияки, зелёный лук.',780.00),(9,1,'Императорский Торо и Камчатский Краб','Брюшко голубого тунца О-Торо, первая фаланга камчатского краба, сливочный сыр, авокадо, трюфельный соус, пищевое сусальное золото.',1490.00),(10,2,'Сет «Классика на двоих» · 24 шт.','Филадельфия (8), Калифорния с креветкой (8), маки с огурцом (8).',1790.00),(11,2,'Сет «Тёплый вечер» · 24 шт.','Запечённый ролл с крабом (8), темпура с лососем и сливочным сыром (8), запечённый ролл с курицей терияки (8).',1890.00),(12,2,'Сет «Большая компания» · 40 шт.','Филадельфия (8), Канада (8), Калифорния (8), запечённый краб (8), темпура с креветкой (8).',3290.00),(13,2,'Сет «Дегустация Хоккайдо» · 20 шт.','Императорский Торо и Камчатский Краб (8), ролл с гребешком Хоккайдо и красной икрой (8), нигири с вагю и трюфелем (4).',3490.00),(14,3,'Удон с курицей и овощами в терияки','Пшеничная лапша удон, филе куриного бедра, перец, морковь, цукини, соус терияки, кунжут, зелёный лук.',690.00),(15,3,'Тяхан с тигровыми креветками','Рис на воке, тигровые креветки, яйцо, зелёный горошек, кукуруза, устричный и соевый соусы.',790.00),(16,3,'Чёрная треска в маринаде Сайкё Мисо','Дикая чёрная треска в белом мисо и саке, пюре из цветной капусты с трюфельным маслом, спаржа.',1490.00),(17,4,'Лимонад «Манго-Маракуйя»','Пюре манго и маракуйи, лимонный сок, сахарный сироп, газированная вода, мята.',390.00),(18,4,'Облепиховый чай с имбирём и мёдом','Облепиха, свежий имбирь, цветочный мёд, апельсин, корица, горячая вода.',420.00),(19,4,'Холодный зелёный чай с персиком','Сенча, персиковый сироп, персик, сок лайма и лёд.',350.00),(20,4,'Ягодный морс из смородины и клюквы','Чёрная смородина, клюква, тростниковый сахар и питьевая вода.',290.00);
/*!40000 ALTER TABLE `dishes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order`
--

DROP TABLE IF EXISTS `order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order` (
  `ID_Order` int NOT NULL AUTO_INCREMENT,
  `ID_Users` int NOT NULL,
  `ID_Personal` int DEFAULT NULL,
  `ID_Shopping_cart` int DEFAULT NULL,
  `Overriden_address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Order_status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Total_amount` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Order`),
  KEY `ID_Users` (`ID_Users`),
  KEY `ID_Personal` (`ID_Personal`),
  KEY `ID_Shopping_cart` (`ID_Shopping_cart`),
  CONSTRAINT `order_ibfk_1` FOREIGN KEY (`ID_Users`) REFERENCES `users` (`ID_Users`),
  CONSTRAINT `order_ibfk_2` FOREIGN KEY (`ID_Personal`) REFERENCES `personal` (`ID_Personal`),
  CONSTRAINT `order_ibfk_3` FOREIGN KEY (`ID_Shopping_cart`) REFERENCES `shopping_cart` (`ID_Shopping_cart`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order`
--

LOCK TABLES `order` WRITE;
/*!40000 ALTER TABLE `order` DISABLE KEYS */;
INSERT INTO `order` VALUES (1,1,NULL,1,'г. Москва, ул. Ленина, д. 10','Новый',NULL),(2,3,NULL,4,'ГСПБ, ленина 10','Принят',920.00),(3,3,NULL,5,'г спб ленина 10','Принят',4360.00),(4,3,NULL,9,'Г.Спб Пл.Ленина','Принят',26800.00),(5,3,NULL,11,'пппппппппппппппппппппппппппппп','Принят',920.00);
/*!40000 ALTER TABLE `order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `ID_Order_Item` int NOT NULL AUTO_INCREMENT,
  `ID_Order` int NOT NULL,
  `ID_Dishes` int NOT NULL,
  `Quantity` int NOT NULL,
  `Unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`ID_Order_Item`),
  KEY `ID_Order` (`ID_Order`),
  KEY `ID_Dishes` (`ID_Dishes`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`ID_Order`) REFERENCES `order` (`ID_Order`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`ID_Dishes`) REFERENCES `dishes` (`ID_Dishes`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,2,6,1,920.00),(2,3,1,1,890.00),(3,3,3,1,1290.00),(4,3,10,1,1790.00),(5,3,17,1,390.00),(6,4,6,20,920.00),(7,4,18,20,420.00),(8,5,6,1,920.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal`
--

DROP TABLE IF EXISTS `personal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal` (
  `ID_Personal` int NOT NULL AUTO_INCREMENT,
  `ID_Position` int NOT NULL,
  `Full_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Birth_date` datetime DEFAULT NULL,
  PRIMARY KEY (`ID_Personal`),
  KEY `ID_Position` (`ID_Position`),
  CONSTRAINT `personal_ibfk_1` FOREIGN KEY (`ID_Position`) REFERENCES `position` (`ID_Position`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal`
--

LOCK TABLES `personal` WRITE;
/*!40000 ALTER TABLE `personal` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `position`
--

DROP TABLE IF EXISTS `position`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `position` (
  `ID_Position` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_Position`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `position`
--

LOCK TABLES `position` WRITE;
/*!40000 ALTER TABLE `position` DISABLE KEYS */;
INSERT INTO `position` VALUES (1,'Администратор'),(2,'Менеджер по заказам'),(3,'Курьер');
/*!40000 ALTER TABLE `position` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shopping_cart`
--

DROP TABLE IF EXISTS `shopping_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopping_cart` (
  `ID_Shopping_cart` int NOT NULL AUTO_INCREMENT,
  `ID_Users` int NOT NULL,
  `ID_Dishes` int NOT NULL,
  `Count` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`ID_Shopping_cart`),
  KEY `ID_Users` (`ID_Users`),
  KEY `ID_Dishes` (`ID_Dishes`),
  CONSTRAINT `shopping_cart_ibfk_1` FOREIGN KEY (`ID_Users`) REFERENCES `users` (`ID_Users`),
  CONSTRAINT `shopping_cart_ibfk_2` FOREIGN KEY (`ID_Dishes`) REFERENCES `dishes` (`ID_Dishes`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopping_cart`
--

LOCK TABLES `shopping_cart` WRITE;
/*!40000 ALTER TABLE `shopping_cart` DISABLE KEYS */;
INSERT INTO `shopping_cart` VALUES (1,1,1,2),(2,1,2,1),(3,1,5,1),(4,3,6,1),(5,3,1,1),(6,3,3,1),(7,3,10,1),(8,3,17,1),(9,3,6,20),(10,3,18,20),(11,3,6,1);
/*!40000 ALTER TABLE `shopping_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `shopping_cart_dishes`
--

DROP TABLE IF EXISTS `shopping_cart_dishes`;
/*!50001 DROP VIEW IF EXISTS `shopping_cart_dishes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `shopping_cart_dishes` AS SELECT 
 1 AS `ID_Shopping_cart`,
 1 AS `ID_Users`,
 1 AS `ID_Dishes`,
 1 AS `Dish_Name`,
 1 AS `Description`,
 1 AS `Price`,
 1 AS `Count`,
 1 AS `Category_Name`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `ID_Users` int NOT NULL AUTO_INCREMENT,
  `ID_Access_rights` int NOT NULL,
  `Phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ID_Users`),
  UNIQUE KEY `uq_users_email` (`Email`),
  KEY `ID_Access_rights` (`ID_Access_rights`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`ID_Access_rights`) REFERENCES `access_rights` (`ID_Access_rights`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,2,'79990000001','test12345',NULL,NULL),(3,1,'','$2y$10$hn2K8jkT4SFGuXrGejV6hOq7KfH7jDV448XyrQTHFrI4d0DErmC..','Антон','kocmocfil@bk.ru');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `shopping_cart_dishes`
--

/*!50001 DROP VIEW IF EXISTS `shopping_cart_dishes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root_v`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `shopping_cart_dishes` AS select `shopping_cart`.`ID_Shopping_cart` AS `ID_Shopping_cart`,`shopping_cart`.`ID_Users` AS `ID_Users`,`dishes`.`ID_Dishes` AS `ID_Dishes`,`dishes`.`Name` AS `Dish_Name`,`dishes`.`Description` AS `Description`,`dishes`.`Price` AS `Price`,`shopping_cart`.`Count` AS `Count`,`category`.`Name` AS `Category_Name` from ((`shopping_cart` join `dishes` on((`shopping_cart`.`ID_Dishes` = `dishes`.`ID_Dishes`))) join `category` on((`dishes`.`ID_Category` = `category`.`ID_Category`))) */;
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

-- Dump completed on 2026-12-04 17:52:18
