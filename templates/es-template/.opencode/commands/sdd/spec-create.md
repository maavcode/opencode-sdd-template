---
description: Crea una nueva especificación de feature a partir de la plantilla 000-template-task. Usa sdd-agent para generar spec, plan y tasks según la descripción del usuario.
agent: sdd-agent
---

Vas a crear una nueva especificación de feature. El usuario describe la feature así:

$ARGUMENTS

Sigue estos pasos:

## Paso 1: Determinar el número de feature

Lista el contenido de `.opencode/sdd/features/` y encuentra el siguiente número disponible (001, 002, 003...).

Si el directorio está vacío o solo tiene `000-template-task/`, empieza por `001`.

## Paso 2: Elegir nombre del directorio

Convierte la descripción del usuario en un slug descriptivo en inglés (kebab-case), por ejemplo:
- "Añadir autenticación" → `001-authentication`
- "Instalar dependencias" → `001-install-dependencies`
- "Crear página de inicio" → `001-homepage`

## Paso 3: Copiar plantilla

Copia `000-template-task/` a `NNN-nombre/` (el número y nombre que determinaste):

```
mkdir .opencode/sdd/features/NNN-nombre
cp .opencode/sdd/features/000-template-task/* .opencode/sdd/features/NNN-nombre/
```

## Paso 4: Leer la constitución como contexto

Lee estos archivos para entender el proyecto:
- `.opencode/sdd/constitution/mission.md`
- `.opencode/sdd/constitution/tech-stack.md`
- `AGENTS.md` (raíz del proyecto)

## Paso 5: Rellenar spec.md

Edita `.opencode/sdd/features/NNN-nombre/spec.md` con este contenido:

```markdown
# [Título de la feature]

## Qué hace
[Descripción clara de qué se va a construir, basada en la descripción del usuario y la constitución]

## Por qué
[Motivación: qué problema resuelve, qué valor aporta]

## Criterios de aceptación
- [ ] Criterio 1
- [ ] Criterio 2
- [ ] ...

## Fuera de alcance
- [Lo que explícitamente NO se va a hacer en esta feature]
```

Asegúrate de que:
- Los criterios de aceptación sean concretos y verificables
- El "fuera de alcance" sea explícito para evitar scope creep
- Respete los límites definidos en la constitución

## Paso 6: Rellenar plan.md

Edita `.opencode/sdd/features/NNN-nombre/plan.md` con:

```markdown
# Plan: [Título de la feature]

## Enfoque
[Cómo se va a abordar la implementación: estrategia general]

## Implementación
[Pasos concretos, archivos que se crearán/modificarán, dependencias]

## Decisiones
- [Decisión 1 y por qué]
- [Decisión 2 y por qué]

## Riesgos
- [Posible problema 1]
- [Posible problema 2]
```

## Paso 7: Rellenar tasks.md

Edita `.opencode/sdd/features/NNN-nombre/tasks.md` con tareas atómicas y ordenadas:

```markdown
# Tareas: [Título de la feature]

- [ ] 1. [Primera tarea — típicamente instalar dependencias o crear estructura]
- [ ] 2. [Segunda tarea]
- [ ] 3. [Tercera tarea]
- [ ] ...
```

Cada tarea debe ser:
- **Atómica**: una sola acción verificable
- **Ordenada**: las dependencias entre tareas deben respetarse
- **Verificable**: debe quedar claro cuándo está completada

## Paso 8: Actualizar roadmap.md

Edita `.opencode/sdd/constitution/roadmap.md` y añade la nueva feature bajo "Por hacer":

```markdown
## Por hacer
- [NNN-nombre] — [título de la feature]
```

## Paso 9: Informar al usuario

Muestra un resumen con:
- Número y nombre de la feature creada
- Ubicación de los archivos
- Los criterios de aceptación
- Recordatorio: "Revisa y edita los archivos antes de ejecutar /sdd:spec-implement"
