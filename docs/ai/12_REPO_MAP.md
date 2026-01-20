<!-- FILE: docs/ai/12_REPO_MAP.md -->
# Repository Map (KEEP THIS SMALL)

Goal: 1–2 pages max. Bullets only. Update when structure changes.

## Top-level layout
- CLAUDE.md — bootloader
- .claude/ — agents/commands/rules/settings
- docs/ai/ — Memory Bank (canonical state)
- docs/spec/ — requirements/specs
- docs/research/ — research artifacts
- scripts/claude/ — hooks/statusline
- scripts/dev/ — canonical run/build/test interface
- src/ or apps/ or packages/ — application code (profile-dependent)
- tests/ — tests (profile-dependent)

## Entry points (canonical)
- Start:  scripts/dev/start.sh
- Stop:   scripts/dev/stop.sh
- Status: scripts/dev/status.sh
- Test:   scripts/dev/test.sh
- Verify: scripts/dev/verify.sh
- Build:  scripts/dev/build.sh

## Critical paths
- <fill: request -> API -> DB -> response>
- <fill: background job flow>
- <fill: auth flow>

## Configuration
- <fill: env var locations>
- <fill: docker compose files>
- <fill: config files>

## “Do not touch” zones
- <fill: generated directories / lockfiles policy / vendor>

