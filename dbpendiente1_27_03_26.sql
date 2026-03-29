-- MySQL dump 10.13  Distrib 8.0.29, for Win64 (x86_64)
--
-- Host: localhost    Database: bdpendientes1
-- ------------------------------------------------------
-- Server version	8.0.29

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
-- Table structure for table `entradasalidadinero`
--

DROP TABLE IF EXISTS `entradasalidadinero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entradasalidadinero` (
  `id` int NOT NULL,
  `fechaES` date NOT NULL,
  `idTipoIngGast` int NOT NULL,
  `sumaIngresosGastos` decimal(6,0) NOT NULL,
  `idPersonaQueRegistro` int NOT NULL,
  `observaciones` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fkIngresosGastos` (`idTipoIngGast`),
  KEY `idpersonas` (`idPersonaQueRegistro`),
  CONSTRAINT `fkIngresosGastos` FOREIGN KEY (`idTipoIngGast`) REFERENCES `ingresosgastos` (`id`),
  CONSTRAINT `idpersonas` FOREIGN KEY (`idPersonaQueRegistro`) REFERENCES `personas` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entradasalidadinero`
--

LOCK TABLES `entradasalidadinero` WRITE;
/*!40000 ALTER TABLE `entradasalidadinero` DISABLE KEYS */;
INSERT INTO `entradasalidadinero` VALUES (1,'2018-01-01',7,10000,1,''),(2,'2018-01-02',1,500,2,''),(3,'2018-01-02',2,2000,2,''),(4,'2018-01-03',5,4000,4,'kit de camaras'),(5,'2018-01-03',34,600,4,'ida al parque'),(6,'2018-01-04',5,3000,2,'paquete de tintas'),(7,'2018-01-06',19,800,2,'tintas'),(8,'2018-01-07',20,9000,2,'factura 4000'),(9,'2018-01-07',2,2000,3,''),(10,'2018-01-08',21,7900,3,'factura 34fc'),(11,'2018-01-08',5,4000,3,'impresoras'),(12,'2018-01-09',18,1800,3,'mantenimiento gral'),(13,'2018-01-09',36,8000,5,'ventas diciembre'),(14,'2018-01-10',4,150,4,''),(15,'2018-01-11',6,1500,5,'renta mensual'),(16,'2018-01-11',2,2000,3,''),(17,'2018-01-12',5,8000,5,'reloj checador'),(18,'2018-01-15',7,10000,2,''),(19,'2018-01-16',1,700,1,''),(20,'2018-01-17',18,4000,1,'cambio de llantas'),(21,'2018-01-18',12,250,1,''),(22,'2018-01-19',34,500,1,'vuelta al cine'),(23,'2018-01-21',2,2000,3,''),(24,'2018-01-22',15,800,1,''),(25,'2018-01-24',16,600,1,''),(26,'2018-01-25',5,9000,2,'nobreak'),(27,'2018-01-26',22,500,2,''),(28,'2018-01-26',23,200,3,''),(29,'2018-01-27',24,180,4,''),(30,'2018-01-28',2,2000,3,''),(31,'2018-01-29',14,500,4,''),(32,'2018-01-30',5,2300,5,'laptop'),(33,'2018-01-31',7,10000,4,''),(34,'2018-02-01',10,900,5,''),(35,'2018-02-01',5,3400,5,'discos duros'),(36,'2018-01-03',28,900,2,''),(37,'2018-02-04',18,100,1,'autolavado'),(38,'2018-02-04',2,2000,5,''),(39,'2018-02-06',35,8000,1,'rentas semestrales'),(40,'2018-01-07',27,450,2,''),(41,'2018-02-08',5,5000,2,'monitores'),(42,'2018-02-08',27,300,4,''),(43,'2018-02-10',36,9500,3,'ventas enero'),(44,'2018-02-11',34,2000,1,'paseo a guadalajara'),(45,'2018-02-13',1,600,1,''),(46,'2018-02-14',2,2000,1,''),(47,'2018-02-15',7,10000,2,''),(48,'2018-02-16',4,160,4,'');
/*!40000 ALTER TABLE `entradasalidadinero` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estadopendiente`
--

DROP TABLE IF EXISTS `estadopendiente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estadopendiente` (
  `id` int NOT NULL AUTO_INCREMENT,
  `estado` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estadopendiente`
--

LOCK TABLES `estadopendiente` WRITE;
/*!40000 ALTER TABLE `estadopendiente` DISABLE KEYS */;
INSERT INTO `estadopendiente` VALUES (1,'Nuevo'),(2,'Leido'),(3,'Finalizado'),(4,'Deshabilitado');
/*!40000 ALTER TABLE `estadopendiente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grupoinggast`
--

DROP TABLE IF EXISTS `grupoinggast`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grupoinggast` (
  `id` int NOT NULL,
  `descripcion` varchar(20) DEFAULT NULL,
  `observaciones` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grupoinggast`
--

LOCK TABLES `grupoinggast` WRITE;
/*!40000 ALTER TABLE `grupoinggast` DISABLE KEYS */;
INSERT INTO `grupoinggast` VALUES (1,'GASTOS PERSONALES','AQUÍ VAN MIS GASTOS PERSONALES'),(2,'GASTOS DEL HOGAR','AQUÍ VAN LOS GASTOS DE LA CASA'),(3,'GASTOS DEL NEGOCIO','AQUÍ VAN LOS PAGOS FIJOS DEL NEGOCIO'),(4,'PAGOS PROVEEDORES','AQUÍ VAN LOS GASTOS DE COMPRAS'),(5,'INGRESOS POR SUELDO ','AQUÍ VAN LOS PAGOS QUE RECIBO DEL TRABAJO'),(6,'INGRESO POR VENTAS','AQUÍ VAN MIS VENTAS DE PRODUCTOS EN LINEA'),(7,'INGRESO POR CURSOS','LOS PAGOS QUE RECIBO POR CURSOS'),(8,'INGRESOS POR RENTA','LOS INGRESOS DE LA CASA QUE RENTO'),(9,'GASTOS POR VEHICULO','TODOS LOS GASTOS DE MANTENIMIENTO VEHICULOS'),(10,'PAGOS NOMINA NEGOCIO','AQUÍ VAN LOS PAGOS NOMINA DE TRABAJADORES'),(11,'OTROS GASTOS NEGOCIO','AQUÍ VAN LOS GASTOS QUE NO SON FIJOS');
/*!40000 ALTER TABLE `grupoinggast` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingresosgastos`
--

DROP TABLE IF EXISTS `ingresosgastos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingresosgastos` (
  `id` int NOT NULL,
  `descripcion` varchar(30) DEFAULT NULL,
  `idTipoIngGast` int NOT NULL,
  `idGrupoIngGast` int NOT NULL,
  `observaciones` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fktipoIngGast` (`idTipoIngGast`),
  KEY `idGrupoIngGast` (`idGrupoIngGast`),
  CONSTRAINT `fktipoIngGast` FOREIGN KEY (`idTipoIngGast`) REFERENCES `tipoinggast` (`id`),
  CONSTRAINT `idGrupoIngGast` FOREIGN KEY (`idGrupoIngGast`) REFERENCES `grupoinggast` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingresosgastos`
--

LOCK TABLES `ingresosgastos` WRITE;
/*!40000 ALTER TABLE `ingresosgastos` DISABLE KEYS */;
INSERT INTO `ingresosgastos` VALUES (1,'GASTOS DE ROPA PERSONAL',2,1,''),(2,'PAGO DE NOMINA JOSE LUIS',2,10,''),(3,'PAGO DE LUZ ( NEGOCIO )',2,3,''),(4,'PAGO DE LUZ (CASA )',2,2,''),(5,'VENTA EQUIPO ELECTRONICO',1,6,''),(6,'PAGO DE CASA LAS LOMAS',1,8,''),(7,'PAGO QUINCENAL OFICINA',1,5,''),(8,'PAGO DE NOMINA JESUS',2,10,''),(9,'PAGO DE NOMINA MANUEL GODOY',2,10,''),(10,'PAGO DE NOMINA GILBERTO',2,10,''),(11,'PAGODE NOMINA JUAN',2,10,''),(12,'PAGO DE AGUA ( NEGOCIO )',2,3,''),(13,'PAGO DE RENTA LOCAL',2,3,''),(14,'PAGO MENSUAL CONTADOR',2,3,''),(15,'PAGO MENSUAL TELEFONO',2,3,''),(16,'PAGO MENSUAL TELEFONO MOVIL',2,3,''),(17,'MANTENIMIENTO SEMESTRAL COCHE',2,9,''),(18,'GASTO DE REFACCIONES VEHICULO',2,9,''),(19,'PAGO A PROVEEDOR 1',2,4,''),(20,'PAGO A PROVEEDOR 2',2,4,''),(21,'PAGO A PROVEEDOR 3',2,4,''),(22,'ARTICULOS DE LIMPIEZA NEGOCIO',2,11,''),(23,'ARTICULOS DE LIMPIEZA CASA',2,2,''),(24,'PAGO GIMNASIO',2,1,''),(25,'PAGO DE TELEFONO CASA',2,2,''),(26,'PAGO DE GAS',2,2,''),(27,'PAGO DE ROPA NIÑOS',2,2,''),(28,'PAGO DE COLEGIATURAS',2,2,''),(29,'PAGO DE INTERNET CASA',2,2,''),(30,'PAGO DE HIPOTECA',2,2,''),(31,'PAGO DE VEHICULO PERSONAL',2,2,''),(32,'PAGO PAÑALES',2,2,''),(33,'GASTO DE COMIDA SEMANAL',2,2,''),(34,'DIVERSION',2,2,''),(35,'SISTEMAS INFORMATICOS RENTA',1,6,''),(36,'PAGO VENTA DE CURSOS ONLINE',1,7,'');
/*!40000 ALTER TABLE `ingresosgastos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `movimientosporpersonas`
--

DROP TABLE IF EXISTS `movimientosporpersonas`;
/*!50001 DROP VIEW IF EXISTS `movimientosporpersonas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `movimientosporpersonas` AS SELECT 
 1 AS `nombre`,
 1 AS `count(*)`,
 1 AS `sum(sumaIngresosGastos)`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `pendientes`
--

DROP TABLE IF EXISTS `pendientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pendientes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fechaCreacion` datetime NOT NULL,
  `fechaEntrega` datetime NOT NULL,
  `descripcion` varchar(250) NOT NULL,
  `idEstadoPendiente` int NOT NULL,
  `observaciones` varchar(250) NOT NULL,
  `idPersonaQueAsigno` int NOT NULL,
  `idPersonaAsignado` int NOT NULL,
  `solucionPendiente` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FkidEstadoPendienteEstadoPendiente` (`idEstadoPendiente`),
  KEY `FkidPersonaQueAsignoPersona` (`idPersonaQueAsigno`),
  KEY `FkidPersonaAsignadoPersona` (`idPersonaAsignado`),
  CONSTRAINT `FkidEstadoPendienteEstadoPendiente` FOREIGN KEY (`idEstadoPendiente`) REFERENCES `estadopendiente` (`id`),
  CONSTRAINT `FkidPersonaAsignadoPersona` FOREIGN KEY (`idPersonaAsignado`) REFERENCES `personas` (`id`),
  CONSTRAINT `FkidPersonaQueAsignoPersona` FOREIGN KEY (`idPersonaQueAsigno`) REFERENCES `personas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pendientes`
--

LOCK TABLES `pendientes` WRITE;
/*!40000 ALTER TABLE `pendientes` DISABLE KEYS */;
INSERT INTO `pendientes` VALUES (1,'2018-09-02 20:00:00','2018-09-02 20:00:00','enviar factura a cliente Francisco',1,'enviar tambien cotización 1003',1,2,''),(2,'2018-09-03 20:00:00','2018-09-03 20:00:00','instalar impresora en laptop hp',2,'',1,3,''),(3,'2018-09-04 20:00:00','2018-09-04 20:00:00','ir a depositar al banco',3,'',4,2,'deje la ficha de deposito en la caja'),(4,'2018-09-05 20:00:00','2018-09-05 20:00:00','pagar el teléfono',1,'deje el dinero en la caja',4,5,'el recibo de pago esta en caja');
/*!40000 ALTER TABLE `pendientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personas`
--

DROP TABLE IF EXISTS `personas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  `correo` varchar(30) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personas`
--

LOCK TABLES `personas` WRITE;
/*!40000 ALTER TABLE `personas` DISABLE KEYS */;
INSERT INTO `personas` VALUES (1,'JUAN PEREZ-++','juan@hotmail.com','4921301447'),(2,'MANUEL MADRIGAL-++','manuel@hotmail.com','4923567884'),(3,'JESUS ARTEAGA-++','jesus@hotmail.com','4921345678'),(4,'JOSE LUIS MENDIOLA-++','jose luis@hotmail.com','4748456789'),(5,'GILBERTO DE LA MADRID-++','gilberto@hotmail.com','4935405678'),(6,'ARACELI-++','chelis@live.com.mx','4935495778'),(7,'BERNARDO-++','berna@gmail.com','4445666732'),(8,'ANDRES-++','ameza@yahoo.com','4445564732'),(9,'LUZ-++','luci@zac.gob.mx','4445564736'),(10,'MA. REFUGIO TINAJERO-++','maref@hotmail.com','4935405578'),(11,'JUANITA-++','juanis@gmail.com','4748455789');
/*!40000 ALTER TABLE `personas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `personasview`
--

DROP TABLE IF EXISTS `personasview`;
/*!50001 DROP VIEW IF EXISTS `personasview`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `personasview` AS SELECT 
 1 AS `nombre`,
 1 AS `correo`,
 1 AS `telefono`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `tipoinggast`
--

DROP TABLE IF EXISTS `tipoinggast`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipoinggast` (
  `id` int NOT NULL,
  `descripcion` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipoinggast`
--

LOCK TABLES `tipoinggast` WRITE;
/*!40000 ALTER TABLE `tipoinggast` DISABLE KEYS */;
INSERT INTO `tipoinggast` VALUES (1,'INGRESO'),(2,'GASTO');
/*!40000 ALTER TABLE `tipoinggast` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tmppersonas`
--

DROP TABLE IF EXISTS `tmppersonas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tmppersonas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `correo` varchar(30) DEFAULT NULL,
  `Camp_Alumno` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tmppersonas`
--

LOCK TABLES `tmppersonas` WRITE;
/*!40000 ALTER TABLE `tmppersonas` DISABLE KEYS */;
INSERT INTO `tmppersonas` VALUES (1,'JUAN PEREZ','juan@hotmail.com','',NULL),(3,'JESUS ARTEAGA','jesus@hotmail.com','',NULL);
/*!40000 ALTER TABLE `tmppersonas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) NOT NULL,
  `password` varchar(45) NOT NULL,
  `idPersona` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FkUsuarioPersona` (`idPersona`),
  CONSTRAINT `FkUsuarioPersona` FOREIGN KEY (`idPersona`) REFERENCES `personas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'JUAN','admin321',1),(2,'MANUEL','madmin',2),(3,'JESUS','jesus321',3),(4,'JOSE LUIS','jl422334',4),(5,'GILBERTO','gil4567',5);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `movimientosporpersonas`
--

/*!50001 DROP VIEW IF EXISTS `movimientosporpersonas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `movimientosporpersonas` AS select `personas`.`nombre` AS `nombre`,count(0) AS `count(*)`,sum(`entradasalidadinero`.`sumaIngresosGastos`) AS `sum(sumaIngresosGastos)` from (`entradasalidadinero` join `personas` on((`personas`.`id` = `entradasalidadinero`.`idPersonaQueRegistro`))) group by `personas`.`nombre` having (count(0) > 8) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `personasview`
--

/*!50001 DROP VIEW IF EXISTS `personasview`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `personasview` AS select `personas`.`nombre` AS `nombre`,`personas`.`correo` AS `correo`,`personas`.`telefono` AS `telefono` from `personas` */;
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

-- Dump completed on 2026-03-27  9:49:37
