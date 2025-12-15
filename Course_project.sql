-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: course_project
-- ------------------------------------------------------
-- Server version	8.3.0
--
-- Table structure for table `blocked`
--

DROP TABLE IF EXISTS `blocked`;

CREATE TABLE `blocked` (
  `block_id` int NOT NULL AUTO_INCREMENT,
  `blocking_client_id` int DEFAULT NULL,
  `blocked_client_id` int DEFAULT NULL,
  PRIMARY KEY (`block_id`),
  KEY `blocking_client_id` (`blocking_client_id`),
  KEY `blocked_client_id` (`blocked_client_id`),
  CONSTRAINT `blocked_ibfk_1` FOREIGN KEY (`blocking_client_id`) REFERENCES `clients` (`client_id`),
  CONSTRAINT `blocked_ibfk_2` FOREIGN KEY (`blocked_client_id`) REFERENCES `clients` (`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
--
-- Dumping data for table `blocked`
--
LOCK TABLES `blocked` WRITE;
INSERT INTO `blocked` VALUES (1,5,4);
UNLOCK TABLES;
--
-- Table structure for table `clients`
--
DROP TABLE IF EXISTS `clients`;
CREATE TABLE `clients` (
  `client_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  PRIMARY KEY (`client_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `password` (`password`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
--
-- Dumping data for table `clients`
--

LOCK TABLES `clients` WRITE;
INSERT INTO `clients` VALUES (1,'Ivan Ivanov','ul. Prolet 1','0888123456','ivan123','ivanpass'),(2,'Petur Petrov','ul. Zima 2','0898234567','petar456','petarpass'),(3,'Maria Geogrieva','ul. Esen 3','0878345678','maria789','mariapass'),(4,'Mihail Tupalov','ul. Esen 10','0878345679','misho569','mishopass'),(5,'Veronika Vasileva','ul. Zima 10','0878345579','vasi1122','vasipass'),(6,'Martin Hristov','ul. Lqto 5','0878345570','marti22','martipass');
UNLOCK TABLES;
--
-- Table structure for table `communication`
--

DROP TABLE IF EXISTS `communication`;
CREATE TABLE `communication` (
  `communication_id` int NOT NULL AUTO_INCREMENT,
  `sender_id` int DEFAULT NULL,
  `recipient_id` int DEFAULT NULL,
  `date_n_time` datetime DEFAULT NULL,
  `message` text,
  PRIMARY KEY (`communication_id`),
  KEY `sender_id` (`sender_id`),
  KEY `recipient_id` (`recipient_id`),
  CONSTRAINT `communication_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `clients` (`client_id`),
  CONSTRAINT `communication_ibfk_2` FOREIGN KEY (`recipient_id`) REFERENCES `clients` (`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `communication`
--
LOCK TABLES `communication` WRITE;
/*!40000 ALTER TABLE `communication` DISABLE KEYS */;
INSERT INTO `communication` VALUES (1,1,2,'2024-04-06 10:00:00','Здравей, Петър! Как си?'),(2,2,1,'2024-04-06 10:05:00','Здравей, Иван! Добре съм, благодаря!'),(3,3,1,'2024-04-06 11:00:00','Здравей, Иван! Виждам, че си включен.'),(4,4,5,'2024-04-06 13:10:00','Хей Вероника, как си?'),(5,4,6,'2024-04-06 18:00:00','Братле, знаеш ли защо Вероника не ми отговаря?'),(6,6,4,'2024-04-06 18:05:00','Питах я и ми каза, че те блокирала, защото си досаден'),(7,4,6,'2024-04-06 18:15:00','Ясно, благодаря за инфото');
/*!40000 ALTER TABLE `communication` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friendlist`
--

DROP TABLE IF EXISTS `friendlist`;
CREATE TABLE `friendlist` (
  `friendship_id` int NOT NULL AUTO_INCREMENT,
  `client1_id` int DEFAULT NULL,
  `client2_id` int DEFAULT NULL,
  PRIMARY KEY (`friendship_id`),
  KEY `client1_id` (`client1_id`),
  KEY `client2_id` (`client2_id`),
  CONSTRAINT `friendlist_ibfk_1` FOREIGN KEY (`client1_id`) REFERENCES `clients` (`client_id`),
  CONSTRAINT `friendlist_ibfk_2` FOREIGN KEY (`client2_id`) REFERENCES `clients` (`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `friendlist`
--

LOCK TABLES `friendlist` WRITE;
INSERT INTO `friendlist` VALUES (1,1,2),(2,1,3),(3,2,3),(4,4,5),(5,4,6),(6,6,1),(7,6,2),(8,6,3);
UNLOCK TABLES;

--
-- Table structure for table `profile`
--

DROP TABLE IF EXISTS `profile`;
CREATE TABLE `profile` (
  `profile_id` int NOT NULL AUTO_INCREMENT,
  `client_id` int DEFAULT NULL,
  `last_active` datetime DEFAULT NULL,
  PRIMARY KEY (`profile_id`),
  KEY `client_id` (`client_id`),
  CONSTRAINT `profile_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `profile`
--

LOCK TABLES `profile` WRITE;
INSERT INTO `profile` VALUES (1,1,'2024-04-06 10:02:16'),(2,2,'2024-04-06 10:05:13'),(3,3,'2024-04-06 11:20:40'),(4,4,'2024-04-06 18:15:00'),(5,5,'2024-04-06 13:20:58'),(6,6,'2024-04-06 18:08:12');
UNLOCK TABLES;

--
-- Dumping routines for database 'course_project'
--

DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetCommunications`(IN client_id INT)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE comsender_id INT;
    DECLARE comrecipient_id INT;
    DECLARE communication_datetime DATETIME;
    DECLARE communication_message TEXT;
    
    DECLARE communication_cursor CURSOR FOR
        SELECT sender_id, recipient_id, date_n_time, message
        FROM Communication
        WHERE sender_id = client_id OR recipient_id = client_id;
    
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    
    OPEN communication_cursor;

    
    FETCH_LOOP : LOOP
       
        FETCH communication_cursor INTO comsender_id, comrecipient_id, communication_datetime, communication_message;
        
        
        IF done THEN
            LEAVE FETCH_LOOP;
        END IF;

        
        SELECT CONCAT('Sender: ', comsender_id) AS Sender, 
			   CONCAT('Recipient: ', comrecipient_id) AS Recipient, 
			   CONCAT('Date & Time: ', communication_datetime) AS Date_and_Time, 
			   CONCAT('Message: ', communication_message) AS Message;
    END LOOP FETCH_LOOP;

    
    CLOSE communication_cursor;
END ;;
DELIMITER ;

-- Dump completed on 2025-12-15 20:30:29
