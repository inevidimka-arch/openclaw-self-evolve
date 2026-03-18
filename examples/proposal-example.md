# Proposal: Add cron delivery checklist

**Strategy:** harden
**Priority:** medium
**Target file:** AGENTS.md

## Problem
Some scheduled jobs were created without explicit delivery target, causing silent non-delivery.

## Proposal
Add mandatory cron checklist with `delivery.to`, `channel`, and explicit `message tool` requirement.

## Expected outcome
All new cron jobs reliably deliver output to the intended chat.

## Risks
Checklist could become stale if API schema changes.
