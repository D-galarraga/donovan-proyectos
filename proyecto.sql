CREATE DATABASE  IF NOT EXISTS `factura` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `factura`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: factura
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
-- Table structure for table `alb`
--

DROP TABLE IF EXISTS `alb`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alb` (
  `id_ambiente` int NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(20) NOT NULL,
  PRIMARY KEY (`id_ambiente`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alb`
--

LOCK TABLES `alb` WRITE;
/*!40000 ALTER TABLE `alb` DISABLE KEYS */;
INSERT INTO `alb` VALUES (1,'Alb 1 Pruebas'),(2,'Alb 2 Producción');
/*!40000 ALTER TABLE `alb` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre_categoria` varchar(100) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,'Pizzas','Productos principales como pizzas de distintos sabores'),(2,'Bebidas','Gaseosas y otras bebidas disponibles'),(3,'Complementos','Acompañantes como pan de ajo, alitas, etc.'),(4,'Promociones','Combos y ofertas especiales');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `direccion` varchar(100) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `cedula` varchar(20) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `cedula_UNIQUE` (`cedula`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Consumidor Final','Guayaquil, Ecuador','consumidorfinal@email.com','9999999999999'),(2,'Juan Pérez','Quito, Ecuador','juanperez@email.com','1723456789'),(3,'María García','Cuenca, Ecuador','mariagarcia@email.com','0102030405'),(4,'Carlos Mendoza','Manta, Ecuador','carlosm@email.com','1312345678');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalles_factura`
--

DROP TABLE IF EXISTS `detalles_factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalles_factura` (
  `id_detalle_factura` int NOT NULL AUTO_INCREMENT,
  `id_encabezado_factura` int DEFAULT NULL,
  `id_producto_servicio` int DEFAULT NULL,
  `cantidad` int DEFAULT NULL,
  `sub_total` decimal(10,2) DEFAULT NULL,
  `precio_unitario` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_detalle_factura`),
  KEY `id_encabezado_factura` (`id_encabezado_factura`),
  KEY `id_producto_servicio` (`id_producto_servicio`),
  CONSTRAINT `detalles_factura_ibfk_1` FOREIGN KEY (`id_encabezado_factura`) REFERENCES `encabezado_factura` (`id_encabezado_factura`),
  CONSTRAINT `detalles_factura_ibfk_2` FOREIGN KEY (`id_producto_servicio`) REFERENCES `producto` (`id_producto_servicio`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalles_factura`
--

LOCK TABLES `detalles_factura` WRITE;
/*!40000 ALTER TABLE `detalles_factura` DISABLE KEYS */;
INSERT INTO `detalles_factura` VALUES (1,4,3,1,24.99,24.99),(2,2,4,1,0.00,0.00),(3,1,1,2,5.98,2.99),(4,3,5,1,6.49,6.49),(5,4,2,1,7.99,7.99),(6,3,5,3,8.97,2.99),(7,1,4,1,4.50,4.50),(8,2,3,2,15.98,7.99);
/*!40000 ALTER TABLE `detalles_factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleado`
--

DROP TABLE IF EXISTS `empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleado` (
  `id_empleado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `cargo` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `id_num_tienda` int DEFAULT NULL,
  PRIMARY KEY (`id_empleado`),
  KEY `id_num_tienda` (`id_num_tienda`),
  CONSTRAINT `empleado_ibfk_1` FOREIGN KEY (`id_num_tienda`) REFERENCES `sucursal` (`id_num_tienda`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleado`
--

LOCK TABLES `empleado` WRITE;
/*!40000 ALTER TABLE `empleado` DISABLE KEYS */;
INSERT INTO `empleado` VALUES (1,'Luis Ramírez','lramirez@pizzahut.com','Cajero','0991234567',1),(2,'Andrea Torres','atorres@pizzahut.com','Supervisor','0987654321',1),(3,'Carlos Mena','cmena@pizzahut.com','Despachador','0971122334',3),(4,'María López','mlopez@pizzahut.com','Gerente','0965544332',2);
/*!40000 ALTER TABLE `empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empresa`
--

DROP TABLE IF EXISTS `empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa` (
  `id_num_empresa` int NOT NULL,
  `direccion` varchar(100) DEFAULT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `lugar` varchar(100) DEFAULT NULL,
  `pagina_web` varchar(100) DEFAULT NULL,
  `ruc` varchar(100) NOT NULL,
  PRIMARY KEY (`id_num_empresa`),
  UNIQUE KEY `ruc_UNIQUE` (`ruc`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresa`
--

LOCK TABLES `empresa` WRITE;
/*!40000 ALTER TABLE `empresa` DISABLE KEYS */;
INSERT INTO `empresa` VALUES (321,'Av. Francisco de Orellana, Guayaquil','Pizza Hut','Guayaquil','https://www.pizzahut.com','1790012345001');
/*!40000 ALTER TABLE `empresa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `encabezado_factura`
--

DROP TABLE IF EXISTS `encabezado_factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `encabezado_factura` (
  `id_encabezado_factura` int NOT NULL AUTO_INCREMENT,
  `resolucion_contribuyente` varchar(20) DEFAULT NULL,
  `fecha_y_hora` datetime DEFAULT NULL,
  `numero_factura` varchar(20) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `total_iva` decimal(10,2) DEFAULT NULL,
  `total_pagar` decimal(10,2) DEFAULT NULL,
  `clave_acceso` varchar(50) NOT NULL,
  `porcentaje_iva` decimal(5,2) NOT NULL,
  `id_ambiente` int DEFAULT NULL,
  `id_empleado` int DEFAULT NULL,
  `id_num_tienda` int DEFAULT NULL,
  `id_cliente` int DEFAULT NULL,
  PRIMARY KEY (`id_encabezado_factura`),
  UNIQUE KEY `clave_acceso` (`clave_acceso`),
  KEY `id_ambiente` (`id_ambiente`),
  KEY `id_num_tienda` (`id_num_tienda`),
  KEY `id_cliente` (`id_cliente`),
  KEY `encabezado_factura_ibfk_2` (`id_empleado`),
  CONSTRAINT `encabezado_factura_ibfk_1` FOREIGN KEY (`id_ambiente`) REFERENCES `alb` (`id_ambiente`),
  CONSTRAINT `encabezado_factura_ibfk_2` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`),
  CONSTRAINT `encabezado_factura_ibfk_3` FOREIGN KEY (`id_num_tienda`) REFERENCES `sucursal` (`id_num_tienda`),
  CONSTRAINT `encabezado_factura_ibfk_4` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `encabezado_factura`
--

LOCK TABLES `encabezado_factura` WRITE;
/*!40000 ALTER TABLE `encabezado_factura` DISABLE KEYS */;
INSERT INTO `encabezado_factura` VALUES (1,'328','2026-01-24 12:33:00','094-001-000055163',21.73,3.26,24.99,'2401202601179064648300110940010000551630005516318',15.00,2,1,1,3),(2,'328','2026-01-24 13:10:00','094-001-000055164',18.50,2.78,21.28,'2401202601179064648300110940010000551640005516419',15.00,2,2,3,4),(3,'328','2026-01-24 14:05:00','094-001-000055165',35.00,5.25,40.25,'2401202601179064648300110940010000551650005516520',15.00,2,3,2,2),(4,'328','2026-01-24 15:22:00','094-001-000055166',12.99,1.95,14.94,'2401202601179064648300110940010000551660005516631',15.00,2,4,2,1);
/*!40000 ALTER TABLE `encabezado_factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forma_pago`
--

DROP TABLE IF EXISTS `forma_pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `forma_pago` (
  `id_forma_pago` int NOT NULL AUTO_INCREMENT,
  `tipo_pago` varchar(100) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_forma_pago`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forma_pago`
--

LOCK TABLES `forma_pago` WRITE;
/*!40000 ALTER TABLE `forma_pago` DISABLE KEYS */;
INSERT INTO `forma_pago` VALUES (1,'Efectivo','Pago realizado en efectivo en caja'),(2,'Tarjeta','Pago realizado con tarjeta de débito o crédito'),(3,'Transferencia','Pago realizado mediante transferencia bancaria'),(4,'Pago Mixto','Pago combinado entre efectivo y tarjeta');
/*!40000 ALTER TABLE `forma_pago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mensaje`
--

DROP TABLE IF EXISTS `mensaje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mensaje` (
  `id_mensaje` int NOT NULL AUTO_INCREMENT,
  `despedida` varchar(100) DEFAULT NULL,
  `informacion` varchar(100) DEFAULT NULL,
  `id_encabezado_factura` int DEFAULT NULL,
  PRIMARY KEY (`id_mensaje`),
  KEY `id_encabezado_factura` (`id_encabezado_factura`),
  CONSTRAINT `mensaje_ibfk_1` FOREIGN KEY (`id_encabezado_factura`) REFERENCES `encabezado_factura` (`id_encabezado_factura`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mensaje`
--

LOCK TABLES `mensaje` WRITE;
/*!40000 ALTER TABLE `mensaje` DISABLE KEYS */;
INSERT INTO `mensaje` VALUES (1,'Gracias por su compra','Pizza Hut le agradece su preferencia.',4),(2,'¡Buen provecho!','Consumo incluye pizza grande pepperoni y bebida 1.5L.',2),(3,'Lo esperamos pronto','Pedido para llevar, para reclamos consulte en la web.',1),(4,'Gracias por visitarnos','Pago realizado en su totalidad. Conserve su factura.',3);
/*!40000 ALTER TABLE `mensaje` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pago_factura`
--

DROP TABLE IF EXISTS `pago_factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago_factura` (
  `id_pago_factura` int NOT NULL AUTO_INCREMENT,
  `monto` decimal(10,2) DEFAULT NULL,
  `id_forma_pago` int DEFAULT NULL,
  `id_encabezado_factura` int DEFAULT NULL,
  PRIMARY KEY (`id_pago_factura`),
  KEY `id_forma_pago` (`id_forma_pago`),
  KEY `id_encabezado_factura` (`id_encabezado_factura`),
  CONSTRAINT `pago_factura_ibfk_1` FOREIGN KEY (`id_forma_pago`) REFERENCES `forma_pago` (`id_forma_pago`),
  CONSTRAINT `pago_factura_ibfk_2` FOREIGN KEY (`id_encabezado_factura`) REFERENCES `encabezado_factura` (`id_encabezado_factura`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago_factura`
--

LOCK TABLES `pago_factura` WRITE;
/*!40000 ALTER TABLE `pago_factura` DISABLE KEYS */;
INSERT INTO `pago_factura` VALUES (1,25.50,1,1),(2,18.99,3,3),(3,42.75,4,4),(4,15.00,2,2);
/*!40000 ALTER TABLE `pago_factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id_producto_servicio` int NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `id_categoria` int NOT NULL,
  PRIMARY KEY (`id_producto_servicio`),
  KEY `producto_ibfk_1` (`id_categoria`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'Pizza Grande Pepperoni',15.99,50,1),(2,'Pizza Familiar Suprema',22.50,30,1),(3,'Pan de Ajo',4.99,100,3),(4,'Gaseosa 2 Litros',3.50,80,2),(5,'Alitas BBQ (8 piezas)',8.75,40,3);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sucursal`
--

DROP TABLE IF EXISTS `sucursal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sucursal` (
  `id_num_tienda` int NOT NULL AUTO_INCREMENT,
  `id_num_empresa` int DEFAULT NULL,
  `nombre_sucursal` varchar(100) DEFAULT NULL,
  `ciudad` varchar(100) DEFAULT NULL,
  `direccion_sucursal` varchar(100) DEFAULT NULL,
  `horario_de_atencion` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_num_tienda`),
  KEY `id_num_empresa` (`id_num_empresa`),
  CONSTRAINT `sucursal_ibfk_1` FOREIGN KEY (`id_num_empresa`) REFERENCES `empresa` (`id_num_empresa`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sucursal`
--

LOCK TABLES `sucursal` WRITE;
/*!40000 ALTER TABLE `sucursal` DISABLE KEYS */;
INSERT INTO `sucursal` VALUES (1,321,'Pizza Hut Centro','Quito','Av. Amazonas y Naciones Unidas','Lunes a Domingo 10:00 AM - 10:00 PM'),(2,321,'Pizza Hut Mall del Sol','Guayaquil','Av. Juan Tanca Marengo Km 1','Lunes a Domingo 10:00 AM - 11:00 PM'),(3,321,'Pizza Hut Condado Shopping','Quito','Av. Mariscal Sucre y La Prensa','Lunes a Domingo 10:00 AM - 9:30 PM');
/*!40000 ALTER TABLE `sucursal` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-22 22:17:03
