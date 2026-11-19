-- -------------------------------------------------------------
-- DDL Corregido v3 para Charont (generado por agente‑integral)
-- Motor: MySQL 8.0.46 | Base de pruebas: eval_charont_v3
-- -------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS `eval_charont_v3`
      DEFAULT CHARACTER SET utf8mb4
      COLLATE utf8mb4_0900_ai_ci;
USE `eval_charont_v3`;

/* ── Rol ───────────────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Rol` (
  `id_rol`               INT              NOT NULL,
  `nombre_rol`           VARCHAR(50)      NOT NULL,
  `descripcion`          VARCHAR(200)     NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE (`nombre_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Permiso ──────────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Permiso` (
  `id_permiso`           INT              NOT NULL,
  `nombre_permiso`       VARCHAR(50)      NOT NULL,
  `descripcion`          VARCHAR(200)     NULL,
  PRIMARY KEY (`id_permiso`),
  UNIQUE (`nombre_permiso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Rol_Permiso ──────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Rol_Permiso` (
  `id_rol_permiso`       INT              NOT NULL,
  `id_rol`               INT              NOT NULL,
  `id_permiso`           INT              NOT NULL,
  PRIMARY KEY (`id_rol_permiso`),
  UNIQUE (`id_rol`, `id_permiso`),
  CONSTRAINT `fk_rol_permiso_id_rol` FOREIGN KEY (`id_rol`) REFERENCES `Rol` (`id_rol`),
  CONSTRAINT `fk_rol_permiso_id_permiso` FOREIGN KEY (`id_permiso`) REFERENCES `Permiso` (`id_permiso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Usuario ──────────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Usuario` (
  `id_usuario`           INT              NOT NULL AUTO_INCREMENT,
  `nombres`              VARCHAR(100)     NOT NULL,
  `apellidos`            VARCHAR(100)     NOT NULL,
  `tipo_documento`       VARCHAR(15)      NOT NULL,
  `numero_documento`     VARCHAR(30)      NOT NULL,
  `correo_electronico`   VARCHAR(150)     NOT NULL,
  `contrasena_hash`      VARCHAR(255)     NOT NULL,
  `estado_activo`        TINYINT(1)       NOT NULL DEFAULT TRUE,
  `correo_verificado`    TINYINT(1)       NOT NULL DEFAULT FALSE,
  `fecha_verificacion_correo` DATETIME      NULL,
  `mfa_habilitado`       TINYINT(1)       NOT NULL DEFAULT FALSE,
  `mfa_metodo`           VARCHAR(20)      NULL,
  `mfa_secreto_hash`     VARCHAR(255)      NULL,
  `intentos_fallidos`    INT              NOT NULL DEFAULT '0',
  `fecha_bloqueo`        DATETIME         NULL,
  `id_rol`               INT              NOT NULL,
  `fecha_registro`       DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion`  DATETIME         NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE (`tipo_documento`, `numero_documento`),
  CONSTRAINT `fk_usuario_id_rol` FOREIGN KEY (`id_rol`) REFERENCES `Rol` (`id_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Estudiante ───────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Estudiante` (
  `id_estudiante`        INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`           INT              NOT NULL,
  `fecha_nacimiento`     DATE             NOT NULL,
  `genero`               VARCHAR(20)      NULL,
  `direccion`            VARCHAR(150)     NULL,
  `telefono`             VARCHAR(20)      NULL,
  `correo_contacto`      VARCHAR(150)     NULL,
  `fecha_actualizacion`  DATETIME         NULL,
  PRIMARY KEY (`id_estudiante`),
  UNIQUE (`id_usuario`),
  CONSTRAINT `fk_estudiante_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Gestor_Academico ─────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Gestor_Academico` (
  `id_gestor`            INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`           INT              NOT NULL,
  `id_institucion`       INT              NOT NULL,
  `fecha_creacion`       DATETIME         NOT NULL,
  `estado`               VARCHAR(20)      NOT NULL DEFAULT 'ACTIVO',
  PRIMARY KEY (`id_gestor`),
  UNIQUE (`id_usuario`),
  UNIQUE (`id_institucion`),
  CONSTRAINT `fk_gestor_academico_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`),
  CONSTRAINT `fk_gestor_academico_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Administrador_Sistema ────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Administrador_Sistema` (
  `id_administrador`     INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`           INT              NOT NULL,
  `fecha_creacion`       DATETIME         NOT NULL,
  `nivel_acceso`         VARCHAR(20)      NOT NULL DEFAULT 'TOTAL',
  PRIMARY KEY (`id_administrador`),
  UNIQUE (`id_usuario`),
  CONSTRAINT `fk_administrador_sistema_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Autorizacion_Tratamiento ─────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Autorizacion_Tratamiento` (
  `id_autorizacion`      INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`           INT              NOT NULL,
  `fecha_autorizacion`   DATETIME         NOT NULL,
  `version_politica`     VARCHAR(20)      NOT NULL,
  `otorgada_por`         VARCHAR(20)      NOT NULL,
  `id_acudiente`         INT             NULL,
  `constancia_escucha_menor` TINYINT(1)   NULL,
  `estado`               VARCHAR(20)      NOT NULL DEFAULT 'VIGENTE',
  `fecha_revocatoria`    DATETIME         NULL,
  `ip`                   VARCHAR(45)      NULL,
  PRIMARY KEY (`id_autorizacion`),
  CONSTRAINT `fk_autorizacion_tratamiento_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`),
  CONSTRAINT `fk_autorizacion_tratamiento_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `Acudiente` (`id_acudiente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Autorizacion_Sensible ────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Autorizacion_Sensible` (
  `id_autorizacion_sensible` INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`               INT              NOT NULL,
  `tipo_dato`                VARCHAR(30)      NOT NULL,
  `autorizado`               TINYINT(1)       NOT NULL DEFAULT FALSE,
  `fecha_autorizacion`       DATETIME         NULL,
  `version_politica`         VARCHAR(20)      NULL,
  `observaciones`            TEXT           NULL,
  PRIMARY KEY (`id_autorizacion_sensible`),
  UNIQUE (`id_usuario`, `tipo_dato`),
  CONSTRAINT `fk_autorizacion_sensible_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── OTP ──────────────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `OTP` (
  `id_otp`                 INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`             INT              NOT NULL,
  `codigo_hash`            VARCHAR(255)     NOT NULL,
  `proposito`              VARCHAR(30)      NOT NULL,
  `fecha_creacion`         DATETIME         NOT NULL,
  `fecha_expiracion`       DATETIME         NOT NULL,
  `intentos`               INT              NOT NULL DEFAULT '0',
  `usado`                  TINYINT(1)       NOT NULL DEFAULT FALSE,
  PRIMARY KEY (`id_otp`),
  CONSTRAINT `fk_otp_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Sesion_Usuario ───────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Sesion_Usuario` (
  `id_sesion`              INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`             INT              NOT NULL,
  `ip`                     VARCHAR(45)      NOT NULL,
  `dispositivo`            VARCHAR(255)     NULL,
  `fecha_inicio`           DATETIME         NOT NULL,
  `fecha_fin`              DATETIME         NULL,
  `activa`                 TINYINT(1)       NOT NULL DEFAULT TRUE,
  `motivo_cierre`          VARCHAR(100)     NULL,
  PRIMARY KEY (`id_sesion`),
  CONSTRAINT `fk_sesion_usuario_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Institucion ──────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Institucion` (
  `id_institucion`       INT              NOT NULL AUTO_INCREMENT,
  `nombre_institucion`   VARCHAR(150)     NOT NULL,
  `NIT`                  VARCHAR(20)      NOT NULL,
  `codigo_dane`          VARCHAR(20)      NULL,
  `tipo_institucion`     VARCHAR(20)      NOT NULL,
  `direccion_sede`       VARCHAR(150)     NULL,
  `municipio`            VARCHAR(100)     NOT NULL,
  `telefono_institucion` VARCHAR(20)      NULL,
  `email_institucion`    VARCHAR(150)     NULL,
  `estado_institucion`   VARCHAR(20)      NOT NULL DEFAULT 'PENDIENTE',
  `fecha_registro`       DATETIME         NOT NULL,
  `fecha_activacion`     DATETIME         NULL,
  `id_usuario_verificador` INT          NULL,
  `fecha_verificacion`   DATETIME         NULL,
  `nombre_representante_legal` VARCHAR(150) NOT NULL,
  `tipo_documento_representante` VARCHAR(15)  NOT NULL,
  `numero_documento_representante` VARCHAR(30)  NOT NULL,
  `correo_representante`   VARCHAR(150)     NULL,
  `fecha_aceptacion_terminos` DATETIME     NULL,
  `version_terminos`      VARCHAR(20)      NULL,
  `observaciones`        TEXT           NULL,
  PRIMARY KEY (`id_institucion`),
  UNIQUE (`NIT`),
  CONSTRAINT `fk_institucion_id_usuario_verificador` FOREIGN KEY (`id_usuario_verificador`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Sede ─────────────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Sede` (
  `id_sede`              INT              NOT NULL AUTO_INCREMENT,
  `id_institucion`       INT              NOT NULL,
  `nombre_sede`          VARCHAR(100)     NOT NULL,
  `direccion`            VARCHAR(150)     NOT NULL,
  `municipio`            VARCHAR(100)     NOT NULL,
  `telefono`             VARCHAR(20)      NULL,
  `estado`               VARCHAR(20)      NOT NULL DEFAULT 'ACTIVA',
  PRIMARY KEY (`id_sede`),
  UNIQUE (`id_institucion`, `nombre_sede`),
  CONSTRAINT `fk_sede_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Documentacion_Institucion ────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Documentacion_Institucion` (
  `id_documentacion_institucion` INT          NOT NULL AUTO_INCREMENT,
  `id_institucion`               INT          NOT NULL,
  `id_documento`                 INT          NOT NULL,
  `tipo_documento`               VARCHAR(30)  NOT NULL,
  `descripcion`                  TEXT         NULL,
  `fecha_validacion`             DATETIME     NULL,
  `id_usuario_validador`         INT          NULL,
  `estado_validacion`            VARCHAR(20)  NOT NULL DEFAULT 'PENDIENTE',
  `observaciones`                TEXT         NULL,
  PRIMARY KEY (`id_documentacion_institucion`),
  CONSTRAINT `fk_documentacion_institucion_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`),
  CONSTRAINT `fk_documentacion_institucion_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`),
  CONSTRAINT `fk_documentacion_institucion_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Programa ─────────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Programa` (
  `id_programa`          INT              NOT NULL AUTO_INCREMENT,
  `id_institucion`       INT              NOT NULL,
  `nombre_programa`      VARCHAR(100)     NOT NULL,
  `nivel_educativo`      VARCHAR(30)      NOT NULL,
  `descripcion_programa` TEXT           NULL,
  `estado`               VARCHAR(20)      NOT NULL DEFAULT 'ACTIVO',
  PRIMARY KEY (`id_programa`),
  UNIQUE (`id_institucion`, `nombre_programa`, `nivel_educativo`),
  CONSTRAINT `fk_programa_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Programa_Periodo ─────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Programa_Periodo` (
  `id_programa_periodo`  INT              NOT NULL AUTO_INCREMENT,
  `id_programa`          INT              NOT NULL,
  `id_sede`              INT              NOT NULL,
  `anio`                 INT              NOT NULL,
  `periodo`              VARCHAR(20)      NOT NULL,
  `jornada`              VARCHAR(20)      NOT NULL,
  `estado_oferta`        VARCHAR(20)      NOT NULL DEFAULT 'BORRADOR',
  `fecha_publicacion`    DATETIME         NULL,
  PRIMARY KEY (`id_programa_periodo`),
  UNIQUE (`id_programa`, `id_sede`, `anio`, `periodo`, `jornada`),
  CONSTRAINT `fk_programa_periodo_id_programa` FOREIGN KEY (`id_programa`) REFERENCES `Programa` (`id_programa`),
  CONSTRAINT `fk_programa_periodo_id_sede` FOREIGN KEY (`id_sede`) REFERENCES `Sede` (`id_sede`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Periodo_Inscripcion ──────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Periodo_Inscripcion` (
  `id_periodo_inscripcion` INT              NOT NULL AUTO_INCREMENT,
  `id_programa_periodo`   INT              NOT NULL,
  `fecha_inicio`          DATETIME         NOT NULL,
  `fecha_fin`             DATETIME         NOT NULL,
  `estado_periodo`        VARCHAR(20)      NOT NULL DEFAULT 'PROGRAMADO',
  PRIMARY KEY (`id_periodo_inscripcion`),
  CONSTRAINT `chk_periodo_inscripcion` CHECK (`fecha_fin` >= `fecha_inicio`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Detalle_Cupo ─────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Detalle_Cupo` (
  `id_detalle_cupo`        INT              NOT NULL AUTO_INCREMENT,
  `id_programa_periodo`   INT              NOT NULL,
  `grado`                  VARCHAR(20)      NOT NULL,
  `jornada`                VARCHAR(20)      NOT NULL,
  `cupos_totales`          INT              NOT NULL DEFAULT '0',
  `cupos_disponibles`      INT              NOT NULL DEFAULT '0',
  `version`                INT              NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_detalle_cupo`),
  UNIQUE (`id_programa_periodo`, `grado`, `jornada`),
  CONSTRAINT `chk_detalle_cupo` CHECK (`cupos_totales` >= 0
                                      AND `cupos_disponibles` >= 0
                                      AND `cupos_disponibles` <= `cupos_totales`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Oferta_Documento_Requerido ───────────────────────────── */
