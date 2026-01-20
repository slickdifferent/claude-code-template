<!-- FILE: .claude/rules/20-dev-workflow.md -->
# Development Workflow (MANDATORY)

## Single source of truth (NON-NEGOTIABLE)
- Current work = docs/ai/40_SPRINT.md “Next actions”.
- Major decisions = docs/ai/30_DECISIONS.md (ADRs / Decision Gate entries).
- Canonical commands = docs/ai/50_COMMANDS.md + scripts/dev/* (once present).
- Session start requires /recalibrate (boot gate). No implementation before it completes.

## Slice discipline (ALWAYS)
Implement in small vertical slices. Each slice MUST:
- implement functionality for an acceptance criterion
- add/update tests (or explicitly justify omission in docs/ai/40_SPRINT.md)
- run verification via scripts/dev/* (once present)
- write verification evidence:
  - command used
  - pass/fail
  - log path(s) under .claude/artifacts/*
- update docs/ai/40_SPRINT.md with results + next action
- be commit-ready

## No plan drift (NON-NEGOTIABLE)
- NEVER simplify, rewrite, or substitute the plan at implementation time.
- If blocked, escalate with evidence + 2–3 options; record ADR if major.

## Folder hygiene (NON-NEGOTIABLE)
- No new top-level directories without Architect input and an ADR if it impacts boundaries/tooling.

## Scripts contract (NON-NEGOTIABLE)
- When scripts/dev/* exist, they are mandatory for start/stop/status/test/build/verify.
- Any change affecting run/build/test MUST update scripts/dev/* in the same change set.
- If scripts/dev/* do not exist yet, creating them is a top priority before heavy development.

## Commit cadence (DEFAULT)
- Checkpoint commits after meaningful slices unless the user explicitly disables commits.

