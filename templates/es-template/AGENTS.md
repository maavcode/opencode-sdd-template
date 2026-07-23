# [Nombre del proyecto]

<!-- Sustituye [Nombre del proyecto] por el nombre real de tu proyecto. -->

## Stack

<!-- Lista las tecnologías principales del proyecto. Ejemplo:
- TypeScript 5.x (estricto)
- Node.js >= 22.12.0
- Astro 7
- React 19
- TailwindCSS 4
- Framer Motion
-->

## Commands

<!-- Lista los comandos disponibles. Ejemplo:
- `npm run dev` — Inicia el servidor de desarrollo en localhost:4321
- `npm run build` — Compila para producción
- `npm run lint` — Ejecuta el linter
- `npm run typecheck` — Verifica tipos de TypeScript
-->

## Estructura del proyecto

<!-- Describe la estructura de archivos principal. Ejemplo:
```
src/
├── components/    # Componentes React (.tsx)
├── pages/         # Páginas Astro (.astro)
├── layouts/       # Layouts Astro (.astro)
├── styles/        # Estilos globales
└── content/       # Contenido estático
```
-->

## Sistema SDD

Este proyecto usa Spec-Driven Development. Antes de escribir código, se crea una especificación.

### Flujo de trabajo

1. `/sdd:spec-create "descripción"` — crea spec, plan y tareas para una feature
2. Revisas y editas la spec a mano hasta que estés satisfecho
3. `/sdd:spec-implement NNN` — implementa la feature (code-writer) y la revisa (code-reviewer)
4. Ves el informe y decides si aplicar mejoras o marcar como implementada

### Comandos SDD

| Comando | Qué hace |
|---------|----------|
| `/sdd:init` | Inicializa el sistema SDD del proyecto |
| `/sdd:spec-create "desc"` | Crea una nueva especificación de feature |
| `/sdd:spec-implement NNN` | Implementa una feature (write → review → informe) |
| `/sdd:status` | Muestra el progreso del proyecto |
| `/sdd:constitution [sección]` | Consulta la constitución |
| `/question "pregunta"` | Tutor contextual para aprender |

### Principio clave

**Tú diseñas, los agentes ejecutan.** La constitución (`.opencode/sdd/constitution/`) fija las reglas inmutables que todos los agentes deben respetar. Tú tomas las decisiones; los agentes las ejecutan.

## Convenciones

<!-- Define las convenciones del proyecto. Ejemplo:
- Inglés para código (variables, funciones, comentarios en código)
- Español para docs, specs y mensajes de commit
- Sin lockfile (solo package.json + npm install)
- .tsx para componentes React interactivos
- .astro para páginas y layouts
- TailwindCSS para todos los estilos (no CSS manual, no módulos CSS)
- Framer Motion para animaciones (no CSS animations)
- Nada se implementa sin spec previa
-->

## Límites

<!-- Qué NO se hace en este proyecto. Ejemplo:
- Sin backend (solo frontend estático)
- Sin tests (por ahora)
- Sin autenticación
- Sin @astrojs/tailwindcss (legacy de Tailwind 3 — usar @tailwindcss/vite)
- Sin CSS-in-JS, sin jQuery, sin Bootstrap
-->