CREATE TABLE IF NOT EXISTS `Oferta_Documento_Requerido` (
  `id_oferta_documento`   INT              NOT NULL AUTO_INCREMENT,
  `id_programa_periodo`   INT              NOT NULL,
  `tipo_documento`        VARCHAR(30)      NOT NULL,
  `obligatorio`           TINYINT(1)       NOT NULL DEFAULT TRUE,
  `descripcion`            VARCHAR(200)     NULL,
  PRIMARY KEY (`id_oferta_documento`),
  UNIQUE (`id_programa_periodo`, `tipo_documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Acudiente ────────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Acudiente` (
  `id_acudiente`           INT              NOT NULL AUTO_INCREMENT,
  `nombres`                VARCHAR(100)     NOT NULL,
  `apellidos`              VARCHAR(100)     NOT NULL,
  `tipo_documento`         VARCHAR(15)      NOT NULL,
  `numero_documento`       VARCHAR(30)      NOT NULL,
  `telefono_contacto`      VARCHAR(20)      NULL,
  `correo_electronico`     VARCHAR(150)     NULL,
  `direccion`              VARCHAR(150)     NULL,
  PRIMARY KEY (`id_acudiente`),
  UNIQUE (`tipo_documento`, `numero_documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Relacion_Acudiente ───────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Relacion_Acudiente` (
  `id_relacion_acudiente`  INT              NOT NULL AUTO_INCREMENT,
  `id_estudiante`          INT              NOT NULL,
  `id_acudiente`           INT              NOT NULL,
  `es_contacto_principal`  TINYINT(1)       NOT NULL DEFAULT FALSE,
  `es_representante_legal` TINYINT(1)       NOT NULL DEFAULT FALSE,
  `autorizado_recoger`     TINYINT(1)       NOT NULL DEFAULT FALSE,
  `estado_relacion`        VARCHAR(20)      NOT NULL DEFAULT 'ACTIVA',
  `parentesco`             VARCHAR(30)      NOT NULL,
  `fecha_inicio`           DATE             NOT NULL,
  `fecha_fin`              DATE             NULL,
  `id_documento_acreditacion` INT          NULL,
  PRIMARY KEY (`id_relacion_acudiente`),
  UNIQUE (`id_estudiante`, `id_acudiente`),
  CONSTRAINT `fk_relacion_acudiente_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `Estudiante` (`id_estudiante`),
  CONSTRAINT `fk_relacion_acudiente_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `Acudiente` (`id_acudiente`),
  CONSTRAINT `fk_relacion_acudiente_id_documento_acreditacion` FOREIGN KEY (`id_documento_acreditacion`) REFERENCES `Documento` (`id_documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Inscripcion ──────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Inscripcion` (
  `id_inscripcion`         INT              NOT NULL AUTO_INCREMENT,
  `id_estudiante`          INT              NOT NULL,
  `id_programa_periodo`    INT              NOT NULL,
  `id_detalle_cupo`        INT              NOT NULL,
  `numero_radicado`        VARCHAR(30)      NOT NULL,
  `estado_inscripcion`     VARCHAR(20)      NOT NULL DEFAULT 'BORRADOR',
  `clave_activa`           TINYINT
          GENERATED ALWAYS AS
          (CASE WHEN `estado_inscripcion` IN ('RADICADA','EN_REVISION','PRESELECCIONADA','ACEPTADA','SUSPENDIDA')
                  THEN 1 ELSE NULL END) STORED NULL,
  `fecha_solicitud`        DATETIME         NOT NULL,
  `fecha_radicacion`       DATETIME         NULL,
  `fecha_ultimo_cambio`    DATETIME         NOT NULL,
  `motivo_estado`          TEXT             NULL,
  `observaciones_internas` TEXT             NULL,
  `prioridad_continuidad`  TINYINT(1)       NOT NULL DEFAULT FALSE,
  `origen_radicacion`      VARCHAR(20)      NOT NULL DEFAULT 'EN_LINEA',
  `fecha_confirmacion_offline` DATETIME      NULL,
  `id_usuario_actualiza`   INT             NULL,
  PRIMARY KEY (`id_inscripcion`),
  UNIQUE (`numero_radicado`),
  UNIQUE (`id_estudiante`, `id_programa_periodo`, `clave_activa`),
  CONSTRAINT `chk_inscripcion` CHECK (
        `estado_inscripcion` IN ('BORRADOR','RADICADA','EN_REVISION','PRESELECCIONADA','ACEPTADA','RECHAZADA','RETIRADA','SUSPENDIDA')
    AND (`estado_inscripcion` NOT IN ('RECHAZADA','RETIRADA','SUSPENDIDA')
        OR `motivo_estado` IS NOT NULL)
  ),
  CONSTRAINT `fk_inscripcion_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `Estudiante` (`id_estudiante`),
  CONSTRAINT `fk_inscripcion_id_programa_periodo` FOREIGN KEY (`id_programa_periodo`) REFERENCES `Programa_Periodo` (`id_programa_periodo`),
  CONSTRAINT `fk_inscripcion_id_detalle_cupo` FOREIGN KEY (`id_detalle_cupo`) REFERENCES `Detalle_Cupo` (`id_detalle_cupo`),
  CONSTRAINT `fk_inscripcion_id_usuario_actualiza` FOREIGN KEY (`id_usuario_actualiza`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Historial_Estado ─────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Historial_Estado` (
  `id_historial_estado`    INT              NOT NULL AUTO_INCREMENT,
  `id_inscripcion`         INT              NOT NULL,
  `id_usuario`             INT             NULL,
  `tipo_actor`             VARCHAR(20)      NOT NULL,
  `estado_anterior`        VARCHAR(20)      NOT NULL,
  `estado_nuevo`           VARCHAR(20)      NOT NULL,
  `fecha_cambio`           DATETIME         NOT NULL,
  `motivo`                 TEXT             NULL,
  `observaciones_internas` TEXT             NULL,
  PRIMARY KEY (`id_historial_estado`),
  CONSTRAINT `fk_historial_estado_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `Inscripcion` (`id_inscripcion`),
  CONSTRAINT `fk_historial_estado_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Estudiante_Institucion ───────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Estudiante_Institucion` (
  `id_estudiante_institucion` INT          NOT NULL AUTO_INCREMENT,
  `id_estudiante`            INT          NOT NULL,
  `id_institucion`           INT          NOT NULL,
  `id_inscripcion`           INT          NULL,
  `estado_estudiante`        VARCHAR(20)    NOT NULL,
  `fecha_inicio`             DATE           NOT NULL,
  `fecha_fin`                DATE           NULL,
  `motivo`                   TEXT           NULL,
  `id_usuario_gestor`        INT          NULL,
  PRIMARY KEY (`id_estudiante_institucion`),
  UNIQUE (`id_estudiante`, `id_institucion`, `fecha_inicio`),
  CONSTRAINT `chk_estudiante_institucion` CHECK (`estado_estudiante` IN ('ACEPTADO','MATRICULADO','INACTIVO','RETIRADO','TRASLADADO')),
  CONSTRAINT `fk_estudiante_institucion_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `Estudiante` (`id_estudiante`),
  CONSTRAINT `fk_estudiante_institucion_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`),
  CONSTRAINT `fk_estudiante_institucion_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `Inscripcion` (`id_inscripcion`),
  CONSTRAINT `fk_estudiante_institucion_id_usuario_gestor` FOREIGN KEY (`id_usuario_gestor`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Traslado ─────────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Traslado` (
  `id_traslado`            INT              NOT NULL AUTO_INCREMENT,
  `id_estudiante`          INT              NOT NULL,
  `id_institucion_origen`  INT              NOT NULL,
  `id_institucion_destino` INT              NOT NULL,
  `fecha_traslado`         DATE             NOT NULL,
  `motivo`                 TEXT             NOT NULL,
  `id_usuario_gestor`      INT             NULL,
  PRIMARY KEY (`id_traslado`),
  CONSTRAINT `fk_traslado_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `Estudiante` (`id_estudiante`),
  CONSTRAINT `fk_traslado_id_institucion_origen` FOREIGN KEY (`id_institucion_origen`) REFERENCES `Institucion` (`id_institucion`),
  CONSTRAINT `fk_traslado_id_institucion_destino` FOREIGN KEY (`id_institucion_destino`) REFERENCES `Institucion` (`id_institucion`),
  CONSTRAINT `fk_traslado_id_usuario_gestor` FOREIGN KEY (`id_usuario_gestor`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Documento ────────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Documento` (
  `id_documento`           INT              NOT NULL AUTO_INCREMENT,
  `id_usuario_carga`       INT              NOT NULL,
  `tipo_documento`         VARCHAR(30)      NOT NULL,
  `origen_carga`           VARCHAR(20)      NOT NULL DEFAULT 'ESTUDIANTE',
  `nombre_original`        VARCHAR(150)     NOT NULL,
  `nombre_almacenamiento`  VARCHAR(150)     NOT NULL,
  `ruta_url`               VARCHAR(255)     NOT NULL,
  `tipo_mime`              VARCHAR(50)      NOT NULL,
  `peso_bytes`             INT              NOT NULL,
  `hash_doc`               VARCHAR(64)      NOT NULL,
  `fecha_carga`            DATETIME         NOT NULL,
  `confianza_ocr`          DECIMAL(5,2)     NULL,
  `resolucion_dpi`         INT              NULL,
  `resolucion_min_lado`    INT              NULL,
  `estado_validacion`      VARCHAR(30)      NOT NULL DEFAULT 'PENDIENTE_REVISION_MANUAL',
  `resultado_antimalware`  VARCHAR(20)      NOT NULL DEFAULT 'PENDIENTE',
  `datos_extraidos_ocr`    TEXT             NULL,
  `coincide_con_perfil`    TINYINT(1)       NULL,
  `fecha_vencimiento`      DATE             NULL,
  `fecha_validacion`       DATETIME         NULL,
  `id_usuario_validador`   INT             NULL,
  `motivo_rechazo`         TEXT             NULL,
  PRIMARY KEY (`id_documento`),
  UNIQUE (`nombre_almacenamiento`),
  UNIQUE (`hash_doc`),
  CONSTRAINT `chk_documento` CHECK (`peso_bytes` <= 10485760
                                    AND `confianza_ocr` BETWEEN 0 AND 100),
  CONSTRAINT `fk_documento_id_usuario_carga` FOREIGN KEY (`id_usuario_carga`) REFERENCES `Usuario` (`id_usuario`),
  CONSTRAINT `fk_documento_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Documento_Usuario ────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Documento_Usuario` (
  `id_documento_usuario`   INT              NOT NULL AUTO_INCREMENT,
  `id_documento`           INT              NOT NULL,
  `id_usuario`             INT              NOT NULL,
  `fecha_asociacion`       DATETIME         NOT NULL,
  `estado_revision`        VARCHAR(20)      NOT NULL DEFAULT 'PENDIENTE',
  `id_usuario_validador`   INT             NULL,
  `fecha_revision`         DATETIME         NULL,
  `motivo_rechazo`         TEXT             NULL,
  PRIMARY KEY (`id_documento_usuario`),
  UNIQUE (`id_documento`, `id_usuario`),
  CONSTRAINT `fk_documento_usuario_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`),
  CONSTRAINT `fk_documento_usuario_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`),
  CONSTRAINT `fk_documento_usuario_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Documento_Acudiente ──────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Documento_Acudiente` (
  `id_documento_acudiente` INT              NOT NULL AUTO_INCREMENT,
  `id_documento`           INT              NOT NULL,
  `id_acudiente`           INT              NOT NULL,
  `fecha_asociacion`       DATETIME         NOT NULL,
  `estado_revision`        VARCHAR(20)      NOT NULL DEFAULT 'PENDIENTE',
  `id_usuario_validador`   INT             NULL,
  `fecha_revision`         DATETIME         NULL,
  `motivo_rechazo`         TEXT             NULL,
  PRIMARY KEY (`id_documento_acudiente`),
  UNIQUE (`id_documento`, `id_acudiente`),
  CONSTRAINT `fk_documento_acudiente_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`),
  CONSTRAINT `fk_documento_acudiente_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `Acudiente` (`id_acudiente`),
  CONSTRAINT `fk_documento_acudiente_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Documento_Inscripcion ────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Documento_Inscripcion` (
  `id_documento_inscripcion` INT          NOT NULL AUTO_INCREMENT,
  `id_documento`           INT          NOT NULL,
  `id_inscripcion`         INT          NOT NULL,
  `fecha_asociacion`       DATETIME         NOT NULL,
  `estado_revision`        VARCHAR(20)      NOT NULL DEFAULT 'PENDIENTE',
  `id_usuario_validador`   INT             NULL,
  `fecha_revision`         DATETIME         NULL,
  `motivo_rechazo`         TEXT             NULL,
  PRIMARY KEY (`id_documento_inscripcion`),
  UNIQUE (`id_documento`, `id_inscripcion`),
  CONSTRAINT `fk_documento_inscripcion_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`),
  CONSTRAINT `fk_documento_inscripcion_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `Inscripcion` (`id_inscripcion`),
  CONSTRAINT `fk_documento_inscripcion_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Solicitud_Documento ──────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Solicitud_Documento` (
  `id_solicitud_documento` INT              NOT NULL AUTO_INCREMENT,
  `id_inscripcion`         INT              NOT NULL,
  `tipo_documento`         VARCHAR(30)      NOT NULL,
  `estado`                 VARCHAR(20)      NOT NULL DEFAULT 'PENDIENTE',
  `fecha_solicitud`        DATETIME         NOT NULL,
  `fecha_recepcion`        DATETIME         NULL,
  `id_usuario_gestor`      INT             NULL,
  `id_documento`           INT             NULL,
  `observaciones`          TEXT             NULL,
  PRIMARY KEY (`id_solicitud_documento`),
  UNIQUE (`id_inscripcion`, `tipo_documento`),
  CONSTRAINT `fk_solicitud_documento_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `Inscripcion` (`id_inscripcion`),
  CONSTRAINT `fk_solicitud_documento_id_usuario_gestor` FOREIGN KEY (`id_usuario_gestor`) REFERENCES `Usuario` (`id_usuario`),
  CONSTRAINT `fk_solicitud_documento_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Sincronizacion_Offline ───────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Sincronizacion_Offline` (
  `id_sincronizacion`      INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`             INT              NOT NULL,
  `id_inscripcion`         INT             NULL,
  `id_dispositivo`         VARCHAR(100)     NULL,
  `estado_sincronizacion`  VARCHAR(20)      NOT NULL DEFAULT 'PENDIENTE',
  `marca_tiempo`           DATETIME         NOT NULL,
  `fecha_confirmacion`     DATETIME         NULL,
  `ultima_conexion`        DATETIME         NULL,
  `detalle`                TEXT             NULL,
  `detalles_conflicto`     TEXT             NULL,
  PRIMARY KEY (`id_sincronizacion`),
  CONSTRAINT `fk_sincronizacion_offline_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`),
  CONSTRAINT `fk_sincronizacion_offline_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `Inscripcion` (`id_inscripcion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Registro_Auditoria ───────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Registro_Auditoria` (
  `id_registro_auditoria`  INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`             INT             NULL,
  `tipo_actor`             VARCHAR(20)      NOT NULL,
  `id_institucion`         INT             NULL,
  `entidad_afectada`        VARCHAR(50)      NOT NULL,
  `id_afectado`            VARCHAR(30)      NOT NULL,
  `accion_ejecutada`       VARCHAR(30)      NOT NULL,
  `valores_previos`        TEXT             NULL,
  `valores_nuevos`         TEXT             NULL,
  `detalle_cambio`         TEXT             NULL,
  `fecha_hora`             DATETIME         NOT NULL,
  `ip`                     VARCHAR(45)      NULL,
  `dispositivo`            VARCHAR(255)     NULL,
  PRIMARY KEY (`id_registro_auditoria`),
  CONSTRAINT `fk_registro_auditoria_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`),
  CONSTRAINT `fk_registro_auditoria_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Reporte_SIMAT ────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Reporte_SIMAT` (
  `id_reporte_simat`       INT              NOT NULL AUTO_INCREMENT,
  `id_institucion`         INT              NOT NULL,
  `id_usuario`             INT              NOT NULL,
  `tipo_reporte`           VARCHAR(30)      NOT NULL,
  `nombre_archivo`         VARCHAR(150)     NULL,
  `cantidad_registros`     INT              NOT NULL DEFAULT '0',
  `resultado_validacion`   VARCHAR(20)      NOT NULL DEFAULT 'PENDIENTE',
  `estado`                 VARCHAR(20)      NOT NULL DEFAULT 'GENERADO',
  `fecha_generacion`       DATETIME         NOT NULL,
  `mensaje_error`          TEXT             NULL,
  `detalle`                TEXT             NULL,
  PRIMARY KEY (`id_reporte_simat`),
  CONSTRAINT `fk_reporte_simat_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`),
  CONSTRAINT `fk_reporte_simat_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Mapeo_SIMAT ─────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Mapeo_SIMAT` (
  `id_mapeo`               INT              NOT NULL AUTO_INCREMENT,
  `version`                VARCHAR(20)      NOT NULL,
  `descripcion`            VARCHAR(200)     NULL,
  `mapeo_json`            TEXT            NOT NULL,
  `fecha_vigencia_desde`   DATE             NOT NULL,
  `fecha_vigencia_hasta`   DATE             NULL,
  `estado`                 VARCHAR(20)      NOT NULL DEFAULT 'ACTIVO',
  `id_usuario_crea`        INT              NOT NULL,
  `fecha_creacion`         DATETIME         NOT NULL,
  PRIMARY KEY (`id_mapeo`),
  UNIQUE (`version`),
  CONSTRAINT `fk_mapeo_simat_id_usuario_crea` FOREIGN KEY (`id_usuario_crea`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Integracion_ERP ──────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Integracion_ERP` (
  `id_integracion_erp`     INT              NOT NULL AUTO_INCREMENT,
  `id_institucion`         INT              NOT NULL,
  `url_api`                VARCHAR(255)     NOT NULL,
  `token_hash`             VARCHAR(255)     NOT NULL,
  `estado`                 VARCHAR(20)      NOT NULL DEFAULT 'INACTIVA',
  `fecha_configuracion`    DATETIME         NOT NULL,
  `id_usuario_configura`   INT              NOT NULL,
  PRIMARY KEY (`id_integracion_erp`),
  UNIQUE (`id_institucion`),
  CONSTRAINT `fk_integracion_erp_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`),
  CONSTRAINT `fk_integracion_erp_id_usuario_configura` FOREIGN KEY (`id_usuario_configura`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Notificacion ─────────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Notificacion` (
  `id_notificacion`        INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`             INT              NOT NULL,
  `id_acudiente`           INT             NULL,
  `destinatario_correo`    VARCHAR(150)     NOT NULL,
  `tipo`                   VARCHAR(30)      NOT NULL,
  `asunto`                 VARCHAR(150)     NOT NULL,
  `contenido`              TEXT             NOT NULL,
  `referencia`             VARCHAR(50)      NULL,
  `estado`                 VARCHAR(20)      NOT NULL DEFAULT 'PENDIENTE',
  `fecha_creacion`         DATETIME         NOT NULL,
  `fecha_envio`            DATETIME         NULL,
  `mensaje_error`          TEXT             NULL,
  PRIMARY KEY (`id_notificacion`),
  CONSTRAINT `fk_notificacion_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`),
  CONSTRAINT `fk_notificacion_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `Acudiente` (`id_acudiente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Solicitud_Titular ────────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Solicitud_Titular` (
  `id_solicitud`           INT              NOT NULL AUTO_INCREMENT,
  `id_usuario`             INT              NOT NULL,
  `id_acudiente`           INT             NULL,
  `presentado_por`         VARCHAR(20)      NOT NULL,
  `tipo_solicitud`         VARCHAR(30)      NOT NULL,
  `descripcion`            TEXT             NOT NULL,
  `numero_seguimiento`     VARCHAR(30)      NOT NULL UNIQUE,
  `fecha_solicitud`        DATETIME         NOT NULL,
  `fecha_limite`           DATETIME         NOT NULL,
  `estado`                 VARCHAR(20)      NOT NULL DEFAULT 'RECIBIDA',
  `respuesta`              TEXT             NULL,
  `fecha_respuesta`        DATETIME         NULL,
  `id_usuario_responsable` INT             NULL,
  PRIMARY KEY (`id_solicitud`),
  CONSTRAINT `fk_solicitud_titular_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`),
  CONSTRAINT `fk_solicitud_titular_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `Acudiente` (`id_acudiente`),
  CONSTRAINT `fk_solicitud_titular_id_usuario_responsable` FOREIGN KEY (`id_usuario_responsable`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* ── Incidente_Seguridad ──────────────────────────────────── */
CREATE TABLE IF NOT EXISTS `Incidente_Seguridad` (
  `id_incidente`           INT              NOT NULL AUTO_INCREMENT,
  `fecha_deteccion`        DATETIME         NOT NULL,
  `alcance`                TEXT             NOT NULL,
  `acciones_tomadas`       TEXT             NOT NULL,
  `fecha_limite_sic`       DATETIME         NOT NULL,
  `estado`                 VARCHAR(20)      NOT NULL DEFAULT 'ABIERTO',
  `id_usuario_admin`       INT             NULL,
  PRIMARY KEY (`id_incidente`),
  CONSTRAINT `fk_incidente_seguridad_id_usuario_admin` FOREIGN KEY (`id_usuario_admin`) REFERENCES `Usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/* -------------------------------------------------------------
   Llaves foráneas (agregadas después de crear todas las tablas):
   ------------------------------------------------------------- */
ALTER TABLE `Rol_Permiso` ADD CONSTRAINT `fk_rol_permiso_id_rol` FOREIGN KEY (`id_rol`) REFERENCES `Rol` (`id_rol`);
ALTER TABLE `Rol_Permiso` ADD CONSTRAINT `fk_rol_permiso_id_permiso` FOREIGN KEY (`id_permiso`) REFERENCES `Permiso` (`id_permiso`);
ALTER TABLE `Usuario` ADD CONSTRAINT `fk_usuario_id_rol` FOREIGN KEY (`id_rol`) REFERENCES `Rol` (`id_rol`);
ALTER TABLE `Estudiante` ADD CONSTRAINT `fk_estudiante_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Gestor_Academico` ADD CONSTRAINT `fk_gestor_academico_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Gestor_Academico` ADD CONSTRAINT `fk_gestor_academico_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`);
ALTER TABLE `Administrador_Sistema` ADD CONSTRAINT `fk_administrador_sistema_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Autorizacion_Tratamiento` ADD CONSTRAINT `fk_autorizacion_tratamiento_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Autorizacion_Tratamiento` ADD CONSTRAINT `fk_autorizacion_tratamiento_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `Acudiente` (`id_acudiente`);
ALTER TABLE `Autorizacion_Sensible` ADD CONSTRAINT `fk_autorizacion_sensible_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `OTP` ADD CONSTRAINT `fk_otp_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Sesion_Usuario` ADD CONSTRAINT `fk_sesion_usuario_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Institucion` ADD CONSTRAINT `fk_institucion_id_usuario_verificador` FOREIGN KEY (`id_usuario_verificador`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Sede` ADD CONSTRAINT `fk_sede_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`);
ALTER TABLE `Documentacion_Institucion` ADD CONSTRAINT `fk_documentacion_institucion_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`);
ALTER TABLE `Documentacion_Institucion` ADD CONSTRAINT `fk_documentacion_institucion_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`);
ALTER TABLE `Documentacion_Institucion` ADD CONSTRAINT `fk_documentacion_institucion_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Programa` ADD CONSTRAINT `fk_programa_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`);
ALTER TABLE `Programa_Periodo` ADD CONSTRAINT `fk_programa_periodo_id_programa` FOREIGN KEY (`id_programa`) REFERENCES `Programa` (`id_programa`);
ALTER TABLE `Programa_Periodo` ADD CONSTRAINT `fk_programa_periodo_id_sede` FOREIGN KEY (`id_sede`) REFERENCES `Sede` (`id_sede`);
ALTER TABLE `Periodo_Inscripcion` ADD CONSTRAINT `fk_periodo_inscripcion_id_programa_periodo` FOREIGN KEY (`id_programa_periodo`) REFERENCES `Programa_Periodo` (`id_programa_periodo`);
ALTER TABLE `Detalle_Cupo` ADD CONSTRAINT `fk_detalle_cupo_id_programa_periodo` FOREIGN KEY (`id_programa_periodo`) REFERENCES `Programa_Periodo` (`id_programa_periodo`);
ALTER TABLE `Oferta_Documento_Requerido` ADD CONSTRAINT `fk_oferta_documento_requerido_id_programa_periodo` FOREIGN KEY (`id_programa_periodo`) REFERENCES `Programa_Periodo` (`id_programa_periodo`);
ALTER TABLE `Relacion_Acudiente` ADD CONSTRAINT `fk_relacion_acudiente_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `Estudiante` (`id_estudiante`);
ALTER TABLE `Relacion_Acudiente` ADD CONSTRAINT `fk_relacion_acudiente_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `Acudiente` (`id_acudiente`);
ALTER TABLE `Relacion_Acudiente` ADD CONSTRAINT `fk_relacion_acudiente_id_documento_acreditacion` FOREIGN KEY (`id_documento_acreditacion`) REFERENCES `Documento` (`id_documento`);
ALTER TABLE `Inscripcion` ADD CONSTRAINT `fk_inscripcion_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `Estudiante` (`id_estudiante`);
ALTER TABLE `Inscripcion` ADD CONSTRAINT `fk_inscripcion_id_programa_periodo` FOREIGN KEY (`id_programa_periodo`) REFERENCES `Programa_Periodo` (`id_programa_periodo`);
ALTER TABLE `Inscripcion` ADD CONSTRAINT `fk_inscripcion_id_detalle_cupo` FOREIGN KEY (`id_detalle_cupo`) REFERENCES `Detalle_Cupo` (`id_detalle_cupo`);
ALTER TABLE `Inscripcion` ADD CONSTRAINT `fk_inscripcion_id_usuario_actualiza` FOREIGN KEY (`id_usuario_actualiza`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Historial_Estado` ADD CONSTRAINT `fk_historial_estado_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `Inscripcion` (`id_inscripcion`);
ALTER TABLE `Historial_Estado` ADD CONSTRAINT `fk_historial_estado_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Estudiante_Institucion` ADD CONSTRAINT `fk_estudiante_institucion_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `Estudiante` (`id_estudiante`);
ALTER TABLE `Estudiante_Institucion` ADD CONSTRAINT `fk_estudiante_institucion_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`);
ALTER TABLE `Estudiante_Institucion` ADD CONSTRAINT `fk_estudiante_institucion_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `Inscripcion` (`id_inscripcion`);
ALTER TABLE `Estudiante_Institucion` ADD CONSTRAINT `fk_estudiante_institucion_id_usuario_gestor` FOREIGN KEY (`id_usuario_gestor`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Traslado` ADD CONSTRAINT `fk_traslado_id_estudiante` FOREIGN KEY (`id_estudiante`) REFERENCES `Estudiante` (`id_estudiante`);
ALTER TABLE `Traslado` ADD CONSTRAINT `fk_traslado_id_institucion_origen` FOREIGN KEY (`id_institucion_origen`) REFERENCES `Institucion` (`id_institucion`);
ALTER TABLE `Traslado` ADD CONSTRAINT `fk_traslado_id_institucion_destino` FOREIGN KEY (`id_institucion_destino`) REFERENCES `Institucion` (`id_institucion`);
ALTER TABLE `Traslado` ADD CONSTRAINT `fk_traslado_id_usuario_gestor` FOREIGN KEY (`id_usuario_gestor`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Documento` ADD CONSTRAINT `fk_documento_id_usuario_carga` FOREIGN KEY (`id_usuario_carga`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Documento` ADD CONSTRAINT `fk_documento_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Documento_Usuario` ADD CONSTRAINT `fk_documento_usuario_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`);
ALTER TABLE `Documento_Usuario` ADD CONSTRAINT `fk_documento_usuario_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Documento_Usuario` ADD CONSTRAINT `fk_documento_usuario_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Documento_Acudiente` ADD CONSTRAINT `fk_documento_acudiente_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`);
ALTER TABLE `Documento_Acudiente` ADD CONSTRAINT `fk_documento_acudiente_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `Acudiente` (`id_acudiente`);
ALTER TABLE `Documento_Acudiente` ADD CONSTRAINT `fk_documento_acudiente_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Documento_Inscripcion` ADD CONSTRAINT `fk_documento_inscripcion_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`);
ALTER TABLE `Documento_Inscripcion` ADD CONSTRAINT `fk_documento_inscripcion_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `Inscripcion` (`id_inscripcion`);
ALTER TABLE `Documento_Inscripcion` ADD CONSTRAINT `fk_documento_inscripcion_id_usuario_validador` FOREIGN KEY (`id_usuario_validador`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Solicitud_Documento` ADD CONSTRAINT `fk_solicitud_documento_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `Inscripcion` (`id_inscripcion`);
ALTER TABLE `Solicitud_Documento` ADD CONSTRAINT `fk_solicitud_documento_id_usuario_gestor` FOREIGN KEY (`id_usuario_gestor`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Solicitud_Documento` ADD CONSTRAINT `fk_solicitud_documento_id_documento` FOREIGN KEY (`id_documento`) REFERENCES `Documento` (`id_documento`);
ALTER TABLE `Sincronizacion_Offline` ADD CONSTRAINT `fk_sincronizacion_offline_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Sincronizacion_Offline` ADD CONSTRAINT `fk_sincronizacion_offline_id_inscripcion` FOREIGN KEY (`id_inscripcion`) REFERENCES `Inscripcion` (`id_inscripcion`);
ALTER TABLE `Registro_Auditoria` ADD CONSTRAINT `fk_registro_auditoria_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Registro_Auditoria` ADD CONSTRAINT `fk_registro_auditoria_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`);
ALTER TABLE `Reporte_SIMAT` ADD CONSTRAINT `fk_reporte_simat_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`);
ALTER TABLE `Reporte_SIMAT` ADD CONSTRAINT `fk_reporte_simat_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Mapeo_SIMAT` ADD CONSTRAINT `fk_mapeo_simat_id_usuario_crea` FOREIGN KEY (`id_usuario_crea`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Integracion_ERP` ADD CONSTRAINT `fk_integracion_erp_id_institucion` FOREIGN KEY (`id_institucion`) REFERENCES `Institucion` (`id_institucion`);
ALTER TABLE `Integracion_ERP` ADD CONSTRAINT `fk_integracion_erp_id_usuario_configura` FOREIGN KEY (`id_usuario_configura`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Notificacion` ADD CONSTRAINT `fk_notificacion_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Notificacion` ADD CONSTRAINT `fk_notificacion_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `Acudiente` (`id_acudiente`);
ALTER TABLE `Solicitud_Titular` ADD CONSTRAINT `fk_solicitud_titular_id_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Solicitud_Titular` ADD CONSTRAINT `fk_solicitud_titular_id_acudiente` FOREIGN KEY (`id_acudiente`) REFERENCES `Acudiente` (`id_acudiente`);
ALTER TABLE `Solicitud_Titular` ADD CONSTRAINT `fk_solicitud_titular_id_usuario_responsable` FOREIGN KEY (`id_usuario_responsable`) REFERENCES `Usuario` (`id_usuario`);
ALTER TABLE `Incidente_Seguridad` ADD CONSTRAINT `fk_incidente_seguridad_id_usuario_admin` FOREIGN KEY (`id_usuario_admin`) REFERENCES `Usuario` (`id_usuario`);