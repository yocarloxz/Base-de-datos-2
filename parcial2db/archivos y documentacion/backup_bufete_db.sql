CREATE DATABASE  IF NOT EXISTS `bufete_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bufete_db`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: bufete_db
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
-- Table structure for table `abogado`
--

DROP TABLE IF EXISTS `abogado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `abogado` (
  `id_abogado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  `apellido` varchar(60) NOT NULL,
  `correo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_abogado`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `abogado`
--

LOCK TABLES `abogado` WRITE;
/*!40000 ALTER TABLE `abogado` DISABLE KEYS */;
INSERT INTO `abogado` VALUES (1,'Juan','Perez','juan.perez@delgado.com'),(2,'Diane','Campbell','diane.campbell@delgado.com'),(3,'Harold','Gray','harold.gray@delgado.com'),(4,'William','Harris','william.harris@delgado.com'),(5,'Keith','Lee','keith.lee@delgado.com');
/*!40000 ALTER TABLE `abogado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aseguradora`
--

DROP TABLE IF EXISTS `aseguradora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aseguradora` (
  `id_aseguradora` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_aseguradora`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aseguradora`
--

LOCK TABLES `aseguradora` WRITE;
/*!40000 ALTER TABLE `aseguradora` DISABLE KEYS */;
INSERT INTO `aseguradora` VALUES (1,'ASSA',NULL),(2,'ANCON',NULL),(3,'CONANCE',NULL),(4,'INTEROCEANICA',NULL),(5,'PARTICULAR',NULL);
/*!40000 ALTER TABLE `aseguradora` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conductor`
--

DROP TABLE IF EXISTS `conductor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conductor` (
  `id_conductor` int NOT NULL AUTO_INCREMENT,
  `nombre_completo` varchar(120) NOT NULL,
  PRIMARY KEY (`id_conductor`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conductor`
--

LOCK TABLES `conductor` WRITE;
/*!40000 ALTER TABLE `conductor` DISABLE KEYS */;
INSERT INTO `conductor` VALUES (1,'Anthony Trejos'),(2,'Angel Delgado'),(3,'Ricardo de Alba'),(4,'Martin Amado Martinez'),(5,'Erick Vega'),(6,'Melissa Diaz'),(7,'Guillermo Ungo'),(8,'Gilda de Goldner'),(9,'Yolanda Mora de Valdes'),(10,'Franco Campbell');
/*!40000 ALTER TABLE `conductor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estado_expediente`
--

DROP TABLE IF EXISTS `estado_expediente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estado_expediente` (
  `id_estado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(20) NOT NULL,
  PRIMARY KEY (`id_estado`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estado_expediente`
--

LOCK TABLES `estado_expediente` WRITE;
/*!40000 ALTER TABLE `estado_expediente` DISABLE KEYS */;
INSERT INTO `estado_expediente` VALUES (3,'CERRADO'),(2,'EN CURSO'),(1,'PENDIENTE');
/*!40000 ALTER TABLE `estado_expediente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expediente`
--

DROP TABLE IF EXISTS `expediente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expediente` (
  `id_expediente` int NOT NULL AUTO_INCREMENT,
  `codigo_expediente` varchar(20) NOT NULL,
  `numero_caso` varchar(20) NOT NULL,
  `id_conductor` int NOT NULL,
  `id_aseguradora` int NOT NULL,
  `id_tipo_proceso` int NOT NULL,
  `id_abogado` int NOT NULL,
  `id_juzgado` int NOT NULL,
  `id_estado` int NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `formato` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id_expediente`),
  UNIQUE KEY `codigo_expediente` (`codigo_expediente`),
  UNIQUE KEY `numero_caso` (`numero_caso`),
  KEY `fk_exp_conductor` (`id_conductor`),
  KEY `fk_exp_tipo` (`id_tipo_proceso`),
  KEY `fk_exp_juzgado` (`id_juzgado`),
  KEY `fk_exp_estado` (`id_estado`),
  KEY `idx_exp_aseguradora` (`id_aseguradora`),
  KEY `idx_exp_abogado` (`id_abogado`),
  KEY `idx_exp_fecha` (`fecha_inicio`),
  CONSTRAINT `fk_exp_abogado` FOREIGN KEY (`id_abogado`) REFERENCES `abogado` (`id_abogado`),
  CONSTRAINT `fk_exp_aseguradora` FOREIGN KEY (`id_aseguradora`) REFERENCES `aseguradora` (`id_aseguradora`),
  CONSTRAINT `fk_exp_conductor` FOREIGN KEY (`id_conductor`) REFERENCES `conductor` (`id_conductor`),
  CONSTRAINT `fk_exp_estado` FOREIGN KEY (`id_estado`) REFERENCES `estado_expediente` (`id_estado`),
  CONSTRAINT `fk_exp_juzgado` FOREIGN KEY (`id_juzgado`) REFERENCES `juzgado` (`id_juzgado`),
  CONSTRAINT `fk_exp_tipo` FOREIGN KEY (`id_tipo_proceso`) REFERENCES `tipo_proceso` (`id_tipo_proceso`),
  CONSTRAINT `chk_fechas` CHECK (((`fecha_fin` is null) or (`fecha_fin` >= `fecha_inicio`)))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expediente`
--

LOCK TABLES `expediente` WRITE;
/*!40000 ALTER TABLE `expediente` DISABLE KEYS */;
INSERT INTO `expediente` VALUES (1,'24314560','5435435',10,1,2,3,2,2,'2019-01-09','2019-03-15','PDF'),(2,'24314561','5435436',1,1,1,2,5,2,'2019-01-07',NULL,'PDF'),(3,'24314562','5435437',2,2,1,3,4,1,'2019-01-07',NULL,'PDF'),(4,'24314563','5435438',3,1,1,4,1,2,'2019-01-07',NULL,'PDF'),(5,'24314564','5435439',4,1,1,5,5,3,'2017-03-09','2017-09-01','PDF'),(6,'24314565','5435440',5,2,1,3,3,3,'2018-02-13','2018-08-20','PDF'),(7,'24314566','5435441',6,3,2,2,7,3,'2018-11-02','2019-01-02','PDF'),(8,'24314567','5435442',7,2,1,4,6,1,'2019-07-12',NULL,'PDF'),(9,'24314568','5435443',8,1,1,2,5,2,'2019-01-07',NULL,'PDF'),(10,'24314569','5435444',9,1,1,3,3,1,'2019-02-09',NULL,'PDF'),(11,'99001','7000001',10,1,2,3,2,1,'2019-01-09',NULL,'PDF'),(13,'99003','7000003',10,1,2,3,2,1,'2019-01-09',NULL,'PDF');
/*!40000 ALTER TABLE `expediente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `juzgado`
--

DROP TABLE IF EXISTS `juzgado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `juzgado` (
  `id_juzgado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  PRIMARY KEY (`id_juzgado`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `juzgado`
--

LOCK TABLES `juzgado` WRITE;
/*!40000 ALTER TABLE `juzgado` DISABLE KEYS */;
INSERT INTO `juzgado` VALUES (6,'Alcaldia de Panama'),(7,'Chitre'),(1,'Juzgado 1ro (Pedregal)'),(2,'Juzgado 2do (Pedregal)'),(3,'Juzgado 3ro (Pedregal)'),(4,'Juzgado 4to (Pedregal)'),(5,'Juzgado 5to (Pedregal)');
/*!40000 ALTER TABLE `juzgado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) NOT NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (2,'ABOGADO'),(1,'ADMIN');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_proceso`
--

DROP TABLE IF EXISTS `tipo_proceso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_proceso` (
  `id_tipo_proceso` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) NOT NULL,
  PRIMARY KEY (`id_tipo_proceso`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_proceso`
--

LOCK TABLES `tipo_proceso` WRITE;
/*!40000 ALTER TABLE `tipo_proceso` DISABLE KEYS */;
INSERT INTO `tipo_proceso` VALUES (2,'PENAL'),(1,'TRANSITO');
/*!40000 ALTER TABLE `tipo_proceso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `username` varchar(40) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `id_rol` int NOT NULL,
  `id_abogado` int DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `id_abogado` (`id_abogado`),
  KEY `fk_usuario_rol` (`id_rol`),
  CONSTRAINT `fk_usuario_abogado` FOREIGN KEY (`id_abogado`) REFERENCES `abogado` (`id_abogado`),
  CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'jperez','scrypt:32768:8:1$zxVr3q85xlbsytbB$663ac0c4384e793d7c09789fd32117342de55421a4237e2a1a8712af9bb426ec6603d0b0292b7655728240652aea55dbee5bd2dcc3e5f179dd9986e655d0e381',2,1),(2,'dcampbell','scrypt:32768:8:1$iTV5e9hO10n8urSX$67a0c87d47aa1879ee7d7bf88bd18b833c2f5b59f4491d8c8b9c5047f61fa831a6a9f2c419df462849aceb975e9cf9b6e74f09f1418ae64a3e4d56635dcf2c03',2,2);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_agenda_dia`
--

DROP TABLE IF EXISTS `v_agenda_dia`;
/*!50001 DROP VIEW IF EXISTS `v_agenda_dia`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_agenda_dia` AS SELECT 
 1 AS `aseguradora`,
 1 AS `conductor`,
 1 AS `juzgado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_expedientes_detalle`
--

DROP TABLE IF EXISTS `v_expedientes_detalle`;
/*!50001 DROP VIEW IF EXISTS `v_expedientes_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_expedientes_detalle` AS SELECT 
 1 AS `id_expediente`,
 1 AS `codigo_expediente`,
 1 AS `numero_caso`,
 1 AS `conductor`,
 1 AS `aseguradora`,
 1 AS `tipo_proceso`,
 1 AS `abogado`,
 1 AS `juzgado`,
 1 AS `estado`,
 1 AS `fecha_inicio`,
 1 AS `fecha_fin`,
 1 AS `formato`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_expedientes_por_abogado`
--

DROP TABLE IF EXISTS `v_expedientes_por_abogado`;
/*!50001 DROP VIEW IF EXISTS `v_expedientes_por_abogado`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_expedientes_por_abogado` AS SELECT 
 1 AS `id_abogado`,
 1 AS `abogado`,
 1 AS `total_expedientes`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_resumen_estados`
--

DROP TABLE IF EXISTS `v_resumen_estados`;
/*!50001 DROP VIEW IF EXISTS `v_resumen_estados`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_resumen_estados` AS SELECT 
 1 AS `estado`,
 1 AS `total`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_agenda_dia`
--

/*!50001 DROP VIEW IF EXISTS `v_agenda_dia`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_agenda_dia` AS select `a`.`nombre` AS `aseguradora`,`c`.`nombre_completo` AS `conductor`,`j`.`nombre` AS `juzgado` from (((`expediente` `e` join `aseguradora` `a` on((`a`.`id_aseguradora` = `e`.`id_aseguradora`))) join `conductor` `c` on((`c`.`id_conductor` = `e`.`id_conductor`))) join `juzgado` `j` on((`j`.`id_juzgado` = `e`.`id_juzgado`))) where (`e`.`fecha_inicio` = curdate()) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_expedientes_detalle`
--

/*!50001 DROP VIEW IF EXISTS `v_expedientes_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_expedientes_detalle` AS select `e`.`id_expediente` AS `id_expediente`,`e`.`codigo_expediente` AS `codigo_expediente`,`e`.`numero_caso` AS `numero_caso`,`c`.`nombre_completo` AS `conductor`,`a`.`nombre` AS `aseguradora`,`t`.`nombre` AS `tipo_proceso`,concat(`ab`.`nombre`,' ',`ab`.`apellido`) AS `abogado`,`j`.`nombre` AS `juzgado`,`s`.`nombre` AS `estado`,`e`.`fecha_inicio` AS `fecha_inicio`,`e`.`fecha_fin` AS `fecha_fin`,`e`.`formato` AS `formato` from ((((((`expediente` `e` join `conductor` `c` on((`c`.`id_conductor` = `e`.`id_conductor`))) join `aseguradora` `a` on((`a`.`id_aseguradora` = `e`.`id_aseguradora`))) join `tipo_proceso` `t` on((`t`.`id_tipo_proceso` = `e`.`id_tipo_proceso`))) join `abogado` `ab` on((`ab`.`id_abogado` = `e`.`id_abogado`))) join `juzgado` `j` on((`j`.`id_juzgado` = `e`.`id_juzgado`))) join `estado_expediente` `s` on((`s`.`id_estado` = `e`.`id_estado`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_expedientes_por_abogado`
--

/*!50001 DROP VIEW IF EXISTS `v_expedientes_por_abogado`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_expedientes_por_abogado` AS select `ab`.`id_abogado` AS `id_abogado`,concat(`ab`.`nombre`,' ',`ab`.`apellido`) AS `abogado`,count(`e`.`id_expediente`) AS `total_expedientes` from (`abogado` `ab` left join `expediente` `e` on((`e`.`id_abogado` = `ab`.`id_abogado`))) group by `ab`.`id_abogado`,`ab`.`nombre`,`ab`.`apellido` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_resumen_estados`
--

/*!50001 DROP VIEW IF EXISTS `v_resumen_estados`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_resumen_estados` AS select `s`.`nombre` AS `estado`,count(`e`.`id_expediente`) AS `total` from (`estado_expediente` `s` left join `expediente` `e` on((`e`.`id_estado` = `s`.`id_estado`))) group by `s`.`id_estado`,`s`.`nombre` */;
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

-- Dump completed on 2026-12-08 22:08:13
