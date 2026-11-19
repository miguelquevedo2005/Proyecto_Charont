-- Muestra de datos para el modelo físico v3 de Charont
-- Ejecutar sobre la base eval_charont_v3 (vacía) después del DDL.

USE eval_charont_v3;

-- InsertarRoles
INSERT INTO Rol (id_rol, nombre_rol, descripcion) VALUES (1, 'Estudiante', 'Rol de estudiante');
INSERT INTO Rol (id_rol, nombre_rol, descripcion) VALUES (2, 'Gestor_Academico', 'Rol de gestor académico');
INSERT INTO Rol (id_rol, nombre_rol, descripcion) VALUES (3, 'Administrador_Sistema', 'Rol del admin del sistema');

-- InsertarPermisos
INSERT INTO Permiso (id_permiso, nombre_permiso, descripcion) VALUES (1, 'Radicar_Postulacion', 'Permite radicar una postulacion');
INSERT INTO Permiso (id_permiso, nombre_permiso, descripcion) VALUES (2, 'Ver_Inscripciones', 'Ver inscripciones');

-- InsertarRol_Permiso
INSERT INTO Rol_Permiso (id_rol_permiso, id_rol, id_permiso) VALUES (1, 1, 1);
INSERT INTO Rol_Permiso (id_rol_permiso, id_rol, id_permiso) VALUES (2, 2, 2);

-- InsertarUsuario
INSERT INTO Usuario (id_usuario, nombres, apellidos, tipo_documento, numero_documento, correo_electronico, contrasena_hash, estado_activo, id_rol, fecha_registro) VALUES (101, 'Maria', 'Gomez', 'TI', '1234567890', 'maria.gomez@email.com', '$2a$12$kHs3jHqC...', 1, 1, NOW());
INSERT INTO Usuario (id_usuario, nombres, apellidos, tipo_documento, numero_documento, correo_electronico, contrasena_hash, estado_activo, id_rol, fecha_registro) VALUES (102, 'Carlos', 'Lopez', 'CC', '9876543210', 'carlos.lopez@email.com', '$2a$12$kHs3jHqC...', 1, 2, NOW());

-- InsertarEstudiante
INSERT INTO Estudiante (id_estudiante, id_usuario, fecha_nacimiento, genero, direccion) VALUES (201, 101, '2005-05-15', 'Femenino', 'Cra 5 # 12-34');

-- InsertarGestor_Academico
INSERT INTO Gestor_Academico (id_gestor, id_usuario, id_institucion, fecha_creacion, estado) VALUES (301, 102, 1, NOW(), 'ACTIVO');

-- InsertarInstitucion
INSERT INTO Institucion (id_institucion, nombre_institucion, NIT, codigo_dane, tipo_institucion, municipio, telefono_institucion, email_institucion, estado_institucion, fecha_registro) VALUES (1, 'Universidad Ejemplo', '890.123.456-7', '12345', 'Universitaria', 'Bogota', '3001234567', 'contacto@uniexample.com', 'ACTIVO', NOW());

-- InsertarSede
INSERT INTO Sede (id_sede, id_institucion, nombre_sede, direccion, municipio, telefono, estado) VALUES (1, 1, 'Sede Central', 'Av. Siempre Viva 123', 'Bogota', '3123456789', 'ACTIVO');

-- InsertarInscripcion
INSERT INTO Inscripcion (id_inscripcion, id_estudiante, id_programa_periodo, id_detalle_cupo, numero_radicado, estado_inscripcion, fecha_solicitud) VALUES (401, 201, 1, 1, 'RAD-2026-001', 'RADICADA', NOW());

-- InsertarDetalle_Cupo
INSERT INTO Detalle_Cupo (id_detalle_cupo, id_programa_periodo, grado, jornada, cupos_totales, cupos_disponibles, version) VALUES (501, 1, '10vo', 'Matutina', 30, 20, 0);

-- InsertarHistorial_Estado
INSERT INTO Historial_Estado (id_historial_estado, id_inscripcion, id_usuario, tipo_actor, estado_anterior, estado_nuevo, fecha_cambio, motivo) VALUES (601, 401, 101, 'Sistema', 'Nuevo', 'Radicada', NOW(), 'Inscripcion inicial');

-- InsertarDocumento
INSERT INTO Documento (id_documento, id_usuario_carga, tipo_documento, nombre_original, nombre_almacenamiento, ruta_url, tipo_mime, peso_bytes, hash_doc, fecha_carga, estado_validacion, confianza_ocr) VALUES (701, 101, 'PDF', 'Prueba.pdf', 'pdf_701', '/uploads/pdf_701.pdf', 'application/pdf', 102400, 'abc123def456', NOW(), 'PENDIENTE_REVISION_MANUAL', 85.50);

-- InsertarSolicitud_Documento
INSERT INTO Solicitud_Documento (id_solicitud_documento, id_inscripcion, tipo_documento, estado, fecha_solicitud, fecha_recepcion, id_usuario_gestor, id_documento, observaciones) VALUES (801, 401, 'PDF', 'PENDIENTE', NOW(), NOW(), 102, 701, 'Solicitud de prueba');

-- InsertarNotificacion
INSERT INTO Notificacion (id_notificacion, id_usuario, destinatario_correo, tipo, asunto, contenido, estado, fecha_creacion) VALUES (901, 101, 'maria.gomez@email.com', 'Inscripcion', 'Inscripcion radicada', 'Tu postulacion ha sido radicada exitosamente.', 'PENDIENTE', NOW());

-- InsertarIncidente_Seguridad
INSERT INTO Incidente_Seguridad (id_incidente, fecha_deteccion, alcance, acciones_tomadas, fecha_limite_sic, estado, id_usuario_admin) VALUES (1001, NOW(), 'Sistema', 'Bloqueo temporal', DATE_ADD(NOW(), INTERVAL 7 DAY), 'ABIERTO', 102);

-- Fin de la muestra de datos