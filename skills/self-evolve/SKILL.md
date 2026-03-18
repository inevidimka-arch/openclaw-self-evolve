# Self-Evolve Skill

## Modes

- `analyze` (default): gather signals + generate proposals
- `apply`: apply approved proposals
- `rollback`: revert latest evolve change

## Strategies

- **repair** — fix breakages/errors first
- **harden** — tighten existing behavior
- **innovate** — propose new capabilities

## Analyze cycle

1. Read recent memory logs (last 7 days)
2. Read `evolution/history.md` and past proposals
3. Run signal collector (if available)
4. Detect patterns and generate proposals in:
   - `evolution/proposals/YYYY-MM-DD-<name>.md`
5. Send concise report

## Proposal template

```md
# Proposal: <title>

**Strategy:** repair | harden | innovate
**Priority:** high | medium | low
**Target file:** SOUL.md | AGENTS.md | TOOLS.md | skills/<name>/SKILL.md

## Problem
...

## Proposal
...

## Expected outcome
...

## Risks
...
```

## Rules

- Do not auto-apply in analyze mode
- Do not touch secrets/keys
- Prefer small, reversible changes
- Avoid repeating rejected proposals
