---
name: set-models
description: Configura opencode.json (modelos por agente, maxSteps y compaction prune) e inicializa AGENTS.md con reglas de truncado de logs. Úsalo al preparar o actualizar un proyecto en OpenCode.
---
Ejecuta estos pasos en orden para configurar el proyecto actual:

1. **Inicialización de `AGENTS.md`:**
   - Verifica con `read` si existe `AGENTS.md` en la raíz del proyecto.
   - Si **no existe**, detente y pide al usuario ejecutar `/init` primero (o pregúntale si prefiere que generes un `AGENTS.md` mínimo automáticamente).
   - Una vez exista `AGENTS.md`, verifica si ya contiene `## Command Output`. Si no lo tiene, añade al final exactamente:
     ```markdown
     ## Command Output
     Truncate verbose command logs: pipe to `| tail -n 50` or redirect `> /tmp/test.log 2>&1 || tail -n 60 /tmp/test.log`. Never dump unbounded output.
     ```

2. **Inspección y consulta de modelos:**
   - Lee `opencode.json` o `opencode.jsonc` si existe para detectar los modelos configurados actualmente y conservar `mcp`, `provider` u otras claves previas.
   - Si el usuario **no** especificó los modelos en su mensaje inicial, usa la herramienta `question` (o pregunta directamente en el chat) para solicitar el ID (`provider/model`) de cada agente antes de escribir el archivo, mostrando como referencia los valores actuales del proyecto (si existen) o tus sugerencias:
     - `orchestrator` (planificación y coordinación)
     - `explorer` (búsqueda y análisis con Graphify)
     - `builder` (implementación y tests unitarios)
     - `auditor` (revisión de `git diff`)

3. **Escritura de `opencode.json`:**
   - Fusiona y guarda la configuración con los modelos elegidos por el usuario:

```json
{
  "$schema": "[https://opencode.ai/config.json](https://opencode.ai/config.json)",
  "compaction": {
    "auto": true,
    "prune": true
  },
  "agent": {
    "orchestrator": {
      "model": "<modelo_orchestrator>",
      "maxSteps": 12
    },
    "explorer": {
      "model": "<modelo_explorer>",
      "maxSteps": 10
    },
    "builder": {
      "model": "<modelo_builder>",
      "maxSteps": 20
    },
    "auditor": {
      "model": "<modelo_auditor>",
      "maxSteps": 8
    }
  }
}
