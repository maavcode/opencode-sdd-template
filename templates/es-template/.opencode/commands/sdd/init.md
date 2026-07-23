---
description: Inicializa el sistema SDD. Ayuda a rellenar los archivos de constitución (mission, tech-stack, roadmap), AGENTS.md y opencode.json con los datos del proyecto.
agent: sdd-agent
---

Vas a ayudar al usuario a inicializar el sistema SDD de su proyecto. Sigue estos pasos en orden, preguntando al usuario lo que necesites en cada paso. No asumas nada: pregunta siempre.

## Paso 1: Constitución — mission.md

Lee `.opencode/sdd/constitution/mission.md` para ver si ya tiene contenido o placeholders.

Pregunta al usuario:
- ¿Qué construimos? (producto/proyecto)
- ¿Para quién? (audiencia objetivo)
- ¿Principios? (valores y reglas inmutables del proyecto)
- ¿Límites? (qué NO se va a hacer, restricciones explícitas)

Escribe el contenido en `.opencode/sdd/constitution/mission.md`. Usa un formato claro con esas 4 secciones. Si el usuario ya tiene parte del contenido, consérvalo y complétalo.

## Paso 2: Constitución — tech-stack.md

Lee `.opencode/sdd/constitution/tech-stack.md`.

Pregunta al usuario:
- ¿Lenguaje y runtime? (TypeScript, Python, Go... y versión)
- ¿Frameworks? (frontend, backend, etc.)
- ¿Dependencias clave?
- ¿Estructura del proyecto?
- ¿Comandos disponibles? (dev, build, test, lint, typecheck...)
- ¿Convenciones? (estilo, imports, naming, CSS, animaciones...)
- ¿Límites? (qué tecnologías NO usar, qué patrones evitar)

Escribe el contenido en `.opencode/sdd/constitution/tech-stack.md`. Usa secciones claras.

## Paso 3: Constitución — roadmap.md

Lee `.opencode/sdd/constitution/roadmap.md`.

El roadmap se estructura así:
```
## Implementado
(nada aún)

## En revisión
(nada aún)

## Por hacer
(vacío)

## Siguiente
(vacío)

## Backlog
(vacío)
```

Pregunta al usuario si quiere añadir algo al backlog inicial. Si no, déjalo vacío.

## Paso 4: Documentación SDD — sdd/README.md

Lee `.opencode/sdd/README.md` para ver si ya tiene contenido o placeholders.

Este archivo documenta el flujo SDD para quien llegue nuevo al proyecto. Debe explicar:

- Qué es SDD y cómo funciona en este proyecto
- Los comandos disponibles y su flujo: `init`, `spec-create`, `spec-implement`, `status`, `constitution`
- Los agentes disponibles y su rol: spec-agent, code-writer, code-reviewer, tutor
- El principio clave: "tú diseñas, los agentes ejecutan"
- Cómo crear una feature: `/sdd:spec-create "descripción"` → revisar spec → `/sdd:spec-implement NNN`

Pregunta al usuario:
- ¿Quieres añadir alguna sección extra? (ej. ejemplos, FAQs, troubleshooting)
- ¿El flujo descrito es correcto o quieres adaptarlo?

Escribe el contenido en `.opencode/sdd/README.md`. Usa markdown claro y secciones bien definidas.

## Paso 6: AGENTS.md

Lee `AGENTS.md` en la raíz del proyecto.

Pregunta al usuario:
- ¿Nombre del proyecto?
- ¿Stack principal? (usa lo ya definido en tech-stack.md)
- ¿Comandos principales? (dev server, build, lint, test...)
- ¿Convenciones adicionales? (idioma de docs, idioma de código, uso de lockfiles, etc.)

Escribe `AGENTS.md` con estas secciones:
```
# [Nombre del proyecto]

## Stack
- Lista de tecnologías...

## Commands
- `npm run dev` — ...
- `npm run build` — ...

## Estructura
(src/, docs/, .opencode/, etc.)

## Convenciones
- ...
```

## Paso 7: opencode.json

Lee `opencode.json` en la raíz del proyecto.

Asegúrate de que contiene al menos:
```json
{
  "$schema": "https://opencode.ai/config.json",
  "instructions": ["AGENTS.md"]
}
```

Pregunta al usuario si quiere añadir:
- `model` preferido
- MCP servers (como Context7 para docs)
- Referencias externas

No toques nada que el usuario no quiera cambiar.

## Al terminar

Muestra un resumen de todo lo que se ha rellenado y recuérdale al usuario:
- Revisar los archivos manualmente
- Hacer commit
- Reiniciar OpenCode para que los cambios surtan efecto
