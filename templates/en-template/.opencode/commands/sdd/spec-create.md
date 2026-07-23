---
description: Creates a new feature specification from the 000-template-task template. Uses sdd-agent to generate spec, plan, and tasks based on the user's description.
agent: sdd-agent
---

You are going to create a new feature specification. The user describes the feature as follows:

$ARGUMENTS

Follow these steps:

## Step 1: Determine the feature number

List the contents of `.opencode/sdd/features/` and find the next available number (001, 002, 003...).

If the directory is empty or only has `000-template-task/`, start at `001`.

## Step 2: Choose the directory name

Convert the user's description into a descriptive slug in English (kebab-case), for example:
- "Add authentication" → `001-authentication`
- "Install dependencies" → `001-install-dependencies`
- "Create homepage" → `001-homepage`

## Step 3: Copy the template

Copy `000-template-task/` to `NNN-name/` (the number and name you determined):

```
mkdir .opencode/sdd/features/NNN-name
cp .opencode/sdd/features/000-template-task/* .opencode/sdd/features/NNN-name/
```

## Step 4: Read the constitution as context

Read these files to understand the project:
- `.opencode/sdd/constitution/mission.md`
- `.opencode/sdd/constitution/tech-stack.md`
- `AGENTS.md` (project root)

## Step 5: Fill in spec.md

Edit `.opencode/sdd/features/NNN-name/spec.md` with this content:

```markdown
# [Feature Title]

## What
[Clear description of what will be built, based on the user's description and the constitution]

## Why
[Motivation: what problem it solves, what value it brings]

## Acceptance Criteria
- [ ] Criterion 1
- [ ] Criterion 2
- [ ] ...

## Out of Scope
- [What will explicitly NOT be done in this feature]
```

Make sure that:
- Acceptance criteria are concrete and verifiable
- "Out of scope" is explicit to avoid scope creep
- It respects the constraints defined in the constitution

## Step 6: Fill in plan.md

Edit `.opencode/sdd/features/NNN-name/plan.md` with:

```markdown
# Plan: [Feature Title]

## Approach
[How the implementation will be tackled: overall strategy]

## Implementation
[Concrete steps, files to create/modify, dependencies]

## Decisions
- [Decision 1 and why]
- [Decision 2 and why]

## Risks
- [Potential issue 1]
- [Potential issue 2]
```

## Step 7: Fill in tasks.md

Edit `.opencode/sdd/features/NNN-name/tasks.md` with atomic, ordered tasks:

```markdown
# Tasks: [Feature Title]

- [ ] 1. [First task — typically installing dependencies or creating the base structure]
- [ ] 2. [Second task]
- [ ] 3. [Third task]
- [ ] ...
```

Each task must be:
- **Atomic**: a single verifiable action
- **Ordered**: dependencies between tasks must be respected
- **Verifiable**: it must be clear when it is completed

## Step 8: Update roadmap.md

Edit `.opencode/sdd/constitution/roadmap.md` and add the new feature under "To Do":

```markdown
## To Do
- [NNN-name] — [feature title]
```

## Step 9: Inform the user

Show a summary with:
- Number and name of the created feature
- File locations
- The acceptance criteria
- Reminder: "Review and edit the files before running /sdd:spec-implement"
