# SDD — Spec-Driven Development

## What is SDD?

SDD (Spec-Driven Development) is a workflow where **you design first, then agents execute**. Before writing a single line of code, you create a specification that defines what to build, why, and how to verify it.

## Workflow

```
/sdd:spec-create "description"  →  creates the spec
           ↓
       review and edit the spec manually
           ↓
   /sdd:spec-implement NNN      →  agent implements
           ↓
   code-writer implements  →  code-reviewer reviews  →  you see the report
           ↓
       you decide: apply improvements? mark as implemented?
```

## Commands

| Command | What it does |
|---------|--------------|
| `/sdd:init` | Initializes the SDD system: fills in constitution, AGENTS.md, opencode.json |
| `/sdd:spec-create "description"` | Creates a new feature specification |
| `/sdd:spec-implement NNN` | Implements a feature (code-writer → code-reviewer → report) |
| `/sdd:status` | Shows project progress |
| `/sdd:constitution [section]` | Queries the project constitution |
| `/question "anything"` | Contextual tutor to learn while building |

## Agents

| Agent | Role |
|-------|------|
| `sdd-agent` | Orchestrator: coordinates the SDD workflow |
| `code-writer` | Implements features according to the spec |
| `code-reviewer` | Reviews code against the spec and constitution |
| `tutor` | Explains project concepts and code |

## Key Principle

**You design, agents execute.** The constitution (`constitution/`) sets the immutable rules that all agents must follow. You make the decisions; agents execute them and report back.
