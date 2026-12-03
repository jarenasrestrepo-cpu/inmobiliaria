CREATE DATABASE  IF NOT EXISTS `propiedades_ideales` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `propiedades_ideales`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: propiedades_ideales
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
-- Table structure for table `agente`
--

DROP TABLE IF EXISTS `agente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agente` (
  `codigo_empleado` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_identidad` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `direccion` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `licencia_profesional` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `especializacion` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comision_pactada` decimal(10,2) DEFAULT NULL,
  `evaluacion_desempeno` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`codigo_empleado`),
  UNIQUE KEY `documento_identidad` (`documento_identidad`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agente`
--

LOCK TABLES `agente` WRITE;
/*!40000 ALTER TABLE `agente` DISABLE KEYS */;
INSERT INTO `agente` VALUES (1,'Ana Sofía','Martínez','3456789','1988-05-14','Sucre 210, Asunción','+595981111222','ana.martinez@propiedades.com','LIC-2021-001','Residencial Lujo',3.50,9.20),(2,'Luis Miguel','Acosta','4123456','1990-11-20','Brasil 890, Asunción','+595971222333','luis.acosta@propiedades.com','LIC-2022-045','Comercial y Oficinas',4.00,8.80),(3,'Carmen Rosa','Dávalos','2890123','1982-03-08','España 430, San Lorenzo','+595992333444','carmen.davalos@propiedades.com','LIC-2019-012','Terrenos y Lotes',3.00,9.50),(4,'Jorge David','Rojas','5234567','1995-07-25','Artigas 1500, Asunción','+595983444555','jorge.rojas@propiedades.com','LIC-2023-089','Alquileres Urbanos',5.00,8.50),(5,'Valeria','Giménez','3987654','1992-12-02','Aviadores 900, Asunción','+595972555666','valeria.gimenez@propiedades.com','LIC-2020-034','Industrial y Logística',4.50,9.00),(6,'Pablo César','Núñez','4456123','1987-01-30','Tte. Fariña 780, Asunción','+595981666777','pablo.nunez@propiedades.com','LIC-2018-021','Residencial Medio',3.50,8.90),(7,'Lorena','Cabrera','4789012','1993-09-17','Perú 320, Asunción','+595971777888','lorena.cabrera@propiedades.com','LIC-2022-067','Oficinas y Coworking',4.00,8.70),(8,'Ricardo','Insfrán','3654321','1985-04-05','Mariscal Estigarribia 150','+595992888999','ricardo.insfran@propiedades.com','LIC-2017-009','Comercial',4.00,9.10),(9,'Daniela','Vera','5345678','1996-06-12','Yegros 600, Asunción','+595983999000','daniela.vera@propiedades.com','LIC-2024-102','Alquileres Residenciales',5.00,8.30),(10,'Federico','Samudio','4234567','1989-10-28','Iturbe 410, Luque','+595972000111','federico.samudio@propiedades.com','LIC-2021-055','Terrenos y Loteamientos',3.00,8.60);
/*!40000 ALTER TABLE `agente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asignacion_propiedad`
--

DROP TABLE IF EXISTS `asignacion_propiedad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asignacion_propiedad` (
  `codigo_empleado` int NOT NULL,
  `codigo_propiedad` int NOT NULL,
  `fecha_asignacion` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `estado_asignacion` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`codigo_empleado`,`codigo_propiedad`),
  KEY `fk_asignacion_propiedad` (`codigo_propiedad`),
  CONSTRAINT `fk_asignacion_agente` FOREIGN KEY (`codigo_empleado`) REFERENCES `agente` (`codigo_empleado`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_asignacion_propiedad` FOREIGN KEY (`codigo_propiedad`) REFERENCES `propiedad` (`codigo_propiedad`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asignacion_propiedad`
--

LOCK TABLES `asignacion_propiedad` WRITE;
/*!40000 ALTER TABLE `asignacion_propiedad` DISABLE KEYS */;
INSERT INTO `asignacion_propiedad` VALUES (1,1,'2025-01-10',NULL,'Activa'),(1,3,'2025-01-20',NULL,'Activa'),(2,2,'2025-01-15',NULL,'Activa'),(3,4,'2025-02-01',NULL,'Activa'),(4,5,'2025-02-05',NULL,'Activa');
/*!40000 ALTER TABLE `asignacion_propiedad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `campania_marketing`
--

DROP TABLE IF EXISTS `campania_marketing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campania_marketing` (
  `codigo_campania` int NOT NULL AUTO_INCREMENT,
  `descripcion_promocional` text COLLATE utf8mb4_unicode_ci,
  `caracteristicas_destacadas` text COLLATE utf8mb4_unicode_ci,
  `fotografias` text COLLATE utf8mb4_unicode_ci,
  `videos` text COLLATE utf8mb4_unicode_ci,
  `planos` text COLLATE utf8mb4_unicode_ci,
  `duracion` int DEFAULT NULL,
  `inversion_realizada` decimal(15,2) DEFAULT NULL,
  `resultados_obtenidos` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`codigo_campania`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `campania_marketing`
--

LOCK TABLES `campania_marketing` WRITE;
/*!40000 ALTER TABLE `campania_marketing` DISABLE KEYS */;
INSERT INTO `campania_marketing` VALUES (1,'Gran lanzamiento de Departamentos Panorama con vistas exclusivas.','Vistas panorámicas, diseño moderno','foto1.jpg, foto2.jpg','video_pano.mp4','plano_edificio.pdf',30,1500.00,'15 leads calificados, 3 visitas concretadas'),(2,'Locales comerciales ideales para tu negocio sobre Av. Mcal. López.','Alto tráfico vehicular y peatonal','local1.jpg, local2.jpg','video_local.mp4','plano_local.pdf',45,2000.00,'8 interesados, 2 contratos en negociación'),(3,'Casas de lujo en Las Lomas: comodidad y elegancia.','Piscina, seguridad, amplios espacios','casa1.jpg, casa2.jpg, casa3.jpg','video_casa.mp4','plano_casa.pdf',60,3500.00,'25 leads, 5 visitas programadas'),(4,'Lotes listos para construir en zona de expansión en Luque.','Zona alta, titulación inmediata','lote1.jpg','video_lote.mp4','plano_lote.pdf',30,800.00,'12 interesados, 4 reservas'),(5,'Oficinas corporativas en Torre Centro totalmente amobladas.','Seguridad 24/7, conectividad','oficina1.jpg, oficina2.jpg','video_ofi.mp4','plano_ofi.pdf',30,1200.00,'10 leads, 4 visitas realizadas');
/*!40000 ALTER TABLE `campania_marketing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `codigo_cliente` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `presupuesto_aproximado` decimal(15,2) DEFAULT NULL,
  `zona_interes` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_propiedad_buscada` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `caracteristicas_deseadas` text COLLATE utf8mb4_unicode_ci,
  `urgencia_busqueda` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `origen_contacto` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_empleado` int DEFAULT NULL,
  PRIMARY KEY (`codigo_cliente`),
  KEY `fk_cliente_agente` (`codigo_empleado`),
  CONSTRAINT `fk_cliente_agente` FOREIGN KEY (`codigo_empleado`) REFERENCES `agente` (`codigo_empleado`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Roberto Sosa','+595981999888','roberto.sosa@email.com',160000.00,'Asunción - Centro','DEPARTAMENTO','Con cochera y balcón','Alta','Redes Sociales',1),(2,'Patricia Mendoza','+595971888777','patricia.mendoza@email.com',3000.00,'Asunción - Villa Morra','LOCAL','Sobre avenida principal','Media','Referido',2),(3,'Esteban Galeano','+595992777666','esteban.galeano@email.com',370000.00,'Las Lomas / Carmelitas','CASA','Con piscina y seguridad','Alta','Sitio Web',1),(4,'Claudia Ferreira','+595983666555','claudia.ferreira@email.com',50000.00,'Luque / San Lorenzo','TERRENO','Zona residencial tranquila','Baja','Cartel en calle',3),(5,'Fernando Torres','+595972555444','fernando.torres@email.com',1300.00,'Asunción - Centro','OFICINA','Amoblada y con estacionamiento','Alta','Campaña Publicitaria',4),(6,'Lucía Benítez','+595981444333','lucia.benitez@email.com',230000.00,'Villa Morra','CASA','Jardín y garaje doble','Media','Referido',6),(7,'Diego Ayala','+595971333222','diego.ayala@email.com',1000.00,'Asunción - Centro','DEPARTAMENTO','Con gimnasio y seguridad','Alta','Redes Sociales',9),(8,'Marta Cabrera','+595992222111','marta.cabrera@email.com',190000.00,'Av. España','LOCAL','Esquina con vidriera','Media','Sitio Web',8),(9,'Industrias Paraguay S.A.','+595983111000','compras@industriaspy.com.py',500000.00,'Capiatá / Ruta 2','INDUSTRIAL','Nave con grúa y acceso a camiones','Alta','Referido',5),(10,'Andrés Ortiz','+595972000999','andres.ortiz@email.com',100000.00,'Barrio Jara','TERRENO','Esquina y con servicios','Baja','Cartel en calle',NULL);
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contrato_alquiler`
--

DROP TABLE IF EXISTS `contrato_alquiler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contrato_alquiler` (
  `numero_contrato` int NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `duracion` int DEFAULT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `renta_mensual` decimal(15,2) NOT NULL,
  `dia_pago` int DEFAULT NULL,
  `deposito_garantia` decimal(15,2) DEFAULT NULL,
  `servicios_incluidos` text COLLATE utf8mb4_unicode_ci,
  `clausulas_especificas` text COLLATE utf8mb4_unicode_ci,
  `seguros_asociados` text COLLATE utf8mb4_unicode_ci,
  `inventario` text COLLATE utf8mb4_unicode_ci,
  `estado` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_propiedad` int NOT NULL,
  `codigo_propietario` int NOT NULL,
  `codigo_inquilino` int NOT NULL,
  PRIMARY KEY (`numero_contrato`),
  KEY `fk_contrato_propiedad` (`codigo_propiedad`),
  KEY `fk_contrato_propietario` (`codigo_propietario`),
  KEY `fk_contrato_inquilino` (`codigo_inquilino`),
  CONSTRAINT `fk_contrato_inquilino` FOREIGN KEY (`codigo_inquilino`) REFERENCES `cliente` (`codigo_cliente`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_contrato_propiedad` FOREIGN KEY (`codigo_propiedad`) REFERENCES `propiedad` (`codigo_propiedad`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_contrato_propietario` FOREIGN KEY (`codigo_propietario`) REFERENCES `propietario` (`codigo_propietario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contrato_alquiler`
--

LOCK TABLES `contrato_alquiler` WRITE;
/*!40000 ALTER TABLE `contrato_alquiler` DISABLE KEYS */;
INSERT INTO `contrato_alquiler` VALUES (1,'2024-03-01',12,'2024-03-01','2025-02-28',2400.00,5,4800.00,'Agua y expensas comunes','No se permiten mascotas de gran tamaño','Seguro contra incendios','Aire acondicionado (2), luces LED','Vencido',2,2,2),(2,'2025-03-01',24,'2025-03-01','2027-02-28',2500.00,5,5000.00,'Agua y expensas comunes','Ajuste anual según IPC','Seguro contra incendios','Aire acondicionado (2), luces LED','Vigente',2,2,2),(3,'2023-04-01',12,'2023-04-01','2024-03-31',1100.00,10,2200.00,'Seguridad 24/7 y mantenimiento','Uso exclusivo para oficinas comerciales','Póliza de caución','Escritorios (3), sillas ergonómicas (6)','Vencido',5,5,5),(4,'2025-03-15',24,'2025-04-01','2027-03-31',1200.00,10,2400.00,'Seguridad 24/7 y mantenimiento','Uso exclusivo para oficinas comerciales','Póliza de caución','Escritorios (4), sillas ergonómicas (8)','Vigente',5,5,5),(5,'2024-05-01',12,'2024-05-01','2025-04-30',850.00,5,1700.00,'Expensas','Prohibido subarrendar','Seguro de alquiler','Cocina empotrada, horno','Vencido',7,7,9),(6,'2025-05-01',12,'2025-05-01','2026-04-30',900.00,5,1800.00,'Expensas','Ajuste anual según IPC','Seguro de alquiler','Cocina empotrada, horno','Vencido',7,7,7),(7,'2026-05-01',24,'2026-05-01','2028-04-30',950.00,5,1900.00,'Expensas y mantenimiento','Ajuste anual según IPC','Seguro de alquiler','Cocina empotrada, horno, cortinas','Vigente',7,7,7),(8,'2024-06-01',12,'2024-06-01','2025-05-31',1700.00,1,3400.00,'Ninguno','Pago puntual los primeros 5 días','Seguro de responsabilidad civil','Vidriera y depósito','Vencido',8,8,10),(9,'2025-06-01',12,'2025-06-01','2026-05-31',1800.00,1,3600.00,'Ninguno','Pago puntual los primeros 5 días','Seguro de responsabilidad civil','Vidriera y depósito','Vencido',8,8,8),(10,'2026-06-15',24,'2026-07-01','2028-06-30',1900.00,1,3800.00,'Mantenimiento de áreas comunes','Prohibido subarrendar','Seguro de responsabilidad civil','Vidriera, depósito y letrero luminoso','Vigente',8,8,8);
/*!40000 ALTER TABLE `contrato_alquiler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_venta`
--

DROP TABLE IF EXISTS `detalle_venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_venta` (
  `codigo_detalle` int NOT NULL AUTO_INCREMENT,
  `numero_referencia` int NOT NULL,
  `concepto` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` int NOT NULL DEFAULT '1',
  `valor_unitario` decimal(15,2) NOT NULL,
  `subtotal` decimal(15,2) GENERATED ALWAYS AS ((`cantidad` * `valor_unitario`)) STORED,
  PRIMARY KEY (`codigo_detalle`),
  KEY `fk_detalle_venta` (`numero_referencia`),
  CONSTRAINT `fk_detalle_venta` FOREIGN KEY (`numero_referencia`) REFERENCES `venta` (`numero_referencia`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_detalle_cantidad` CHECK ((`cantidad` > 0)),
  CONSTRAINT `chk_detalle_valor` CHECK ((`valor_unitario` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_venta`
--

LOCK TABLES `detalle_venta` WRITE;
/*!40000 ALTER TABLE `detalle_venta` DISABLE KEYS */;
INSERT INTO `detalle_venta` (`codigo_detalle`, `numero_referencia`, `concepto`, `cantidad`, `valor_unitario`) VALUES (1,1,'Departamento Edificio Panorama',1,140000.00),(2,1,'Mobiliario incluido',1,5000.00),(3,2,'Casa Barrio Las Lomas',1,330000.00),(4,2,'Equipamiento de quincho',1,10000.00),(5,3,'Terreno Fracción Los Laureles',1,42000.00),(6,3,'Muralla perimetral',1,1000.00),(7,4,'Departamento Edificio Panorama',1,143000.00),(8,4,'Muebles empotrados',1,7000.00),(9,5,'Casa Barrio Las Lomas',1,340000.00),(10,5,'Equipamiento de piscina y quincho',1,10000.00),(11,6,'Casa Barrio Villa Morra',1,205000.00),(12,6,'Aires acondicionados',5,1000.00),(13,7,'Local Av. España 3100',1,170000.00),(14,7,'Mobiliario comercial',1,5000.00),(15,8,'Nave industrial Ruta 2 Km 18',1,450000.00),(16,8,'Grúa puente instalada',1,10000.00),(17,9,'Terreno Barrio Jara',1,90000.00),(18,9,'Cerramiento perimetral',1,2000.00),(19,10,'Terreno Fracción Los Laureles',1,40000.00),(20,10,'Gastos de mensura',1,1000.00);
/*!40000 ALTER TABLE `detalle_venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documento`
--

DROP TABLE IF EXISTS `documento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento` (
  `codigo_documento` int NOT NULL AUTO_INCREMENT,
  `tipo` enum('ESCRITURA','CONTRATO','CERTIFICADO','PLANO') COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_emision` date DEFAULT NULL,
  `entidad_emisora` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_vigencia` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ubicacion_fisica_original` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version_digitalizada` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones_legales` text COLLATE utf8mb4_unicode_ci,
  `codigo_propiedad` int NOT NULL,
  PRIMARY KEY (`codigo_documento`),
  KEY `fk_documento_propiedad` (`codigo_propiedad`),
  CONSTRAINT `fk_documento_propiedad` FOREIGN KEY (`codigo_propiedad`) REFERENCES `propiedad` (`codigo_propiedad`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documento`
--

LOCK TABLES `documento` WRITE;
/*!40000 ALTER TABLE `documento` DISABLE KEYS */;
INSERT INTO `documento` VALUES (1,'ESCRITURA','2020-05-10','Escribanía Pública Central','Vigente','Archivo Central - Caja 12','/digital/docs/escritura_prop_1.pdf','Libre de gravámenes e inhibiciones',1),(2,'CONTRATO','2018-03-15','Municipalidad de Asunción','Vigente','Oficina Legal - Carpeta 3','/digital/docs/contrato_local_2.pdf','Habilitación comercial al día',2),(3,'CERTIFICADO','2015-08-20','Registro General de Inmuebles','Vigente','Caja de Seguridad 4','/digital/docs/certificado_casa_3.pdf','Hipoteca en proceso de cancelación',3),(4,'PLANO','2023-01-10','Dirección de Obras Municipales','Vigente','Archivo Técnico','/digital/docs/plano_lote_4.pdf','Aprobado sin observaciones',4),(5,'CERTIFICADO','2022-11-05','Dirección General de los Registros Públicos','Vigente','Legajo Corporativo 5','/digital/docs/certificado_ofi_5.pdf','Inscrito correctamente',5);
/*!40000 ALTER TABLE `documento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inspeccion_tecnica`
--

DROP TABLE IF EXISTS `inspeccion_tecnica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inspeccion_tecnica` (
  `numero_informe` int NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `tipo_inspeccion` enum('GENERAL','ESPECIFICA') COLLATE utf8mb4_unicode_ci NOT NULL,
  `elementos_revisados` text COLLATE utf8mb4_unicode_ci,
  `hallazgos` text COLLATE utf8mb4_unicode_ci,
  `recomendaciones` text COLLATE utf8mb4_unicode_ci,
  `presupuesto_reparaciones` decimal(15,2) DEFAULT NULL,
  `documentacion_grafica` text COLLATE utf8mb4_unicode_ci,
  `conclusion_general` text COLLATE utf8mb4_unicode_ci,
  `codigo_propiedad` int NOT NULL,
  `codigo_tecnico` int NOT NULL,
  PRIMARY KEY (`numero_informe`),
  KEY `fk_inspeccion_propiedad` (`codigo_propiedad`),
  KEY `fk_inspeccion_tecnico` (`codigo_tecnico`),
  CONSTRAINT `fk_inspeccion_propiedad` FOREIGN KEY (`codigo_propiedad`) REFERENCES `propiedad` (`codigo_propiedad`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_inspeccion_tecnico` FOREIGN KEY (`codigo_tecnico`) REFERENCES `tecnico` (`codigo_tecnico`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inspeccion_tecnica`
--

LOCK TABLES `inspeccion_tecnica` WRITE;
/*!40000 ALTER TABLE `inspeccion_tecnica` DISABLE KEYS */;
INSERT INTO `inspeccion_tecnica` VALUES (1,'2025-02-15','GENERAL','Instalación eléctrica, sanitaria y estructural','Todo en orden, pequeños detalles de pintura','Pintar una pared en la sala principal',250.00,'fotos_inspeccion_1.pdf','Propiedad en excelente estado general',1,1),(2,'2025-02-18','ESPECIFICA','Tablero eléctrico y tomas de corriente','Cableado antiguo en zona trasera','Actualizar llaves termomagnéticas',600.00,'fotos_electrica_2.pdf','Requiere actualización antes de ocupar',2,2),(3,'2025-02-20','GENERAL','Estructura, techos, piscina y desagües','Filtración menor en una esquina del techo de la galería','Impermeabilizar sección afectada',1200.00,'fotos_casa_3.pdf','Estructura sólida, humedad menor reparable',3,3),(4,'2025-02-22','ESPECIFICA','Delimitación de mojones y nivelación de suelo','Terreno completamente plano y libre de ocupantes','Ninguna',0.00,'plano_topografico_4.pdf','Apto para construcción inmediata',4,4),(5,'2025-02-25','GENERAL','Sistemas de climatización, red y accesos','Funcionamiento correcto de aires acondicionados','Mantenimiento preventivo anual',150.00,'fotos_ofi_5.pdf','Listo para uso corporativo',5,5);
/*!40000 ALTER TABLE `inspeccion_tecnica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `propiedad`
--

DROP TABLE IF EXISTS `propiedad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `propiedad` (
  `codigo_propiedad` int NOT NULL AUTO_INCREMENT,
  `tipo` enum('VIVIENDA','COMERCIAL','TERRENO','INDUSTRIAL') COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtipo` enum('DEPARTAMENTO','CASA','LOCAL','OFICINA') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion_completa` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitud` decimal(10,8) DEFAULT NULL,
  `longitud` decimal(11,8) DEFAULT NULL,
  `superficie_terreno` decimal(12,2) DEFAULT NULL,
  `superficie_construida` decimal(12,2) DEFAULT NULL,
  `anio_construccion` year DEFAULT NULL,
  `habitaciones` int DEFAULT NULL,
  `banos` int DEFAULT NULL,
  `caracteristicas_destacadas` text COLLATE utf8mb4_unicode_ci,
  `estado_conservacion` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `situacion_legal` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disponibilidad` enum('VENTA','ALQUILER','AMBAS') COLLATE utf8mb4_unicode_ci NOT NULL,
  `precio_solicitado` decimal(15,2) DEFAULT NULL,
  `comision_aplicable` decimal(10,2) DEFAULT NULL,
  `foto` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_propietario` int NOT NULL,
  PRIMARY KEY (`codigo_propiedad`),
  KEY `fk_propiedad_propietario` (`codigo_propietario`),
  CONSTRAINT `fk_propiedad_propietario` FOREIGN KEY (`codigo_propietario`) REFERENCES `propietario` (`codigo_propietario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `propiedad`
--

LOCK TABLES `propiedad` WRITE;
/*!40000 ALTER TABLE `propiedad` DISABLE KEYS */;
INSERT INTO `propiedad` VALUES (1,'VIVIENDA','DEPARTAMENTO','Edificio Panorama, Piso 5, Asunción',-25.28650000,-57.57590000,120.00,110.00,2020,3,2,'Piscina, balcón con vista panorámica, garaje doble','Excelente','Al día, sin gravámenes','VENTA',150000.00,5250.00,'imagenes/propiedades/prop_01.jpg',1),(2,'COMERCIAL','LOCAL','Av. Mcal. López 2340, Asunción',-25.29210000,-57.58120000,250.00,200.00,2018,0,2,'Zona comercial de alto tráfico, frente vidriado, garaje','Bueno','Escritura pública lista','ALQUILER',2500.00,1250.00,'imagenes/propiedades/prop_02.jpg',2),(3,'VIVIENDA','CASA','Barrio Las Lomas, Asunción',-25.27540000,-57.56890000,500.00,350.00,2015,4,5,'Piscina, quincho, jardín amplio, terraza, garaje para 4 vehículos','Excelente','Hipotecada (en proceso de cancelación)','VENTA',350000.00,12250.00,'imagenes/propiedades/prop_03.jpg',3),(4,'TERRENO',NULL,'Fracción Los Laureles, Luque',-25.26780000,-57.49120000,1000.00,0.00,NULL,0,0,'Terreno plano, muralla perimetral, listo para construir','Nuevo','Títulos listos para transferir','VENTA',45000.00,1575.00,'imagenes/propiedades/prop_04.jpg',4),(5,'COMERCIAL','OFICINA','Torre Centro, Piso 10, Asunción',-25.28200000,-57.63500000,80.00,80.00,2022,0,1,'Oficina amoblada, sala de reuniones, seguridad 24/7','Excelente','Al día','ALQUILER',1200.00,600.00,'imagenes/propiedades/prop_05.jpg',5),(6,'VIVIENDA','CASA','Barrio Villa Morra, Asunción',-25.29100000,-57.59300000,400.00,280.00,2012,4,3,'Jardín, terraza, garaje para 2 vehículos, cocina equipada','Muy bueno','Al día, sin gravámenes','VENTA',220000.00,7700.00,'imagenes/propiedades/prop_06.jpg',6),(7,'VIVIENDA','DEPARTAMENTO','Edificio Mburucuyá, Piso 8, Asunción',-25.28900000,-57.60100000,90.00,85.00,2019,2,2,'Balcón, gimnasio en el edificio, seguridad 24/7','Excelente','Al día','ALQUILER',900.00,450.00,'imagenes/propiedades/prop_07.jpg',7),(8,'COMERCIAL','LOCAL','Av. España 3100, Asunción',-25.28000000,-57.60800000,300.00,260.00,2016,0,3,'Esquina estratégica, vidriera amplia, depósito, estacionamiento','Bueno','Escritura pública lista','AMBAS',180000.00,6300.00,'imagenes/propiedades/prop_08.jpg',8),(9,'INDUSTRIAL',NULL,'Ruta 2 Km 18, Capiatá',-25.35500000,-57.44500000,5000.00,3200.00,2017,0,4,'Nave industrial, grúa puente, acceso para camiones, oficinas','Bueno','Títulos al día','VENTA',480000.00,16800.00,'imagenes/propiedades/prop_09.jpg',9),(10,'TERRENO',NULL,'Barrio Jara, Asunción',-25.29500000,-57.62000000,800.00,0.00,NULL,0,0,'Terreno en esquina, todos los servicios, apto para edificio','Nuevo','Títulos listos para transferir','VENTA',95000.00,3325.00,'imagenes/propiedades/prop_10.jpg',10);
/*!40000 ALTER TABLE `propiedad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `propiedad_campania`
--

DROP TABLE IF EXISTS `propiedad_campania`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `propiedad_campania` (
  `codigo_propiedad` int NOT NULL,
  `codigo_campania` int NOT NULL,
  `canales_utilizados` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`codigo_propiedad`,`codigo_campania`),
  KEY `fk_propiedad_campania_campania` (`codigo_campania`),
  CONSTRAINT `fk_propiedad_campania_campania` FOREIGN KEY (`codigo_campania`) REFERENCES `campania_marketing` (`codigo_campania`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_propiedad_campania_propiedad` FOREIGN KEY (`codigo_propiedad`) REFERENCES `propiedad` (`codigo_propiedad`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `propiedad_campania`
--

LOCK TABLES `propiedad_campania` WRITE;
/*!40000 ALTER TABLE `propiedad_campania` DISABLE KEYS */;
INSERT INTO `propiedad_campania` VALUES (1,1,'Instagram, Facebook, Portal Inmobiliario'),(2,2,'Google Ads, LinkedIn, Email Marketing'),(3,3,'Facebook Ads, Revista Local, WhatsApp Business'),(4,4,'Cartel en vía pública, Facebook Marketplace'),(5,5,'LinkedIn, Google Search, Redes Sociales');
/*!40000 ALTER TABLE `propiedad_campania` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `propietario`
--

DROP TABLE IF EXISTS `propietario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `propietario` (
  `codigo_propietario` int NOT NULL AUTO_INCREMENT,
  `tipo` enum('PERSONA_FISICA','PERSONA_JURIDICA') COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombres_razon_social` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_ruc` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `direccion` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `datos_bancarios` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `forma_contacto_preferida` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`codigo_propietario`),
  UNIQUE KEY `documento_ruc` (`documento_ruc`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `propietario`
--

LOCK TABLES `propietario` WRITE;
/*!40000 ALTER TABLE `propietario` DISABLE KEYS */;
INSERT INTO `propietario` VALUES (1,'PERSONA_FISICA','Juan Pérez Gómez','80012345-1','Av. Libertador 1234, Asunción','+595981123456','juan.perez@email.com','Banco Itaú - CTA 12345678','Correo','Propietario puntual y cooperativo.'),(2,'PERSONA_JURIDICA','Inmobiliaria del Este S.A.','80098765-9','Mcal. López 567, Asunción','+595971987654','contacto@inmoeste.com.py','Banco Continental - CTA 98765432','Teléfono','Empresa constructora con múltiples unidades.'),(3,'PERSONA_FISICA','María Elena Benítez','4567890-2','San Martín 890, Fernando de la Mora','+595992345678','mbenitez@email.com','Banco GNB - CTA 45612378','WhatsApp','Prefiere llamadas por la tarde.'),(4,'PERSONA_JURIDICA','Constructora Horizonte S.R.L.','80045678-3','España 1200, Asunción','+595983456789','admin@horizonte.com.py','Vision Banco - CTA 11223344','Correo','Vende propiedades a estrenar.'),(5,'PERSONA_FISICA','Carlos Alberto Ruiz','1234567-5','Aviadores del Chaco 450, Asunción','+595972112233','carlos.ruiz@email.com','Banco Atlas - CTA 55667788','WhatsApp','Busca reinvertir en terrenos.'),(6,'PERSONA_FISICA','Silvana Duarte Ortega','3345678-4','Villa Morra, Asunción','+595981334455','silvana.duarte@email.com','Banco Itaú - CTA 22334455','Correo','Vende por traslado al exterior.'),(7,'PERSONA_JURIDICA','Grupo Inmobiliario Central S.A.','80055432-7','Palma 345, Asunción','+595971445566','info@grupocentral.com.py','Banco Continental - CTA 33445566','Teléfono','Administra edificios de departamentos.'),(8,'PERSONA_FISICA','Ramón Escobar Villalba','2456789-0','Eusebio Ayala 2100, Asunción','+595992556677','ramon.escobar@email.com','Banco GNB - CTA 44556677','WhatsApp','Dueño de locales comerciales.'),(9,'PERSONA_JURIDICA','Parque Industrial Capiatá S.A.','80061234-2','Ruta 2 Km 18, Capiatá','+595983667788','ventas@parqueindustrial.com.py','Vision Banco - CTA 55667799','Correo','Naves industriales y depósitos.'),(10,'PERSONA_FISICA','Gloria Ayala Rojas','1987654-3','Barrio Jara 560, Asunción','+595972778899','gloria.ayala@email.com','Banco Atlas - CTA 66778800','Teléfono','Heredó varios terrenos.');
/*!40000 ALTER TABLE `propietario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seguimiento`
--

DROP TABLE IF EXISTS `seguimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seguimiento` (
  `codigo_seguimiento` int NOT NULL AUTO_INCREMENT,
  `fecha` datetime NOT NULL,
  `medio_contacto` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `resultado` text COLLATE utf8mb4_unicode_ci,
  `proxima_accion` text COLLATE utf8mb4_unicode_ci,
  `codigo_cliente` int NOT NULL,
  `codigo_empleado` int NOT NULL,
  PRIMARY KEY (`codigo_seguimiento`),
  KEY `fk_seguimiento_cliente` (`codigo_cliente`),
  KEY `fk_seguimiento_agente` (`codigo_empleado`),
  CONSTRAINT `fk_seguimiento_agente` FOREIGN KEY (`codigo_empleado`) REFERENCES `agente` (`codigo_empleado`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_seguimiento_cliente` FOREIGN KEY (`codigo_cliente`) REFERENCES `cliente` (`codigo_cliente`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seguimiento`
--

LOCK TABLES `seguimiento` WRITE;
/*!40000 ALTER TABLE `seguimiento` DISABLE KEYS */;
INSERT INTO `seguimiento` VALUES (1,'2025-03-02 10:30:00','WhatsApp','Consulta inicial sobre disponibilidad de departamentos en el centro.','Interesado, se agendó visita','Realizar visita el 10 de marzo',1,1),(2,'2025-03-05 14:15:00','Llamada telefónica','Preguntó por requisitos para alquiler de local comercial.','Dudas aclaradas','Enviar PDF con requisitos detallados',2,2),(3,'2025-03-08 11:00:00','Correo electrónico','Envío de opciones de casas en zona residencial.','Solicitó agendar visita','Coordinar visita para el 15 de marzo',3,1),(4,'2025-03-12 16:45:00','WhatsApp','Consulta sobre terrenos en Luque.','Busca financiamiento propio','Contactar con propietario para opciones de financiación',4,3),(5,'2025-03-15 09:30:00','Visita presencial','Reunión en oficina para ver planos de oficinas corporativas.','Muy receptivo','Enviar propuesta comercial formal',5,4);
/*!40000 ALTER TABLE `seguimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tecnico`
--

DROP TABLE IF EXISTS `tecnico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tecnico` (
  `codigo_tecnico` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `documento_identidad` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `especialidad` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`codigo_tecnico`),
  UNIQUE KEY `documento_identidad` (`documento_identidad`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tecnico`
--

LOCK TABLES `tecnico` WRITE;
/*!40000 ALTER TABLE `tecnico` DISABLE KEYS */;
INSERT INTO `tecnico` VALUES (1,'Marcos','Villalba','4512345','Estructuras y Construcción','+595981234567','marcos.villalba@tecnicos.com'),(2,'Elena','Vázquez','3890123','Instalaciones Eléctricas','+595971345678','elena.vazquez@tecnicos.com'),(3,'Gustavo','Benítez','5123456','Plomería y Saneamiento','+595992456789','gustavo.benitez@tecnicos.com'),(4,'Silvia','Duarte','2987654','Tasación y Avalúos','+595983567890','silvia.duarte@tecnicos.com'),(5,'Hugo','Ramírez','4321098','Arquitectura y Licencias','+595972678901','hugo.ramirez@tecnicos.com');
/*!40000 ALTER TABLE `tecnico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venta`
--

DROP TABLE IF EXISTS `venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venta` (
  `numero_referencia` int NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `precio_final_acordado` decimal(15,2) NOT NULL,
  `forma_pago` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reserva_recibida` decimal(15,2) DEFAULT NULL,
  `condiciones_especiales` text COLLATE utf8mb4_unicode_ci,
  `fecha_estimada_escrituracion` date DEFAULT NULL,
  `comisiones_generadas` decimal(15,2) DEFAULT NULL,
  `estado_actual` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codigo_propiedad` int NOT NULL,
  `codigo_vendedor` int NOT NULL,
  `codigo_comprador` int NOT NULL,
  PRIMARY KEY (`numero_referencia`),
  KEY `fk_venta_propiedad` (`codigo_propiedad`),
  KEY `fk_venta_vendedor` (`codigo_vendedor`),
  KEY `fk_venta_comprador` (`codigo_comprador`),
  CONSTRAINT `fk_venta_comprador` FOREIGN KEY (`codigo_comprador`) REFERENCES `cliente` (`codigo_cliente`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_venta_propiedad` FOREIGN KEY (`codigo_propiedad`) REFERENCES `propiedad` (`codigo_propiedad`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_venta_vendedor` FOREIGN KEY (`codigo_vendedor`) REFERENCES `propietario` (`codigo_propietario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venta`
--

LOCK TABLES `venta` WRITE;
/*!40000 ALTER TABLE `venta` DISABLE KEYS */;
INSERT INTO `venta` VALUES (1,'2025-03-25',145000.00,'Contado',10000.00,'Gastos de transferencia a partes iguales','2025-04-25',5075.00,'Anulada',1,1,1),(2,'2025-03-28',340000.00,'Financiado - 50% contado, 50% en cuotas',25000.00,'Entrega de posesión contra primer pago','2025-05-15',11900.00,'Anulada',3,3,3),(3,'2025-04-02',43000.00,'Contado',3000.00,'Ninguna','2025-04-30',1505.00,'Completada',4,4,4),(4,'2025-04-05',150000.00,'Contado',10000.00,'Incluye muebles empotrados','2025-05-10',5250.00,'En proceso',1,1,1),(5,'2025-04-10',350000.00,'Crédito Bancario',20000.00,'Sujeto a aprobación de crédito del comprador','2025-06-01',12250.00,'Pendiente de firma',3,3,3),(6,'2025-04-12',210000.00,'Contado',15000.00,'Entrega inmediata de llaves','2025-05-12',7350.00,'Completada',6,6,6),(7,'2025-04-15',175000.00,'Financiado - 70% contado, 30% en cuotas',12000.00,'Incluye mobiliario comercial','2025-06-15',6125.00,'En proceso',8,8,8),(8,'2025-04-18',460000.00,'Crédito Bancario',30000.00,'Sujeto a inspección técnica final','2025-07-01',16100.00,'Pendiente de firma',9,9,9),(9,'2025-04-20',92000.00,'Contado',6000.00,'Ninguna','2025-05-20',3220.00,'Completada',10,10,10),(10,'2025-02-20',41000.00,'Contado',2000.00,'Comprador desistió antes de firmar','2025-03-20',1435.00,'Anulada',4,4,10);
/*!40000 ALTER TABLE `venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visita`
--

DROP TABLE IF EXISTS `visita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visita` (
  `codigo_visita` int NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `duracion` int DEFAULT NULL,
  `interes_mostrado` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observaciones_cliente` text COLLATE utf8mb4_unicode_ci,
  `proximos_pasos_acordados` text COLLATE utf8mb4_unicode_ci,
  `seguimiento_posterior` text COLLATE utf8mb4_unicode_ci,
  `codigo_propiedad` int NOT NULL,
  `codigo_cliente` int NOT NULL,
  `codigo_empleado` int NOT NULL,
  PRIMARY KEY (`codigo_visita`),
  KEY `fk_visita_propiedad` (`codigo_propiedad`),
  KEY `fk_visita_cliente` (`codigo_cliente`),
  KEY `fk_visita_agente` (`codigo_empleado`),
  CONSTRAINT `fk_visita_agente` FOREIGN KEY (`codigo_empleado`) REFERENCES `agente` (`codigo_empleado`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_visita_cliente` FOREIGN KEY (`codigo_cliente`) REFERENCES `cliente` (`codigo_cliente`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_visita_propiedad` FOREIGN KEY (`codigo_propiedad`) REFERENCES `propiedad` (`codigo_propiedad`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visita`
--

LOCK TABLES `visita` WRITE;
/*!40000 ALTER TABLE `visita` DISABLE KEYS */;
INSERT INTO `visita` VALUES (1,'2025-03-10','10:00:00',45,'Alto','Le encantó la vista y los acabados del departamento.','Enviar propuesta económica formal','Llamar el jueves para confirmar',1,1,1),(2,'2025-03-12','15:30:00',60,'Medio','Consulta por disponibilidad de estacionamiento adicional.','Verificar con la administración del edificio','Enviar correo con detalles de cocheras',2,2,2),(3,'2025-03-15','11:00:00',90,'Alto','Muy interesado en la zona y las dimensiones del jardín.','Coordinar reunión con el propietario','Llamar el lunes próximo',3,3,1),(4,'2025-03-18','09:00:00',30,'Bajo','Prefiere un terreno con mayor superficie verde.','Ofrecer opciones alternativas en San Lorenzo','Enviar catálogo por WhatsApp',4,4,3),(5,'2025-03-20','14:00:00',45,'Alto','La oficina cumple con todas las necesidades corporativas.','Presentar oferta de alquiler','Revisar condiciones con el locador',5,5,4),(6,'2025-03-22','10:30:00',60,'Alto','Le gustó el jardín y la cocina equipada.','Preparar oferta de compra','Llamar para confirmar oferta',6,6,6),(7,'2025-03-25','16:00:00',40,'Medio','Pregunta si se aceptan mascotas pequeñas.','Consultar reglamento del edificio','Enviar reglamento por correo',7,7,9),(8,'2025-03-28','09:30:00',50,'Alto','La esquina y la vidriera son ideales para su negocio.','Solicitar tasación del local','Coordinar con técnico de tasación',8,8,2),(9,'2025-04-02','11:00:00',120,'Alto','Recorrió la nave y verificó el funcionamiento de la grúa.','Negociar precio y forma de pago','Reunión con el propietario la próxima semana',9,9,5),(10,'2025-04-05','15:00:00',35,'Bajo','Le preocupa el tamaño del terreno.','Ofrecer otros terrenos en la zona',NULL,10,10,3);
/*!40000 ALTER TABLE `visita` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'propiedades_ideales'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarAgente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarAgente`(
    IN p_codigo_empleado INT,
    IN p_nombres VARCHAR(100),
    IN p_apellidos VARCHAR(100),
    IN p_documento VARCHAR(30),
    IN p_fecha_nacimiento DATE,
    IN p_direccion VARCHAR(250),
    IN p_telefono VARCHAR(30),
    IN p_correo VARCHAR(150),
    IN p_licencia VARCHAR(50),
    IN p_especializacion VARCHAR(150),
    IN p_comision DECIMAL(10,2),
    IN p_evaluacion DECIMAL(5,2)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM agente WHERE codigo_empleado = p_codigo_empleado) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El agente que intenta actualizar no existe.';
    END IF;

    IF EXISTS (SELECT 1 FROM agente
               WHERE documento_identidad = p_documento
                 AND codigo_empleado <> p_codigo_empleado) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Ya existe otro agente con ese documento de identidad.';
    END IF;

    UPDATE agente
    SET nombres = p_nombres,
        apellidos = p_apellidos,
        documento_identidad = p_documento,
        fecha_nacimiento = p_fecha_nacimiento,
        direccion = p_direccion,
        telefono = p_telefono,
        correo = p_correo,
        licencia_profesional = p_licencia,
        especializacion = p_especializacion,
        comision_pactada = p_comision,
        evaluacion_desempeno = p_evaluacion
    WHERE codigo_empleado = p_codigo_empleado;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarCliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarCliente`(
    IN p_codigo_cliente INT,
    IN p_nombres VARCHAR(150),
    IN p_telefono VARCHAR(30),
    IN p_correo VARCHAR(150),
    IN p_presupuesto DECIMAL(15,2),
    IN p_zona_interes VARCHAR(150),
    IN p_tipo_propiedad_buscada VARCHAR(100),
    IN p_caracteristicas TEXT,
    IN p_urgencia VARCHAR(50),
    IN p_origen VARCHAR(100),
    IN p_codigo_empleado INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM cliente WHERE codigo_cliente = p_codigo_cliente) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El cliente que intenta actualizar no existe.';
    END IF;

    IF p_codigo_empleado IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM agente WHERE codigo_empleado = p_codigo_empleado) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El agente indicado no existe.';
    END IF;

    UPDATE cliente
    SET nombres = p_nombres,
        telefono = p_telefono,
        correo = p_correo,
        presupuesto_aproximado = p_presupuesto,
        zona_interes = p_zona_interes,
        tipo_propiedad_buscada = p_tipo_propiedad_buscada,
        caracteristicas_deseadas = p_caracteristicas,
        urgencia_busqueda = p_urgencia,
        origen_contacto = p_origen,
        codigo_empleado = p_codigo_empleado
    WHERE codigo_cliente = p_codigo_cliente;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarPropiedad` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarPropiedad`(
    IN p_codigo_propiedad INT,
    IN p_tipo VARCHAR(20),
    IN p_subtipo VARCHAR(20),
    IN p_direccion VARCHAR(300),
    IN p_latitud DECIMAL(10,8),
    IN p_longitud DECIMAL(11,8),
    IN p_superficie_terreno DECIMAL(12,2),
    IN p_superficie_construida DECIMAL(12,2),
    IN p_anio_construccion INT,
    IN p_habitaciones INT,
    IN p_banos INT,
    IN p_caracteristicas TEXT,
    IN p_estado_conservacion VARCHAR(100),
    IN p_situacion_legal VARCHAR(150),
    IN p_disponibilidad VARCHAR(20),
    IN p_precio DECIMAL(15,2),
    IN p_comision DECIMAL(10,2),
    IN p_foto VARCHAR(300),
    IN p_codigo_propietario INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM propiedad WHERE codigo_propiedad = p_codigo_propiedad) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La propiedad que intenta actualizar no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM propietario WHERE codigo_propietario = p_codigo_propietario) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El propietario indicado no existe.';
    END IF;

    UPDATE propiedad
    SET tipo = p_tipo,
        subtipo = p_subtipo,
        direccion_completa = p_direccion,
        latitud = p_latitud,
        longitud = p_longitud,
        superficie_terreno = p_superficie_terreno,
        superficie_construida = p_superficie_construida,
        anio_construccion = p_anio_construccion,
        habitaciones = p_habitaciones,
        banos = p_banos,
        caracteristicas_destacadas = p_caracteristicas,
        estado_conservacion = p_estado_conservacion,
        situacion_legal = p_situacion_legal,
        disponibilidad = p_disponibilidad,
        precio_solicitado = p_precio,
        comision_aplicable = p_comision,
        foto = p_foto,
        codigo_propietario = p_codigo_propietario
    WHERE codigo_propiedad = p_codigo_propiedad;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarAgentes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarAgentes`(
    IN p_texto VARCHAR(150)
)
BEGIN
    SELECT
        codigo_empleado, nombres, apellidos, documento_identidad,
        fecha_nacimiento, direccion, telefono, correo, licencia_profesional,
        especializacion, comision_pactada, evaluacion_desempeno
    FROM agente
    WHERE nombres LIKE CONCAT('%', p_texto, '%')
       OR apellidos LIKE CONCAT('%', p_texto, '%')
       OR documento_identidad LIKE CONCAT('%', p_texto, '%')
       OR correo LIKE CONCAT('%', p_texto, '%')
       OR especializacion LIKE CONCAT('%', p_texto, '%')
    ORDER BY apellidos, nombres;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarClientes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarClientes`(
    IN p_texto VARCHAR(150)
)
BEGIN
    SELECT
        c.codigo_cliente, c.nombres, c.telefono, c.correo,
        c.presupuesto_aproximado, c.zona_interes, c.tipo_propiedad_buscada,
        c.caracteristicas_deseadas, c.urgencia_busqueda, c.origen_contacto,
        c.codigo_empleado,
        COALESCE(CONCAT(a.nombres, ' ', a.apellidos), 'Sin Asignar') AS agente_responsable
    FROM cliente c
    LEFT JOIN agente a ON c.codigo_empleado = a.codigo_empleado
    WHERE c.nombres LIKE CONCAT('%', p_texto, '%')
       OR c.telefono LIKE CONCAT('%', p_texto, '%')
       OR c.correo LIKE CONCAT('%', p_texto, '%')
       OR c.zona_interes LIKE CONCAT('%', p_texto, '%')
       OR c.tipo_propiedad_buscada LIKE CONCAT('%', p_texto, '%')
    ORDER BY c.nombres;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarPropiedades` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarPropiedades`(
    IN p_texto VARCHAR(150)
)
BEGIN
    SELECT
        p.codigo_propiedad, p.tipo, p.subtipo, p.direccion_completa,
        p.latitud, p.longitud, p.superficie_terreno, p.superficie_construida,
        p.anio_construccion, p.habitaciones, p.banos,
        p.caracteristicas_destacadas, p.estado_conservacion, p.situacion_legal,
        p.disponibilidad, p.precio_solicitado, p.comision_aplicable, p.foto,
        p.codigo_propietario,
        pr.nombres_razon_social AS propietario
    FROM propiedad p
    INNER JOIN propietario pr ON p.codigo_propietario = pr.codigo_propietario
    WHERE p.direccion_completa LIKE CONCAT('%', p_texto, '%')
       OR p.tipo LIKE CONCAT('%', p_texto, '%')
       OR p.subtipo LIKE CONCAT('%', p_texto, '%')
       OR p.caracteristicas_destacadas LIKE CONCAT('%', p_texto, '%')
       OR pr.nombres_razon_social LIKE CONCAT('%', p_texto, '%')
    ORDER BY p.codigo_propiedad;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_EliminarAgente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EliminarAgente`(
    IN p_codigo_empleado INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM agente WHERE codigo_empleado = p_codigo_empleado) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El agente que intenta eliminar no existe.';
    END IF;

    DELETE FROM agente WHERE codigo_empleado = p_codigo_empleado;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_EliminarCliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EliminarCliente`(
    IN p_codigo_cliente INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM cliente WHERE codigo_cliente = p_codigo_cliente) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El cliente que intenta eliminar no existe.';
    END IF;

    DELETE FROM cliente WHERE codigo_cliente = p_codigo_cliente;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_EliminarPropiedad` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EliminarPropiedad`(
    IN p_codigo_propiedad INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM propiedad WHERE codigo_propiedad = p_codigo_propiedad) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La propiedad que intenta eliminar no existe.';
    END IF;

    DELETE FROM propiedad WHERE codigo_propiedad = p_codigo_propiedad;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_InsertarAgente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_InsertarAgente`(
    IN  p_nombres VARCHAR(100),
    IN  p_apellidos VARCHAR(100),
    IN  p_documento VARCHAR(30),
    IN  p_fecha_nacimiento DATE,
    IN  p_direccion VARCHAR(250),
    IN  p_telefono VARCHAR(30),
    IN  p_correo VARCHAR(150),
    IN  p_licencia VARCHAR(50),
    IN  p_especializacion VARCHAR(150),
    IN  p_comision DECIMAL(10,2),
    IN  p_evaluacion DECIMAL(5,2),
    OUT p_codigo_empleado INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF EXISTS (SELECT 1 FROM agente WHERE documento_identidad = p_documento) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Ya existe un agente con ese documento de identidad.';
    END IF;

    INSERT INTO agente (
        nombres, apellidos, documento_identidad, fecha_nacimiento, direccion,
        telefono, correo, licencia_profesional, especializacion,
        comision_pactada, evaluacion_desempeno
    ) VALUES (
        p_nombres, p_apellidos, p_documento, p_fecha_nacimiento, p_direccion,
        p_telefono, p_correo, p_licencia, p_especializacion,
        p_comision, p_evaluacion
    );

    SET p_codigo_empleado = LAST_INSERT_ID();

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_InsertarCliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_InsertarCliente`(
    IN  p_nombres VARCHAR(150),
    IN  p_telefono VARCHAR(30),
    IN  p_correo VARCHAR(150),
    IN  p_presupuesto DECIMAL(15,2),
    IN  p_zona_interes VARCHAR(150),
    IN  p_tipo_propiedad_buscada VARCHAR(100),
    IN  p_caracteristicas TEXT,
    IN  p_urgencia VARCHAR(50),
    IN  p_origen VARCHAR(100),
    IN  p_codigo_empleado INT,
    OUT p_codigo_cliente INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF p_codigo_empleado IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM agente WHERE codigo_empleado = p_codigo_empleado) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El agente indicado no existe.';
    END IF;

    INSERT INTO cliente (
        nombres, telefono, correo, presupuesto_aproximado, zona_interes,
        tipo_propiedad_buscada, caracteristicas_deseadas, urgencia_busqueda,
        origen_contacto, codigo_empleado
    ) VALUES (
        p_nombres, p_telefono, p_correo, p_presupuesto, p_zona_interes,
        p_tipo_propiedad_buscada, p_caracteristicas, p_urgencia,
        p_origen, p_codigo_empleado
    );

    SET p_codigo_cliente = LAST_INSERT_ID();

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_InsertarPropiedad` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_InsertarPropiedad`(
    IN  p_tipo VARCHAR(20),
    IN  p_subtipo VARCHAR(20),
    IN  p_direccion VARCHAR(300),
    IN  p_latitud DECIMAL(10,8),
    IN  p_longitud DECIMAL(11,8),
    IN  p_superficie_terreno DECIMAL(12,2),
    IN  p_superficie_construida DECIMAL(12,2),
    IN  p_anio_construccion INT,
    IN  p_habitaciones INT,
    IN  p_banos INT,
    IN  p_caracteristicas TEXT,
    IN  p_estado_conservacion VARCHAR(100),
    IN  p_situacion_legal VARCHAR(150),
    IN  p_disponibilidad VARCHAR(20),
    IN  p_precio DECIMAL(15,2),
    IN  p_comision DECIMAL(10,2),
    IN  p_foto VARCHAR(300),
    IN  p_codigo_propietario INT,
    OUT p_codigo_propiedad INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF NOT EXISTS (SELECT 1 FROM propietario WHERE codigo_propietario = p_codigo_propietario) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El propietario indicado no existe.';
    END IF;

    INSERT INTO propiedad (
        tipo, subtipo, direccion_completa, latitud, longitud,
        superficie_terreno, superficie_construida, anio_construccion,
        habitaciones, banos, caracteristicas_destacadas, estado_conservacion,
        situacion_legal, disponibilidad, precio_solicitado, comision_aplicable,
        foto, codigo_propietario
    ) VALUES (
        p_tipo, p_subtipo, p_direccion, p_latitud, p_longitud,
        p_superficie_terreno, p_superficie_construida, p_anio_construccion,
        p_habitaciones, p_banos, p_caracteristicas, p_estado_conservacion,
        p_situacion_legal, p_disponibilidad, p_precio, p_comision,
        p_foto, p_codigo_propietario
    );

    SET p_codigo_propiedad = LAST_INSERT_ID();

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarAgentes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarAgentes`()
BEGIN
    SELECT
        codigo_empleado, nombres, apellidos, documento_identidad,
        fecha_nacimiento, direccion, telefono, correo, licencia_profesional,
        especializacion, comision_pactada, evaluacion_desempeno
    FROM agente
    ORDER BY apellidos, nombres;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarCatalogoAgentes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarCatalogoAgentes`()
BEGIN
    SELECT codigo_empleado AS codigo,
           CONCAT(nombres, ' ', apellidos) AS nombre
    FROM agente
    ORDER BY apellidos, nombres;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarCatalogoClientes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarCatalogoClientes`()
BEGIN
    SELECT codigo_cliente AS codigo,
           nombres AS nombre
    FROM cliente
    ORDER BY nombres;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarCatalogoPropietarios` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarCatalogoPropietarios`()
BEGIN
    SELECT codigo_propietario AS codigo,
           nombres_razon_social AS nombre
    FROM propietario
    ORDER BY nombres_razon_social;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarClientes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarClientes`()
BEGIN
    SELECT
        c.codigo_cliente, c.nombres, c.telefono, c.correo,
        c.presupuesto_aproximado, c.zona_interes, c.tipo_propiedad_buscada,
        c.caracteristicas_deseadas, c.urgencia_busqueda, c.origen_contacto,
        c.codigo_empleado,
        COALESCE(CONCAT(a.nombres, ' ', a.apellidos), 'Sin Asignar') AS agente_responsable
    FROM cliente c
    LEFT JOIN agente a ON c.codigo_empleado = a.codigo_empleado
    ORDER BY c.nombres;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarPropiedades` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarPropiedades`()
BEGIN
    SELECT
        p.codigo_propiedad, p.tipo, p.subtipo, p.direccion_completa,
        p.latitud, p.longitud, p.superficie_terreno, p.superficie_construida,
        p.anio_construccion, p.habitaciones, p.banos,
        p.caracteristicas_destacadas, p.estado_conservacion, p.situacion_legal,
        p.disponibilidad, p.precio_solicitado, p.comision_aplicable, p.foto,
        p.codigo_propietario,
        pr.nombres_razon_social AS propietario
    FROM propiedad p
    INNER JOIN propietario pr ON p.codigo_propietario = pr.codigo_propietario
    ORDER BY p.codigo_propiedad;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ObtenerAgente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ObtenerAgente`(
    IN p_codigo_empleado INT
)
BEGIN
    SELECT
        codigo_empleado, nombres, apellidos, documento_identidad,
        fecha_nacimiento, direccion, telefono, correo, licencia_profesional,
        especializacion, comision_pactada, evaluacion_desempeno
    FROM agente
    WHERE codigo_empleado = p_codigo_empleado;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ObtenerCliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ObtenerCliente`(
    IN p_codigo_cliente INT
)
BEGIN
    SELECT
        c.codigo_cliente, c.nombres, c.telefono, c.correo,
        c.presupuesto_aproximado, c.zona_interes, c.tipo_propiedad_buscada,
        c.caracteristicas_deseadas, c.urgencia_busqueda, c.origen_contacto,
        c.codigo_empleado,
        COALESCE(CONCAT(a.nombres, ' ', a.apellidos), 'Sin Asignar') AS agente_responsable
    FROM cliente c
    LEFT JOIN agente a ON c.codigo_empleado = a.codigo_empleado
    WHERE c.codigo_cliente = p_codigo_cliente;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ObtenerPropiedad` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ObtenerPropiedad`(
    IN p_codigo_propiedad INT
)
BEGIN
    SELECT
        p.codigo_propiedad, p.tipo, p.subtipo, p.direccion_completa,
        p.latitud, p.longitud, p.superficie_terreno, p.superficie_construida,
        p.anio_construccion, p.habitaciones, p.banos,
        p.caracteristicas_destacadas, p.estado_conservacion, p.situacion_legal,
        p.disponibilidad, p.precio_solicitado, p.comision_aplicable, p.foto,
        p.codigo_propietario,
        pr.nombres_razon_social AS propietario
    FROM propiedad p
    INNER JOIN propietario pr ON p.codigo_propietario = pr.codigo_propietario
    WHERE p.codigo_propiedad = p_codigo_propiedad;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 21:08:10
