# openclaw-self-evolve

Self-reflection engine for OpenClaw agents.

![status](https://img.shields.io/badge/status-v0.1.1-blue)
![license](https://img.shields.io/badge/license-MIT-green)

Analyzes recent memory logs, detects repeated issues/success patterns, and generates **reviewable proposals** to improve agent behavior and configuration.

## Why

Most agents repeat the same mistakes because they don't run retrospectives.
This skill adds a lightweight "weekly retro" loop:

1. Collect signals from recent sessions
2. Choose strategy (`repair` / `harden` / `innovate`)
3. Generate proposals (not blind auto-edits)
4. Apply approved proposals with rollback support

## Features

- Strategy modes: `repair`, `harden`, `innovate`
- Anti-loop protection (prevents repetitive rejected proposals)
- Proposal workflow (`evolution/proposals/*.md`)
- Optional apply/rollback flow via git
- Signal collector script (`collect_signals.sh`)
- Cron wrapper for scheduled runs (`evolve_cron.sh`)

## Structure

```text
skills/self-evolve/
  SKILL.md
  scripts/
    collect_signals.sh
    evolve_cron.sh

evolution/
  history.md
  proposals/
  applied/
  rejected/
  logs/
```

## Quick start

> Prerequisites: OpenClaw installed and a writable workspace.

1. Copy skill:

```bash
cp -R skills/self-evolve ~/.openclaw/workspace/skills/
```

2. Run analyze mode manually:

```bash
openclaw run --message "/evolve analyze"
```

3. (Optional) schedule weekly run:

```bash
bash skills/self-evolve/scripts/evolve_cron.sh
```

## Safety model

- Default mode is `analyze` (no destructive changes)
- `apply` should only process approved proposals
- Keep secrets out of memory files

## Example proposal

See `examples/proposal-example.md`.

## Roadmap

- [x] Analyze mode with strategy selection
- [x] Signal collector script
- [x] Cron wrapper
- [ ] Apply mode helper CLI
- [ ] Rollback helper CLI
- [ ] Optional metrics dashboard export

## License

MIT
