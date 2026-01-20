<!-- FILE: CLAUDE.md -->
# Claude Code Project DNA (Bootloader)

Treat this file as a bootloader. Keep it short. Do not duplicate plans here.

## Canonical sources of truth
Start with **docs/ai/00_INDEX.md**. It routes everything else.

### Mandatory rehydrate set (small on purpose)
You MUST read these before doing real work:
- docs/ai/00_INDEX.md
- docs/ai/10_PROJECT.md
- docs/ai/40_SPRINT.md
- docs/ai/50_COMMANDS.md
- docs/ai/30_DECISIONS.md (only if decisions exist / you’re changing approach)

### Read as-needed (do NOT load everything by default)
- docs/ai/20_ARCHITECTURE.md
- docs/ai/12_REPO_MAP.md
- docs/ai/60_RUNBOOK.md
- docs/ai/62_PITFALLS.md

### Rules (read these first; others are conditional)
- .claude/rules/00-operating-system.md
- .claude/rules/50-context-and-docs.md
(Other rules are referenced by 00_INDEX and profile selection.)

## Profile gate (MANDATORY)
You MUST NOT run shell commands or edit non-doc files until:
- docs/ai/10_PROJECT.md contains:
  `Profile: WEB_APP | CUSTOM_TOOL | NETSUITE_SUITESCRIPT_2_1`

Hooks enforce this. If blocked, set Profile first.

## Boot gate (MANDATORY)
At the start of EVERY session, you MUST run `/recalibrate`.
Until `.claude/.boot_ok` exists, you may only update docs/ai/* and docs/research/*.

## Non-negotiables
- No doc sprawl: update canonical docs only.
- No plan drift: if a major change is needed, record options/tradeoffs in docs/ai/30_DECISIONS.md BEFORE changing approach.
- Evidence-based debugging (logs → services → DB → host). No guessing.
- Once scripts/dev/* exist, they are the only supported run/test/build interface.

## Compaction survival
When context is low:
- Update docs/ai/40_SPRINT.md with WIP + blockers + next 3 actions + latest verification.
- Update docs/ai/30_DECISIONS.md if a major decision happened.
Then compact and resume from docs/ai/40_SPRINT.md.

