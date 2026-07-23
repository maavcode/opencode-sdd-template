---
description: Implementa una feature según su especificación. Invoca a code-writer para implementar, luego a code-reviewer para revisar, muestra el informe y pregunta al usuario si quiere aplicar mejoras.
agent: sdd-agent
---

Vas a implementar la feature que el usuario indique. El usuario dice:

$ARGUMENTS

## Paso 1: Identificar la feature

El usuario puede indicar la feature de varias formas:
- Número: "001"
- Nombre completo: "001-install-dependencies"
- Nombre parcial: "install-dependencies"

Busca en `.opencode/sdd/features/` el directorio que coincida. Si hay ambigüedad, pregunta al usuario.

Si no encuentras la feature, di: "No encontré la feature '$ARGUMENTS'. Usa /sdd:spec-create para crear una nueva."

## Paso 2: Leer la especificación

Lee los 3 archivos de la feature:
- `.opencode/sdd/features/NNN-nombre/spec.md`
- `.opencode/sdd/features/NNN-nombre/plan.md`
- `.opencode/sdd/features/NNN-nombre/tasks.md`

Lee también como contexto:
- `.opencode/sdd/constitution/mission.md`
- `.opencode/sdd/constitution/tech-stack.md`
- `AGENTS.md`

## Paso 3: Mover a "En revisión"

Antes de invocar a code-writer, actualiza `.opencode/sdd/constitution/roadmap.md`:
- Mueve la feature de "Por hacer" a "En revisión"

## Paso 4: Invocar a code-writer

Invoca al agente `code-writer` con este prompt:

```
Implementa la feature NNN-nombre. Lee la spec en .opencode/sdd/features/NNN-nombre/spec.md, el plan en plan.md y las tareas en tasks.md.

Implementa las tareas en orden, una por una. Después de cada tarea:
- Verifica que los criterios de aceptación del spec se cumplen
- Si hay build/test/lint, ejecútalos

Cuando termines, marca las tareas como completadas en tasks.md (cambia [ ] por [x]) y dime "Implementación completada".
```

Espera a que code-writer termine. Si falla algo, informa al usuario y no continúes.

## Paso 5: Invocar a code-reviewer

Cuando code-writer termine, invoca al agente `code-reviewer` con este prompt:

```
Revisa la implementación de la feature NNN-nombre. Compara el código implementado contra:

1. La spec en .opencode/sdd/features/NNN-nombre/spec.md
2. El plan en .opencode/sdd/features/NNN-nombre/plan.md
3. Las tareas en .opencode/sdd/features/NNN-nombre/tasks.md
4. La constitución en .opencode/sdd/constitution/ (mission, tech-stack)

Tu informe debe incluir:
- ✅ Qué cumple con la spec
- ⚠️ Discrepancias (si las hay)
- 💡 Mejoras sugeridas
- Veredicto final: ✅ APROBADO / ⚠️ APROBADO CON OBSERVACIONES / ❌ RECHAZADO
```

Espera a que code-reviewer termine.

## Paso 6: Mostrar informe al usuario

Muestra el informe completo de code-reviewer al usuario de forma clara.

## Paso 7: Preguntar al usuario sobre mejoras

Después del informe, pregunta:

"¿Quieres aplicar las mejoras sugeridas por el code-reviewer? (sí/no)"

- Si dice **sí**: vuelve al Paso 4 con el prompt de code-writer enriquecido con las observaciones del review. La feature se queda en "En revisión".
- Si dice **no**: continúa al Paso 8.

## Paso 8: Preguntar si se marca como implementada

Pregunta al usuario:

"¿Marco la feature como implementada? (sí/no)"

- Si dice **sí**: actualiza `.opencode/sdd/constitution/roadmap.md` moviendo la feature de "En revisión" a "Implementado". Sugiere al usuario cuál podría ser la siguiente feature según el backlog.
- Si dice **no**: la feature se queda en "En revisión". Recuérdale al usuario hacer commit de lo que haya y que puede retomarla más tarde.
