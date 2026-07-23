-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: campusstay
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
-- Table structure for table `complaints`
--

DROP TABLE IF EXISTS `complaints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `complaints` (
  `complaint_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `complaint_title` varchar(150) NOT NULL,
  `complaint_description` text NOT NULL,
  `complaint_category` enum('Electrical','Water','Internet','Cleaning','Furniture','Others') NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `complaint_status` enum('PENDING','IN_PROGRESS','RESOLVED') DEFAULT 'PENDING',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `resolved_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`complaint_id`),
  KEY `fk_complaint_student` (`student_id`),
  CONSTRAINT `fk_complaint_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaints`
--

LOCK TABLES `complaints` WRITE;
/*!40000 ALTER TABLE `complaints` DISABLE KEYS */;
INSERT INTO `complaints` VALUES (1,1,'Network Problem','\"The hostel Wi-Fi connection in my room is experiencing severe speed drops. Web pages fail to load, video playback constantly buffers, and file downloads fail halfway through. The network signal shows full strength, but data throughput is non-existent. This is severely disrupting my online classes and academic research.\"','Internet',NULL,'PENDING','2026-07-21 13:01:45',NULL);
/*!40000 ALTER TABLE `complaints` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emergency_contacts`
--

DROP TABLE IF EXISTS `emergency_contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emergency_contacts` (
  `contact_id` int NOT NULL AUTO_INCREMENT,
  `contact_name` varchar(100) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `availability` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`contact_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emergency_contacts`
--

LOCK TABLES `emergency_contacts` WRITE;
/*!40000 ALTER TABLE `emergency_contacts` DISABLE KEYS */;
INSERT INTO `emergency_contacts` VALUES (1,'Hostel Warden','Warden','9876543210','warden@campusstay.com','24x7','2026-07-18 12:46:07'),(2,'Assistant Warden','Assistant Warden','9876543211','assistant@campusstay.com','24x7','2026-07-18 12:46:07'),(3,'Security Office','Security','9876543212','security@campusstay.com','24x7','2026-07-18 12:46:07'),(4,'Medical Officer','Doctor','9876543213','doctor@campusstay.com','Day Time','2026-07-18 12:46:07'),(5,'Electrician','Maintenance','9876543214','electrician@campusstay.com','On Call','2026-07-18 12:46:07'),(6,'Plumber','Maintenance','9876543215','plumber@campusstay.com','On Call','2026-07-18 12:46:07');
/*!40000 ALTER TABLE `emergency_contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fees`
--

DROP TABLE IF EXISTS `fees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fees` (
  `fee_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `fee_type` enum('Hostel Fee','Mess Fee','Security Deposit','Maintenance Fee') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` enum('UPI','Card','Bank Transfer') NOT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_status` enum('PENDING','PAID','FAILED') DEFAULT 'PENDING',
  `transaction_id` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`fee_id`),
  KEY `fk_fee_student` (`student_id`),
  CONSTRAINT `fk_fee_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fees`
--

LOCK TABLES `fees` WRITE;
/*!40000 ALTER TABLE `fees` DISABLE KEYS */;
INSERT INTO `fees` VALUES (11,1,'Hostel Fee',8000.00,'UPI',NULL,'PENDING',NULL,'2026-07-21 12:03:18'),(12,1,'Mess Fee',5000.00,'UPI',NULL,'PENDING',NULL,'2026-07-21 12:03:18'),(13,1,'Security Deposit',10000.00,'UPI',NULL,'PENDING',NULL,'2026-07-21 12:03:19'),(14,3,'Hostel Fee',8000.00,'UPI',NULL,'PENDING',NULL,'2026-07-21 16:46:54'),(15,3,'Mess Fee',5000.00,'UPI',NULL,'PENDING',NULL,'2026-07-21 16:46:54'),(16,3,'Security Deposit',10000.00,'UPI',NULL,'PENDING',NULL,'2026-07-21 16:46:54');
/*!40000 ALTER TABLE `fees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_requests`
--

DROP TABLE IF EXISTS `leave_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_requests` (
  `leave_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `leave_from` date NOT NULL,
  `leave_to` date NOT NULL,
  `reason` text NOT NULL,
  `destination` varchar(200) DEFAULT NULL,
  `guardian_mobile` varchar(15) DEFAULT NULL,
  `request_date` date NOT NULL,
  `approval_status` enum('PENDING','APPROVED','REJECTED') DEFAULT 'PENDING',
  `approved_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`leave_id`),
  KEY `fk_leave_student` (`student_id`),
  KEY `fk_leave_admin` (`approved_by`),
  CONSTRAINT `fk_leave_admin` FOREIGN KEY (`approved_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_leave_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_requests`
--

LOCK TABLES `leave_requests` WRITE;
/*!40000 ALTER TABLE `leave_requests` DISABLE KEYS */;
INSERT INTO `leave_requests` VALUES (1,1,'2026-07-21','2026-07-25','Good Morinig,\r\nmy name is B Jagan Kalyan , Please Grant me leave for 4 day, iam suffering for Feaver,and I will Be return on 25/07/2026','Kalachtala','9573203805','2026-07-21','APPROVED',2,'2026-07-21 14:17:02');
/*!40000 ALTER TABLE `leave_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mess_menu`
--

DROP TABLE IF EXISTS `mess_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mess_menu` (
  `menu_id` int NOT NULL AUTO_INCREMENT,
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday') NOT NULL,
  `breakfast` varchar(200) NOT NULL,
  `lunch` varchar(200) NOT NULL,
  `snacks` varchar(200) NOT NULL,
  `dinner` varchar(200) NOT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`menu_id`),
  UNIQUE KEY `day_of_week` (`day_of_week`),
  KEY `fk_menu_admin` (`updated_by`),
  CONSTRAINT `fk_menu_admin` FOREIGN KEY (`updated_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mess_menu`
--

LOCK TABLES `mess_menu` WRITE;
/*!40000 ALTER TABLE `mess_menu` DISABLE KEYS */;
INSERT INTO `mess_menu` VALUES (1,'Monday','Idli & Sambar','Rice, Dal & Curry','Samosa','Chapati & Paneer Curry',NULL,'2026-07-18 12:39:17'),(2,'Tuesday','Dosa & Chutney','Veg Biryani','Biscuits','Fried Rice',NULL,'2026-07-18 12:39:17'),(3,'Wednesday','Poori & Potato Curry','Rice & Sambar','Puff','Chapati & Dal',NULL,'2026-07-18 12:39:17'),(4,'Thursday','Upma','Lemon Rice','Bonda','Veg Pulao',NULL,'2026-07-18 12:39:17'),(5,'Friday','Pongal','Rice & Chicken Curry','Tea & Snacks','Chapati & Egg Curry',NULL,'2026-07-18 12:39:17'),(6,'Saturday','Paratha','Veg Meals','Pakoda','Noodles',NULL,'2026-07-18 12:39:17'),(7,'Sunday','Masala Dosa','Special Meals','Ice Cream','Fried Rice',NULL,'2026-07-18 12:39:17');
/*!40000 ALTER TABLE `mess_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notices`
--

DROP TABLE IF EXISTS `notices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notices` (
  `notice_id` int NOT NULL AUTO_INCREMENT,
  `notice_title` varchar(200) NOT NULL,
  `notice_description` text NOT NULL,
  `notice_date` date NOT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`notice_id`),
  KEY `fk_notice_admin` (`created_by`),
  CONSTRAINT `fk_notice_admin` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notices`
--

LOCK TABLES `notices` WRITE;
/*!40000 ALTER TABLE `notices` DISABLE KEYS */;
INSERT INTO `notices` VALUES (1,'Hostel Meeting','All students must attend the hostel meeting at 5:00 PM in the auditorium.','2026-07-20',NULL,'2026-07-18 12:47:59'),(2,'Mess Maintenance','Breakfast will be delayed by 30 minutes due to kitchen maintenance.','2026-07-21',NULL,'2026-07-18 12:47:59'),(3,'Water Supply','Water supply will be unavailable from 10 AM to 1 PM because of pipeline maintenance.','2026-07-22',NULL,'2026-07-18 12:47:59');
/*!40000 ALTER TABLE `notices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_booking`
--

DROP TABLE IF EXISTS `room_booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_booking` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `room_id` int NOT NULL,
  `booking_date` date NOT NULL,
  `booking_status` enum('ACTIVE','COMPLETED','CANCELLED') DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`booking_id`),
  UNIQUE KEY `uk_student_active` (`student_id`,`booking_status`),
  KEY `fk_booking_room` (`room_id`),
  CONSTRAINT `fk_booking_room` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`room_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_booking_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_booking`
--

LOCK TABLES `room_booking` WRITE;
/*!40000 ALTER TABLE `room_booking` DISABLE KEYS */;
INSERT INTO `room_booking` VALUES (1,1,2,'2026-07-21','CANCELLED','2026-07-21 09:54:54'),(2,1,5,'2026-07-21','ACTIVE','2026-07-21 12:03:18'),(3,3,5,'2026-07-21','ACTIVE','2026-07-21 16:46:54');
/*!40000 ALTER TABLE `room_booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `room_id` int NOT NULL AUTO_INCREMENT,
  `room_number` varchar(20) NOT NULL,
  `room_type` enum('Single Sharing','Two Sharing','Three Sharing','Four Sharing') NOT NULL,
  `total_beds` int NOT NULL,
  `available_beds` int NOT NULL,
  `room_status` enum('AVAILABLE','FULL','MAINTENANCE') DEFAULT 'AVAILABLE',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`room_id`),
  UNIQUE KEY `room_number` (`room_number`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,'A-101','Single Sharing',1,1,'AVAILABLE','2026-07-18 12:10:23'),(2,'A-102','Single Sharing',1,1,'AVAILABLE','2026-07-18 12:10:23'),(3,'B-201','Two Sharing',2,2,'AVAILABLE','2026-07-18 12:10:23'),(4,'B-202','Two Sharing',2,2,'AVAILABLE','2026-07-18 12:10:23'),(5,'C-301','Three Sharing',3,1,'AVAILABLE','2026-07-18 12:10:23'),(6,'C-302','Three Sharing',3,3,'AVAILABLE','2026-07-18 12:10:23');
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `student_name` varchar(100) NOT NULL,
  `father_name` varchar(100) NOT NULL,
  `mother_name` varchar(100) DEFAULT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `date_of_birth` date NOT NULL,
  `mobile_number` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `aadhaar_number` varchar(12) DEFAULT NULL,
  `college_name` varchar(150) NOT NULL,
  `course` varchar(100) NOT NULL,
  `year_of_study` varchar(20) NOT NULL,
  `joining_date` date NOT NULL,
  `guardian_name` varchar(100) DEFAULT NULL,
  `guardian_mobile` varchar(15) DEFAULT NULL,
  `permanent_address` text,
  `student_photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `mobile_number` (`mobile_number`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `aadhaar_number` (`aadhaar_number`),
  CONSTRAINT `fk_students_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,2,'Bandi Jagan Kalyan','Bandi Peddaiah','Bandi Malleswaramma','Male','2005-06-21','7981961842','jaganbandi06@gmail.com','468723891264','Sri Balaji PG College','MCA','1st Year','2026-07-20','Peddaiah','9573203805','Not Provided','default.png','2026-07-20 18:23:04'),(2,3,'Thota Ravindra Reddy','Thota Sree rami Reddy','Jayamma','Male','1981-03-28','9160232263','ravindra.devops@gmail.com','1234567890','sv deree collge','MCA','1st Year','2026-07-20','Sreerami Reddy','8500232263','Not Provided','default.png','2026-07-21 08:43:38'),(3,7,'Dharshith','Chadrashekar','Hymavathi','Male','2000-01-20','9573203804','Dharshith06@gmail.com','123412341234','Sri Bhavitha School','10 Class','1st Year','2026-07-22','Chadhrashekar','8309313586','Not Provided','default.png','2026-07-21 16:45:34'),(4,8,'K. Pradeep','K.Narayana','K. Ramulamma','Male','2026-11-05','8309671463','pradeep@gmail.co','789667891234','sv deree collge','Bsc','3rd Year','2026-07-22','Narayana','8888888888','Not Provided','default.png','2026-07-21 17:07:01'),(5,11,'lokesh','narendra','vishali','Male','2008-07-03','9494942625','lokesh12@gmail.com','678912345678','rgm institute of technology','cse','2nd Year','2026-07-23','narendra','6303100694','Not Provided','default.png','2026-07-21 19:27:31');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mobile_number` varchar(15) DEFAULT NULL,
  `role` enum('ADMIN','STUDENT','WARDEN') DEFAULT 'STUDENT',
  `account_status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','Admin@123','System Administrator','admin@campusstay.com','9876543210','ADMIN','ACTIVE','2026-07-18 09:21:35'),(2,'Jagan','89898989','Bandi Jagan Kalyan','jaganbandi06@gmail.com','7981961842','STUDENT','ACTIVE','2026-07-20 18:23:04'),(3,'1234','12345','Thota Ravindra Reddy','ravindra.devops@gmail.com','9160232263','STUDENT','ACTIVE','2026-07-21 08:43:38'),(7,'Dharshith','9573203805','Dharshith','Dharshith06@gmail.com','9573203804','STUDENT','ACTIVE','2026-07-21 16:45:34'),(8,'pradeep','00000000','K. Pradeep','pradeep@gmail.co','8309671463','STUDENT','ACTIVE','2026-07-21 17:07:01'),(11,'lokesh','123451234','lokesh','lokesh12@gmail.com','9494942625','STUDENT','ACTIVE','2026-07-21 19:27:29');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-23 15:19:20
