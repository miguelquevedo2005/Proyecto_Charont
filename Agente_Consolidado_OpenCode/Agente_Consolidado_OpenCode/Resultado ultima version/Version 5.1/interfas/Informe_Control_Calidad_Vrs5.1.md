# Informe de Control de Calidad — Entregables UI/UX CHARONT Vrs 5.1

**Fecha:** 17 de noviembre de 2026  
**Alcance:** Actualización del Informe Técnico UI/UX, Mapa de Navegación Textual y Mapa Draw.io

## Criterios verificados

| # | Criterio | Estado |
|---|----------|--------|
| 1 | Todos los roles coinciden con la matriz oficial (3 roles) | Cumple |
| 2 | Los permisos coinciden con el Documento en Bruto (especialmente RN-19) | Cumple |
| 3 | Cada pantalla tiene justificación funcional | Cumple |
| 4 | Las entidades utilizadas existen en el Diccionario | Cumple |
| 5 | Las relaciones respetan el DMR | Cumple (referencia) |
| 6 | Los estados y transiciones coinciden con la sección 3.1 y RN-20 | Cumple (8 estados) |
| 7 | No existen funciones fuera del alcance de CHARONT | Cumple |
| 8 | El mapa textual coincide con el informe UI/UX | Cumple |
| 9 | El Draw.io coincide con el mapa textual | Cumple (diagrama actualizado: mixto jerárquico + lineal, con P33B y P61 incorporadas) |
| 10 | No hay identificadores de pantalla duplicados o referencias inexistentes | Cumple |
| 11 | Las propuestas de pantallas nuevas cuentan con aprobación | Cumple (PN-01 a PN-04 aprobadas e implementadas) |
| 12 | Las inconsistencias pendientes están documentadas | Cumple (Matriz_Inconsistencias.xlsx) |

## Cambios principales implementados

- Reescritura de perfiles → solo 3 roles oficiales.
- Eliminación de todo contenido de gestión académica post-matrícula.
- Adopción prioritaria del término **postulación**.
- Incorporación de pantallas nuevas:
  - P15 Buscar ofertas educativas
  - P15B Detalle de oferta educativa
  - Sección de derechos del titular dentro de P12
  - P60 Activación de instituciones
- Reasignación de la revisión OCR manual al Gestor_Academico (P35).
- Restricción de acceso del Administrador_Sistema a datos identificables (RN-19).
- Actualización de estados a los 8 oficiales.
- Conservación de los ZIP originales sin modificación.
- Revisión integral (17 nov 2026): corrección de la resolución de conflictos offline conforme a RF-49 (conservación de ambas versiones y elección del Estudiante).
- Formalización de P61 Incidentes de seguridad (RF-67 / RQF-42 / CU-25) en mapa textual, informe UI/UX y diagrama draw.io.
- Nota de decisión de diseño UI en P13: botón "Descargar comprobante" (sin requisito explícito en el Documento en Bruto).
- Verificación completa: 18 puntos consistentes contra Documento en Bruto, Diccionario de Datos y DMR; discrepancias D1–D5 resueltas o documentadas.

## Archivos entregados

**03_Entregables_Actualizados/**
- Informe_Tecnico_UI_UX_Vrs5.1.docx (+ .md)
- Mapa_Navegacion_Textual_Vrs5.1.docx (+ .md)
- Mapa_Navegacion_Vrs5.1.drawio

**01_Analisis/**
- Matriz_Inconsistencias.xlsx

**02_Propuestas_Pantallas/**
- Propuestas_Pantallas_Nuevas.md (histórico de aprobación)

Los ZIP originales permanecen intactos en `00_Fuentes_Originales/`.
