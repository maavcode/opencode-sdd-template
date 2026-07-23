---
description: Initializes the SDD system. Helps fill in the constitution files (mission, tech-stack, roadmap), AGENTS.md, and opencode.json with the project's data.
agent: sdd-agent
---

You are going to help the user initialize the SDD system for their project. Follow these steps in order, asking the user what you need at each step. Don't assume anything: always ask.

## Step 1: Constitution — mission.md

Read `.opencode/sdd/constitution/mission.md` to see if it already has content or placeholders.

Ask the user:
- What are we building? (product/project)
- Who is it for? (target audience)
- What are the principles? (immutable values and rules of the project)
- What are the constraints? (what will NOT be done, explicit restrictions)

Write the content to `.opencode/sdd/constitution/mission.md`. Use a clear format with those 4 sections. If the user already has some content, keep it and complete it.

## Step 2: Constitution — tech-stack.md

Read `.opencode/sdd/constitution/tech-stack.md`.

Ask the user:
- Language and runtime? (TypeScript, Python, Go... and version)
- Frameworks? (frontend, backend, etc.)
- Key dependencies?
- Project structure?
- Available commands? (dev, build, test, lint, typecheck...)
- Conventions? (style, imports, naming, CSS, animations...)
- Constraints? (what technologies NOT to use, what patterns to avoid)

Write the content to `.opencode/sdd/constitution/tech-stack.md`. Use clear sections.

## Step 3: Constitution — roadmap.md

Read `.opencode/sdd/constitution/roadmap.md`.

The roadmap is structured as follows:
```
## Implemented
(nothing yet)

## In Review
(nothing yet)

## To Do
(empty)

## Next
(empty)

## Backlog
(empty)
```

Ask the user if they want to add anything to the initial backlog. If not, leave it empty.

## Step 4: SDD Documentation — sdd/README.md

Read `.opencode/sdd/README.md` to see if it already has content or placeholders.

This file documents the SDD workflow for anyone new to the project. It should explain:

- What SDD is and how it works in this project
- The available commands and their flow: `init`, `spec-create`, `spec-implement`, `status`, `constitution`
- The available agents and their roles: sdd-agent, code-writer, code-reviewer, tutor
- The key principle: "you design, agents execute"
- How to create a feature: `/sdd:spec-create "description"` → review spec → `/sdd:spec-implement NNN`

Ask the user:
- Do you want to add any extra sections? (e.g., examples, FAQs, troubleshooting)
- Is the described workflow correct or do you want to adapt it?

Write the content to `.opencode/sdd/README.md`. Use clear markdown with well-defined sections.

## Step 5: AGENTS.md

Read `AGENTS.md` at the project root.

Ask the user:
- Project name?
- Main stack? (use what's already defined in tech-stack.md)
- Main commands? (dev server, build, lint, test...)
- Additional conventions? (docs language, code language, lockfiles, etc.)

Write `AGENTS.md` with these sections:
```
# [Project Name]

## Stack
- List of technologies...

## Commands
- `npm run dev` — ...
- `npm run build` — ...

## Structure
(src/, docs/, .opencode/, etc.)

## Conventions
- ...
```

## Step 6: opencode.json

Read `opencode.json` at the project root.

Make sure it contains at least:
```json
{
  "$schema": "https://opencode.ai/config.json",
  "instructions": ["AGENTS.md"]
}
```

Ask the user if they want to add:
- Preferred `model`
- MCP servers (like Context7 for docs)
- External references

Don't touch anything the user doesn't want to change.

## When done

Show a summary of everything that was filled in and remind the user:
- Review the files manually
- Make a commit
- Restart OpenCode for changes to take effect
