# Skill: revisión integral ADSO

## Matriz de trazabilidad recomendada
| Origen | Elemento | Destino esperado | Evidencia | Estado |
|---|---|---|---|---|
| RF/RQF | Identificador | Caso de uso/componente/tabla/campo | Documento/sección | |
| RNF/RQNF | Identificador | Despliegue/arquitectura/configuración | Documento/sección | |
| RN | Identificador | Restricción/validación/flujo | Documento/sección | |
| HU/HUT/CU | Identificador | Clases/componentes/CP | Documento/sección | |
| Diccionario | Tabla.campo | MR/DDL | Fila/diagrama/SQL | |

## Severidad
- Crítica: contradicción que impide implementar o compromete integridad/seguridad.
- Mayor: inconsistencia funcional/técnica importante o requisito sin cobertura.
- Menor: claridad, nomenclatura o presentación sin impacto funcional inmediato.

## Estados
- Cumple: evidencia explícita y coherente.
- Parcial: evidencia incompleta o cobertura parcial.
- No cumple: evidencia directa de contradicción/ausencia.
- No verificable: la fuente no permite concluir.

## Contenido mínimo de informe Word
1. Portada y datos del proyecto.
2. Objetivo y alcance de la revisión.
3. Fuentes analizadas.
4. Método y criterios.
5. Resultados por criterio.
6. Hallazgos priorizados.
7. Recomendaciones.
8. Limitaciones y elementos no verificables.
9. Conclusión y aprobación del usuario/equipo (espacio para firma si aplica).

## Seguridad SQL
- Separar `00_schema.sql`, `10_datos_prueba.sql`, `20_pruebas.sql`.
- No usar `DROP DATABASE`, `DROP TABLE`, `TRUNCATE` ni `DELETE` sin aprobación específica.
- No incluir credenciales en scripts.
- Antes de ejecutar: confirmar host, base de pruebas y respaldo.
- Registrar versión del motor, fecha, hash del script, salida y errores.
