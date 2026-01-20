<!-- FILE: docs/ai/62_PITFALLS.md -->
# Known Pitfalls & Golden Paths (KEEP THIS SHORT)

## Golden paths (DO THIS)
- Always run via scripts/dev/* once present:
  - ./scripts/dev/start.sh --dev
  - ./scripts/dev/test.sh --full
  - ./scripts/dev/verify.sh
  - ./scripts/dev/stop.sh --force
- Keep docs/ai/40_SPRINT.md current (WIP + next actions).
- Store full test output to .claude/artifacts/test/*.log.

## Common pitfalls (DO NOT DO THIS)
- Don’t run ad hoc: docker, pytest, npm test, uvicorn, node directly (use scripts/dev/*).
- Don’t use sudo.
- Don’t create new plan/architecture docs outside docs/ai/*.
- Don’t “simplify the plan” at implementation time; use ADR Decision Gate for major changes.

## Environment gotchas
- If Python is used, venv must be active (or use scripts/dev/test.sh).
- If docker policy requires sg docker -c, scripts/dev/* must enforce it.

## Debugging habits
- Evidence first. Logs → services → DB → host. No guessing.
- For failures, consult .claude/artifacts/* logs before changing code.

