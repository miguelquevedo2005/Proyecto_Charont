-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: eval_charont_v3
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
-- Table structure for table `acudiente`
--

DROP TABLE IF EXISTS `acudiente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acudiente` (
  `id_acudiente` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `tipo_documento` varchar(15) NOT NULL,
  `numero_documento` varchar(30) NOT NULL,
  `telefono_contacto` varchar(20) DEFAULT NULL,
  `correo_electronico` varchar(150) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id_acudiente`),
  UNIQUE KEY `tipo_documento` (`tipo_documento`,`numero_documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acudiente`
--

LOCK TABLES `acudiente` WRITE;
/*!40000 ALTER TABLE `acudiente` DISABLE KEYS */;
/*!40000 ALTER TABLE `acudiente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `administrador_sistema`
--

DROP TABLE IF EXISTS `administrador_sistema`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `administrador_sistema` (
  `id_administrador` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `fecha_creacion` datetime NOT NULL,
  `nivel_acceso` varchar(20) NOT NULL DEFAULT 'TOTAL',
  PRIMARY KEY (`id_administrador`),
  UNIQUE KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `fk_administrador_sistema_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `administrador_sistema`
--

LOCK TABLES `administrador_sistema` WRITE;
/*!40000 ALTER TABLE `administrador_sistema` DISABLE KEYS */;
/*!40000 ALTER TABLE `administrador_sistema` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `autorizacion_sensible`
--

DROP TABLE IF EXISTS `autorizacion_sensible`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autorizacion_sensible` (
  `id_autorizacion_sensible` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `tipo_dato` varchar(30) NOT NULL,
  `autorizado` tinyint(1) NOT NULL DEFAULT '0',
  `fecha_autorizacion` datetime DEFAULT NULL,
  `version_politica` varchar(20) DEFAULT NULL,
  `observaciones` text,
  PRIMARY KEY (`id_autorizacion_sensible`),
  UNIQUE KEY `id_usuario` (`id_usuario`,`tipo_dato`),
  CONSTRAINT `fk_autorizacion_sensible_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autorizacion_sensible`
--

LOCK TABLES `autorizacion_sensible` WRITE;
/*!40000 ALTER TABLE `autorizacion_sensible` DISABLE KEYS */;
/*!40000 ALTER TABLE `autorizacion_sensible` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `autorizacion_tratamiento`
--

DROP TABLE IF EXISTS `autorizacion_tratamiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autorizacion_tratamiento` (
  `id_autorizacion` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `fecha_autorizacion` datetime NOT NULL,
  `version_politica` varchar(20) NOT NULL,
  `otorgada_por` varchar(20) NOT NULL,
  `id_acudiente` int DEFAULT NULL,
  `constancia_escucha_menor` tinyint(1) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'VIGENTE',
  `fecha_revocatoria` datetime DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id_autorizacion`),
  KEY `fk_autorizacion_tratamiento_id_usuario` (`id_usuario`),
  KEY `fk_autorizacion_tratamiento_id_acudiente` (`id_acudiente`),
  CONSTRAINT `fk_autorizacion_tratamiento_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `acudiente` (`id_acudiente`),
  CONSTRAINT `fk_autorizacion_tratamiento_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autorizacion_tratamiento`
--

LOCK TABLES `autorizacion_tratamiento` WRITE;
/*!40000 ALTER TABLE `autorizacion_tratamiento` DISABLE KEYS */;
/*!40000 ALTER TABLE `autorizacion_tratamiento` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_validar_revocatoria_autorizacion` BEFORE UPDATE ON `autorizacion_tratamiento` FOR EACH ROW BEGIN
  IF NEW.fecha_revocatoria IS NOT NULL AND NEW.fecha_revocatoria < NEW.fecha_autorizacion THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'La fecha de revocatoria no puede ser anterior a la fecha de autorización';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `detalle_cupo`
--

DROP TABLE IF EXISTS `detalle_cupo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_cupo` (
  `id_detalle_cupo` int NOT NULL AUTO_INCREMENT,
  `id_programa_periodo` int NOT NULL,
  `grado` varchar(20) NOT NULL,
  `jornada` varchar(20) NOT NULL,
  `cupos_totales` int NOT NULL DEFAULT '0',
  `cupos_disponibles` int NOT NULL DEFAULT '0',
  `version` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_detalle_cupo`),
  UNIQUE KEY `id_programa_periodo` (`id_programa_periodo`,`grado`,`jornada`),
  CONSTRAINT `fk_detalle_cupo_id_programa_periodo` FOREIGN KEY (`id_programa_periodo`) REFERENCES `programa_periodo` (`id_programa_periodo`),
  CONSTRAINT `chk_detalle_cupo` CHECK (((`cupos_totales` >= 0) and (`cupos_disponibles` >= 0) and (`cupos_disponibles` <= `cupos_totales`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_cupo`
--

LOCK TABLES `detalle_cupo` WRITE;
/*!40000 ALTER TABLE `detalle_cupo` DISABLE KEYS */;
/*!40000 ALTER TABLE `detalle_cupo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documentacion_institucion`
--

DROP TABLE IF EXISTS `documentacion_institucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documentacion_institucion` (
  `id_documentacion_institucion` int NOT NULL AUTO_INCREMENT,
  `id_institucion` int NOT NULL,
  `id_documento` int NOT NULL,
  `tipo_documento` varchar(30) NOT NULL,
  `descripcion` text,
  `fecha_validacion` datetime DEFAULT NULL,
  `id_usuario_validador` int DEFAULT NULL,
  `estado_validacion` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `observaciones` text,
  PRIMARY KEY (`id_documentacion_institucion`),
  KEY `fk_documentacion_institucion_id_institucion` (`id_institucion`),
  KEY `fk_documentacion_institucion_id_documento` (`id_documento`),
  KEY `fk_documentacion_institucion_id_usuario_validador` (`id_usuario_validador`),
  CONSTRAINT `fk_documentacion_institucion_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `documento` (`id_documento`),
  CONSTRAINT `fk_documentacion_institucion_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `institucion` (`id_institucion`),
  CONSTRAINT `fk_documentacion_institucion_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documentacion_institucion`
--

LOCK TABLES `documentacion_institucion` WRITE;
/*!40000 ALTER TABLE `documentacion_institucion` DISABLE KEYS */;
/*!40000 ALTER TABLE `documentacion_institucion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documento`
--

DROP TABLE IF EXISTS `documento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento` (
  `id_documento` int NOT NULL AUTO_INCREMENT,
  `id_usuario_carga` int NOT NULL,
  `tipo_documento` varchar(30) NOT NULL,
  `origen_carga` varchar(20) NOT NULL DEFAULT 'ESTUDIANTE',
  `nombre_original` varchar(150) NOT NULL,
  `nombre_almacenamiento` varchar(150) NOT NULL,
  `ruta_url` varchar(255) NOT NULL,
  `tipo_mime` varchar(50) NOT NULL,
  `peso_bytes` int NOT NULL,
  `hash_doc` varchar(64) NOT NULL,
  `fecha_carga` datetime NOT NULL,
  `confianza_ocr` decimal(5,2) DEFAULT NULL,
  `resolucion_dpi` int DEFAULT NULL,
  `resolucion_min_lado` int DEFAULT NULL,
  `estado_validacion` varchar(30) NOT NULL DEFAULT 'PENDIENTE_REVISION_MANUAL',
  `resultado_antimalware` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `datos_extraidos_ocr` text,
  `coincide_con_perfil` tinyint(1) DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `fecha_validacion` datetime DEFAULT NULL,
  `id_usuario_validador` int DEFAULT NULL,
  `motivo_rechazo` text,
  PRIMARY KEY (`id_documento`),
  UNIQUE KEY `nombre_almacenamiento` (`nombre_almacenamiento`),
  UNIQUE KEY `hash_doc` (`hash_doc`),
  KEY `fk_documento_id_usuario_carga` (`id_usuario_carga`),
  KEY `fk_documento_id_usuario_validador` (`id_usuario_validador`),
  CONSTRAINT `fk_documento_id_usuario_carga` FOREIGN KEY (`id_usuario_carga`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `fk_documento_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `chk_documento` CHECK (((`peso_bytes` <= 10485760) and (`confianza_ocr` between 0 and 100)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documento`
--

LOCK TABLES `documento` WRITE;
/*!40000 ALTER TABLE `documento` DISABLE KEYS */;
/*!40000 ALTER TABLE `documento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documento_acudiente`
--

DROP TABLE IF EXISTS `documento_acudiente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento_acudiente` (
  `id_documento_acudiente` int NOT NULL AUTO_INCREMENT,
  `id_documento` int NOT NULL,
  `id_acudiente` int NOT NULL,
  `fecha_asociacion` datetime NOT NULL,
  `estado_revision` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `id_usuario_validador` int DEFAULT NULL,
  `fecha_revision` datetime DEFAULT NULL,
  `motivo_rechazo` text,
  PRIMARY KEY (`id_documento_acudiente`),
  UNIQUE KEY `id_documento` (`id_documento`,`id_acudiente`),
  KEY `fk_documento_acudiente_id_acudiente` (`id_acudiente`),
  KEY `fk_documento_acudiente_id_usuario_validador` (`id_usuario_validador`),
  CONSTRAINT `fk_documento_acudiente_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `acudiente` (`id_acudiente`),
  CONSTRAINT `fk_documento_acudiente_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `documento` (`id_documento`),
  CONSTRAINT `fk_documento_acudiente_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documento_acudiente`
--

LOCK TABLES `documento_acudiente` WRITE;
/*!40000 ALTER TABLE `documento_acudiente` DISABLE KEYS */;
/*!40000 ALTER TABLE `documento_acudiente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documento_inscripcion`
--

DROP TABLE IF EXISTS `documento_inscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento_inscripcion` (
  `id_documento_inscripcion` int NOT NULL AUTO_INCREMENT,
  `id_documento` int NOT NULL,
  `id_inscripcion` int NOT NULL,
  `fecha_asociacion` datetime NOT NULL,
  `estado_revision` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `id_usuario_validador` int DEFAULT NULL,
  `fecha_revision` datetime DEFAULT NULL,
  `motivo_rechazo` text,
  PRIMARY KEY (`id_documento_inscripcion`),
  UNIQUE KEY `id_documento` (`id_documento`,`id_inscripcion`),
  KEY `fk_documento_inscripcion_id_inscripcion` (`id_inscripcion`),
  KEY `fk_documento_inscripcion_id_usuario_validador` (`id_usuario_validador`),
  CONSTRAINT `fk_documento_inscripcion_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `documento` (`id_documento`),
  CONSTRAINT `fk_documento_inscripcion_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `inscripcion` (`id_inscripcion`),
  CONSTRAINT `fk_documento_inscripcion_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documento_inscripcion`
--

LOCK TABLES `documento_inscripcion` WRITE;
/*!40000 ALTER TABLE `documento_inscripcion` DISABLE KEYS */;
/*!40000 ALTER TABLE `documento_inscripcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documento_usuario`
--

DROP TABLE IF EXISTS `documento_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento_usuario` (
  `id_documento_usuario` int NOT NULL AUTO_INCREMENT,
  `id_documento` int NOT NULL,
  `id_usuario` int NOT NULL,
  `fecha_asociacion` datetime NOT NULL,
  `estado_revision` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `id_usuario_validador` int DEFAULT NULL,
  `fecha_revision` datetime DEFAULT NULL,
  `motivo_rechazo` text,
  PRIMARY KEY (`id_documento_usuario`),
  UNIQUE KEY `id_documento` (`id_documento`,`id_usuario`),
  KEY `fk_documento_usuario_id_usuario` (`id_usuario`),
  KEY `fk_documento_usuario_id_usuario_validador` (`id_usuario_validador`),
  CONSTRAINT `fk_documento_usuario_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `documento` (`id_documento`),
  CONSTRAINT `fk_documento_usuario_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `fk_documento_usuario_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documento_usuario`
--

LOCK TABLES `documento_usuario` WRITE;
/*!40000 ALTER TABLE `documento_usuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `documento_usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estudiante`
--

DROP TABLE IF EXISTS `estudiante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estudiante` (
  `id_estudiante` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `genero` varchar(20) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo_contacto` varchar(150) DEFAULT NULL,
  `fecha_actualizacion` datetime DEFAULT NULL,
  PRIMARY KEY (`id_estudiante`),
  UNIQUE KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `fk_estudiante_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estudiante`
--

LOCK TABLES `estudiante` WRITE;
/*!40000 ALTER TABLE `estudiante` DISABLE KEYS */;
/*!40000 ALTER TABLE `estudiante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estudiante_institucion`
--

DROP TABLE IF EXISTS `estudiante_institucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estudiante_institucion` (
  `id_estudiante_institucion` int NOT NULL AUTO_INCREMENT,
  `id_estudiante` int NOT NULL,
  `id_institucion` int NOT NULL,
  `id_inscripcion` int DEFAULT NULL,
  `estado_estudiante` varchar(20) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `motivo` text,
  `id_usuario_gestor` int DEFAULT NULL,
  PRIMARY KEY (`id_estudiante_institucion`),
  UNIQUE KEY `id_estudiante` (`id_estudiante`,`id_institucion`,`fecha_inicio`),
  KEY `fk_estudiante_institucion_id_institucion` (`id_institucion`),
  KEY `fk_estudiante_institucion_id_inscripcion` (`id_inscripcion`),
  KEY `fk_estudiante_institucion_id_usuario_gestor` (`id_usuario_gestor`),
  CONSTRAINT `fk_estudiante_institucion_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id_estudiante`),
  CONSTRAINT `fk_estudiante_institucion_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `inscripcion` (`id_inscripcion`),
  CONSTRAINT `fk_estudiante_institucion_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `institucion` (`id_institucion`),
  CONSTRAINT `fk_estudiante_institucion_id_usuario_gestor` FOREIGN KEY (`id_usuario_gestor`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `chk_estudiante_institucion` CHECK ((`estado_estudiante` in (_utf8mb4'ACEPTADO',_utf8mb4'MATRICULADO',_utf8mb4'INACTIVO',_utf8mb4'RETIRADO',_utf8mb4'TRASLADADO')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estudiante_institucion`
--

LOCK TABLES `estudiante_institucion` WRITE;
/*!40000 ALTER TABLE `estudiante_institucion` DISABLE KEYS */;
/*!40000 ALTER TABLE `estudiante_institucion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gestor_academico`
--

DROP TABLE IF EXISTS `gestor_academico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gestor_academico` (
  `id_gestor` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_institucion` int NOT NULL,
  `fecha_creacion` datetime NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'ACTIVO',
  PRIMARY KEY (`id_gestor`),
  UNIQUE KEY `id_usuario` (`id_usuario`),
  KEY `fk_gestor_academico_id_institucion` (`id_institucion`),
  CONSTRAINT `fk_gestor_academico_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `institucion` (`id_institucion`),
  CONSTRAINT `fk_gestor_academico_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gestor_academico`
--

LOCK TABLES `gestor_academico` WRITE;
/*!40000 ALTER TABLE `gestor_academico` DISABLE KEYS */;
/*!40000 ALTER TABLE `gestor_academico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historial_estado`
--

DROP TABLE IF EXISTS `historial_estado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial_estado` (
  `id_historial_estado` int NOT NULL AUTO_INCREMENT,
  `id_inscripcion` int NOT NULL,
  `id_usuario` int DEFAULT NULL,
  `tipo_actor` varchar(20) NOT NULL,
  `estado_anterior` varchar(20) NOT NULL,
  `estado_nuevo` varchar(20) NOT NULL,
  `fecha_cambio` datetime NOT NULL,
  `motivo` text,
  `observaciones_internas` text,
  PRIMARY KEY (`id_historial_estado`),
  KEY `fk_historial_estado_id_inscripcion` (`id_inscripcion`),
  KEY `fk_historial_estado_id_usuario` (`id_usuario`),
  CONSTRAINT `fk_historial_estado_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `inscripcion` (`id_inscripcion`),
  CONSTRAINT `fk_historial_estado_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_estado`
--

LOCK TABLES `historial_estado` WRITE;
/*!40000 ALTER TABLE `historial_estado` DISABLE KEYS */;
/*!40000 ALTER TABLE `historial_estado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidente_seguridad`
--

DROP TABLE IF EXISTS `incidente_seguridad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidente_seguridad` (
  `id_incidente` int NOT NULL AUTO_INCREMENT,
  `fecha_deteccion` datetime NOT NULL,
  `alcance` text NOT NULL,
  `acciones_tomadas` text NOT NULL,
  `fecha_limite_sic` datetime NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'ABIERTO',
  `id_usuario_admin` int DEFAULT NULL,
  PRIMARY KEY (`id_incidente`),
  KEY `fk_incidente_seguridad_id_usuario_admin` (`id_usuario_admin`),
  CONSTRAINT `fk_incidente_seguridad_id_usuario_admin` FOREIGN KEY (`id_usuario_admin`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidente_seguridad`
--

LOCK TABLES `incidente_seguridad` WRITE;
/*!40000 ALTER TABLE `incidente_seguridad` DISABLE KEYS */;
/*!40000 ALTER TABLE `incidente_seguridad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscripcion`
--

DROP TABLE IF EXISTS `inscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscripcion` (
  `id_inscripcion` int NOT NULL AUTO_INCREMENT,
  `id_estudiante` int NOT NULL,
  `id_programa_periodo` int NOT NULL,
  `id_detalle_cupo` int NOT NULL,
  `numero_radicado` varchar(30) NOT NULL,
  `estado_inscripcion` varchar(20) NOT NULL DEFAULT 'BORRADOR',
  `clave_activa` tinyint GENERATED ALWAYS AS ((case when (`estado_inscripcion` in (_utf8mb4'RADICADA',_utf8mb4'EN_REVISION',_utf8mb4'PRESELECCIONADA',_utf8mb4'ACEPTADA',_utf8mb4'SUSPENDIDA')) then 1 else NULL end)) STORED,
  `fecha_solicitud` datetime NOT NULL,
  `fecha_radicacion` datetime DEFAULT NULL,
  `fecha_ultimo_cambio` datetime NOT NULL,
  `motivo_estado` text,
  `observaciones_internas` text,
  `prioridad_continuidad` tinyint(1) NOT NULL DEFAULT '0',
  `origen_radicacion` varchar(20) NOT NULL DEFAULT 'EN_LINEA',
  `fecha_confirmacion_offline` datetime DEFAULT NULL,
  `id_usuario_actualiza` int DEFAULT NULL,
  PRIMARY KEY (`id_inscripcion`),
  UNIQUE KEY `numero_radicado` (`numero_radicado`),
  UNIQUE KEY `id_estudiante` (`id_estudiante`,`id_programa_periodo`,`clave_activa`),
  KEY `fk_inscripcion_id_programa_periodo` (`id_programa_periodo`),
  KEY `fk_inscripcion_id_detalle_cupo` (`id_detalle_cupo`),
  KEY `fk_inscripcion_id_usuario_actualiza` (`id_usuario_actualiza`),
  CONSTRAINT `fk_inscripcion_id_detalle_cupo` FOREIGN KEY (`id_detalle_cupo`) REFERENCES `detalle_cupo` (`id_detalle_cupo`),
  CONSTRAINT `fk_inscripcion_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id_estudiante`),
  CONSTRAINT `fk_inscripcion_id_programa_periodo` FOREIGN KEY (`id_programa_periodo`) REFERENCES `programa_periodo` (`id_programa_periodo`),
  CONSTRAINT `fk_inscripcion_id_usuario_actualiza` FOREIGN KEY (`id_usuario_actualiza`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `chk_inscripcion` CHECK (((`estado_inscripcion` in (_utf8mb4'BORRADOR',_utf8mb4'RADICADA',_utf8mb4'EN_REVISION',_utf8mb4'PRESELECCIONADA',_utf8mb4'ACEPTADA',_utf8mb4'RECHAZADA',_utf8mb4'RETIRADA',_utf8mb4'SUSPENDIDA')) and ((`estado_inscripcion` not in (_utf8mb4'RECHAZADA',_utf8mb4'RETIRADA',_utf8mb4'SUSPENDIDA')) or (`motivo_estado` is not null))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscripcion`
--

LOCK TABLES `inscripcion` WRITE;
/*!40000 ALTER TABLE `inscripcion` DISABLE KEYS */;
/*!40000 ALTER TABLE `inscripcion` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_actualizar_cupos_inscripcion` AFTER INSERT ON `inscripcion` FOR EACH ROW BEGIN
  UPDATE Detalle_Cupo
     SET cupos_disponibles = cupos_disponibles - 1
   WHERE id_detalle_cupo = NEW.id_detalle_cupo;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_historial_inscripcion_estado` AFTER UPDATE ON `inscripcion` FOR EACH ROW BEGIN
  -- Solo registrar si el estado realmente cambió
  IF NEW.estado_inscripcion <> OLD.estado_inscripcion THEN
    INSERT INTO Historial_Estado (id_inscripcion, id_usuario, tipo_actor, estado_anterior, estado_nuevo, fecha_cambio, motivo)
    VALUES (
      NEW.id_inscripcion,
      COALESCE(NEW.id_usuario_actualiza, OLD.id_usuario_actualiza),
      'Sistema',
      OLD.estado_inscripcion,
      NEW.estado_inscripcion,
      NOW(),
      CONCAT('Cambio de estado de ', OLD.estado_inscripcion, ' a ', NEW.estado_inscripcion)
    );
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `institucion`
--

DROP TABLE IF EXISTS `institucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `institucion` (
  `id_institucion` int NOT NULL AUTO_INCREMENT,
  `nombre_institucion` varchar(150) NOT NULL,
  `NIT` varchar(20) NOT NULL,
  `codigo_dane` varchar(20) DEFAULT NULL,
  `tipo_institucion` varchar(20) NOT NULL,
  `direccion_sede` varchar(150) DEFAULT NULL,
  `municipio` varchar(100) NOT NULL,
  `telefono_institucion` varchar(20) DEFAULT NULL,
  `email_institucion` varchar(150) DEFAULT NULL,
  `estado_institucion` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `fecha_registro` datetime NOT NULL,
  `fecha_activacion` datetime DEFAULT NULL,
  `id_usuario_verificador` int DEFAULT NULL,
  `fecha_verificacion` datetime DEFAULT NULL,
  `nombre_representante_legal` varchar(150) NOT NULL,
  `tipo_documento_representante` varchar(15) NOT NULL,
  `numero_documento_representante` varchar(30) NOT NULL,
  `correo_representante` varchar(150) DEFAULT NULL,
  `fecha_aceptacion_terminos` datetime DEFAULT NULL,
  `version_terminos` varchar(20) DEFAULT NULL,
  `observaciones` text,
  PRIMARY KEY (`id_institucion`),
  UNIQUE KEY `NIT` (`NIT`),
  KEY `fk_institucion_id_usuario_verificador` (`id_usuario_verificador`),
  CONSTRAINT `fk_institucion_id_usuario_verificador` FOREIGN KEY (`id_usuario_verificador`) REFERENCES `usuario` (`id_usuario`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `institucion`
--

LOCK TABLES `institucion` WRITE;
/*!40000 ALTER TABLE `institucion` DISABLE KEYS */;
/*!40000 ALTER TABLE `institucion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `integracion_erp`
--

DROP TABLE IF EXISTS `integracion_erp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `integracion_erp` (
  `id_integracion_erp` int NOT NULL AUTO_INCREMENT,
  `id_institucion` int NOT NULL,
  `url_api` varchar(255) NOT NULL,
  `token_hash` varchar(255) NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'INACTIVA',
  `fecha_configuracion` datetime NOT NULL,
  `id_usuario_configura` int NOT NULL,
  PRIMARY KEY (`id_integracion_erp`),
  UNIQUE KEY `id_institucion` (`id_institucion`),
  KEY `fk_integracion_erp_id_usuario_configura` (`id_usuario_configura`),
  CONSTRAINT `fk_integracion_erp_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `institucion` (`id_institucion`),
  CONSTRAINT `fk_integracion_erp_id_usuario_configura` FOREIGN KEY (`id_usuario_configura`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `integracion_erp`
--

LOCK TABLES `integracion_erp` WRITE;
/*!40000 ALTER TABLE `integracion_erp` DISABLE KEYS */;
/*!40000 ALTER TABLE `integracion_erp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mapeo_simat`
--

DROP TABLE IF EXISTS `mapeo_simat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mapeo_simat` (
  `id_mapeo` int NOT NULL AUTO_INCREMENT,
  `version` varchar(20) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `mapeo_json` text NOT NULL,
  `fecha_vigencia_desde` date NOT NULL,
  `fecha_vigencia_hasta` date DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'ACTIVO',
  `id_usuario_crea` int NOT NULL,
  `fecha_creacion` datetime NOT NULL,
  PRIMARY KEY (`id_mapeo`),
  UNIQUE KEY `version` (`version`),
  KEY `fk_mapeo_simat_id_usuario_crea` (`id_usuario_crea`),
  CONSTRAINT `fk_mapeo_simat_id_usuario_crea` FOREIGN KEY (`id_usuario_crea`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mapeo_simat`
--

LOCK TABLES `mapeo_simat` WRITE;
/*!40000 ALTER TABLE `mapeo_simat` DISABLE KEYS */;
/*!40000 ALTER TABLE `mapeo_simat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notificacion`
--

DROP TABLE IF EXISTS `notificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificacion` (
  `id_notificacion` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_acudiente` int DEFAULT NULL,
  `destinatario_correo` varchar(150) NOT NULL,
  `tipo` varchar(30) NOT NULL,
  `asunto` varchar(150) NOT NULL,
  `contenido` text NOT NULL,
  `referencia` varchar(50) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `fecha_creacion` datetime NOT NULL,
  `fecha_envio` datetime DEFAULT NULL,
  `mensaje_error` text,
  PRIMARY KEY (`id_notificacion`),
  KEY `fk_notificacion_id_usuario` (`id_usuario`),
  KEY `fk_notificacion_id_acudiente` (`id_acudiente`),
  CONSTRAINT `fk_notificacion_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `acudiente` (`id_acudiente`),
  CONSTRAINT `fk_notificacion_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificacion`
--

LOCK TABLES `notificacion` WRITE;
/*!40000 ALTER TABLE `notificacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `notificacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oferta_documento_requerido`
--

DROP TABLE IF EXISTS `oferta_documento_requerido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oferta_documento_requerido` (
  `id_oferta_documento` int NOT NULL AUTO_INCREMENT,
  `id_programa_periodo` int NOT NULL,
  `tipo_documento` varchar(30) NOT NULL,
  `obligatorio` tinyint(1) NOT NULL DEFAULT '1',
  `descripcion` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_oferta_documento`),
  UNIQUE KEY `id_programa_periodo` (`id_programa_periodo`,`tipo_documento`),
  CONSTRAINT `fk_oferta_documento_requerido_id_programa_periodo` FOREIGN KEY (`id_programa_periodo`) REFERENCES `programa_periodo` (`id_programa_periodo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oferta_documento_requerido`
--

LOCK TABLES `oferta_documento_requerido` WRITE;
/*!40000 ALTER TABLE `oferta_documento_requerido` DISABLE KEYS */;
/*!40000 ALTER TABLE `oferta_documento_requerido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `otp`
--

DROP TABLE IF EXISTS `otp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `otp` (
  `id_otp` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `codigo_hash` varchar(255) NOT NULL,
  `proposito` varchar(30) NOT NULL,
  `fecha_creacion` datetime NOT NULL,
  `fecha_expiracion` datetime NOT NULL,
  `intentos` int NOT NULL DEFAULT '0',
  `usado` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_otp`),
  KEY `fk_otp_id_usuario` (`id_usuario`),
  CONSTRAINT `fk_otp_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `otp`
--

LOCK TABLES `otp` WRITE;
/*!40000 ALTER TABLE `otp` DISABLE KEYS */;
/*!40000 ALTER TABLE `otp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `periodo_inscripcion`
--

DROP TABLE IF EXISTS `periodo_inscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `periodo_inscripcion` (
  `id_periodo_inscripcion` int NOT NULL AUTO_INCREMENT,
  `id_programa_periodo` int NOT NULL,
  `fecha_inicio` datetime NOT NULL,
  `fecha_fin` datetime NOT NULL,
  `estado_periodo` varchar(20) NOT NULL DEFAULT 'PROGRAMADO',
  PRIMARY KEY (`id_periodo_inscripcion`),
  KEY `fk_periodo_inscripcion_id_programa_periodo` (`id_programa_periodo`),
  CONSTRAINT `fk_periodo_inscripcion_id_programa_periodo` FOREIGN KEY (`id_programa_periodo`) REFERENCES `programa_periodo` (`id_programa_periodo`),
  CONSTRAINT `chk_periodo_inscripcion` CHECK ((`fecha_fin` >= `fecha_inicio`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `periodo_inscripcion`
--

LOCK TABLES `periodo_inscripcion` WRITE;
/*!40000 ALTER TABLE `periodo_inscripcion` DISABLE KEYS */;
/*!40000 ALTER TABLE `periodo_inscripcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permiso`
--

DROP TABLE IF EXISTS `permiso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permiso` (
  `id_permiso` int NOT NULL,
  `nombre_permiso` varchar(50) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_permiso`),
  UNIQUE KEY `nombre_permiso` (`nombre_permiso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permiso`
--

LOCK TABLES `permiso` WRITE;
/*!40000 ALTER TABLE `permiso` DISABLE KEYS */;
/*!40000 ALTER TABLE `permiso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programa`
--

DROP TABLE IF EXISTS `programa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `programa` (
  `id_programa` int NOT NULL AUTO_INCREMENT,
  `id_institucion` int NOT NULL,
  `nombre_programa` varchar(100) NOT NULL,
  `nivel_educativo` varchar(30) NOT NULL,
  `descripcion_programa` text,
  `estado` varchar(20) NOT NULL DEFAULT 'ACTIVO',
  PRIMARY KEY (`id_programa`),
  UNIQUE KEY `id_institucion` (`id_institucion`,`nombre_programa`,`nivel_educativo`),
  CONSTRAINT `fk_programa_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `institucion` (`id_institucion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programa`
--

LOCK TABLES `programa` WRITE;
/*!40000 ALTER TABLE `programa` DISABLE KEYS */;
/*!40000 ALTER TABLE `programa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programa_periodo`
--

DROP TABLE IF EXISTS `programa_periodo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `programa_periodo` (
  `id_programa_periodo` int NOT NULL AUTO_INCREMENT,
  `id_programa` int NOT NULL,
  `id_sede` int NOT NULL,
  `anio` int NOT NULL,
  `periodo` varchar(20) NOT NULL,
  `jornada` varchar(20) NOT NULL,
  `estado_oferta` varchar(20) NOT NULL DEFAULT 'BORRADOR',
  `fecha_publicacion` datetime DEFAULT NULL,
  PRIMARY KEY (`id_programa_periodo`),
  UNIQUE KEY `id_programa` (`id_programa`,`id_sede`,`anio`,`periodo`,`jornada`),
  KEY `fk_programa_periodo_id_sede` (`id_sede`),
  CONSTRAINT `fk_programa_periodo_id_programa` FOREIGN KEY (`id_programa`) REFERENCES `programa` (`id_programa`),
  CONSTRAINT `fk_programa_periodo_id_sede` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programa_periodo`
--

LOCK TABLES `programa_periodo` WRITE;
/*!40000 ALTER TABLE `programa_periodo` DISABLE KEYS */;
/*!40000 ALTER TABLE `programa_periodo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registro_auditoria`
--

DROP TABLE IF EXISTS `registro_auditoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registro_auditoria` (
  `id_registro_auditoria` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int DEFAULT NULL,
  `tipo_actor` varchar(20) NOT NULL,
  `id_institucion` int DEFAULT NULL,
  `entidad_afectada` varchar(50) NOT NULL,
  `id_afectado` varchar(30) NOT NULL,
  `accion_ejecutada` varchar(30) NOT NULL,
  `valores_previos` text,
  `valores_nuevos` text,
  `detalle_cambio` text,
  `fecha_hora` datetime NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `dispositivo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_registro_auditoria`),
  KEY `fk_registro_auditoria_id_usuario` (`id_usuario`),
  KEY `fk_registro_auditoria_id_institucion` (`id_institucion`),
  CONSTRAINT `fk_registro_auditoria_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `institucion` (`id_institucion`),
  CONSTRAINT `fk_registro_auditoria_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registro_auditoria`
--

LOCK TABLES `registro_auditoria` WRITE;
/*!40000 ALTER TABLE `registro_auditoria` DISABLE KEYS */;
/*!40000 ALTER TABLE `registro_auditoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `relacion_acudiente`
--

DROP TABLE IF EXISTS `relacion_acudiente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `relacion_acudiente` (
  `id_relacion_acudiente` int NOT NULL AUTO_INCREMENT,
  `id_estudiante` int NOT NULL,
  `id_acudiente` int NOT NULL,
  `es_contacto_principal` tinyint(1) NOT NULL DEFAULT '0',
  `es_representante_legal` tinyint(1) NOT NULL DEFAULT '0',
  `autorizado_recoger` tinyint(1) NOT NULL DEFAULT '0',
  `estado_relacion` varchar(20) NOT NULL DEFAULT 'ACTIVA',
  `parentesco` varchar(30) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `id_documento_acreditacion` int DEFAULT NULL,
  PRIMARY KEY (`id_relacion_acudiente`),
  UNIQUE KEY `id_estudiante` (`id_estudiante`,`id_acudiente`),
  KEY `fk_relacion_acudiente_id_acudiente` (`id_acudiente`),
  KEY `fk_relacion_acudiente_id_documento_acreditacion` (`id_documento_acreditacion`),
  CONSTRAINT `fk_relacion_acudiente_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `acudiente` (`id_acudiente`),
  CONSTRAINT `fk_relacion_acudiente_id_documento_acreditacion` FOREIGN KEY (`id_documento_acreditacion`) REFERENCES `documento` (`id_documento`),
  CONSTRAINT `fk_relacion_acudiente_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id_estudiante`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `relacion_acudiente`
--

LOCK TABLES `relacion_acudiente` WRITE;
/*!40000 ALTER TABLE `relacion_acudiente` DISABLE KEYS */;
/*!40000 ALTER TABLE `relacion_acudiente` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_validar_relacion_acudiente` BEFORE INSERT ON `relacion_acudiente` FOR EACH ROW BEGIN
  IF NEW.es_contacto_principal = FALSE AND NEW.es_representante_legal = FALSE THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Relacion_Acudiente debe tener como mínimo es_contacto_principal o es_representante_legal en TRUE';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `reporte_simat`
--

DROP TABLE IF EXISTS `reporte_simat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reporte_simat` (
  `id_reporte_simat` int NOT NULL AUTO_INCREMENT,
  `id_institucion` int NOT NULL,
  `id_usuario` int NOT NULL,
  `tipo_reporte` varchar(30) NOT NULL,
  `nombre_archivo` varchar(150) DEFAULT NULL,
  `cantidad_registros` int NOT NULL DEFAULT '0',
  `resultado_validacion` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `estado` varchar(20) NOT NULL DEFAULT 'GENERADO',
  `fecha_generacion` datetime NOT NULL,
  `mensaje_error` text,
  `detalle` text,
  PRIMARY KEY (`id_reporte_simat`),
  KEY `fk_reporte_simat_id_institucion` (`id_institucion`),
  KEY `fk_reporte_simat_id_usuario` (`id_usuario`),
  CONSTRAINT `fk_reporte_simat_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `institucion` (`id_institucion`),
  CONSTRAINT `fk_reporte_simat_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reporte_simat`
--

LOCK TABLES `reporte_simat` WRITE;
/*!40000 ALTER TABLE `reporte_simat` DISABLE KEYS */;
/*!40000 ALTER TABLE `reporte_simat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `id_rol` int NOT NULL,
  `nombre_rol` varchar(50) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `nombre_rol` (`nombre_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol_permiso`
--

DROP TABLE IF EXISTS `rol_permiso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_permiso` (
  `id_rol_permiso` int NOT NULL,
  `id_rol` int NOT NULL,
  `id_permiso` int NOT NULL,
  PRIMARY KEY (`id_rol_permiso`),
  UNIQUE KEY `id_rol` (`id_rol`,`id_permiso`),
  KEY `fk_rol_permiso_id_permiso` (`id_permiso`),
  CONSTRAINT `fk_rol_permiso_id_permiso` FOREIGN KEY (`id_permiso`) REFERENCES `permiso` (`id_permiso`),
  CONSTRAINT `fk_rol_permiso_id_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_permiso`
--

LOCK TABLES `rol_permiso` WRITE;
/*!40000 ALTER TABLE `rol_permiso` DISABLE KEYS */;
/*!40000 ALTER TABLE `rol_permiso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sede`
--

DROP TABLE IF EXISTS `sede`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sede` (
  `id_sede` int NOT NULL AUTO_INCREMENT,
  `id_institucion` int NOT NULL,
  `nombre_sede` varchar(100) NOT NULL,
  `direccion` varchar(150) NOT NULL,
  `municipio` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'ACTIVA',
  PRIMARY KEY (`id_sede`),
  UNIQUE KEY `id_institucion` (`id_institucion`,`nombre_sede`),
  CONSTRAINT `fk_sede_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `institucion` (`id_institucion`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sede`
--

LOCK TABLES `sede` WRITE;
/*!40000 ALTER TABLE `sede` DISABLE KEYS */;
/*!40000 ALTER TABLE `sede` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sesion_usuario`
--

DROP TABLE IF EXISTS `sesion_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sesion_usuario` (
  `id_sesion` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `ip` varchar(45) NOT NULL,
  `dispositivo` varchar(255) DEFAULT NULL,
  `fecha_inicio` datetime NOT NULL,
  `fecha_fin` datetime DEFAULT NULL,
  `activa` tinyint(1) NOT NULL DEFAULT '1',
  `motivo_cierre` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_sesion`),
  KEY `fk_sesion_usuario_id_usuario` (`id_usuario`),
  CONSTRAINT `fk_sesion_usuario_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sesion_usuario`
--

LOCK TABLES `sesion_usuario` WRITE;
/*!40000 ALTER TABLE `sesion_usuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `sesion_usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sincronizacion_offline`
--

DROP TABLE IF EXISTS `sincronizacion_offline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sincronizacion_offline` (
  `id_sincronizacion` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_inscripcion` int DEFAULT NULL,
  `id_dispositivo` varchar(100) DEFAULT NULL,
  `estado_sincronizacion` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `marca_tiempo` datetime NOT NULL,
  `fecha_confirmacion` datetime DEFAULT NULL,
  `ultima_conexion` datetime DEFAULT NULL,
  `detalle` text,
  `detalles_conflicto` text,
  PRIMARY KEY (`id_sincronizacion`),
  KEY `fk_sincronizacion_offline_id_usuario` (`id_usuario`),
  KEY `fk_sincronizacion_offline_id_inscripcion` (`id_inscripcion`),
  CONSTRAINT `fk_sincronizacion_offline_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `inscripcion` (`id_inscripcion`),
  CONSTRAINT `fk_sincronizacion_offline_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sincronizacion_offline`
--

LOCK TABLES `sincronizacion_offline` WRITE;
/*!40000 ALTER TABLE `sincronizacion_offline` DISABLE KEYS */;
/*!40000 ALTER TABLE `sincronizacion_offline` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solicitud_documento`
--

DROP TABLE IF EXISTS `solicitud_documento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitud_documento` (
  `id_solicitud_documento` int NOT NULL AUTO_INCREMENT,
  `id_inscripcion` int NOT NULL,
  `tipo_documento` varchar(30) NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'PENDIENTE',
  `fecha_solicitud` datetime NOT NULL,
  `fecha_recepcion` datetime DEFAULT NULL,
  `id_usuario_gestor` int NOT NULL,
  `id_documento` int DEFAULT NULL,
  `observaciones` text,
  PRIMARY KEY (`id_solicitud_documento`),
  UNIQUE KEY `id_inscripcion` (`id_inscripcion`,`tipo_documento`),
  KEY `idx_solicitud_doc_gestor` (`id_usuario_gestor`),
  KEY `idx_solicitud_doc_documento` (`id_documento`),
  CONSTRAINT `fk_solicitud_documento_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `documento` (`id_documento`),
  CONSTRAINT `fk_solicitud_documento_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `inscripcion` (`id_inscripcion`),
  CONSTRAINT `fk_solicitud_documento_id_usuario_gestor` FOREIGN KEY (`id_usuario_gestor`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitud_documento`
--

LOCK TABLES `solicitud_documento` WRITE;
/*!40000 ALTER TABLE `solicitud_documento` DISABLE KEYS */;
/*!40000 ALTER TABLE `solicitud_documento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solicitud_titular`
--

DROP TABLE IF EXISTS `solicitud_titular`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitud_titular` (
  `id_solicitud` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_acudiente` int DEFAULT NULL,
  `presentado_por` varchar(20) NOT NULL,
  `tipo_solicitud` varchar(30) NOT NULL,
  `descripcion` text NOT NULL,
  `numero_seguimiento` varchar(30) NOT NULL,
  `fecha_solicitud` datetime NOT NULL,
  `fecha_limite` datetime NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'RECIBIDA',
  `respuesta` text,
  `fecha_respuesta` datetime DEFAULT NULL,
  `id_usuario_responsable` int DEFAULT NULL,
  PRIMARY KEY (`id_solicitud`),
  UNIQUE KEY `numero_seguimiento` (`numero_seguimiento`),
  KEY `fk_solicitud_titular_id_usuario` (`id_usuario`),
  KEY `fk_solicitud_titular_id_acudiente` (`id_acudiente`),
  KEY `fk_solicitud_titular_id_usuario_responsable` (`id_usuario_responsable`),
  CONSTRAINT `fk_solicitud_titular_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `acudiente` (`id_acudiente`),
  CONSTRAINT `fk_solicitud_titular_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `fk_solicitud_titular_id_usuario_responsable` FOREIGN KEY (`id_usuario_responsable`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitud_titular`
--

LOCK TABLES `solicitud_titular` WRITE;
/*!40000 ALTER TABLE `solicitud_titular` DISABLE KEYS */;
/*!40000 ALTER TABLE `solicitud_titular` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `traslado`
--

DROP TABLE IF EXISTS `traslado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `traslado` (
  `id_traslado` int NOT NULL AUTO_INCREMENT,
  `id_estudiante` int NOT NULL,
  `id_institucion_origen` int NOT NULL,
  `id_institucion_destino` int NOT NULL,
  `fecha_traslado` date NOT NULL,
  `motivo` text NOT NULL,
  `id_usuario_gestor` int DEFAULT NULL,
  PRIMARY KEY (`id_traslado`),
  KEY `fk_traslado_id_estudiante` (`id_estudiante`),
  KEY `fk_traslado_id_institucion_origen` (`id_institucion_origen`),
  KEY `fk_traslado_id_institucion_destino` (`id_institucion_destino`),
  KEY `fk_traslado_id_usuario_gestor` (`id_usuario_gestor`),
  CONSTRAINT `fk_traslado_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id_estudiante`),
  CONSTRAINT `fk_traslado_id_institucion_destino` FOREIGN KEY (`id_institucion_destino`) REFERENCES `institucion` (`id_institucion`),
  CONSTRAINT `fk_traslado_id_institucion_origen` FOREIGN KEY (`id_institucion_origen`) REFERENCES `institucion` (`id_institucion`),
  CONSTRAINT `fk_traslado_id_usuario_gestor` FOREIGN KEY (`id_usuario_gestor`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `traslado`
--

LOCK TABLES `traslado` WRITE;
/*!40000 ALTER TABLE `traslado` DISABLE KEYS */;
/*!40000 ALTER TABLE `traslado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `tipo_documento` varchar(15) NOT NULL,
  `numero_documento` varchar(30) NOT NULL,
  `correo_electronico` varchar(150) NOT NULL,
  `contrasena_hash` varchar(255) NOT NULL,
  `estado_activo` tinyint(1) NOT NULL DEFAULT '1',
  `correo_verificado` tinyint(1) NOT NULL DEFAULT '0',
  `fecha_verificacion_correo` datetime DEFAULT NULL,
  `mfa_habilitado` tinyint(1) NOT NULL DEFAULT '0',
  `mfa_metodo` varchar(20) DEFAULT NULL,
  `mfa_secreto_hash` varchar(255) DEFAULT NULL,
  `intentos_fallidos` int NOT NULL DEFAULT '0',
  `fecha_bloqueo` datetime DEFAULT NULL,
  `id_rol` int NOT NULL,
  `fecha_registro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` datetime DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `tipo_documento` (`tipo_documento`,`numero_documento`),
  KEY `fk_usuario_id_rol` (`id_rol`),
  CONSTRAINT `fk_usuario_id_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_auditar_eliminacion_usuario` BEFORE UPDATE ON `usuario` FOR EACH ROW BEGIN
  -- Si se está desactivando el usuario (estado_activo de TRUE a FALSE)
  IF OLD.estado_activo = TRUE AND NEW.estado_activo = FALSE THEN
    INSERT INTO Registro_Auditoria (id_usuario, tipo_actor, entidad_afectada, id_afectado, accion_ejecutada, valores_previos, valores_nuevos, detalle_cambio, fecha_hora, ip, dispositivo)
    VALUES (
      NEW.id_usuario,
      'Sistema',
      'USUARIO',
      NEW.id_usuario,
      'DESACTIVACION',
      CONCAT('{"estado_antiguo": ', OLD.estado_activo, '}'),
      CONCAT('{"estado_nuevo": ', NEW.estado_activo, '}'),
      'Desactivación de usuario',
      NOW(),
      NULL,
      NULL
    );
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping events for database 'eval_charont_v3'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11 13:28:46
