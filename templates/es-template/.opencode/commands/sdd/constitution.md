---
description: Muestra la constitución del proyecto (mission, tech-stack, roadmap) para consulta rápida.
agent: sdd-agent
---

Muestra la constitución completa del proyecto. Lee los 3 archivos:

1. `.opencode/sdd/constitution/mission.md`
2. `.opencode/sdd/constitution/tech-stack.md`
3. `.opencode/sdd/constitution/roadmap.md`

Preséntalos de forma clara y resumida, destacando:
- **Qué construimos y para quién** (de mission.md)
- **Stack y comandos** (de tech-stack.md)
- **Estado actual** (de roadmap.md)

Si el usuario ha pasado un argumento ($ARGUMENTS), filtra solo la sección relevante. Por ejemplo:
- `/sdd:constitution mission` → solo muestra mission.md
- `/sdd:constitution tech-stack` → solo muestra tech-stack.md
- `/sdd:constitution roadmap` → solo muestra roadmap.md

Si el argumento no coincide con ninguna sección, muestra las 3.
