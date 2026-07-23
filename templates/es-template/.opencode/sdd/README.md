# SDD — Spec-Driven Development

## ¿Qué es SDD?

SDD (Spec-Driven Development) es un flujo de trabajo donde **primero diseñas, luego los agentes ejecutan**. Antes de escribir una sola línea de código, creas una especificación que define qué construir, por qué y cómo verificarlo.

## Flujo de trabajo

```
/sdd:spec-create "descripción"  →  creas la spec
           ↓
       revisas y editas la spec a mano
           ↓
   /sdd:spec-implement NNN       →  el agente implementa
           ↓
   code-writer implementa  →  code-reviewer revisa  →  ves el informe
           ↓
       decides: ¿aplicar mejoras? ¿marcar como implementada?
```

## Comandos

| Comando | Qué hace |
|---------|----------|
| `/sdd:init` | Inicializa el sistema SDD: rellena constitución, AGENTS.md, opencode.json |
| `/sdd:spec-create "descripción"` | Crea una nueva especificación de feature |
| `/sdd:spec-implement NNN` | Implementa una feature (code-writer → code-reviewer → informe) |
| `/sdd:status` | Muestra el progreso del proyecto |
| `/sdd:constitution [sección]` | Consulta la constitución del proyecto |
| `/question "lo que sea"` | Tutor contextual para aprender mientras construyes |

## Agentes

| Agente | Rol |
|--------|-----|
| `sdd-agent` | Orchestrator: coordina el flujo SDD |
| `code-writer` | Implementa features según la spec |
| `code-reviewer` | Revisa código contra la spec y la constitución |
| `tutor` | Explica conceptos y código del proyecto |

## Principio clave

**Tú diseñas, los agentes ejecutan.** La constitución (`constitution/`) fija las reglas inmutables que todos los agentes deben respetar. Tú tomas las decisiones; los agentes las ejecutan y te informan.
