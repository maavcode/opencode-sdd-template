# [Project Name]

<!-- Replace [Project Name] with the actual name of your project. -->

## Stack

<!-- List the main technologies of the project. Example:
- TypeScript 5.x (strict)
- Node.js >= 22.12.0
- Astro 7
- React 19
- TailwindCSS 4
- Framer Motion
-->

## Commands

<!-- List the available commands. Example:
- `npm run dev` — Starts the dev server at localhost:4321
- `npm run build` — Builds for production
- `npm run lint` — Runs the linter
- `npm run typecheck` — Checks TypeScript types
-->

## Project Structure

<!-- Describe the main file structure. Example:
```
src/
├── components/    # React components (.tsx)
├── pages/         # Astro pages (.astro)
├── layouts/       # Astro layouts (.astro)
├── styles/        # Global styles
└── content/       # Static content
```
-->

## SDD System

This project uses Spec-Driven Development. No code is written without a spec first.

### Workflow

1. `/sdd:spec-create "description"` — creates spec, plan, and tasks for a feature
2. Review and edit the spec manually until you're satisfied
3. `/sdd:spec-implement NNN` — implements the feature (code-writer) and reviews it (code-reviewer)
4. Review the report and decide whether to apply improvements or mark as implemented

### SDD Commands

| Command | What it does |
|---------|--------------|
| `/sdd:init` | Initializes the project's SDD system |
| `/sdd:spec-create "desc"` | Creates a new feature specification |
| `/sdd:spec-implement NNN` | Implements a feature (write → review → report) |
| `/sdd:status` | Shows project progress |
| `/sdd:constitution [section]` | Queries the project constitution |
| `/question "question"` | Contextual tutor to learn while building |

### Key Principle

**You design, agents execute.** The constitution (`.opencode/sdd/constitution/`) sets the immutable rules all agents must follow. You make the decisions; agents execute and report back.

## Conventions

<!-- Define the project conventions. Example:
- English for code (variables, functions, code comments)
- English for docs, specs, and commit messages
- No lockfile (package.json + npm install only)
- .tsx for interactive React components
- .astro for pages and layouts
- TailwindCSS for all styling (no manual CSS, no CSS modules)
- Framer Motion for animations (no CSS animations)
- Nothing is implemented without a prior spec
-->

## Constraints

<!-- What is NOT done in this project. Example:
- No backend (static frontend only)
- No tests (for now)
- No authentication
- No @astrojs/tailwindcss (legacy Tailwind 3 — use @tailwindcss/vite)
- No CSS-in-JS, no jQuery, no Bootstrap
-->
