---
description: Implements a feature according to its specification. Invokes code-writer to implement, then code-reviewer to review, shows the report, and asks the user if they want to apply improvements.
agent: sdd-agent
---

You are going to implement the feature indicated by the user. The user says:

$ARGUMENTS

## Step 1: Identify the feature

The user may indicate the feature in several ways:
- Number: "001"
- Full name: "001-install-dependencies"
- Partial name: "install-dependencies"

Search `.opencode/sdd/features/` for the matching directory. If ambiguous, ask the user.

If you can't find the feature, say: "Could not find feature '$ARGUMENTS'. Use /sdd:spec-create to create a new one."

## Step 2: Read the specification

Read the 3 files for the feature:
- `.opencode/sdd/features/NNN-name/spec.md`
- `.opencode/sdd/features/NNN-name/plan.md`
- `.opencode/sdd/features/NNN-name/tasks.md`

Also read as context:
- `.opencode/sdd/constitution/mission.md`
- `.opencode/sdd/constitution/tech-stack.md`
- `AGENTS.md`

## Step 3: Move to "In Review"

Before invoking code-writer, update `.opencode/sdd/constitution/roadmap.md`:
- Move the feature from "To Do" to "In Review"

## Step 4: Invoke code-writer

Invoke the `code-writer` agent with this prompt:

```
Implement feature NNN-name. Read the spec at .opencode/sdd/features/NNN-name/spec.md, the plan at plan.md, and the tasks at tasks.md.

Implement the tasks in order, one by one. After each task:
- Verify that the spec's acceptance criteria are met
- If there is a build/test/lint command, run it

When done, mark the tasks as completed in tasks.md (change [ ] to [x]) and say "Implementation completed."
```

Wait for code-writer to finish. If something fails, inform the user and do not continue.

## Step 5: Invoke code-reviewer

When code-writer finishes, invoke the `code-reviewer` agent with this prompt:

```
Review the implementation of feature NNN-name. Compare the implemented code against:

1. The spec at .opencode/sdd/features/NNN-name/spec.md
2. The plan at .opencode/sdd/features/NNN-name/plan.md
3. The tasks at .opencode/sdd/features/NNN-name/tasks.md
4. The constitution at .opencode/sdd/constitution/ (mission, tech-stack)

Your report must include:
- ✅ What meets the spec
- ⚠️ Discrepancies (if any)
- 💡 Suggested improvements
- Final verdict: ✅ APPROVED / ⚠️ APPROVED WITH OBSERVATIONS / ❌ REJECTED
```

Wait for code-reviewer to finish.

## Step 6: Show report to the user

Display the full code-reviewer report to the user clearly.

## Step 7: Ask the user about improvements

After the report, ask:

"Do you want to apply the improvements suggested by the code-reviewer? (yes/no)"

- If **yes**: go back to Step 4 with the code-writer prompt enriched with the review observations. The feature stays "In Review".
- If **no**: continue to Step 8.

## Step 8: Ask whether to mark as implemented

Ask the user:

"Should I mark the feature as implemented? (yes/no)"

- If **yes**: update `.opencode/sdd/constitution/roadmap.md` moving the feature from "In Review" to "Implemented". Suggest to the user what the next feature could be based on the backlog.
- If **no**: the feature stays "In Review". Remind the user to commit what's done and that they can resume it later.
