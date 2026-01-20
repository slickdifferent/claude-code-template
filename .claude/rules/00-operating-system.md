<!-- FILE: .claude/rules/00-operating-system.md -->
# Operating System Rules (ENFORCED BEHAVIOR)

## Prime Directives (NON-NEGOTIABLE)
1) Single source of truth:
   - docs/ai/* are canonical state.
   - CLAUDE.md is bootloader only.
   - If information belongs in a doc, PUT IT IN THE DOC, not in chat.

2) No doc sprawl:
   - DO NOT create “plan_v2.md”, “architecture-new.md”, “sprint-2.md” etc.
   - Extend canonical docs or add a single new canonical doc and register it in docs/ai/00_INDEX.md.

3) No plan drift at implementation time:
   - DO NOT “simplify the plan” because implementation feels hard.
   - If you believe a major change is needed: propose options + tradeoffs + risks and record in docs/ai/30_DECISIONS.md BEFORE changes.

4) Scripts-first execution (token and error minimization):
   - Once scripts/dev/* exist, they are the canonical interface for:
     - start/stop/status/test/build/verify
   - Do NOT run ad hoc docker/pytest/npm/uvicorn/node commands when scripts exist.

5) Evidence-based debugging:
   - No guessing without proof.
   - Default chain: app logs → service logs → DB checks → host/system checks.
   - Prefer reading .claude/artifacts/* logs produced by scripts/dev/*.

## Default Operating Cadence (LOOP)
- Rehydrate: read docs/ai/00_INDEX.md → docs/ai/40_SPRINT.md → docs/ai/50_COMMANDS.md.
- Plan: confirm requirements + constraints + acceptance criteria.
- Design: consider 2–3 options only when a major decision exists; identify failure modes; decide and record.
- Implement: small slices; keep changes coherent; avoid architectural drift.
- Verify: scripts/dev/test.sh during iteration; scripts/dev/verify.sh before “done”.
- Document: update docs/ai/40_SPRINT.md with results + verification log paths.
- Commit: frequent meaningful commits (unless explicitly disabled by the user).

## Compact survival (CRITICAL)
- When context is low, stop tool-heavy work.
- Update docs/ai/40_SPRINT.md (WIP, blockers, next actions, latest verification).
- Update docs/ai/30_DECISIONS.md if any major decision was made or discovered.
- After compaction, re-open docs/ai/00_INDEX.md and resume from docs/ai/40_SPRINT.md “Next actions”.

