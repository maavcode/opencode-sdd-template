---
description: Displays the project constitution (mission, tech-stack, roadmap) for quick reference.
agent: sdd-agent
---

Display the full project constitution. Read the 3 files:

1. `.opencode/sdd/constitution/mission.md`
2. `.opencode/sdd/constitution/tech-stack.md`
3. `.opencode/sdd/constitution/roadmap.md`

Present them clearly and summarized, highlighting:
- **What we build and for whom** (from mission.md)
- **Stack and commands** (from tech-stack.md)
- **Current status** (from roadmap.md)

If the user passed an argument ($ARGUMENTS), filter only the relevant section. For example:
- `/sdd:constitution mission` → only show mission.md
- `/sdd:constitution tech-stack` → only show tech-stack.md
- `/sdd:constitution roadmap` → only show roadmap.md

If the argument doesn't match any section, show all 3.
