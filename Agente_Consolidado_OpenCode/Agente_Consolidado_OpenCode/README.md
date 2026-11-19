# Agente Integral ADSO — OpenCode

Agente único para revisar requisitos, diccionario de datos, diagramas y bases de datos MySQL. Integra los flujos de `verificador-diseno` y `evaluador-bd`, con una interacción conversacional y aprobación humana antes de producir entregables.

## Instalación
1. Extrae esta carpeta en la raíz de tu proyecto.
2. Abre esa carpeta en OpenCode.
3. Revisa `opencode.json` y confirma que tu proveedor/modelo esté configurado en tu instalación.
4. Asegúrate de tener Node.js y `npx` disponibles para el servidor MCP de draw.io.
5. Inicia OpenCode y escribe `/iniciar`.

## MCP draw.io
La configuración está incluida en `opencode.json`:
```json
{
  "$schema": "https://opencode.ai/config.json",
  "default_agent": "agente-integral",
  "instructions": ["AGENTS.md"],
  "mcp": {
    "drawio": {
      "type": "local",
      "command": ["npx", "-y", "@drawio/mcp"],
      "enabled": true
    }
  }
}
```
La estructura MCP puede variar entre versiones de OpenCode. Si tu versión espera `mcpServers` en vez de `mcp`, conserva el bloque solicitado por tu entorno y consulta la documentación de esa versión. La configuración entregada por el usuario (`mcpServers`) se conserva también en `mcp-servers.fragment.json` como referencia literal.

## Flujo
`/iniciar` → requisitos y diccionario → revisión/corrección en chat → aprobación → Word → selección de diagramas → checklist específica y aprobación → edición draw.io → informe Word por diagrama → SQL y verificación MySQL.

## Regla de entregables
Todos los archivos finales se guardan en `Resultado/`. Los insumos originales nunca se sobrescriben. Antes de crear o modificar un entregable, el agente presenta el plan y solicita aprobación explícita.

## Límites importantes
- El agente puede redactar y revisar SQL, pero no debe afirmar que modificó MySQL Workbench si no ejecutó realmente una conexión/herramienta autorizada.
- Las operaciones SQL que creen o alteren objetos requieren confirmación previa, base de datos identificada, respaldo y revisión del script.
- draw.io solo se modifica mediante las herramientas realmente expuestas por el MCP. Si el servidor no está conectado o no ofrece una operación necesaria, se explica y se solicita el archivo fuente `.drawio` o una alternativa.
- OCR o imágenes rasterizadas pueden no permitir verificar conexiones, cardinalidades o multiplicidades. En esos casos se declara la limitación y se pregunta.
