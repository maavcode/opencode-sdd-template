---
description: Shows the current project status: roadmap, completed features, in progress, and pending.
agent: sdd-agent
---

Show the current status of the SDD project. Read and present:

## 1. Roadmap

Read `.opencode/sdd/constitution/roadmap.md` and display the Implemented, In Review, To Do, Next, and Backlog sections in a visually clear way.

## 2. Features

List the contents of `.opencode/sdd/features/` (excluding `000-template-task`).

For each feature, show:
- Number and name
- Task progress (how many completed out of total) — read `tasks.md` and count `[x]` vs `[ ]`
- Status based on the roadmap: ✅ Implemented / 🔍 In Review / ⏳ To Do

## 3. Summary

Display a summary like:
```
📊 Project Progress
✅ Implemented: 1
🔍 In Review: 1
⏳ To Do: 2
```

## 4. Suggestion

If there are pending features, suggest to the user which one to tackle next based on the roadmap order.
