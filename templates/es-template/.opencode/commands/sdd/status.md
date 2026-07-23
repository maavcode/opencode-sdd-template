---
description: Muestra el estado actual del proyecto: roadmap, features completadas, en progreso y pendientes.
agent: sdd-agent
---

Muestra el estado actual del proyecto SDD. Lee y presenta:

## 1. Roadmap

Lee `.opencode/sdd/constitution/roadmap.md` y muestra las secciones Implementado, En revisión, Por hacer, Siguiente y Backlog de forma visualmente clara.

## 2. Features

Lista el contenido de `.opencode/sdd/features/` (excluyendo `000-template-task`).

Para cada feature, muestra:
- Número y nombre
- Progreso de tareas (cuántas completadas del total) — lee `tasks.md` y cuenta `[x]` vs `[ ]`
- Estado según el roadmap: ✅ Implementada / 🔍 En revisión / ⏳ Por hacer

## 3. Resumen

Muestra un resumen tipo:
```
📊 Progreso del proyecto
✅ Implementadas: 1
🔍 En revisión: 1
⏳ Por hacer: 2
```

## 4. Sugerencia

Si hay features pendientes, sugiere al usuario cuál abordar según el orden del roadmap.
