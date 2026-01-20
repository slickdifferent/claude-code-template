<!-- FILE: .claude/rules/22-project-scripts.md -->
# Project Scripts Contract (Local CI Without CI/CD)

Purpose: eliminate token waste and “forgot steps” failures. Scripts are the single source of truth for run/build/test/verify/status/start/stop.

## Required scripts
For any non-trivial repo (any services, any venv, any docker, any build steps), you MUST create and maintain:
- scripts/dev/start.sh
- scripts/dev/stop.sh
- scripts/dev/status.sh
- scripts/dev/test.sh
- scripts/dev/build.sh
- scripts/dev/verify.sh

## Non-negotiables
- Agents MUST use these scripts once present. No ad hoc docker/pytest/npm/uvicorn commands.
- Scripts MUST:
  - run from repo root (enforce with cd)
  - start dependencies in correct order
  - print ports/URLs/health status
  - handle stale processes (detect + kill if necessary)
  - exit non-zero on failure
  - write full logs to .claude/artifacts/* (for debugging)

## Log retention
- test output:  .claude/artifacts/test/<timestamp>.log
- start output: .claude/artifacts/run/<timestamp>.log
- build output: .claude/artifacts/build/<timestamp>.log

## Update rule
If a change affects build/run/test behavior:
- scripts/dev/* MUST be updated in the same change set.
- docs/ai/50_COMMANDS.md MUST reference scripts/dev as the canonical interface.

