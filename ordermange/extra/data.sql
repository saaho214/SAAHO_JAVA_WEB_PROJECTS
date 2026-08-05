-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: practice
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
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `ORDER_ID` int NOT NULL AUTO_INCREMENT,
  `PRODUCT_ID` int DEFAULT NULL,
  `QUANTITY` int DEFAULT NULL,
  `UNIT_PRICE` decimal(10,2) DEFAULT NULL,
  `TOTAL_PRICE` decimal(10,2) DEFAULT NULL,
  `CUSTOMER_NAME` varchar(50) DEFAULT NULL,
  `CUSTOMER_EMAIL` varchar(100) DEFAULT NULL,
  `SHIPPING_ADDRESS` text,
  `ORDER_STATUS` varchar(30) DEFAULT NULL,
  `CREATED_AT` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ORDER_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,4,6,3499.00,20994.00,'saaho saaho','saaho@gmail.com','pune','Pending','2026-08-05 14:23:47'),(2,1,2,799.00,1598.00,'Rahul Sharma','rahul@gmail.com','Mumbai','Delivered','2026-08-05 14:35:10'),(3,2,1,2499.00,2499.00,'Priya Patil','priya@gmail.com','Nagpur','Pending','2026-08-05 14:40:22'),(4,3,3,1599.00,4797.00,'Amit Verma','amit@gmail.com','Delhi','Shipped','2026-08-05 14:45:35'),(5,5,2,4299.00,8598.00,'Sneha Joshi','sneha@gmail.com','Pune','Delivered','2026-08-05 14:50:40'),(6,6,1,2999.00,2999.00,'Rohan Mehta','rohan@gmail.com','Bangalore','Pending','2026-08-05 14:55:15'),(7,7,5,120.00,600.00,'Karan Singh','karan@gmail.com','Jaipur','Delivered','2026-08-05 15:00:25'),(8,8,1,7999.00,7999.00,'Neha Kulkarni','neha@gmail.com','Nashik','Shipped','2026-08-05 15:05:18'),(9,9,2,10999.00,21998.00,'Vijay Kumar','vijay@gmail.com','Hyderabad','Pending','2026-08-05 15:10:30'),(10,10,4,499.00,1996.00,'Anjali Deshmukh','anjali@gmail.com','Mumbai','Delivered','2026-08-05 15:15:12'),(11,11,1,3599.00,3599.00,'Arjun Rao','arjun@gmail.com','Chennai','Shipped','2026-08-05 15:20:45'),(12,12,2,1899.00,3798.00,'Pooja Nair','pooja@gmail.com','Kochi','Pending','2026-08-05 15:25:20'),(13,13,6,150.00,900.00,'Manish Gupta','manish@gmail.com','Surat','Delivered','2026-08-05 15:30:10'),(14,14,3,299.00,897.00,'Divya Shah','divya@gmail.com','Ahmedabad','Pending','2026-08-05 15:35:35'),(15,15,1,5499.00,5499.00,'Sahil Khan','sahil@gmail.com','Delhi','Delivered','2026-08-05 15:40:50'),(16,16,2,2799.00,5598.00,'Ritika More','ritika@gmail.com','Pune','Shipped','2026-08-05 15:45:15'),(17,17,3,1999.00,5997.00,'Nikhil Jain','nikhil@gmail.com','Indore','Pending','2026-08-05 15:50:25'),(18,18,2,999.00,1998.00,'Akash Yadav','akash@gmail.com','Lucknow','Delivered','2026-08-05 15:55:40'),(19,19,1,2299.00,2299.00,'Meera Iyer','meera@gmail.com','Bhopal','Shipped','2026-08-05 16:00:55'),(20,20,4,899.00,3596.00,'Suresh Pawar','suresh@gmail.com','Nagpur','Pending','2026-08-05 16:05:10');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `PRODUCT_ID` int NOT NULL AUTO_INCREMENT,
  `DISCOUNT_PERCENT` int DEFAULT '0',
  `QUANTITY` int DEFAULT '0',
  `MIN_STOCK_LEVEL` int DEFAULT '5',
  `SKU` varchar(20) NOT NULL,
  `NAME` varchar(50) NOT NULL,
  `CATEGORY` varchar(50) DEFAULT NULL,
  `BRAND` varchar(50) DEFAULT NULL,
  `SUPPLIER_BRAND` varchar(50) DEFAULT NULL,
  `PRICE` decimal(10,2) NOT NULL,
  `DESCRIPTION` text,
  `CREATED_AT` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`PRODUCT_ID`),
  UNIQUE KEY `SKU` (`SKU`),
  UNIQUE KEY `NAME` (`NAME`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,10,120,20,'SKU1001','Wireless Mouse','Electronics','Logitech','Tech Supplies Ltd',799.00,'Ergonomic wireless optical mouse','2026-01-10 04:45:00'),(2,15,80,15,'SKU1002','Mechanical Keyboard','Electronics','Redragon','Gaming World',2499.00,'RGB mechanical keyboard with blue switches','2026-01-12 06:00:00'),(3,5,150,30,'SKU1003','USB-C Charger','Accessories','Anker','PowerTech',1599.00,'65W fast USB-C charger','2026-01-15 03:50:00'),(4,20,54,10,'SKU1004','Bluetooth Speaker','Audio','JBL','Sound Distributors',3499.00,'Portable waterproof Bluetooth speaker','2026-01-18 09:15:00'),(5,12,90,25,'SKU1005','Gaming Headset','Audio','HyperX','GameZone',4299.00,'Noise-cancelling gaming headset','2026-01-20 10:40:00'),(6,18,50,10,'SKU1006','Smart Watch','Wearables','Noise','Smart Devices',2999.00,'Fitness smartwatch with heart-rate monitor','2026-01-22 07:35:00'),(7,8,200,40,'SKU1007','Notebook A5','Stationery','Classmate','Office Mart',120.00,'200-page ruled notebook','2026-01-24 03:10:00'),(8,25,75,15,'SKU1008','Office Chair','Furniture','GreenSoul','Furniture Hub',7999.00,'Ergonomic office chair with lumbar support','2026-01-27 12:00:00'),(9,10,40,8,'SKU1009','LED Monitor 24','Electronics','Samsung','Display Solutions',10999.00,'24-inch Full HD LED monitor','2026-02-01 04:55:00'),(10,7,150,30,'SKU1010','Water Bottle','Home','Milton','Home Essentials',499.00,'1-litre stainless steel bottle','2026-02-03 09:30:00'),(11,30,55,12,'SKU1011','Running Shoes','Footwear','Puma','Sports Gear Ltd',3599.00,'Comfortable lightweight running shoes','2026-02-06 06:45:00'),(12,15,110,20,'SKU1012','Backpack','Bags','Skybags','Bag World',1899.00,'25-litre laptop backpack','2026-02-09 06:15:00'),(13,5,250,50,'SKU1013','Ball Pen Pack','Stationery','Reynolds','Office Mart',150.00,'Pack of 10 blue ink pens','2026-02-12 04:00:00'),(14,10,95,20,'SKU1014','Coffee Mug','Kitchen','Cello','Kitchen Supplies',299.00,'Ceramic coffee mug 350ml','2026-02-15 07:50:00'),(15,22,45,10,'SKU1015','External SSD 500GB','Storage','SanDisk','Storage Solutions',5499.00,'Portable 500GB SSD drive','2026-02-18 09:20:00'),(16,18,65,15,'SKU1016','HD Webcam','Electronics','Logitech','Tech Supplies Ltd',2799.00,'1080p USB webcam','2026-02-21 04:40:00'),(17,12,140,25,'SKU1017','Power Bank 20000mAh','Accessories','Mi','Mobile Accessories',1999.00,'Fast charging power bank','2026-02-24 11:05:00'),(18,9,180,35,'SKU1018','Desk Lamp','Home','Philips','Lighting World',999.00,'LED study desk lamp','2026-02-27 04:25:00'),(19,20,70,15,'SKU1019','Wireless Earbuds','Audio','Boat','Sound Distributors',2299.00,'True wireless Bluetooth earbuds','2026-03-02 07:10:00'),(20,15,85,20,'SKU1020','Yoga Mat','Fitness','Boldfit','Fitness Supply',899.00,'Non-slip exercise yoga mat','2026-03-05 09:55:00');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'practice'
--

--
-- Dumping routines for database 'practice'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-05 20:44:39
